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

% === ABox: OCS 026/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_026_2024','Contrato_OCS_026_2024.pdf','ef7ae42eeb84bc6faa82424e0e9da9011c0a911e0ee5800524b4a035be480ca6',56).
fkm_document_for_contract('doc_ocs_026_2024','contrato_ocs_026_2024').
source_page('doc_ocs_026_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 026/2024 CONTRATO SAP Nº 4400005768 A U Q CONTRATO DE PRESTAÇÃO DE SI SERVIÇOS QUE ENTRE SI CELEBRAM O I BANCO NACIONAL DE S BN P DESENVOLVIMENTO ECONÔMICO E DE SOCIAL – BNDES E SOLUTI – E SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, NA FORMA -X ES ABAIXO: CÓ D XX RG X O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, O empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, X B na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente XX A BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – .X 2. IN SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- T 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, IS doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico CR nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o 70 disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema LA BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: EL 3 CLÁUSULA PRIMEIRA – OBJETO :5 O presente Contrato tem por objeto a prestação continuada de serviços de emissão de AB 14 certificados digitais de clientes e servidores, em lotes, sendo: lote I - certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços - e lote VI - certificados digitais padrão 4 IS ICP-Brasil (A1) servidores e serviços, conforme especificações constantes do Termo de 02 Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 /2 /0 23 1').
source_page('doc_ocs_026_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura. A U CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO Q A execução do objeto contratado respeitará as especificações constantes do Termo de SI Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, I respectivamente, Anexos I e II deste Contrato. S BN P DE E CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de -X ES qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os CÓ D níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. XX RG Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução X do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. X B O CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO XX A O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de .X 2. IN membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. T IS CLÁUSULA SEXTA – PREÇO CR O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 120.900,00 (cento e vinte mil e novecentos reais), sendo até R$ 17.700,00 (dezessete mil e setecentos reais) referentes ao lote I e R$ R$ 103.200,00 (cento e três 70 mil e duzentos reais) referentes ao lote VI, conforme as propostas apresentadas (Anexo LA II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. EL Parágrafo Primeiro 3 No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos :5 trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer AB 14 outras despesas necessárias à execução deste Contrato. 4 IS Parágrafo Segundo 02 Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo /2 da aplicação das penalidades cabíveis. 1 /0 23 2').
source_page('doc_ocs_026_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto A U O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso Q os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o SI atendimento ao objeto deste Contrato. I S BN P DE CLÁUSULA SÉTIMA – PAGAMENTO E O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de -X ES apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e CÓ D nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor XX RG do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. X Parágrafo Primeiro O O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de X B sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim XX A exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e .X 2. IN acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser T apresentado até o primeiro dia útil do mês seguinte da prestação do IS serviço/fornecimento do bem. CR Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, 70 mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade LA tributária incidente pelo atraso. EL Parágrafo Terceiro 3 Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento :5 fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em AB 14 que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. 4 IS Parágrafo Quarto 02 O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia /2 desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como 1 referência o período compreendido entre o primeiro e o último dia de cada mês. O último /0 23 3').
source_page('doc_ocs_026_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. A U Parágrafo Quinto Q Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento SI fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em I sistema eletrônico próprio do BNDES, considerando as orientações do Contratante S BN P vigentes na ocasião do pagamento. No caso de emissão de documento fiscal DE exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do E BNDES para devido registro de recebimento. -X ES Parágrafo Sexto CÓ D O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: XX RG I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; X III. número do pedido SAP, a ser informado pelo Gestor do Contrato; Contrato; O IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do X B V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; XX A VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido .X 2. IN avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; T VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IS IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente CR legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; 70 XI. CNPJ do tomador do serviço: 33.657.248/0001-89; LA XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; EL XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em 3 concordância com as informações inseridas na Declaração de Informações para :5 Fornecimento - DIF; AB 14 XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e 4 IS XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. 02 Parágrafo Sétimo /2 Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no 1 que couber, às retenções de tributos, nos termos da legislação tributária e com base /0 23 4').
source_page('doc_ocs_026_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo A U Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do Q serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria SI Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, I salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei S BN P Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item DE diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus E a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação -X ES aplicável. CÓ D Parágrafo Nono XX RG O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja X estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as X B O normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. XX A Parágrafo Décimo .X 2. IN Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; T II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; IS III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e CR IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. 70 Parágrafo Décimo Primeiro LA Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, EL quando cabível, interrompendo-se o prazo de pagamento até que este providencie as 3 medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. :5 Parágrafo Décimo Segundo AB 14 Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes 4 IS a multas, indenizações apuradas em processo administrativo, bem como qualquer 02 obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 1 /2 /0 23 5').
source_page('doc_ocs_026_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. A U Parágrafo Décimo Quarto Q Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao SI CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, I o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. S BN P DE E CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do -X ES Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser CÓ D realizado mediante reajuste ou revisão de preços. XX RG Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo X CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia X B O 02/01/2024, data de apresentação das propostas (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço XX A referido na Cláusula de Preço deste Instrumento. .X 2. IN Parágrafo Segundo T A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante IS solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou CR ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o 70 risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, LA respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do EL Contrato, comprovando a ocorrência do fato gerador; 3 II. a comprovação será realizada por meio de documentos, tais como, atos normativos :5 que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição AB 14 de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e 4 IS III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos 02 unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e /2 evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. 1 /0 23 6').
source_page('doc_ocs_026_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as A U informações solicitadas pelo BNDES. Q Parágrafo Quarto SI O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o I encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de S BN P modo retroativo a partir do fato gerador, observando-se, ainda, que: DE I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice E de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador -X ES ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; CÓ D II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do XX RG índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 X (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos X B O comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos XX A fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. .X 2. IN T CLÁUSULA NONA – MATRIZ DE RISCOS IS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e CR absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. 70 LA Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula EL de Equilíbrio Econômico-Financeiro deste Contrato. 3 :5 Parágrafo Segundo AB 14 É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 4 IS 02 1 /2 /0 23 7').
source_page('doc_ocs_026_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a A U ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; Q II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com SI o BNDES, bem como a eventual perda dos pressupostos para a licitação; I III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em S BN P parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções DE decorrentes da execução ou de materiais empregados; E IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo -X ES acompanhamento da execução por parte do Gestor do Contrato; CÓ D V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, XX RG exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos X ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; O VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, X B sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: XX A a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei .X 2. IN Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei T Complementar nº 123/2006; IS VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; CR IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, 70 para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando LA pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas; EL XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de 3 Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de :5 instauração de procedimento punitivo para aplicação de penalidade, e de retenção AB 14 tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – 4 IS DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; 02 XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a /2 responsabilidade por problemas ocorridos na execução do serviço. 1 /0 23 8').
source_page('doc_ocs_026_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato. XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; A U XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado. Q SI I CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO S BN P BNDES DE O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações E público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, -X ES em especial, por sua responsabilidade socioambiental. CÓ D Parágrafo Primeiro XX RG Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: X I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, X B O qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou XX A subcontratados, seus ou de suas controladas, de fazê-lo; .X 2. IN II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; T III. providenciar para que não sejam alocados, na execução dos serviços, familiares de IS dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, CR até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa 70 de Integridade do Sistema BNDES, assegurando-se de que seus representantes, LA administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles EL constantes; 3 V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de :5 otimização de recursos, de redução de desperdícios e de redução da poluição; AB 14 VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para 4 IS o tratamento da questão; e 02 VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção /2 (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, 1 /0 23 9').
source_page('doc_ocs_026_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a A U implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Q SI Parágrafo Terceiro I Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro S BN P desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do DE Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos E aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. -X ES CÓ Parágrafo Quarto D O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, XX RG bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao X Gestor do Contrato. Parágrafo Quinto X B O Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através XX A dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa .X 2. IN Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). T IS CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação CR e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: 70 I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação LA do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado EL por escrito; 3 III. sempre que tiver acesso às informações mencionadas no inciso anterior: :5 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- AB 14 las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; 4 IS b) limitar o acesso às informações aos profissionais envolvidos na prestação dos 02 serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas /2 informações; e 1 /0 23 10').
source_page('doc_ocs_026_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material A U de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob Q seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação SI sigilosa a que teve acesso no âmbito deste Contrato; I V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, S BN P conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para DE Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações E sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e -X ES VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante CÓ D Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. XX RG X CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS X B O As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: XX A I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser .X 2. IN realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos T legítimos, específicos, explícitos e informados ao titular; IS II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou CR regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o 70 CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a LA legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao EL tratamento de dados pessoais; 3 IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para :5 cumprimento de suas obrigações legais ou para atendimento de suas próprias AB 14 finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; 4 IS V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, 02 empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros /2 fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, 1 observando-se as medidas legalmente previstas para tanto; /0 23 11').
source_page('doc_ocs_026_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; A U VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive Q quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes SI de segurança da informação; I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores S BN P de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo DE das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, E bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; -X ES IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de CÓ D eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de XX RG Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que X seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações X B O recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para XX A o adequado endereçamento das demandas; .X 2. IN XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que T solicitado pelo BNDES, as informações necessárias à produção do Relatório de IS Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; CR XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências 70 adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO LA disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; EL XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de 3 informações todo e qualquer dado pessoal que tenha tido acesso em razão da :5 execução do objeto contratado, salvo quando tenha que manter a informação para o AB 14 cumprimento de obrigação legal. 4 IS Parágrafo Primeiro 02 As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no /2 sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador 1 de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas /0 23 12').
source_page('doc_ocs_026_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. A U Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, Q cabendo definir individualmente as bases legais apropriadas e diretrizes para as SI operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a I coletar diretamente junto aos respectivos titulares, desde que essa operação de S BN P tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias DE bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou E prepostos envolvidos para a regular execução deste Contrato. -X ES Parágrafo Terceiro CÓ D Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a XX RG sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, X descumprimento de regras previstas na legislação de proteção à privacidade e dados X B O pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do XX A titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, .X 2. IN inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição T para participação na licitação e para contratação, para tratamento pelo BNDES, na IS forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. CR Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados 70 pessoais expressamente contidos nos documentos decorrentes do procedimento de LA licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº EL 12.527/ 2011 (Lei de Acesso à Informação). 3 :5 Parágrafo Sexto AB 14 As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem 4 IS como informar aos titulares dos dados pessoais mencionados no presente instrumento, 02 para as finalidades descritas no parágrafo acima. 1 /2 /0 23 13').
source_page('doc_ocs_026_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas A U neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente Q exerce a função de Coordenador de Serviço da ATI/DESET/GINF, ou seu substituto, a SI quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos I serviços, bem como a liquidação da despesa e o atestado de cumprimento das S BN P obrigações assumidas; DE III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro E profissional, mediante comunicação escrita ao CONTRATADO; IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no -X ES acompanhamento, na fiscalização e na avaliação da execução do objeto; CÓ D V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema XX RG BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita X execução dos serviços objeto deste Contrato; e VII. comunicar ao CONTRATADO, por escrito: O a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao X B Contrato; b) a abertura de procedimento administrativo para a apuração de condutas XX A irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e .X 2. IN c) a aplicação de eventual penalidade, nos termos deste Contrato. T IS CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE CR O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 70 administradores ou sócios majoritários, que importem em discriminação de raça ou LA gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença EL condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se 3 for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime :5 contra o meio ambiente. AB 14 Parágrafo Primeiro 4 IS Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos 02 termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou /2 da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. 1 /0 23 14').
source_page('doc_ocs_026_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios A U majoritários que impeça a contratação. Q SI CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, I SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO S BN P É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele DE decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de E crédito em razão do mesmo. -X ES Parágrafo Primeiro CÓ D É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes XX RG requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos X decorrentes de tal alteração contratual; e X B O II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá XX A integralmente a posição do sucedido, passando a ser responsável pela execução do .X 2. IN presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. T IS Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CR CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES 70 Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de LA exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO EL ficará sujeito às seguintes penalidades: 3 I. advertência; :5 II. multa, de acordo com o Anexo I (Termo de Referência); e AB 14 III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade 4 IS da infração. 02 Parágrafo Primeiro /2 As penalidades serão aplicadas observadas as normas do Regulamento de Licitações 1 e Contratos do SISTEMA BNDES. /0 23 15').
source_page('doc_ocs_026_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. A U Parágrafo Terceiro Q A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato SI pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. I S BN P Parágrafo Quarto DE A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto E -X ES A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão CÓ D deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. XX RG Parágrafo Sexto X No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. X B O Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de XX A Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades .X 2. IN prevista neste Contrato e no Anexo I (Termo de Referência). T Parágrafo Oitavo IS A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: CR I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; 70 III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos LA ilícitos praticados. EL 3 CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS :5 O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses AB 14 disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: 4 IS I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e 02 II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). 1 /2 /0 23 16').
source_page('doc_ocs_026_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela A U parte que o alegar. Q Parágrafo Segundo SI A parte que, injustificadamente, se recusar a promover a alteração contratual indicada I no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem S BN P prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. DE E Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas -X ES as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários CÓ D à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de XX RG preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. X CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO X B O O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: XX A I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, .X 2. IN mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; T II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, IS cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste CR instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; 70 IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, LA por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; EL V. quando for decretada a falência do CONTRATADO; 3 VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da :5 contratação; AB 14 VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; 4 IS VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo 02 Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o /2 BNDES; 1 X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da /0 23 17').
source_page('doc_ocs_026_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. A U Parágrafo Primeiro Q Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente SI Contrato, a mora superior a 90 (noventa) dias. I S BN P Parágrafo Segundo DE Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser E precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. -X ES CÓ D CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS XX RG Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. X Parágrafo Primeiro Integram o presente Contrato: X B O Anexo I - Termo de Referência Anexo II - Proposta XX A Anexo III - Matriz de Risco .X 2. IN Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais T IS Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações CR contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. 70 LA CLÁUSULA VIGÉSIMA PRIMEIRA – FORO EL É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios 3 decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. :5 AB 14 As partes consideram, para todos os efeitos, a data da última assinatura digital como a 4 IS data de formalização jurídica deste instrumento. 02 1 /2 /0 23 18').
source_page('doc_ocs_026_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. A U _____________________________________________________________________ Q BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES SI I S BN P DE E _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A -X ES CÓ D Testemunhas: XX RG X __________________________________ __________________________________ X B O XX A .X 2. IN T IS CR 70 LA EL 3 :5 AB 14 4 IS 02 1 /2 /0 23 19').
source_page('doc_ocs_026_2024',20,'iA] Ss Classificagéo Documento Ostensivo (Lei n® 13 303/2016) 8. BNDE. Unidade Gestora AJIJULIC/GLIC3 ANEXO | - ESPECIFICACGOES TECNICAS 1. OBJETO 1.1. Prestacao de servicos continuados para emissao de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). 1.2. Lote I: Certificados digitais padrao ICP-Brasil (A1 e A3) servidores e servicos Tabela 1- Lote! Descricao.do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 1.3. Lote Il: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote Il Descricao do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization. Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propésito especifico 3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propésito especifico 1.4. Lote Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 3- Lote Il Descricao do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovacao de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4. Lote IV Descricao do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB - Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20 20').
source_page('doc_ocs_026_2024',21,'Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016) 8. BNDE: Unidade Gestora AJWJULIC/GLIC3 1.6. Lote V: Certificados digitais padrao ICP-Brasil do Modulo de compensagao de boletos de pagamento — CMP Tabela 5- Lote V Descricao do certificado Quantidade 1 Certificado digital Méddulo de compensagao de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 1.7. Lote VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servigos Tabela 6 - Lote VI Descricao do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritorios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades tuncionais Unidades Funcionais A. Rio de Janeiro EDSER4 - Edificio de Servigos do BNDES Avenida Republica do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro — RJ B. Sao Paulo DESUL — Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5° andar Vila Nova Conceigdo, - CEP: 04543-906 — Sao Paulo - SP C. Brasilia DEREG — Departamento de Relagdes com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 — Brasilia - DF D. Recife DENOR - Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvao, Torre Cicero Dias, 18° e 19° andar CEP: 51020-280 — Recife - PE aA').
source_page('doc_ocs_026_2024',22,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA. 3. DESCRIÇÃO DO OBJETO A U 3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo Q A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em SI mídias portáteis, como tokens USB ou nuvem. I S 3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P DE ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. E 3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços -X ES CÓ D 3.3.1. Certificado digital e-Social (A1) XX RG 3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de X Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; do e-Social´1. X B O 3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação XX A .X 2. IN 3.3.2. Certificado digital e-CNPJ (A3) 3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; T IS 3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e CR PKCS#11 e utilitários de gerenciamento de certificados). 3.3.2.3. Gestão dos tokens no BNDES 70 LA 3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens EL será conforme o estabelecido no item 3.9. 3 :5 AB 14 3.3.3. Visitas solicitadas 3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, 4 IS a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas 02 visitas solicitadas devem ser realizadas conforme o item 3.10. /2 1 /0 1 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf 23 22').
source_page('doc_ocs_026_2024',23,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.4. Lote II: Certificados internacionais SSL para uso em servidores Web 3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; A 3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que U seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. Q 3.4.3. Certificado digital internacional SSL OV Wildcard SI I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um DE único domínio, com apenas um certificado. E 3.4.4. Certificado digital internacional SSL OV de propósito específico -X ES CÓ 3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, D para atender domínios específicos, como por exemplo, bndes.gov.br. XX RG 3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. X X B O 3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; XX A 3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV .X 2. IN 3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN T (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 IS 3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá CR corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; 70 LA 3.4.6. Certificado digital internacional SSL EV de propósito específico EL 3 3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :5 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser AB internacional EV (extended validation), de acordo com as especificações contidas no 14 portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; 4 IS 3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados 02 em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 1 2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0 5.2.-Certificados-ICP-Brasil 23 23').
source_page('doc_ocs_026_2024',24,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF) 3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF A em nuvem (A3); U 3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) Q ou na nuvem, conforme a solicitação do BNDES; SI I 3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 S (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). DE 3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para E assinaturas através do Microsoft CryptoAPI. -X ES CÓ 3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. D XX RG 3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e X serviços de assinatura digital; X B O 3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; XX A 3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por .X 2. IN login, senha e 2º fator de autenticação; T 3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador IS (Windows e MacOS); CR 3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; 70 LA 3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. EL 3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou 3 por videoconferência. :5 AB 3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a 14 Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em 4 IS qualquer uma das unidades funcionais do BNDES listadas no item 2. 02 3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. 1 /0 23 24').
source_page('doc_ocs_026_2024',25,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso. 3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a A U prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. Q 3.5.10.Renovação de certificado digital e-CPF (A3) SI I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência S contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na BN P emissão do certificado. DE 3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente E pela própria Contratada. -X ES CÓ 3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, token do usuário. D não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo XX RG 3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da X entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original. 3.5.11.Gestão dos tokens no BNDES X B O 3.5.11.1. Visando promover a emissão remota dos certificados via web ou por XX A videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens .X 2. IN será conforme o estabelecido no item 3.9. T IS 3.5.12. Visitas solicitadas 3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu CR critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 70 LA 3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB 3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil EL 3 3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :5 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open AB Finance Brasil3 ou documentação que vier a sucedê-lo. 14 3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil 4 IS 02 /2 1 3 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0 5.2.-Certificados-ICP-Brasil 23 25').
source_page('doc_ocs_026_2024',26,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo. 3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil A U 3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações Q vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. SI 3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB DE ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; E 3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o -X ES SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil; D XX RG 3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que X vier a sucedê-lo. 3.6.5. Visitas solicitadas X B O XX A 3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, .X 2. IN a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. T IS 3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP CR 3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e 70 operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; LA 3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação EL de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara 3 :5 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. AB 14 4 IS 4 Item 5.2.2 do endereço 02 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil /2 5 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 1 5.2.-Certificados-ICP-Brasil 6 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5 05.pdf /0 7 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual de Redes do SFN Ver 9.2.pdf 23 26').
source_page('doc_ocs_026_2024',27,'mu Classificagdo Documento Ostensivo (Lei n° 13 303/2016) 3.7.3. Visitas solicitadas 3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10. 3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos 3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1) 3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil); 3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigdes” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los: EGC-Censo® FGC-Contribuigées? FGC-BB"° 3.8.2. Certificado digital Cadastro Positivo (A1) 3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil; 3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”; 3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é parte integrante da Nuclea. 3.8.3. Certificado digital Infoconv (A1) 3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servico Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informag6es para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil; ® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf 27').
source_page('doc_ocs_026_2024',28,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. A 3.8.4. Visitas solicitadas U 3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, Q a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas SI visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P DE 3.9. Funcionamento e garantia dos tokens para certificados A3 E 3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato -X ES CÓ D 3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. XX RG 3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a X quantidade e a forma de envio e recebimento dos tokens. Contratada. X B O 3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da 3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no XX A token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro .X 2. IN token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. T IS 3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. CR 3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada. 70 3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após LA o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. EL 3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas 3 de uso de PIN sem bloquear o respectivo PIN. :5 AB 14 3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. 4 IS 3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução 02 de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2 3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização 1 do mesmo modelo de token e software homologados. /0 23 28').
source_page('doc_ocs_026_2024',29,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES. 3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados U com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. Q 3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou SI I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P DE 3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser E fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. -X ES CÓ D 3.10. Visitas solicitadas pelo BNDES XX RG 3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente X a documentação para a emissão de certificados digitais padrão ICP-Brasil. X B O 3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único XX A momento do dia. .X 2. IN 3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do T BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta IS administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h CR e 18:00h (horário local). 3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no 70 BNDES ou por quem este indicar. LA 3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e EL assinatura do pedido: 3 :5 3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. AB 14 3.10.5.2. Segundo, por validação por videoconferência. 4 IS 3.10.5.3. Por último, a opção da validação por visita presencial solicitada. 02 /2 1 4. CONDIÇÕES GERAIS /0 23 29').
source_page('doc_ocs_026_2024',30,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação. 4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou U planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, Q respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. SI I S 4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias DE corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. E 4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de -X ES CÓ agendamento para validação e emissão dos certificados, seja presencial ou por certificados digitais de cada tipo. D videoconferências, bem como, a relação dos documentos necessários para a emissão dos XX RG 4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade X com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. X B O 4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. XX A 4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação .X 2. IN necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos T certificados; IS 4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de CR entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados. 70 4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a LA emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. EL 3 4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :5 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do AB responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do 14 Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. 4 IS 02 4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2 4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais 1 e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0 23 30').
source_page('doc_ocs_026_2024',31,'Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016) B. BNDE. Unidade Gestora AJI/JULIC/GLIC3 execucao dos servicos, tais como a validagao presencial de certificados digitais nas localidades onde nao dispuser dos meios necessarios, sendo vedada a subcontrata¢ao total do objeto. 4.11.A Contratada podera se utilizar de Autoridades de Registro e/ou Autoridade Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condi¢ées contratuais e a regulamentacao definida pelo ITI — Instituto Nacional de Tecnologia da Informacao. 4.12.A Contratada podera utilizar uma Autoridade Certificadora internacional para emissao de certificados de validade internacional. 4.13.Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias uteis apds a solicitagao do BNDES. 4.14.Os tempos para atendimento sao sumarizados nas tabelas abaixo: Tabela 8- Prazos de execugao Atividades gerais da contratada Tempo Pata afengimento mem (dias Uteis) Validar documentos e agendar emissao Ate 5 dias 46 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional apés validagao Até 5 dias 4.13 Emitir certificado A1 ou A3 apos a validagao Até 5 dias 49 Tabela 9 - Prazos administrativos Tempo para atendimento Atividades gerais da contratada (dias UTEIS) Disponibilizar procedimento Ate 5 dias Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalagao de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalagao de Até 10 dias 3.9.12 software Substituir token Até 10 dias Tempo para atendimento (dias CORRIDOS) Até 10 dias antes da revogacao Atividades gerais da contratada Reemitir certificado por revogacao planejada Reemitir certificado por revogacdo inesperada Até 2 dias apdos revogacao 43 4.15.Os certificados ICP-Brasil devem ser emitidos em hierarquias validas e atuais, cabendo a Contratada qualquer substituicao que se faga necessaria devido a substitui¢ao, atualizag¢ao ou revogac4o de hierarquia ou cadeia de certificados, sem custos ao BNDES. 4.16.As caracteristicas técnicas descritas para todos os certificados solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes e com o correto funcionamento dos processos de certificagao digital. 5. REQUISITOS DA PROPOSTA').
source_page('doc_ocs_026_2024',32,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo A relacionados: U 5.2.1. Descrição clara do Lote do OBJETO a que se refere. Q 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. SI I 5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P DE 5.2.4. Data e assinatura do responsável. E 5.2.5. Prazo de validade da proposta. -X ES CÓ 5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. D 5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da XX RG LICITANTE. 5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo X de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica X B O das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste XX A documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. .X 2. IN 5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. T 5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo IS quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou CR qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 70 5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. LA 5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de EL Preços disponibilizada em arquivo digital no formato Excel. 3 :5 5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços AB 14 sem anuência do BNDES. 5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 4 IS 02 5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2 1 5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital 23 32').
source_page('doc_ocs_026_2024',33,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível A U em https://estrutura.iti.gov.br/. Q SI I S 6. AJUSTES DE PAGAMENTO BN P DE 6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item 4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil E de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de -X ES CÓ pagamento, à aplicação das penalidades previstas no item 7. D 6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo XX RG BNDES, antes da emissão da respectiva fatura. X 6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. X B O 6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. XX A 6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do .X 2. IN BNDES, também após justificativas formais da CONTRATADA. T IS 7. PENALIDADES CR 7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 70 7.1.1. Advertência; LA 7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento EL das obrigações contratuais; e 3 :5 7.1.3. Suspensão temporária de participação em licitação e impedimento de AB 14 contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 4 IS 7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES 02 em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2 1 7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa. 23 33').
source_page('doc_ocs_026_2024',34,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. A U Q 8. PRAZO DE VIGÊNCIA DO CONTRATO SI 8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P DE 9. CONDIÇÕES DE PAGAMENTO E 9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados -X ES CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, D através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de XX RG Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: X 9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser X B O definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade; 9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido XX A novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e .X 2. IN 9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, T total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. IS 9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste CR Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: 70 LA 9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e 9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, EL nem pela garantia dos bens entregues e/ou dos serviços realizados. 3 :5 9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a AB Nota Fiscal/Fatura correspondente ao objeto recebido. 14 9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados 4 IS digitais e as visitas destinadas à emissão dos certificados digitais. 02 9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. 1 /0 23 34').
source_page('doc_ocs_026_2024',35,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão. 10. REAJUSTE A 10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela U revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Q Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro SI índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P DE E 11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) -X ES CÓ 11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: D XX RG 11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a X responsabilidade por problemas ocorridos na execução do serviço. X B O 11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. XX A .X 2. IN 11.1.2.1. É responsabilidade do preposto: 11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; T IS 11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados; 11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de CR criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada; 70 11.1.2.1.4. Informar a documentação necessária para a validação do certificado; LA 11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; EL 11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; 3 :5 11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; AB 14 11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; 4 IS 11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas 02 no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2 11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. 1 /0 23 35').
source_page('doc_ocs_026_2024',36,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato. 11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo U vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; Q 11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade SI ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P DE 11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; E 11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; -X ES CÓ do objeto contratado; D 11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento XX RG 11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização X ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; X B O 12. VALOR ESTIMADO DA LICITAÇÃO XX A .X 2. IN 12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), T distribuídos conforme a seguir: IS Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e CR quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); 70 Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete LA reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); EL Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e 3 :5 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). AB 14 12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos 4 admitidos no certame: IS 02 12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 1 /0 23 36').
source_page('doc_ocs_026_2024',37,'Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016) 8. Unidade Gestora AJVJULIC/GLIC3 Tabela 10- Estimativa lote | Valor total do Id io do certificado Quantidade Valor unitario (Quantidade x Valor unitario) ae digital e-Social Até 40 R$ 208,31 RS 8.332,40 2 ~~ digital e-CNPI). ate 120 R$ 369,50 R$ 44 340,00 3 | Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 Valor total global 12.4.LOTE Il: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote If Valor total do Id Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario) Certificado digital internacional SSL OV Wildcard Certificado digital internacional SSL OV de Até 30 R$ 2.128,30 | R$ 63.849,00 2 AB ps Até 100 R$ 654,53 R$ 65.453,00 proposito especifico SAN (subject alternative name) para P 3 Até 140 R$ 375,00 R$ 52.500,00 Certificado digital internacional SSL OV ‘ $ $ 4 Certificado digital SSL EV de propdsito Até 20 R$ 2.399,00 | R$ 47.980,00 especffico Valor total global => 12.5.LOTE Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 12- Estimativa /ote III Valor total do Id (Quantidade x Valor unitario) Valor unitario Descricao do certificado Quantidade Certificado digital e-CPF (A3) Até 1.500 |R$ 254,00 R$ 381.000,00 Certificado digital e-CPF em nuvem (A3)| Até 2.500 | R$ 204,95 R$ 512.375,00 Renovacao certificado digital e-CPF (A3)]|_ Até 750 |R$ 260,63 R$ 195.472,50 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00 Valor total global ==> R$ 1.112.247,50 OS he oe eed 12.6.LOTE IV: Certificados digitais Open Finance e SPB (A1) 37').
source_page('doc_ocs_026_2024',38,'Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016) 8. Unidade Gestora AJVJULIC/GLIC3 Tabela 13- Estimativa lote IV Valor total do Id Id Descricao do certificado Quantidade Valor unitario (Qiiantiaadex Valor unitario) Certificado digital SSL de 7 1 Servidor ICP Brasil (A1) steel RE 1.205,00 R9.25.584,00 Certificado digital SSL de 7 2 Cliente ICP-Brasil (A1) Até 10 R$ 1.650,00 R$ 16.500,00 Certificado digital para . 3 Assinatura ICP Brasil (Ai Até 10 R$ 1.967,50 R$ 19.675,00 Certificado digital SPB - 4 | Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 | Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 Valor total global ==> R$ 107.179,00 12.7.LOTE V: Certificado digital M6dulo de compensacao de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id (Quantidade x Valor unitario) Valor Descricao do certificado Quantidade suees * unitario Certificado digital Médulo de 1 | compensacao de boletos de pagamento - CMP (A1) R$ 1.890,00 | R$ 37.800,00 R$ 700,00 | R$ 7.000,00 2 | Visitas solicitadas Valor total global => R$ 44.800,00 12.8.LOTE VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servicos Tabela 15 - Estimativa lote VI Valor total do Id Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario) Certificado digital FGC - Fundo F . Garantidor de Crédito (A1) ate 20 R$ 1.890,00 R$ 37.800,00 2 ane digital Cadastro Positivo Até 20 R$ 1.883,00 R$ 37.660,00 3 | Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 4 | Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 38').
source_page('doc_ocs_026_2024',39,'ry BNDES Ciassiicagio Documenta oss (Lei n® 13 303/2016) Valor total global RS 114.370,00 39').
source_page('doc_ocs_026_2024',40,'@: BNDE. Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJWJULIC/GLIC3 13. MATRIZ DE RISCO Categoria do ee ant . ees Alocagao ee Descricao Consequéncia Medidas Mitigadoras do Ren z a adage Diligéncia da Atraso na execugao do objeto certificado digital e Connauans Contratads: contratual por culpa da Contratada. aplicagao de execuckorcomiatall penalidades. S . Fatos retardadores ou impeditivos da Perfodo sem execucgao do Contrato préprios do certificado digital e Planejamento opmerdtix risco ordindrio da atividade aplicacao de empresarial. empresarial ou da execucao penalidades . . Cumprimento pelo Risco Atihente : z BNDES das Ao Tempo da Atraso na execucao do objeto Perfodo sem winndades BNDES Execucao contratual por culpa do BNDES certificado digital. necesssnasiares the execucao contratual. Fatos retardadores ou impeditivos da execucgao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de forca maior, bem como o do produto e/ou do Revisao de preco. BNDES retardamento dete minado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributario, em razao do resultado ou A _ de mudanga da atividade empresarial, pean Planejamento diminuigao do lucro sees Contratada bem como por erro da Contratada na tributario. ee ars epee ge da Contratada. avaliagao da hipétese de incidéncia tributdria. Instrumentos Aumento do custo Enancudos Variagao da taxa de cambio do produto e/ou do da''praseau‘carnbial Contratada servico. (hedge). Reonda Elevacao dos custos operacionais Atvidade para o desenvolvimento da atividade ~ empresarial em geral e para a Aumento do custo - ial : / EES execucao do objeto em particular, do produto e/ou do ag anual de BNDES tais como aumento de preco de servico. BISSe insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Planej ‘ superior ao indice de reajuste Aumento do custo coastal od Contratada previsto na Clausula de Equilibrio do produto e/ou do empresanal. Econémico- Financeiro do Contrato. servico. Geracao de custos ies Jaa pea A y Responsabilizagao do BNDES por trabalhistas e/ou retencao de 2 E s poe previdencidrios para Riscos verbas trabalhistas e previdencidrias © BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada P,! Be compensacao com Contratada z 7 6G 2 é eventuais honordrios Previdenciario alocados na execucao do objeto ado aticios :nittss valores a esta contratual. votes " devidos, da quantia sucumbenciais deserminainelo - BNDES. 40').
source_page('doc_ocs_026_2024',41,'a: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) A Unidade Gestora AJWJULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilizagao do BNDES por ou retencao de . j . recolhimento indevido em valor Débito ou pagamento e Risco Tributario E << ates = : a menor ou maior que o necessdrio, ou crédito tributario compensacao e Fiscal (nao as i = Contratada inbutano) ainda de auséncia de recolhimento, ou fiscal (nao com valores a . quando devido, sem que haja culpa tributdrio)- esta devidos, da do BNDES. quantia despendida pelo BNDES. 14. MODELO DE DECLARACAO DE ATENDIMENTO AOS REQUISITOS DECLARAGAO DE ATENDIMENTO AOS REQUISITOS Referéncia: (numero da Licitagao) Data: /__/20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa : que a proposta comercial referente ao pregao / atende a todos os prazos, requisitos e especificagdes do Termo de Referéncia (ANEXO 1) do edital. (nome e assinatura) Nome completo, telefone e e-mail 41').
source_page('doc_ocs_026_2024',42,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 ANEXO II ± PROPOSTAS COMERCIAIS A U Q SI I S BN P DE E -X ES CÓ D XX RG X X B O XX A .X 2. IN T IS CR 70 LA EL 3 :5 AB 14 4 IS 02 1 /2 /0 23 42').
source_page('doc_ocs_026_2024',43,'a soluti BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregio Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 LIBERDADE DIGITAL Licitante: SOLUTI — SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscricéo Estadual: 10.427.182-5 Inscri¢fo Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econémica Federal Agéncia n° 4520 OP:003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, ; Assistente Administrativo, procuradora, CPF: a eRG : ESTABELECIMENTOS VINCULADOS A. EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI —- SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Enderego: RDONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: contratacao de servigos continuados para emissao de certificados digitais de clientes e servidores. LOTE 01 Item Descri¢ao Quant. Waly Valor Total 5 * | Unitario 01 Certificado digital do tipo Al e-Social. 40 R$ 75,00 R$ 3.000,00 02 Certificado digital do tipo A3, e-social c/ Token 120 R$120,00 R$14.400,00 UBIO 441 BHO" ‘ Aoriristrativa: &y. 20, i797, “9 arcdar. Foe ulice: fig lu © souticez 3a -BG55 GOCEP: 708 Yors, scour Se at soluti.com.br 43').
source_page('doc_ocs_026_2024',44,'TCIEERDADE Drettat Jj Visitas 30 R$10,00 R$300,00 Valor total: Dezessete mil e setecentos reais. R$ 17.700,00 > Marca da Certificado: AC SOLUTI - ICP-Brasil; > Marca/Modelo Token: Feitian, e-PASS 2003; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigées de execucao do objeto, propondo sua execug¢ao pelo valor global de R$ 17.700,00 (dezessete mil e setecentos reais, observado(s) 0(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acdérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao 4 garantia dos principios da isonomia e da selecao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara o Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: vi or a Residente e domiciliado em: Goiania~-GO ASINMURADOCONIRAION | Preencher link com as informagées do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/forn/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizagao de compra: > https://soluti.movidesk.com/form/7653/. OBO 341 BHO” Foe ulice: fig lu BD souti-e: soluti.com.br 44').
source_page('doc_ocs_026_2024',45,'Goiania, 02 de janeiro de 2.024 a4 solu tl LIBERDADE ™~ Atenciosamente, T%9.461.647/0001-95 1 SOLUTI SOLUCOES EM NEGOCIOS INTELIGENTES LTDA ° ‘Si, 103A Ged Ne su Cr 1083250 Isabella Cristina Borges de Siqueira I GOIANIA- GO Procuradora 09.464.647/0001-95 Fd ey ulice tig tu Dsoutice: soluti.com.br 45').
source_page('doc_ocs_026_2024',46,'a soluti secnonse neva BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregio Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 Empresa: SOLUTI — SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscrigao Estadual: 10.427.182-5 Inscricao Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econémica Federal Agéncia n° 4520 OP:003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, ; Assistente Administrativo, procuradora, CPF: a eRG : ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI—- SOLUCOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goidnia — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: Contratagao de servigos continuados para emissao de certificados digitais de clientes e servidores, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes do Edital e anexos. LOTE 06 9 Valor Item Descri¢io Quant. Unitario Valor Total 01 | Certificado digital FGC — Fundo Garantidor de Crédito Al. 20 R$ 1.700,00 | R$ 34.000.00 02 Certificado digital Cadastro Positivo Al. 20 R$1.700.00 | R$ 34.000.00 UBIO 441 BHO" ‘ Aoriristrativa: &y. 20, i797, “9 arcdar. Ed sv ulice: tig lu Ma "BEDS Yor''s, Scuor Sel 7 BD souti-e: GOCEP: 7082 250 soluti.com.br 46').
source_page('doc_ocs_026_2024',47,'CIEERDADE BTettAt Certificado Digital Infoconv. 20 R$1.750.00 | R$35.000,00 04 Visitas 10 R$20.00 R$200,00 Valor total: Cento e trés mil e duzentos reais. RS 103.200,00 > Marca da Certificado: AC SOLUTI —- ICP-Brasil; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigées de execugao do objeto, propondo sua execugao pelo valor global de R$ 103.200,00 (cento e trés mil e duzentos reais), observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acordao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao 4 garantia dos principios da isonomia e da selecao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara 0 Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: rm rr Residente e domiciliado em: Goiania~-GO ASINMURADOCOTRATON | Preencher link com as informagées do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/form/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizacao de compra: > https://soluti.movidesk.com/form/7653/. OBO 941 BHO" Foe ulice: fig lu BD souti-e: soluti.com.br 47').
source_page('doc_ocs_026_2024',48,'Goiania, 02 de janeiro de 2.024 a4 solu tl LIBERDADE ™~ Atenciosamente, T%9.461.647/0001-95 1 SOLUTI SOLUCOES EM NEGOCIOS INTELIGENTES LTDA ° ‘Si, 103A Ged Ne su Cr 1083250 Isabella Cristina Borges de Siqueira I GOIANIA- GO Procuradora 09.464.647/0001-95 Fd ey ulice tig tu Dsoutice: soluti.com.br 48').
source_page('doc_ocs_026_2024',49,'@: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJV/JULIC/GLIC3 ANEXO Ill —- MATRIZ DE RISCOS Categoria do aie anrd ses Alocagao maa Descricao Consequéncia Medidas Mitigadoras dG om Perfodo sem ae Atraso na execucao do objeto certificado digital e pierce a Coiftratall contratual por culpa da Contratada. aplicagao de ails cain CN execucao contratual. penalidades. Fatos retardadores ou impeditivos da Perfodo sem execucao do Contrato préprios do certificado digital e Planejamento Conwstada risco ordindrio da atividade aplicagao de empresarial. empresarial ou da execucao. penalidades. : 4 Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execucao do objeto Periodo sem ase 5 tratual por culpa do BNDES rtificado digital alividyges == Execucao contratual por culpa do certificado digital. ighaceaigh wweuubar execugao contratual. Fatos retardadores ou impeditivos da execucao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de for¢ga maior, bem como 0 do produto e/ou do Revisao de preco. BNDES retardamento determinado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributdrio, em razao do resultado ou pa) eee de mudanga da atividade empresarial, oh We Planejamento diminuigao do lucro Saat Contratada bem como por erro da Contratada na tributario. pee eg ieee da Contratada. avaliacao da hipétese de incidéncia tributaria. Instrumentos Aumento do custo Foanciiros Variagao da taxa de cambio do produto e/ou do a - Contratada de protecao cambial servico. (hedge). Ricco da Elevacao dos custos operacionais ‘Atvidade para o desenvolvimento da atividade en ial empresarial em geral e para a Aumento do custo Resist Id Pr execucao do objeto em particular, do produto e/ou do a ee BNDES tais como aumento de preco de servico. DIECo! insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Piiaveiareienita superior ao indice de reajuste Aumento do custo ane ih maa Contratada previsto na Clausula de Equilibrio do produto e/ou do Pi = Econémico- Financeiro do Contrato. Servico. a Ressarcimento, pela Geracao de custos Consiratncd chicos trabalhistas e/ou Spratage OU Responsabilizacao do BNDES por Saline retencdo de = : i previdencidrios para Riscos verbas trabalhistas e previdencidrias o BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada Averitusis honorkiaos compensagao com Contratada Previdencidrio alocados na execucao do objeto ee valores a esta advocaticios, multas = 5 contratual. a vedas devidos, da quantia ze despendida pelo sucumbenciais. BNDES. 49').
source_page('doc_ocs_026_2024',50,'ry BNDE: Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJV/JULIC/GLIC3 Risco Tributdrio e Fiscal (nao tributério). Responsabilizagao do BNDES por recolhimento indevido em valor menor ou maior que o necessdrio, ou ainda de auséncia de recolhimento, quando devido, sem que haja culpa do BNDES. Débito ou crédito tributario ou fiscal (nao tributdrio). Ressarcimento, pela Contratada, ou retencao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES. Contratada 50').
source_page('doc_ocs_026_2024',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- A U 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, Q se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não SI I divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de S Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações BN P DE S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante E simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: -X ES CÓ D XX RG CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS X DO SISTEMA BNDES – Contrato OCS nº 026/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas O como segredo de indústria ou de negócio. Estas informações devem ser tratadas X B confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES XX A e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário .X 2. IN do Contrato ora referido. T IS CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no CR âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a 70 ter acesso; LA II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, EL armazenadas sob qualquer forma, inclusive informatizadas; 3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados :5 pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO AB 14 SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e 4 jurídica; IS 02 V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 026/2024. 1 /2 /0 23 51').
source_page('doc_ocs_026_2024',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. A U Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o Q RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS SI I nº 026/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação S expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de BN P DE qualquer dos compromissos ora assumidos. E -X ES CLÁUSULA QUARTA CÓ D O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 026/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade XX RG deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou X mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de X B O serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. XX A Parágrafo Único .X 2. IN O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto T do Contrato OCS nº 026/2024, a observância do presente Termo, adotando todas as IS precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CR CLÁUSULA QUINTA 70 O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA LA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, EL prepostos e prestadores de serviço. 3 :5 AB 14 CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu 4 relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades IS 02 informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados /2 Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação 1 do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o /0 seguinte: 23 52').
source_page('doc_ocs_026_2024',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do A U titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo Q 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou SI I político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e S b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas BN P DE na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve E acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. -X ES CÓ D CLÁUSULA SÉTIMA XX RG O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no X descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA X B O As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo XX A contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as .X 2. IN informações presentes e futuras. T IS CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a CR apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados 70 no Contrato OCS nº 026/2024. LA EL DE ACORDO, 3 :5 AB 14 4 IS 02 RESPONSÁVEL 1 /2 /0 23 53').
source_page('doc_ocs_026_2024',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS A U Q (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE SI I CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente S os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade BN P DE do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias E BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em -X ES conformidade com as seguintes cláusulas e condições: CÓ D XX RG CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS X DO SISTEMA BNDES – Contrato OCS nº 026/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas O como segredo de indústria ou de negócio. Estas informações devem ser tratadas X B confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES XX A e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário .X 2. IN do Contrato ora referido. T IS CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no CR âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a 70 ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO LA SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de EL captações de recursos, de marketing, de clientes e respectivas informações, 3 armazenadas sob qualquer forma, inclusive informatizadas; :5 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas AB 14 EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 4 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e IS 02 jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº /2 026/2024. 1 /0 23 54').
source_page('doc_ocs_026_2024',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. A U Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o Q RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS SI I nº 026/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação S expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de BN P DE qualquer dos compromissos ora assumidos. E -X ES CLÁUSULA QUARTA CÓ D O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 026/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade XX RG destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou X mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer pelas EMPRESAS DO SISTEMA BNDES. O informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado X B Parágrafo Único XX A O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas .X 2. IN do presente instrumento sejam efetivamente observadas. T IS CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA CR BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 70 LA CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do EL Contrato OCS nº 026/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as 3 finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das :5 situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção AB 14 de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem 4 como o seguinte: IS 02 a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por /2 exemplo, o consentimento específico do titular de dados pessoais, quando necessário 1 ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao /0 23 55').
source_page('doc_ocs_026_2024',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou A U político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas Q na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste SI I Termo, inclusive sobre o vazamento de dados pessoais. S BN P DE E CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará -X ES responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no CÓ descumprimento ou violação. D XX RG CLÁUSULA OITAVA X As obrigações a que alude este instrumento perdurarão inclusive após a cessação da presentes e futuras. O prestação de serviços objeto do Contrato OCS nº 026/2024, e abrangem as informações X B XX A DE ACORDO, .X 2. IN T Rio de Janeiro, de de 20 . IS CR 70 LA RESPONSÁVEL EL 3 :5 AB 14 4 IS 02 1 /2 /0 23 56').
source_page_extraction_method('doc_ocs_026_2024',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',21,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',46,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',47,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',48,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',49,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_026_2024',50,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_026_2024','legal_service_agreement').
instance_of('c026_2024_provider','agent').
instance_of('c026_2024_customer','agent').
contract('contrato_ocs_026_2024').
plays_role('c026_2024_provider','hired_service_provider_role','contrato_ocs_026_2024').
plays_role('c026_2024_customer','service_customer_role','contrato_ocs_026_2024').
contract_metadata('contrato_ocs_026_2024','numero_ocs','026/2024').
contract_metadata_source('contrato_ocs_026_2024','numero_ocs','doc_ocs_026_2024',1).
contract_metadata('contrato_ocs_026_2024','numero_sap','4400005768').
contract_metadata_source('contrato_ocs_026_2024','numero_sap','doc_ocs_026_2024',1).
contract_metadata('contrato_ocs_026_2024','contratado','SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
contract_metadata_source('contrato_ocs_026_2024','contratado','doc_ocs_026_2024',1).
contract_metadata('contrato_ocs_026_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_026_2024','contratante','doc_ocs_026_2024',1).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005768').
clause_of('c026_2024_main_00001','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',1,'Preambulo','CONTRATO SAP Nº 4400005768').
contract_source_location('doc_ocs_026_2024',1,pages([1])).
contract_provenance('c026_2024_main_00001','doc_ocs_026_2024',paragraphs([1])).
contract_provenance_page('c026_2024_main_00001','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00002','Preambulo','A').
clause_of('c026_2024_main_00002','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',2,'Preambulo','A').
contract_source_location('doc_ocs_026_2024',2,pages([1])).
contract_provenance('c026_2024_main_00002','doc_ocs_026_2024',paragraphs([2])).
contract_provenance_page('c026_2024_main_00002','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00003','Preambulo','U Q CONTRATO DE PRESTAÇÃO DE').
clause_of('c026_2024_main_00003','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',3,'Preambulo','U Q CONTRATO DE PRESTAÇÃO DE').
contract_source_location('doc_ocs_026_2024',3,pages([1])).
contract_provenance('c026_2024_main_00003','doc_ocs_026_2024',paragraphs([3])).
contract_provenance_page('c026_2024_main_00003','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00004','Preambulo','SI SERVIÇOS QUE ENTRE SI CELEBRAM O').
clause_of('c026_2024_main_00004','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',4,'Preambulo','SI SERVIÇOS QUE ENTRE SI CELEBRAM O').
contract_source_location('doc_ocs_026_2024',4,pages([1])).
contract_provenance('c026_2024_main_00004','doc_ocs_026_2024',paragraphs([4])).
contract_provenance_page('c026_2024_main_00004','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00005','Preambulo','I BANCO NACIONAL DE').
clause_of('c026_2024_main_00005','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',5,'Preambulo','I BANCO NACIONAL DE').
contract_source_location('doc_ocs_026_2024',5,pages([1])).
contract_provenance('c026_2024_main_00005','doc_ocs_026_2024',paragraphs([5])).
contract_provenance_page('c026_2024_main_00005','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00006','Preambulo','S BN P DESENVOLVIMENTO ECONÔMICO E').
clause_of('c026_2024_main_00006','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',6,'Preambulo','S BN P DESENVOLVIMENTO ECONÔMICO E').
contract_source_location('doc_ocs_026_2024',6,pages([1])).
contract_provenance('c026_2024_main_00006','doc_ocs_026_2024',paragraphs([6])).
contract_provenance_page('c026_2024_main_00006','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00007','Preambulo','DE SOCIAL – BNDES E SOLUTI –').
clause_of('c026_2024_main_00007','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',7,'Preambulo','DE SOCIAL – BNDES E SOLUTI –').
contract_source_location('doc_ocs_026_2024',7,pages([1])).
contract_provenance('c026_2024_main_00007','doc_ocs_026_2024',paragraphs([7])).
contract_provenance_page('c026_2024_main_00007','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00008','Preambulo','E SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, NA FORMA').
clause_of('c026_2024_main_00008','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',8,'Preambulo','E SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, NA FORMA').
contract_source_location('doc_ocs_026_2024',8,pages([1])).
contract_provenance('c026_2024_main_00008','doc_ocs_026_2024',paragraphs([8])).
contract_provenance_page('c026_2024_main_00008','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00009','Preambulo','-X ES ABAIXO: CÓ D XX RG X O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, O empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, X B na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente XX A').
clause_of('c026_2024_main_00009','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',9,'Preambulo','-X ES ABAIXO: CÓ D XX RG X O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, O empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, X B na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente XX A').
contract_source_location('doc_ocs_026_2024',9,pages([1])).
contract_provenance('c026_2024_main_00009','doc_ocs_026_2024',paragraphs([9])).
contract_provenance_page('c026_2024_main_00009','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00010','Preambulo','BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – .X 2. IN').
clause_of('c026_2024_main_00010','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',10,'Preambulo','BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – .X 2. IN').
contract_source_location('doc_ocs_026_2024',10,pages([1])).
contract_provenance('c026_2024_main_00010','doc_ocs_026_2024',paragraphs([10])).
contract_provenance_page('c026_2024_main_00010','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00011','Preambulo','SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- T').
clause_of('c026_2024_main_00011','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',11,'Preambulo','SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- T').
contract_source_location('doc_ocs_026_2024',11,pages([1])).
contract_provenance('c026_2024_main_00011','doc_ocs_026_2024',paragraphs([11])).
contract_provenance_page('c026_2024_main_00011','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00012','Preambulo','012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, IS').
clause_of('c026_2024_main_00012','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',12,'Preambulo','012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, IS').
contract_source_location('doc_ocs_026_2024',12,pages([1])).
contract_provenance('c026_2024_main_00012','doc_ocs_026_2024',paragraphs([12])).
contract_provenance_page('c026_2024_main_00012','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00013','Preambulo','doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico CR').
clause_of('c026_2024_main_00013','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',13,'Preambulo','doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico CR').
contract_source_location('doc_ocs_026_2024',13,pages([1])).
contract_provenance('c026_2024_main_00013','doc_ocs_026_2024',paragraphs([13])).
contract_provenance_page('c026_2024_main_00013','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00014','Preambulo','nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o').
clause_of('c026_2024_main_00014','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',14,'Preambulo','nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o').
contract_source_location('doc_ocs_026_2024',14,pages([1])).
contract_provenance('c026_2024_main_00014','doc_ocs_026_2024',paragraphs([14])).
contract_provenance_page('c026_2024_main_00014','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00015','Preambulo','disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema LA').
clause_of('c026_2024_main_00015','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',15,'Preambulo','disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema LA').
contract_source_location('doc_ocs_026_2024',15,pages([1])).
contract_provenance('c026_2024_main_00015','doc_ocs_026_2024',paragraphs([15])).
contract_provenance_page('c026_2024_main_00015','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00016','Preambulo','BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: EL').
clause_of('c026_2024_main_00016','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',16,'Preambulo','BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: EL').
contract_source_location('doc_ocs_026_2024',16,pages([1])).
contract_provenance('c026_2024_main_00016','doc_ocs_026_2024',paragraphs([16])).
contract_provenance_page('c026_2024_main_00016','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00017','CLÁUSULA PRIMEIRA – OBJETO',':5').
clause_of('c026_2024_main_00017','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',17,'CLÁUSULA PRIMEIRA – OBJETO',':5').
contract_source_location('doc_ocs_026_2024',17,pages([1])).
contract_provenance('c026_2024_main_00017','doc_ocs_026_2024',paragraphs([17])).
contract_provenance_page('c026_2024_main_00017','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00018','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de AB').
clause_of('c026_2024_main_00018','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',18,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de AB').
contract_source_location('doc_ocs_026_2024',18,pages([1])).
contract_provenance('c026_2024_main_00018','doc_ocs_026_2024',paragraphs([18])).
contract_provenance_page('c026_2024_main_00018','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00019','CLÁUSULA PRIMEIRA – OBJETO','certificados digitais de clientes e servidores, em lotes, sendo: lote I - certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços - e lote VI - certificados digitais padrão IS').
clause_of('c026_2024_main_00019','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',19,'CLÁUSULA PRIMEIRA – OBJETO','certificados digitais de clientes e servidores, em lotes, sendo: lote I - certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços - e lote VI - certificados digitais padrão IS').
contract_source_location('doc_ocs_026_2024',19,pages([1])).
contract_provenance('c026_2024_main_00019','doc_ocs_026_2024',paragraphs([19])).
contract_provenance_page('c026_2024_main_00019','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00020','CLÁUSULA PRIMEIRA – OBJETO','ICP-Brasil (A1) servidores e serviços, conforme especificações constantes do Termo de').
clause_of('c026_2024_main_00020','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',20,'CLÁUSULA PRIMEIRA – OBJETO','ICP-Brasil (A1) servidores e serviços, conforme especificações constantes do Termo de').
contract_source_location('doc_ocs_026_2024',20,pages([1])).
contract_provenance('c026_2024_main_00020','doc_ocs_026_2024',paragraphs([20])).
contract_provenance_page('c026_2024_main_00020','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00021','CLÁUSULA PRIMEIRA – OBJETO','Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 /2 /0').
clause_of('c026_2024_main_00021','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',21,'CLÁUSULA PRIMEIRA – OBJETO','Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 /2 /0').
contract_source_location('doc_ocs_026_2024',21,pages([1])).
contract_provenance('c026_2024_main_00021','doc_ocs_026_2024',paragraphs([21])).
contract_provenance_page('c026_2024_main_00021','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00022','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura.').
clause_of('c026_2024_main_00022','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',22,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_026_2024',22,pages([2])).
contract_provenance('c026_2024_main_00022','doc_ocs_026_2024',paragraphs([22])).
contract_provenance_page('c026_2024_main_00022','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00023','CLÁUSULA SEGUNDA – VIGÊNCIA','A').
clause_of('c026_2024_main_00023','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',23,'CLÁUSULA SEGUNDA – VIGÊNCIA','A').
contract_source_location('doc_ocs_026_2024',23,pages([2])).
contract_provenance('c026_2024_main_00023','doc_ocs_026_2024',paragraphs([23])).
contract_provenance_page('c026_2024_main_00023','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00024','CLÁUSULA SEGUNDA – VIGÊNCIA','U').
clause_of('c026_2024_main_00024','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',24,'CLÁUSULA SEGUNDA – VIGÊNCIA','U').
contract_source_location('doc_ocs_026_2024',24,pages([2])).
contract_provenance('c026_2024_main_00024','doc_ocs_026_2024',paragraphs([24])).
contract_provenance_page('c026_2024_main_00024','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00025','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO').
clause_of('c026_2024_main_00025','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',25,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO').
contract_source_location('doc_ocs_026_2024',25,pages([2])).
contract_provenance('c026_2024_main_00025','doc_ocs_026_2024',paragraphs([25])).
contract_provenance_page('c026_2024_main_00025','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00026','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','Q A execução do objeto contratado respeitará as especificações constantes do Termo de').
clause_of('c026_2024_main_00026','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',26,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','Q A execução do objeto contratado respeitará as especificações constantes do Termo de').
contract_source_location('doc_ocs_026_2024',26,pages([2])).
contract_provenance('c026_2024_main_00026','doc_ocs_026_2024',paragraphs([26])).
contract_provenance_page('c026_2024_main_00026','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00027','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','SI Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO,').
clause_of('c026_2024_main_00027','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',27,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','SI Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO,').
contract_source_location('doc_ocs_026_2024',27,pages([2])).
contract_provenance('c026_2024_main_00027','doc_ocs_026_2024',paragraphs([27])).
contract_provenance_page('c026_2024_main_00027','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00028','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','I respectivamente, Anexos I e II deste Contrato.').
clause_of('c026_2024_main_00028','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',28,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','I respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_026_2024',28,pages([2])).
contract_provenance('c026_2024_main_00028','doc_ocs_026_2024',paragraphs([28])).
contract_provenance_page('c026_2024_main_00028','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00029','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','S BN P').
clause_of('c026_2024_main_00029','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',29,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','S BN P').
contract_source_location('doc_ocs_026_2024',29,pages([2])).
contract_provenance('c026_2024_main_00029','doc_ocs_026_2024',paragraphs([29])).
contract_provenance_page('c026_2024_main_00029','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00030','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','DE E').
clause_of('c026_2024_main_00030','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',30,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','DE E').
contract_source_location('doc_ocs_026_2024',30,pages([2])).
contract_provenance('c026_2024_main_00030','doc_ocs_026_2024',paragraphs([30])).
contract_provenance_page('c026_2024_main_00030','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00031','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de').
clause_of('c026_2024_main_00031','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',31,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de').
contract_source_location('doc_ocs_026_2024',31,pages([2])).
contract_provenance('c026_2024_main_00031','doc_ocs_026_2024',paragraphs([31])).
contract_provenance_page('c026_2024_main_00031','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00032','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','-X ES qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os CÓ D níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c026_2024_main_00032','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',32,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','-X ES qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os CÓ D níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_026_2024',32,pages([2])).
contract_provenance('c026_2024_main_00032','doc_ocs_026_2024',paragraphs([32])).
contract_provenance_page('c026_2024_main_00032','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00033','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','XX RG').
clause_of('c026_2024_main_00033','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',33,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','XX RG').
contract_source_location('doc_ocs_026_2024',33,pages([2])).
contract_provenance('c026_2024_main_00033','doc_ocs_026_2024',paragraphs([33])).
contract_provenance_page('c026_2024_main_00033','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00034','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução').
clause_of('c026_2024_main_00034','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',34,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução').
contract_source_location('doc_ocs_026_2024',34,pages([2])).
contract_provenance('c026_2024_main_00034','doc_ocs_026_2024',paragraphs([34])).
contract_provenance_page('c026_2024_main_00034','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00035','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','X do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. X B O').
clause_of('c026_2024_main_00035','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',35,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','X do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. X B O').
contract_source_location('doc_ocs_026_2024',35,pages([2])).
contract_provenance('c026_2024_main_00035','doc_ocs_026_2024',paragraphs([35])).
contract_provenance_page('c026_2024_main_00035','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00036','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','XX A').
clause_of('c026_2024_main_00036','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',36,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','XX A').
contract_source_location('doc_ocs_026_2024',36,pages([2])).
contract_provenance('c026_2024_main_00036','doc_ocs_026_2024',paragraphs([36])).
contract_provenance_page('c026_2024_main_00036','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00037','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de .X 2. IN').
clause_of('c026_2024_main_00037','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',37,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de .X 2. IN').
contract_source_location('doc_ocs_026_2024',37,pages([2])).
contract_provenance('c026_2024_main_00037','doc_ocs_026_2024',paragraphs([37])).
contract_provenance_page('c026_2024_main_00037','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00038','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. T IS').
clause_of('c026_2024_main_00038','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',38,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. T IS').
contract_source_location('doc_ocs_026_2024',38,pages([2])).
contract_provenance('c026_2024_main_00038','doc_ocs_026_2024',paragraphs([38])).
contract_provenance_page('c026_2024_main_00038','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00039','CLÁUSULA SEXTA – PREÇO','CR').
clause_of('c026_2024_main_00039','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',39,'CLÁUSULA SEXTA – PREÇO','CR').
contract_source_location('doc_ocs_026_2024',39,pages([2])).
contract_provenance('c026_2024_main_00039','doc_ocs_026_2024',paragraphs([39])).
contract_provenance_page('c026_2024_main_00039','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00040','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 120.900,00 (cento e vinte mil e novecentos reais), sendo até R$ 17.700,00 (dezessete mil e setecentos reais) referentes ao lote I e R$ R$ 103.200,00 (cento e três').
clause_of('c026_2024_main_00040','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',40,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 120.900,00 (cento e vinte mil e novecentos reais), sendo até R$ 17.700,00 (dezessete mil e setecentos reais) referentes ao lote I e R$ R$ 103.200,00 (cento e três').
contract_source_location('doc_ocs_026_2024',40,pages([2])).
contract_provenance('c026_2024_main_00040','doc_ocs_026_2024',paragraphs([40])).
contract_provenance_page('c026_2024_main_00040','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00041','CLÁUSULA SEXTA – PREÇO','mil e duzentos reais) referentes ao lote VI, conforme as propostas apresentadas (Anexo LA').
clause_of('c026_2024_main_00041','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',41,'CLÁUSULA SEXTA – PREÇO','mil e duzentos reais) referentes ao lote VI, conforme as propostas apresentadas (Anexo LA').
contract_source_location('doc_ocs_026_2024',41,pages([2])).
contract_provenance('c026_2024_main_00041','doc_ocs_026_2024',paragraphs([41])).
contract_provenance_page('c026_2024_main_00041','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00042','CLÁUSULA SEXTA – PREÇO','II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. EL').
clause_of('c026_2024_main_00042','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',42,'CLÁUSULA SEXTA – PREÇO','II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. EL').
contract_source_location('doc_ocs_026_2024',42,pages([2])).
contract_provenance('c026_2024_main_00042','doc_ocs_026_2024',paragraphs([42])).
contract_provenance_page('c026_2024_main_00042','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00043','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro').
clause_of('c026_2024_main_00043','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',43,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro').
contract_source_location('doc_ocs_026_2024',43,pages([2])).
contract_provenance('c026_2024_main_00043','doc_ocs_026_2024',paragraphs([43])).
contract_provenance_page('c026_2024_main_00043','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00044','CLÁUSULA SEXTA – PREÇO','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos :5').
clause_of('c026_2024_main_00044','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',44,'CLÁUSULA SEXTA – PREÇO','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos :5').
contract_source_location('doc_ocs_026_2024',44,pages([2])).
contract_provenance('c026_2024_main_00044','doc_ocs_026_2024',paragraphs([44])).
contract_provenance_page('c026_2024_main_00044','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00045','CLÁUSULA SEXTA – PREÇO','trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer AB').
clause_of('c026_2024_main_00045','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',45,'CLÁUSULA SEXTA – PREÇO','trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer AB').
contract_source_location('doc_ocs_026_2024',45,pages([2])).
contract_provenance('c026_2024_main_00045','doc_ocs_026_2024',paragraphs([45])).
contract_provenance_page('c026_2024_main_00045','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00046','CLÁUSULA SEXTA – PREÇO','outras despesas necessárias à execução deste Contrato. IS').
clause_of('c026_2024_main_00046','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',46,'CLÁUSULA SEXTA – PREÇO','outras despesas necessárias à execução deste Contrato. IS').
contract_source_location('doc_ocs_026_2024',46,pages([2])).
contract_provenance('c026_2024_main_00046','doc_ocs_026_2024',paragraphs([46])).
contract_provenance_page('c026_2024_main_00046','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00047','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo').
clause_of('c026_2024_main_00047','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',47,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo').
contract_source_location('doc_ocs_026_2024',47,pages([2])).
contract_provenance('c026_2024_main_00047','doc_ocs_026_2024',paragraphs([47])).
contract_provenance_page('c026_2024_main_00047','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00048','CLÁUSULA SEXTA – PREÇO','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo /2').
clause_of('c026_2024_main_00048','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',48,'CLÁUSULA SEXTA – PREÇO','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo /2').
contract_source_location('doc_ocs_026_2024',48,pages([2])).
contract_provenance('c026_2024_main_00048','doc_ocs_026_2024',paragraphs([48])).
contract_provenance_page('c026_2024_main_00048','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00049','CLÁUSULA SEXTA – PREÇO','da aplicação das penalidades cabíveis. /0').
clause_of('c026_2024_main_00049','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',49,'CLÁUSULA SEXTA – PREÇO','da aplicação das penalidades cabíveis. /0').
contract_source_location('doc_ocs_026_2024',49,pages([2])).
contract_provenance('c026_2024_main_00049','doc_ocs_026_2024',paragraphs([49])).
contract_provenance_page('c026_2024_main_00049','doc_ocs_026_2024',pages([2])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00050','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c026_2024_main_00050','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',50,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_026_2024',50,pages([3])).
contract_provenance('c026_2024_main_00050','doc_ocs_026_2024',paragraphs([50])).
contract_provenance_page('c026_2024_main_00050','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00051','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto').
clause_of('c026_2024_main_00051','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',51,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto').
contract_source_location('doc_ocs_026_2024',51,pages([3])).
contract_provenance('c026_2024_main_00051','doc_ocs_026_2024',paragraphs([51])).
contract_provenance_page('c026_2024_main_00051','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00052','CLÁUSULA SEXTA – PREÇO','A').
clause_of('c026_2024_main_00052','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',52,'CLÁUSULA SEXTA – PREÇO','A').
contract_source_location('doc_ocs_026_2024',52,pages([3])).
contract_provenance('c026_2024_main_00052','doc_ocs_026_2024',paragraphs([52])).
contract_provenance_page('c026_2024_main_00052','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00053','CLÁUSULA SEXTA – PREÇO','U O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso').
clause_of('c026_2024_main_00053','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',53,'CLÁUSULA SEXTA – PREÇO','U O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso').
contract_source_location('doc_ocs_026_2024',53,pages([3])).
contract_provenance('c026_2024_main_00053','doc_ocs_026_2024',paragraphs([53])).
contract_provenance_page('c026_2024_main_00053','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00054','CLÁUSULA SEXTA – PREÇO','Q os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o').
clause_of('c026_2024_main_00054','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',54,'CLÁUSULA SEXTA – PREÇO','Q os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o').
contract_source_location('doc_ocs_026_2024',54,pages([3])).
contract_provenance('c026_2024_main_00054','doc_ocs_026_2024',paragraphs([54])).
contract_provenance_page('c026_2024_main_00054','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00055','CLÁUSULA SEXTA – PREÇO','SI atendimento ao objeto deste Contrato.').
clause_of('c026_2024_main_00055','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',55,'CLÁUSULA SEXTA – PREÇO','SI atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_026_2024',55,pages([3])).
contract_provenance('c026_2024_main_00055','doc_ocs_026_2024',paragraphs([55])).
contract_provenance_page('c026_2024_main_00055','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00056','CLÁUSULA SEXTA – PREÇO','I S BN P').
clause_of('c026_2024_main_00056','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',56,'CLÁUSULA SEXTA – PREÇO','I S BN P').
contract_source_location('doc_ocs_026_2024',56,pages([3])).
contract_provenance('c026_2024_main_00056','doc_ocs_026_2024',paragraphs([56])).
contract_provenance_page('c026_2024_main_00056','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00057','CLÁUSULA SEXTA – PREÇO','DE').
clause_of('c026_2024_main_00057','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',57,'CLÁUSULA SEXTA – PREÇO','DE').
contract_source_location('doc_ocs_026_2024',57,pages([3])).
contract_provenance('c026_2024_main_00057','doc_ocs_026_2024',paragraphs([57])).
contract_provenance_page('c026_2024_main_00057','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00058','CLÁUSULA SÉTIMA – PAGAMENTO','E O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de').
clause_of('c026_2024_main_00058','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',58,'CLÁUSULA SÉTIMA – PAGAMENTO','E O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de').
contract_source_location('doc_ocs_026_2024',58,pages([3])).
contract_provenance('c026_2024_main_00058','doc_ocs_026_2024',paragraphs([58])).
contract_provenance_page('c026_2024_main_00058','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00059','CLÁUSULA SÉTIMA – PAGAMENTO','-X ES apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e CÓ D nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor').
clause_of('c026_2024_main_00059','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',59,'CLÁUSULA SÉTIMA – PAGAMENTO','-X ES apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e CÓ D nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor').
contract_source_location('doc_ocs_026_2024',59,pages([3])).
contract_provenance('c026_2024_main_00059','doc_ocs_026_2024',paragraphs([59])).
contract_provenance_page('c026_2024_main_00059','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00060','CLÁUSULA SÉTIMA – PAGAMENTO','XX RG do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c026_2024_main_00060','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',60,'CLÁUSULA SÉTIMA – PAGAMENTO','XX RG do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_026_2024',60,pages([3])).
contract_provenance('c026_2024_main_00060','doc_ocs_026_2024',paragraphs([60])).
contract_provenance_page('c026_2024_main_00060','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00061','CLÁUSULA SÉTIMA – PAGAMENTO','X').
clause_of('c026_2024_main_00061','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',61,'CLÁUSULA SÉTIMA – PAGAMENTO','X').
contract_source_location('doc_ocs_026_2024',61,pages([3])).
contract_provenance('c026_2024_main_00061','doc_ocs_026_2024',paragraphs([61])).
contract_provenance_page('c026_2024_main_00061','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00062','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de X B sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim XX A').
clause_of('c026_2024_main_00062','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',62,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de X B sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim XX A').
contract_source_location('doc_ocs_026_2024',62,pages([3])).
contract_provenance('c026_2024_main_00062','doc_ocs_026_2024',paragraphs([62])).
contract_provenance_page('c026_2024_main_00062','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00063','CLÁUSULA SÉTIMA – PAGAMENTO','exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e .X 2. IN').
clause_of('c026_2024_main_00063','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',63,'CLÁUSULA SÉTIMA – PAGAMENTO','exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e .X 2. IN').
contract_source_location('doc_ocs_026_2024',63,pages([3])).
contract_provenance('c026_2024_main_00063','doc_ocs_026_2024',paragraphs([63])).
contract_provenance_page('c026_2024_main_00063','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00064','CLÁUSULA SÉTIMA – PAGAMENTO','acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser T').
clause_of('c026_2024_main_00064','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',64,'CLÁUSULA SÉTIMA – PAGAMENTO','acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser T').
contract_source_location('doc_ocs_026_2024',64,pages([3])).
contract_provenance('c026_2024_main_00064','doc_ocs_026_2024',paragraphs([64])).
contract_provenance_page('c026_2024_main_00064','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00065','CLÁUSULA SÉTIMA – PAGAMENTO','apresentado até o primeiro dia útil do mês seguinte da prestação do IS').
clause_of('c026_2024_main_00065','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',65,'CLÁUSULA SÉTIMA – PAGAMENTO','apresentado até o primeiro dia útil do mês seguinte da prestação do IS').
contract_source_location('doc_ocs_026_2024',65,pages([3])).
contract_provenance('c026_2024_main_00065','doc_ocs_026_2024',paragraphs([65])).
contract_provenance_page('c026_2024_main_00065','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00066','CLÁUSULA SÉTIMA – PAGAMENTO','serviço/fornecimento do bem. CR').
clause_of('c026_2024_main_00066','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',66,'CLÁUSULA SÉTIMA – PAGAMENTO','serviço/fornecimento do bem. CR').
contract_source_location('doc_ocs_026_2024',66,pages([3])).
contract_provenance('c026_2024_main_00066','doc_ocs_026_2024',paragraphs([66])).
contract_provenance_page('c026_2024_main_00066','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00067','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente,').
clause_of('c026_2024_main_00067','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',67,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente,').
contract_source_location('doc_ocs_026_2024',67,pages([3])).
contract_provenance('c026_2024_main_00067','doc_ocs_026_2024',paragraphs([67])).
contract_provenance_page('c026_2024_main_00067','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00068','CLÁUSULA SÉTIMA – PAGAMENTO','mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade LA').
clause_of('c026_2024_main_00068','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',68,'CLÁUSULA SÉTIMA – PAGAMENTO','mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade LA').
contract_source_location('doc_ocs_026_2024',68,pages([3])).
contract_provenance('c026_2024_main_00068','doc_ocs_026_2024',paragraphs([68])).
contract_provenance_page('c026_2024_main_00068','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00069','CLÁUSULA SÉTIMA – PAGAMENTO','tributária incidente pelo atraso. EL').
clause_of('c026_2024_main_00069','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',69,'CLÁUSULA SÉTIMA – PAGAMENTO','tributária incidente pelo atraso. EL').
contract_source_location('doc_ocs_026_2024',69,pages([3])).
contract_provenance('c026_2024_main_00069','doc_ocs_026_2024',paragraphs([69])).
contract_provenance_page('c026_2024_main_00069','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00070','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro').
clause_of('c026_2024_main_00070','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',70,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro').
contract_source_location('doc_ocs_026_2024',70,pages([3])).
contract_provenance('c026_2024_main_00070','doc_ocs_026_2024',paragraphs([70])).
contract_provenance_page('c026_2024_main_00070','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00071','CLÁUSULA SÉTIMA – PAGAMENTO','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento :5').
clause_of('c026_2024_main_00071','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',71,'CLÁUSULA SÉTIMA – PAGAMENTO','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento :5').
contract_source_location('doc_ocs_026_2024',71,pages([3])).
contract_provenance('c026_2024_main_00071','doc_ocs_026_2024',paragraphs([71])).
contract_provenance_page('c026_2024_main_00071','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00072','CLÁUSULA SÉTIMA – PAGAMENTO','fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em AB').
clause_of('c026_2024_main_00072','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',72,'CLÁUSULA SÉTIMA – PAGAMENTO','fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em AB').
contract_source_location('doc_ocs_026_2024',72,pages([3])).
contract_provenance('c026_2024_main_00072','doc_ocs_026_2024',paragraphs([72])).
contract_provenance_page('c026_2024_main_00072','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00073','CLÁUSULA SÉTIMA – PAGAMENTO','que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. IS').
clause_of('c026_2024_main_00073','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',73,'CLÁUSULA SÉTIMA – PAGAMENTO','que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. IS').
contract_source_location('doc_ocs_026_2024',73,pages([3])).
contract_provenance('c026_2024_main_00073','doc_ocs_026_2024',paragraphs([73])).
contract_provenance_page('c026_2024_main_00073','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00074','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto').
clause_of('c026_2024_main_00074','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',74,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto').
contract_source_location('doc_ocs_026_2024',74,pages([3])).
contract_provenance('c026_2024_main_00074','doc_ocs_026_2024',paragraphs([74])).
contract_provenance_page('c026_2024_main_00074','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00075','CLÁUSULA SÉTIMA – PAGAMENTO','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia /2').
clause_of('c026_2024_main_00075','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',75,'CLÁUSULA SÉTIMA – PAGAMENTO','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia /2').
contract_source_location('doc_ocs_026_2024',75,pages([3])).
contract_provenance('c026_2024_main_00075','doc_ocs_026_2024',paragraphs([75])).
contract_provenance_page('c026_2024_main_00075','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00076','CLÁUSULA SÉTIMA – PAGAMENTO','desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como').
clause_of('c026_2024_main_00076','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',76,'CLÁUSULA SÉTIMA – PAGAMENTO','desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como').
contract_source_location('doc_ocs_026_2024',76,pages([3])).
contract_provenance('c026_2024_main_00076','doc_ocs_026_2024',paragraphs([76])).
contract_provenance_page('c026_2024_main_00076','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00077','CLÁUSULA SÉTIMA – PAGAMENTO','referência o período compreendido entre o primeiro e o último dia de cada mês. O último /0').
clause_of('c026_2024_main_00077','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',77,'CLÁUSULA SÉTIMA – PAGAMENTO','referência o período compreendido entre o primeiro e o último dia de cada mês. O último /0').
contract_source_location('doc_ocs_026_2024',77,pages([3])).
contract_provenance('c026_2024_main_00077','doc_ocs_026_2024',paragraphs([77])).
contract_provenance_page('c026_2024_main_00077','doc_ocs_026_2024',pages([3])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00078','CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c026_2024_main_00078','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',78,'CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_026_2024',78,pages([4])).
contract_provenance('c026_2024_main_00078','doc_ocs_026_2024',paragraphs([78])).
contract_provenance_page('c026_2024_main_00078','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00079','CLÁUSULA SÉTIMA – PAGAMENTO','A').
clause_of('c026_2024_main_00079','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',79,'CLÁUSULA SÉTIMA – PAGAMENTO','A').
contract_source_location('doc_ocs_026_2024',79,pages([4])).
contract_provenance('c026_2024_main_00079','doc_ocs_026_2024',paragraphs([79])).
contract_provenance_page('c026_2024_main_00079','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00080','CLÁUSULA SÉTIMA – PAGAMENTO','U').
clause_of('c026_2024_main_00080','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',80,'CLÁUSULA SÉTIMA – PAGAMENTO','U').
contract_source_location('doc_ocs_026_2024',80,pages([4])).
contract_provenance('c026_2024_main_00080','doc_ocs_026_2024',paragraphs([80])).
contract_provenance_page('c026_2024_main_00080','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00081','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto').
clause_of('c026_2024_main_00081','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',81,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto').
contract_source_location('doc_ocs_026_2024',81,pages([4])).
contract_provenance('c026_2024_main_00081','doc_ocs_026_2024',paragraphs([81])).
contract_provenance_page('c026_2024_main_00081','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00082','CLÁUSULA SÉTIMA – PAGAMENTO','Q Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento').
clause_of('c026_2024_main_00082','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',82,'CLÁUSULA SÉTIMA – PAGAMENTO','Q Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento').
contract_source_location('doc_ocs_026_2024',82,pages([4])).
contract_provenance('c026_2024_main_00082','doc_ocs_026_2024',paragraphs([82])).
contract_provenance_page('c026_2024_main_00082','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00083','CLÁUSULA SÉTIMA – PAGAMENTO','SI fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em').
clause_of('c026_2024_main_00083','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',83,'CLÁUSULA SÉTIMA – PAGAMENTO','SI fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em').
contract_source_location('doc_ocs_026_2024',83,pages([4])).
contract_provenance('c026_2024_main_00083','doc_ocs_026_2024',paragraphs([83])).
contract_provenance_page('c026_2024_main_00083','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00084','CLÁUSULA SÉTIMA – PAGAMENTO','I sistema eletrônico próprio do BNDES, considerando as orientações do Contratante').
clause_of('c026_2024_main_00084','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',84,'CLÁUSULA SÉTIMA – PAGAMENTO','I sistema eletrônico próprio do BNDES, considerando as orientações do Contratante').
contract_source_location('doc_ocs_026_2024',84,pages([4])).
contract_provenance('c026_2024_main_00084','doc_ocs_026_2024',paragraphs([84])).
contract_provenance_page('c026_2024_main_00084','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00085','CLÁUSULA SÉTIMA – PAGAMENTO','S BN P vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
clause_of('c026_2024_main_00085','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',85,'CLÁUSULA SÉTIMA – PAGAMENTO','S BN P vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
contract_source_location('doc_ocs_026_2024',85,pages([4])).
contract_provenance('c026_2024_main_00085','doc_ocs_026_2024',paragraphs([85])).
contract_provenance_page('c026_2024_main_00085','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00086','CLÁUSULA SÉTIMA – PAGAMENTO','DE exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do').
clause_of('c026_2024_main_00086','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',86,'CLÁUSULA SÉTIMA – PAGAMENTO','DE exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do').
contract_source_location('doc_ocs_026_2024',86,pages([4])).
contract_provenance('c026_2024_main_00086','doc_ocs_026_2024',paragraphs([86])).
contract_provenance_page('c026_2024_main_00086','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00087','CLÁUSULA SÉTIMA – PAGAMENTO','E BNDES para devido registro de recebimento.').
clause_of('c026_2024_main_00087','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',87,'CLÁUSULA SÉTIMA – PAGAMENTO','E BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_026_2024',87,pages([4])).
contract_provenance('c026_2024_main_00087','doc_ocs_026_2024',paragraphs([87])).
contract_provenance_page('c026_2024_main_00087','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00088','CLÁUSULA SÉTIMA – PAGAMENTO','-X ES').
clause_of('c026_2024_main_00088','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',88,'CLÁUSULA SÉTIMA – PAGAMENTO','-X ES').
contract_source_location('doc_ocs_026_2024',88,pages([4])).
contract_provenance('c026_2024_main_00088','doc_ocs_026_2024',paragraphs([88])).
contract_provenance_page('c026_2024_main_00088','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00089','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto CÓ D O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c026_2024_main_00089','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',89,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto CÓ D O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_026_2024',89,pages([4])).
contract_provenance('c026_2024_main_00089','doc_ocs_026_2024',paragraphs([89])).
contract_provenance_page('c026_2024_main_00089','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00090','CLÁUSULA SÉTIMA – PAGAMENTO','XX RG').
clause_of('c026_2024_main_00090','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',90,'CLÁUSULA SÉTIMA – PAGAMENTO','XX RG').
contract_source_location('doc_ocs_026_2024',90,pages([4])).
contract_provenance('c026_2024_main_00090','doc_ocs_026_2024',paragraphs([90])).
contract_provenance_page('c026_2024_main_00090','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00091','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c026_2024_main_00091','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',91,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_026_2024',91,pages([4])).
contract_provenance('c026_2024_main_00091','doc_ocs_026_2024',paragraphs([91])).
contract_provenance_page('c026_2024_main_00091','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00092','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c026_2024_main_00092','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',92,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_026_2024',92,pages([4])).
contract_provenance('c026_2024_main_00092','doc_ocs_026_2024',paragraphs([92])).
contract_provenance_page('c026_2024_main_00092','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00093','CLÁUSULA SÉTIMA – PAGAMENTO','X').
clause_of('c026_2024_main_00093','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',93,'CLÁUSULA SÉTIMA – PAGAMENTO','X').
contract_source_location('doc_ocs_026_2024',93,pages([4])).
contract_provenance('c026_2024_main_00093','doc_ocs_026_2024',paragraphs([93])).
contract_provenance_page('c026_2024_main_00093','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00094','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c026_2024_main_00094','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',94,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_026_2024',94,pages([4])).
contract_provenance('c026_2024_main_00094','doc_ocs_026_2024',paragraphs([94])).
contract_provenance_page('c026_2024_main_00094','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00095','CLÁUSULA SÉTIMA – PAGAMENTO','Contrato; O').
clause_of('c026_2024_main_00095','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',95,'CLÁUSULA SÉTIMA – PAGAMENTO','Contrato; O').
contract_source_location('doc_ocs_026_2024',95,pages([4])).
contract_provenance('c026_2024_main_00095','doc_ocs_026_2024',paragraphs([95])).
contract_provenance_page('c026_2024_main_00095','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00096','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do X B').
clause_of('c026_2024_main_00096','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',96,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do X B').
contract_source_location('doc_ocs_026_2024',96,pages([4])).
contract_provenance('c026_2024_main_00096','doc_ocs_026_2024',paragraphs([96])).
contract_provenance_page('c026_2024_main_00096','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00097','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c026_2024_main_00097','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',97,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_026_2024',97,pages([4])).
contract_provenance('c026_2024_main_00097','doc_ocs_026_2024',paragraphs([97])).
contract_provenance_page('c026_2024_main_00097','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00098','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto; XX A').
clause_of('c026_2024_main_00098','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',98,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto; XX A').
contract_source_location('doc_ocs_026_2024',98,pages([4])).
contract_provenance('c026_2024_main_00098','doc_ocs_026_2024',paragraphs([98])).
contract_provenance_page('c026_2024_main_00098','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00099','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido .X 2. IN').
clause_of('c026_2024_main_00099','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',99,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido .X 2. IN').
contract_source_location('doc_ocs_026_2024',99,pages([4])).
contract_provenance('c026_2024_main_00099','doc_ocs_026_2024',paragraphs([99])).
contract_provenance_page('c026_2024_main_00099','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00100','CLÁUSULA SÉTIMA – PAGAMENTO','avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; T').
clause_of('c026_2024_main_00100','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',100,'CLÁUSULA SÉTIMA – PAGAMENTO','avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; T').
contract_source_location('doc_ocs_026_2024',100,pages([4])).
contract_provenance('c026_2024_main_00100','doc_ocs_026_2024',paragraphs([100])).
contract_provenance_page('c026_2024_main_00100','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00101','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IS').
clause_of('c026_2024_main_00101','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',101,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IS').
contract_source_location('doc_ocs_026_2024',101,pages([4])).
contract_provenance('c026_2024_main_00101','doc_ocs_026_2024',paragraphs([101])).
contract_provenance_page('c026_2024_main_00101','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00102','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente CR').
clause_of('c026_2024_main_00102','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',102,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente CR').
contract_source_location('doc_ocs_026_2024',102,pages([4])).
contract_provenance('c026_2024_main_00102','doc_ocs_026_2024',paragraphs([102])).
contract_provenance_page('c026_2024_main_00102','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00103','CLÁUSULA SÉTIMA – PAGAMENTO','legal, com respectivos dígitos verificadores;').
clause_of('c026_2024_main_00103','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',103,'CLÁUSULA SÉTIMA – PAGAMENTO','legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_026_2024',103,pages([4])).
contract_provenance('c026_2024_main_00103','doc_ocs_026_2024',paragraphs([103])).
contract_provenance_page('c026_2024_main_00103','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00104','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c026_2024_main_00104','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',104,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_026_2024',104,pages([4])).
contract_provenance('c026_2024_main_00104','doc_ocs_026_2024',paragraphs([104])).
contract_provenance_page('c026_2024_main_00104','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00105','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89; LA').
clause_of('c026_2024_main_00105','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',105,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89; LA').
contract_source_location('doc_ocs_026_2024',105,pages([4])).
contract_provenance('c026_2024_main_00105','doc_ocs_026_2024',paragraphs([105])).
contract_provenance_page('c026_2024_main_00105','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00106','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; EL').
clause_of('c026_2024_main_00106','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',106,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; EL').
contract_source_location('doc_ocs_026_2024',106,pages([4])).
contract_provenance('c026_2024_main_00106','doc_ocs_026_2024',paragraphs([106])).
contract_provenance_page('c026_2024_main_00106','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00107','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em').
clause_of('c026_2024_main_00107','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',107,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em').
contract_source_location('doc_ocs_026_2024',107,pages([4])).
contract_provenance('c026_2024_main_00107','doc_ocs_026_2024',paragraphs([107])).
contract_provenance_page('c026_2024_main_00107','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00108','CLÁUSULA SÉTIMA – PAGAMENTO','concordância com as informações inseridas na Declaração de Informações para :5').
clause_of('c026_2024_main_00108','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',108,'CLÁUSULA SÉTIMA – PAGAMENTO','concordância com as informações inseridas na Declaração de Informações para :5').
contract_source_location('doc_ocs_026_2024',108,pages([4])).
contract_provenance('c026_2024_main_00108','doc_ocs_026_2024',paragraphs([108])).
contract_provenance_page('c026_2024_main_00108','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00109','CLÁUSULA SÉTIMA – PAGAMENTO','Fornecimento - DIF; AB').
clause_of('c026_2024_main_00109','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',109,'CLÁUSULA SÉTIMA – PAGAMENTO','Fornecimento - DIF; AB').
contract_source_location('doc_ocs_026_2024',109,pages([4])).
contract_provenance('c026_2024_main_00109','doc_ocs_026_2024',paragraphs([109])).
contract_provenance_page('c026_2024_main_00109','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00110','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e IS').
clause_of('c026_2024_main_00110','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',110,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e IS').
contract_source_location('doc_ocs_026_2024',110,pages([4])).
contract_provenance('c026_2024_main_00110','doc_ocs_026_2024',paragraphs([110])).
contract_provenance_page('c026_2024_main_00110','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00111','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c026_2024_main_00111','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',111,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_026_2024',111,pages([4])).
contract_provenance('c026_2024_main_00111','doc_ocs_026_2024',paragraphs([111])).
contract_provenance_page('c026_2024_main_00111','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00112','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo /2').
clause_of('c026_2024_main_00112','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',112,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo /2').
contract_source_location('doc_ocs_026_2024',112,pages([4])).
contract_provenance('c026_2024_main_00112','doc_ocs_026_2024',paragraphs([112])).
contract_provenance_page('c026_2024_main_00112','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00113','CLÁUSULA SÉTIMA – PAGAMENTO','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no').
clause_of('c026_2024_main_00113','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',113,'CLÁUSULA SÉTIMA – PAGAMENTO','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no').
contract_source_location('doc_ocs_026_2024',113,pages([4])).
contract_provenance('c026_2024_main_00113','doc_ocs_026_2024',paragraphs([113])).
contract_provenance_page('c026_2024_main_00113','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00114','CLÁUSULA SÉTIMA – PAGAMENTO','que couber, às retenções de tributos, nos termos da legislação tributária e com base /0').
clause_of('c026_2024_main_00114','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',114,'CLÁUSULA SÉTIMA – PAGAMENTO','que couber, às retenções de tributos, nos termos da legislação tributária e com base /0').
contract_source_location('doc_ocs_026_2024',114,pages([4])).
contract_provenance('c026_2024_main_00114','doc_ocs_026_2024',paragraphs([114])).
contract_provenance_page('c026_2024_main_00114','doc_ocs_026_2024',pages([4])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00115','CLÁUSULA SÉTIMA – PAGAMENTO','nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c026_2024_main_00115','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',115,'CLÁUSULA SÉTIMA – PAGAMENTO','nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_026_2024',115,pages([5])).
contract_provenance('c026_2024_main_00115','doc_ocs_026_2024',paragraphs([115])).
contract_provenance_page('c026_2024_main_00115','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00116','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo').
clause_of('c026_2024_main_00116','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',116,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo').
contract_source_location('doc_ocs_026_2024',116,pages([5])).
contract_provenance('c026_2024_main_00116','doc_ocs_026_2024',paragraphs([116])).
contract_provenance_page('c026_2024_main_00116','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00117','CLÁUSULA SÉTIMA – PAGAMENTO','A').
clause_of('c026_2024_main_00117','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',117,'CLÁUSULA SÉTIMA – PAGAMENTO','A').
contract_source_location('doc_ocs_026_2024',117,pages([5])).
contract_provenance('c026_2024_main_00117','doc_ocs_026_2024',paragraphs([117])).
contract_provenance_page('c026_2024_main_00117','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00118','CLÁUSULA SÉTIMA – PAGAMENTO','U Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do').
clause_of('c026_2024_main_00118','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',118,'CLÁUSULA SÉTIMA – PAGAMENTO','U Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do').
contract_source_location('doc_ocs_026_2024',118,pages([5])).
contract_provenance('c026_2024_main_00118','doc_ocs_026_2024',paragraphs([118])).
contract_provenance_page('c026_2024_main_00118','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00119','CLÁUSULA SÉTIMA – PAGAMENTO','Q serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria').
clause_of('c026_2024_main_00119','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',119,'CLÁUSULA SÉTIMA – PAGAMENTO','Q serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria').
contract_source_location('doc_ocs_026_2024',119,pages([5])).
contract_provenance('c026_2024_main_00119','doc_ocs_026_2024',paragraphs([119])).
contract_provenance_page('c026_2024_main_00119','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00120','CLÁUSULA SÉTIMA – PAGAMENTO','SI Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador,').
clause_of('c026_2024_main_00120','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',120,'CLÁUSULA SÉTIMA – PAGAMENTO','SI Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador,').
contract_source_location('doc_ocs_026_2024',120,pages([5])).
contract_provenance('c026_2024_main_00120','doc_ocs_026_2024',paragraphs([120])).
contract_provenance_page('c026_2024_main_00120','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00121','CLÁUSULA SÉTIMA – PAGAMENTO','I salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei').
clause_of('c026_2024_main_00121','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',121,'CLÁUSULA SÉTIMA – PAGAMENTO','I salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei').
contract_source_location('doc_ocs_026_2024',121,pages([5])).
contract_provenance('c026_2024_main_00121','doc_ocs_026_2024',paragraphs([121])).
contract_provenance_page('c026_2024_main_00121','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00122','CLÁUSULA SÉTIMA – PAGAMENTO','S BN P Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
clause_of('c026_2024_main_00122','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',122,'CLÁUSULA SÉTIMA – PAGAMENTO','S BN P Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item').
contract_source_location('doc_ocs_026_2024',122,pages([5])).
contract_provenance('c026_2024_main_00122','doc_ocs_026_2024',paragraphs([122])).
contract_provenance_page('c026_2024_main_00122','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00123','CLÁUSULA SÉTIMA – PAGAMENTO','DE diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus').
clause_of('c026_2024_main_00123','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',123,'CLÁUSULA SÉTIMA – PAGAMENTO','DE diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus').
contract_source_location('doc_ocs_026_2024',123,pages([5])).
contract_provenance('c026_2024_main_00123','doc_ocs_026_2024',paragraphs([123])).
contract_provenance_page('c026_2024_main_00123','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00124','CLÁUSULA SÉTIMA – PAGAMENTO','E a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação').
clause_of('c026_2024_main_00124','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',124,'CLÁUSULA SÉTIMA – PAGAMENTO','E a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação').
contract_source_location('doc_ocs_026_2024',124,pages([5])).
contract_provenance('c026_2024_main_00124','doc_ocs_026_2024',paragraphs([124])).
contract_provenance_page('c026_2024_main_00124','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00125','CLÁUSULA SÉTIMA – PAGAMENTO','-X ES aplicável. CÓ D').
clause_of('c026_2024_main_00125','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',125,'CLÁUSULA SÉTIMA – PAGAMENTO','-X ES aplicável. CÓ D').
contract_source_location('doc_ocs_026_2024',125,pages([5])).
contract_provenance('c026_2024_main_00125','doc_ocs_026_2024',paragraphs([125])).
contract_provenance_page('c026_2024_main_00125','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00126','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono').
clause_of('c026_2024_main_00126','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',126,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono').
contract_source_location('doc_ocs_026_2024',126,pages([5])).
contract_provenance('c026_2024_main_00126','doc_ocs_026_2024',paragraphs([126])).
contract_provenance_page('c026_2024_main_00126','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00127','CLÁUSULA SÉTIMA – PAGAMENTO','XX RG O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja').
clause_of('c026_2024_main_00127','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',127,'CLÁUSULA SÉTIMA – PAGAMENTO','XX RG O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja').
contract_source_location('doc_ocs_026_2024',127,pages([5])).
contract_provenance('c026_2024_main_00127','doc_ocs_026_2024',paragraphs([127])).
contract_provenance_page('c026_2024_main_00127','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00128','CLÁUSULA SÉTIMA – PAGAMENTO','X estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as X B O normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. XX A').
clause_of('c026_2024_main_00128','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',128,'CLÁUSULA SÉTIMA – PAGAMENTO','X estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as X B O normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. XX A').
contract_source_location('doc_ocs_026_2024',128,pages([5])).
contract_provenance('c026_2024_main_00128','doc_ocs_026_2024',paragraphs([128])).
contract_provenance_page('c026_2024_main_00128','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00129','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo .X 2. IN').
clause_of('c026_2024_main_00129','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',129,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo .X 2. IN').
contract_source_location('doc_ocs_026_2024',129,pages([5])).
contract_provenance('c026_2024_main_00129','doc_ocs_026_2024',paragraphs([129])).
contract_provenance_page('c026_2024_main_00129','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00130','CLÁUSULA SÉTIMA – PAGAMENTO','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c026_2024_main_00130','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',130,'CLÁUSULA SÉTIMA – PAGAMENTO','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_026_2024',130,pages([5])).
contract_provenance('c026_2024_main_00130','doc_ocs_026_2024',paragraphs([130])).
contract_provenance_page('c026_2024_main_00130','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00131','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação; T').
clause_of('c026_2024_main_00131','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',131,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação; T').
contract_source_location('doc_ocs_026_2024',131,pages([5])).
contract_provenance('c026_2024_main_00131','doc_ocs_026_2024',paragraphs([131])).
contract_provenance_page('c026_2024_main_00131','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00132','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; IS').
clause_of('c026_2024_main_00132','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',132,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; IS').
contract_source_location('doc_ocs_026_2024',132,pages([5])).
contract_provenance('c026_2024_main_00132','doc_ocs_026_2024',paragraphs([132])).
contract_provenance_page('c026_2024_main_00132','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00133','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e CR').
clause_of('c026_2024_main_00133','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',133,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e CR').
contract_source_location('doc_ocs_026_2024',133,pages([5])).
contract_provenance('c026_2024_main_00133','doc_ocs_026_2024',paragraphs([133])).
contract_provenance_page('c026_2024_main_00133','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00134','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c026_2024_main_00134','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',134,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_026_2024',134,pages([5])).
contract_provenance('c026_2024_main_00134','doc_ocs_026_2024',paragraphs([134])).
contract_provenance_page('c026_2024_main_00134','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00135','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro LA').
clause_of('c026_2024_main_00135','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',135,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro LA').
contract_source_location('doc_ocs_026_2024',135,pages([5])).
contract_provenance('c026_2024_main_00135','doc_ocs_026_2024',paragraphs([135])).
contract_provenance_page('c026_2024_main_00135','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00136','CLÁUSULA SÉTIMA – PAGAMENTO','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, EL').
clause_of('c026_2024_main_00136','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',136,'CLÁUSULA SÉTIMA – PAGAMENTO','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, EL').
contract_source_location('doc_ocs_026_2024',136,pages([5])).
contract_provenance('c026_2024_main_00136','doc_ocs_026_2024',paragraphs([136])).
contract_provenance_page('c026_2024_main_00136','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00137','CLÁUSULA SÉTIMA – PAGAMENTO','quando cabível, interrompendo-se o prazo de pagamento até que este providencie as').
clause_of('c026_2024_main_00137','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',137,'CLÁUSULA SÉTIMA – PAGAMENTO','quando cabível, interrompendo-se o prazo de pagamento até que este providencie as').
contract_source_location('doc_ocs_026_2024',137,pages([5])).
contract_provenance('c026_2024_main_00137','doc_ocs_026_2024',paragraphs([137])).
contract_provenance_page('c026_2024_main_00137','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00138','CLÁUSULA SÉTIMA – PAGAMENTO','medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. :5').
clause_of('c026_2024_main_00138','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',138,'CLÁUSULA SÉTIMA – PAGAMENTO','medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. :5').
contract_source_location('doc_ocs_026_2024',138,pages([5])).
contract_provenance('c026_2024_main_00138','doc_ocs_026_2024',paragraphs([138])).
contract_provenance_page('c026_2024_main_00138','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00139','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo AB').
clause_of('c026_2024_main_00139','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',139,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo AB').
contract_source_location('doc_ocs_026_2024',139,pages([5])).
contract_provenance('c026_2024_main_00139','doc_ocs_026_2024',paragraphs([139])).
contract_provenance_page('c026_2024_main_00139','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00140','CLÁUSULA SÉTIMA – PAGAMENTO','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes IS').
clause_of('c026_2024_main_00140','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',140,'CLÁUSULA SÉTIMA – PAGAMENTO','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes IS').
contract_source_location('doc_ocs_026_2024',140,pages([5])).
contract_provenance('c026_2024_main_00140','doc_ocs_026_2024',paragraphs([140])).
contract_provenance_page('c026_2024_main_00140','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00141','CLÁUSULA SÉTIMA – PAGAMENTO','a multas, indenizações apuradas em processo administrativo, bem como qualquer').
clause_of('c026_2024_main_00141','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',141,'CLÁUSULA SÉTIMA – PAGAMENTO','a multas, indenizações apuradas em processo administrativo, bem como qualquer').
contract_source_location('doc_ocs_026_2024',141,pages([5])).
contract_provenance('c026_2024_main_00141','doc_ocs_026_2024',paragraphs([141])).
contract_provenance_page('c026_2024_main_00141','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00142','CLÁUSULA SÉTIMA – PAGAMENTO','obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 1 /2 /0').
clause_of('c026_2024_main_00142','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',142,'CLÁUSULA SÉTIMA – PAGAMENTO','obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 1 /2 /0').
contract_source_location('doc_ocs_026_2024',142,pages([5])).
contract_provenance('c026_2024_main_00142','doc_ocs_026_2024',paragraphs([142])).
contract_provenance_page('c026_2024_main_00142','doc_ocs_026_2024',pages([5])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00143','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c026_2024_main_00143','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',143,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_026_2024',143,pages([6])).
contract_provenance('c026_2024_main_00143','doc_ocs_026_2024',paragraphs([143])).
contract_provenance_page('c026_2024_main_00143','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00144','CLÁUSULA SÉTIMA – PAGAMENTO','A').
clause_of('c026_2024_main_00144','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',144,'CLÁUSULA SÉTIMA – PAGAMENTO','A').
contract_source_location('doc_ocs_026_2024',144,pages([6])).
contract_provenance('c026_2024_main_00144','doc_ocs_026_2024',paragraphs([144])).
contract_provenance_page('c026_2024_main_00144','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00145','CLÁUSULA SÉTIMA – PAGAMENTO','U').
clause_of('c026_2024_main_00145','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',145,'CLÁUSULA SÉTIMA – PAGAMENTO','U').
contract_source_location('doc_ocs_026_2024',145,pages([6])).
contract_provenance('c026_2024_main_00145','doc_ocs_026_2024',paragraphs([145])).
contract_provenance_page('c026_2024_main_00145','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00146','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto').
clause_of('c026_2024_main_00146','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',146,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto').
contract_source_location('doc_ocs_026_2024',146,pages([6])).
contract_provenance('c026_2024_main_00146','doc_ocs_026_2024',paragraphs([146])).
contract_provenance_page('c026_2024_main_00146','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00147','CLÁUSULA SÉTIMA – PAGAMENTO','Q Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao').
clause_of('c026_2024_main_00147','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',147,'CLÁUSULA SÉTIMA – PAGAMENTO','Q Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao').
contract_source_location('doc_ocs_026_2024',147,pages([6])).
contract_provenance('c026_2024_main_00147','doc_ocs_026_2024',paragraphs([147])).
contract_provenance_page('c026_2024_main_00147','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00148','CLÁUSULA SÉTIMA – PAGAMENTO','SI CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES,').
clause_of('c026_2024_main_00148','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',148,'CLÁUSULA SÉTIMA – PAGAMENTO','SI CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES,').
contract_source_location('doc_ocs_026_2024',148,pages([6])).
contract_provenance('c026_2024_main_00148','doc_ocs_026_2024',paragraphs([148])).
contract_provenance_page('c026_2024_main_00148','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00149','CLÁUSULA SÉTIMA – PAGAMENTO','I o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c026_2024_main_00149','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',149,'CLÁUSULA SÉTIMA – PAGAMENTO','I o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_026_2024',149,pages([6])).
contract_provenance('c026_2024_main_00149','doc_ocs_026_2024',paragraphs([149])).
contract_provenance_page('c026_2024_main_00149','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00150','CLÁUSULA SÉTIMA – PAGAMENTO','S BN P').
clause_of('c026_2024_main_00150','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',150,'CLÁUSULA SÉTIMA – PAGAMENTO','S BN P').
contract_source_location('doc_ocs_026_2024',150,pages([6])).
contract_provenance('c026_2024_main_00150','doc_ocs_026_2024',paragraphs([150])).
contract_provenance_page('c026_2024_main_00150','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00151','CLÁUSULA SÉTIMA – PAGAMENTO','DE E').
clause_of('c026_2024_main_00151','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',151,'CLÁUSULA SÉTIMA – PAGAMENTO','DE E').
contract_source_location('doc_ocs_026_2024',151,pages([6])).
contract_provenance('c026_2024_main_00151','doc_ocs_026_2024',paragraphs([151])).
contract_provenance_page('c026_2024_main_00151','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00152','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do').
clause_of('c026_2024_main_00152','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',152,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do').
contract_source_location('doc_ocs_026_2024',152,pages([6])).
contract_provenance('c026_2024_main_00152','doc_ocs_026_2024',paragraphs([152])).
contract_provenance_page('c026_2024_main_00152','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00153','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','-X ES Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser CÓ D realizado mediante reajuste ou revisão de preços.').
clause_of('c026_2024_main_00153','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',153,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','-X ES Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser CÓ D realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_026_2024',153,pages([6])).
contract_provenance('c026_2024_main_00153','doc_ocs_026_2024',paragraphs([153])).
contract_provenance_page('c026_2024_main_00153','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00154','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','XX RG').
clause_of('c026_2024_main_00154','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',154,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','XX RG').
contract_source_location('doc_ocs_026_2024',154,pages([6])).
contract_provenance('c026_2024_main_00154','doc_ocs_026_2024',paragraphs([154])).
contract_provenance_page('c026_2024_main_00154','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00155','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo').
clause_of('c026_2024_main_00155','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',155,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo').
contract_source_location('doc_ocs_026_2024',155,pages([6])).
contract_provenance('c026_2024_main_00155','doc_ocs_026_2024',paragraphs([155])).
contract_provenance_page('c026_2024_main_00155','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00156','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','X CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia X B O 02/01/2024, data de apresentação das propostas (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço XX A').
clause_of('c026_2024_main_00156','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',156,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','X CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia X B O 02/01/2024, data de apresentação das propostas (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço XX A').
contract_source_location('doc_ocs_026_2024',156,pages([6])).
contract_provenance('c026_2024_main_00156','doc_ocs_026_2024',paragraphs([156])).
contract_provenance_page('c026_2024_main_00156','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00157','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','referido na Cláusula de Preço deste Instrumento. .X 2. IN').
clause_of('c026_2024_main_00157','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',157,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','referido na Cláusula de Preço deste Instrumento. .X 2. IN').
contract_source_location('doc_ocs_026_2024',157,pages([6])).
contract_provenance('c026_2024_main_00157','doc_ocs_026_2024',paragraphs([157])).
contract_provenance_page('c026_2024_main_00157','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00158','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo T').
clause_of('c026_2024_main_00158','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',158,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo T').
contract_source_location('doc_ocs_026_2024',158,pages([6])).
contract_provenance('c026_2024_main_00158','doc_ocs_026_2024',paragraphs([158])).
contract_provenance_page('c026_2024_main_00158','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00159','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante IS').
clause_of('c026_2024_main_00159','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',159,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante IS').
contract_source_location('doc_ocs_026_2024',159,pages([6])).
contract_provenance('c026_2024_main_00159','doc_ocs_026_2024',paragraphs([159])).
contract_provenance_page('c026_2024_main_00159','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00160','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou CR').
clause_of('c026_2024_main_00160','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',160,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou CR').
contract_source_location('doc_ocs_026_2024',160,pages([6])).
contract_provenance('c026_2024_main_00160','doc_ocs_026_2024',paragraphs([160])).
contract_provenance_page('c026_2024_main_00160','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00161','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
clause_of('c026_2024_main_00161','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',161,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
contract_source_location('doc_ocs_026_2024',161,pages([6])).
contract_provenance('c026_2024_main_00161','doc_ocs_026_2024',paragraphs([161])).
contract_provenance_page('c026_2024_main_00161','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00162','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, LA').
clause_of('c026_2024_main_00162','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',162,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, LA').
contract_source_location('doc_ocs_026_2024',162,pages([6])).
contract_provenance('c026_2024_main_00162','doc_ocs_026_2024',paragraphs([162])).
contract_provenance_page('c026_2024_main_00162','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00163','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','respeitando-se o seguinte:').
clause_of('c026_2024_main_00163','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',163,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','respeitando-se o seguinte:').
contract_source_location('doc_ocs_026_2024',163,pages([6])).
contract_provenance('c026_2024_main_00163','doc_ocs_026_2024',paragraphs([163])).
contract_provenance_page('c026_2024_main_00163','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00164','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do EL').
clause_of('c026_2024_main_00164','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',164,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do EL').
contract_source_location('doc_ocs_026_2024',164,pages([6])).
contract_provenance('c026_2024_main_00164','doc_ocs_026_2024',paragraphs([164])).
contract_provenance_page('c026_2024_main_00164','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00165','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c026_2024_main_00165','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',165,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_026_2024',165,pages([6])).
contract_provenance('c026_2024_main_00165','doc_ocs_026_2024',paragraphs([165])).
contract_provenance_page('c026_2024_main_00165','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00166','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos :5').
clause_of('c026_2024_main_00166','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',166,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos :5').
contract_source_location('doc_ocs_026_2024',166,pages([6])).
contract_provenance('c026_2024_main_00166','doc_ocs_026_2024',paragraphs([166])).
contract_provenance_page('c026_2024_main_00166','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00167','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição AB').
clause_of('c026_2024_main_00167','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',167,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição AB').
contract_source_location('doc_ocs_026_2024',167,pages([6])).
contract_provenance('c026_2024_main_00167','doc_ocs_026_2024',paragraphs([167])).
contract_provenance_page('c026_2024_main_00167','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00168','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e IS').
clause_of('c026_2024_main_00168','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',168,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e IS').
contract_source_location('doc_ocs_026_2024',168,pages([6])).
contract_provenance('c026_2024_main_00168','doc_ocs_026_2024',paragraphs([168])).
contract_provenance_page('c026_2024_main_00168','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00169','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos').
clause_of('c026_2024_main_00169','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',169,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos').
contract_source_location('doc_ocs_026_2024',169,pages([6])).
contract_provenance('c026_2024_main_00169','doc_ocs_026_2024',paragraphs([169])).
contract_provenance_page('c026_2024_main_00169','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00170','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e /2').
clause_of('c026_2024_main_00170','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',170,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e /2').
contract_source_location('doc_ocs_026_2024',170,pages([6])).
contract_provenance('c026_2024_main_00170','doc_ocs_026_2024',paragraphs([170])).
contract_provenance_page('c026_2024_main_00170','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00171','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. /0').
clause_of('c026_2024_main_00171','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',171,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. /0').
contract_source_location('doc_ocs_026_2024',171,pages([6])).
contract_provenance('c026_2024_main_00171','doc_ocs_026_2024',paragraphs([171])).
contract_provenance_page('c026_2024_main_00171','doc_ocs_026_2024',pages([6])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00172','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as').
clause_of('c026_2024_main_00172','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',172,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as').
contract_source_location('doc_ocs_026_2024',172,pages([7])).
contract_provenance('c026_2024_main_00172','doc_ocs_026_2024',paragraphs([172])).
contract_provenance_page('c026_2024_main_00172','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00173','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','A').
clause_of('c026_2024_main_00173','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',173,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','A').
contract_source_location('doc_ocs_026_2024',173,pages([7])).
contract_provenance('c026_2024_main_00173','doc_ocs_026_2024',paragraphs([173])).
contract_provenance_page('c026_2024_main_00173','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00174','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','U informações solicitadas pelo BNDES.').
clause_of('c026_2024_main_00174','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',174,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','U informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_026_2024',174,pages([7])).
contract_provenance('c026_2024_main_00174','doc_ocs_026_2024',paragraphs([174])).
contract_provenance_page('c026_2024_main_00174','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00175','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Q').
clause_of('c026_2024_main_00175','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',175,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Q').
contract_source_location('doc_ocs_026_2024',175,pages([7])).
contract_provenance('c026_2024_main_00175','doc_ocs_026_2024',paragraphs([175])).
contract_provenance_page('c026_2024_main_00175','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00176','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto').
clause_of('c026_2024_main_00176','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',176,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto').
contract_source_location('doc_ocs_026_2024',176,pages([7])).
contract_provenance('c026_2024_main_00176','doc_ocs_026_2024',paragraphs([176])).
contract_provenance_page('c026_2024_main_00176','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00177','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','SI O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o').
clause_of('c026_2024_main_00177','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',177,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','SI O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o').
contract_source_location('doc_ocs_026_2024',177,pages([7])).
contract_provenance('c026_2024_main_00177','doc_ocs_026_2024',paragraphs([177])).
contract_provenance_page('c026_2024_main_00177','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00178','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de').
clause_of('c026_2024_main_00178','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',178,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de').
contract_source_location('doc_ocs_026_2024',178,pages([7])).
contract_provenance('c026_2024_main_00178','doc_ocs_026_2024',paragraphs([178])).
contract_provenance_page('c026_2024_main_00178','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00179','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S BN P modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c026_2024_main_00179','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',179,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S BN P modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_026_2024',179,pages([7])).
contract_provenance('c026_2024_main_00179','doc_ocs_026_2024',paragraphs([179])).
contract_provenance_page('c026_2024_main_00179','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00180','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE').
clause_of('c026_2024_main_00180','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',180,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE').
contract_source_location('doc_ocs_026_2024',180,pages([7])).
contract_provenance('c026_2024_main_00180','doc_ocs_026_2024',paragraphs([180])).
contract_provenance_page('c026_2024_main_00180','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00181','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice').
clause_of('c026_2024_main_00181','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',181,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice').
contract_source_location('doc_ocs_026_2024',181,pages([7])).
contract_provenance('c026_2024_main_00181','doc_ocs_026_2024',paragraphs([181])).
contract_provenance_page('c026_2024_main_00181','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00182','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','E de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador').
clause_of('c026_2024_main_00182','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',182,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','E de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador').
contract_source_location('doc_ocs_026_2024',182,pages([7])).
contract_provenance('c026_2024_main_00182','doc_ocs_026_2024',paragraphs([182])).
contract_provenance_page('c026_2024_main_00182','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00183','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','-X ES ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; CÓ D').
clause_of('c026_2024_main_00183','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',183,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','-X ES ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; CÓ D').
contract_source_location('doc_ocs_026_2024',183,pages([7])).
contract_provenance('c026_2024_main_00183','doc_ocs_026_2024',paragraphs([183])).
contract_provenance_page('c026_2024_main_00183','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00184','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do').
clause_of('c026_2024_main_00184','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',184,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do').
contract_source_location('doc_ocs_026_2024',184,pages([7])).
contract_provenance('c026_2024_main_00184','doc_ocs_026_2024',paragraphs([184])).
contract_provenance_page('c026_2024_main_00184','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00185','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','XX RG índice, para solicitar o reajuste de preços;').
clause_of('c026_2024_main_00185','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',185,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','XX RG índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_026_2024',185,pages([7])).
contract_provenance('c026_2024_main_00185','doc_ocs_026_2024',paragraphs([185])).
contract_provenance_page('c026_2024_main_00185','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00186','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60').
clause_of('c026_2024_main_00186','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',186,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60').
contract_source_location('doc_ocs_026_2024',186,pages([7])).
contract_provenance('c026_2024_main_00186','doc_ocs_026_2024',paragraphs([186])).
contract_provenance_page('c026_2024_main_00186','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00187','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','X (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos X B O comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c026_2024_main_00187','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',187,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','X (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos X B O comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_026_2024',187,pages([7])).
contract_provenance('c026_2024_main_00187','doc_ocs_026_2024',paragraphs([187])).
contract_provenance_page('c026_2024_main_00187','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00188','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos XX A').
clause_of('c026_2024_main_00188','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',188,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos XX A').
contract_source_location('doc_ocs_026_2024',188,pages([7])).
contract_provenance('c026_2024_main_00188','doc_ocs_026_2024',paragraphs([188])).
contract_provenance_page('c026_2024_main_00188','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00189','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. .X 2. IN T').
clause_of('c026_2024_main_00189','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',189,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. .X 2. IN T').
contract_source_location('doc_ocs_026_2024',189,pages([7])).
contract_provenance('c026_2024_main_00189','doc_ocs_026_2024',paragraphs([189])).
contract_provenance_page('c026_2024_main_00189','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00190','CLÁUSULA NONA – MATRIZ DE RISCOS','IS').
clause_of('c026_2024_main_00190','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',190,'CLÁUSULA NONA – MATRIZ DE RISCOS','IS').
contract_source_location('doc_ocs_026_2024',190,pages([7])).
contract_provenance('c026_2024_main_00190','doc_ocs_026_2024',paragraphs([190])).
contract_provenance_page('c026_2024_main_00190','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00191','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e CR').
clause_of('c026_2024_main_00191','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',191,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e CR').
contract_source_location('doc_ocs_026_2024',191,pages([7])).
contract_provenance('c026_2024_main_00191','doc_ocs_026_2024',paragraphs([191])).
contract_provenance_page('c026_2024_main_00191','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00192','CLÁUSULA NONA – MATRIZ DE RISCOS','absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. LA').
clause_of('c026_2024_main_00192','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',192,'CLÁUSULA NONA – MATRIZ DE RISCOS','absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. LA').
contract_source_location('doc_ocs_026_2024',192,pages([7])).
contract_provenance('c026_2024_main_00192','doc_ocs_026_2024',paragraphs([192])).
contract_provenance_page('c026_2024_main_00192','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00193','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula EL').
clause_of('c026_2024_main_00193','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',193,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula EL').
contract_source_location('doc_ocs_026_2024',193,pages([7])).
contract_provenance('c026_2024_main_00193','doc_ocs_026_2024',paragraphs([193])).
contract_provenance_page('c026_2024_main_00193','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00194','CLÁUSULA NONA – MATRIZ DE RISCOS','de Equilíbrio Econômico-Financeiro deste Contrato. :5').
clause_of('c026_2024_main_00194','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',194,'CLÁUSULA NONA – MATRIZ DE RISCOS','de Equilíbrio Econômico-Financeiro deste Contrato. :5').
contract_source_location('doc_ocs_026_2024',194,pages([7])).
contract_provenance('c026_2024_main_00194','doc_ocs_026_2024',paragraphs([194])).
contract_provenance_page('c026_2024_main_00194','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00195','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo AB').
clause_of('c026_2024_main_00195','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',195,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo AB').
contract_source_location('doc_ocs_026_2024',195,pages([7])).
contract_provenance('c026_2024_main_00195','doc_ocs_026_2024',paragraphs([195])).
contract_provenance_page('c026_2024_main_00195','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00196','CLÁUSULA NONA – MATRIZ DE RISCOS','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. IS').
clause_of('c026_2024_main_00196','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',196,'CLÁUSULA NONA – MATRIZ DE RISCOS','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. IS').
contract_source_location('doc_ocs_026_2024',196,pages([7])).
contract_provenance('c026_2024_main_00196','doc_ocs_026_2024',paragraphs([196])).
contract_provenance_page('c026_2024_main_00196','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00197','CLÁUSULA NONA – MATRIZ DE RISCOS','1 /2 /0').
clause_of('c026_2024_main_00197','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',197,'CLÁUSULA NONA – MATRIZ DE RISCOS','1 /2 /0').
contract_source_location('doc_ocs_026_2024',197,pages([7])).
contract_provenance('c026_2024_main_00197','doc_ocs_026_2024',paragraphs([197])).
contract_provenance_page('c026_2024_main_00197','doc_ocs_026_2024',pages([7])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00198','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c026_2024_main_00198','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',198,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_026_2024',198,pages([8])).
contract_provenance('c026_2024_main_00198','doc_ocs_026_2024',paragraphs([198])).
contract_provenance_page('c026_2024_main_00198','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00199','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a').
clause_of('c026_2024_main_00199','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',199,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a').
contract_source_location('doc_ocs_026_2024',199,pages([8])).
contract_provenance('c026_2024_main_00199','doc_ocs_026_2024',paragraphs([199])).
contract_provenance_page('c026_2024_main_00199','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00200','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','A').
clause_of('c026_2024_main_00200','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',200,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','A').
contract_source_location('doc_ocs_026_2024',200,pages([8])).
contract_provenance('c026_2024_main_00200','doc_ocs_026_2024',paragraphs([200])).
contract_provenance_page('c026_2024_main_00200','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00201','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','U ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c026_2024_main_00201','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',201,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','U ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_026_2024',201,pages([8])).
contract_provenance('c026_2024_main_00201','doc_ocs_026_2024',paragraphs([201])).
contract_provenance_page('c026_2024_main_00201','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00202','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Q').
clause_of('c026_2024_main_00202','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',202,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Q').
contract_source_location('doc_ocs_026_2024',202,pages([8])).
contract_provenance('c026_2024_main_00202','doc_ocs_026_2024',paragraphs([202])).
contract_provenance_page('c026_2024_main_00202','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00203','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com').
clause_of('c026_2024_main_00203','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',203,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com').
contract_source_location('doc_ocs_026_2024',203,pages([8])).
contract_provenance('c026_2024_main_00203','doc_ocs_026_2024',paragraphs([203])).
contract_provenance_page('c026_2024_main_00203','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00204','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','SI o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c026_2024_main_00204','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',204,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','SI o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_026_2024',204,pages([8])).
contract_provenance('c026_2024_main_00204','doc_ocs_026_2024',paragraphs([204])).
contract_provenance_page('c026_2024_main_00204','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00205','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I').
clause_of('c026_2024_main_00205','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',205,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I').
contract_source_location('doc_ocs_026_2024',205,pages([8])).
contract_provenance('c026_2024_main_00205','doc_ocs_026_2024',paragraphs([205])).
contract_provenance_page('c026_2024_main_00205','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00206','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em').
clause_of('c026_2024_main_00206','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',206,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em').
contract_source_location('doc_ocs_026_2024',206,pages([8])).
contract_provenance('c026_2024_main_00206','doc_ocs_026_2024',paragraphs([206])).
contract_provenance_page('c026_2024_main_00206','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00207','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','S BN P parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções').
clause_of('c026_2024_main_00207','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',207,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','S BN P parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções').
contract_source_location('doc_ocs_026_2024',207,pages([8])).
contract_provenance('c026_2024_main_00207','doc_ocs_026_2024',paragraphs([207])).
contract_provenance_page('c026_2024_main_00207','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00208','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DE decorrentes da execução ou de materiais empregados;').
clause_of('c026_2024_main_00208','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',208,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DE decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_026_2024',208,pages([8])).
contract_provenance('c026_2024_main_00208','doc_ocs_026_2024',paragraphs([208])).
contract_provenance_page('c026_2024_main_00208','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00209','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','E').
clause_of('c026_2024_main_00209','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',209,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','E').
contract_source_location('doc_ocs_026_2024',209,pages([8])).
contract_provenance('c026_2024_main_00209','doc_ocs_026_2024',paragraphs([209])).
contract_provenance_page('c026_2024_main_00209','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00210','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo').
clause_of('c026_2024_main_00210','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',210,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo').
contract_source_location('doc_ocs_026_2024',210,pages([8])).
contract_provenance('c026_2024_main_00210','doc_ocs_026_2024',paragraphs([210])).
contract_provenance_page('c026_2024_main_00210','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00211','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','-X ES acompanhamento da execução por parte do Gestor do Contrato; CÓ D').
clause_of('c026_2024_main_00211','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',211,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','-X ES acompanhamento da execução por parte do Gestor do Contrato; CÓ D').
contract_source_location('doc_ocs_026_2024',211,pages([8])).
contract_provenance('c026_2024_main_00211','doc_ocs_026_2024',paragraphs([211])).
contract_provenance_page('c026_2024_main_00211','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00212','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento,').
clause_of('c026_2024_main_00212','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',212,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento,').
contract_source_location('doc_ocs_026_2024',212,pages([8])).
contract_provenance('c026_2024_main_00212','doc_ocs_026_2024',paragraphs([212])).
contract_provenance_page('c026_2024_main_00212','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00213','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX RG exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c026_2024_main_00213','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',213,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX RG exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_026_2024',213,pages([8])).
contract_provenance('c026_2024_main_00213','doc_ocs_026_2024',paragraphs([213])).
contract_provenance_page('c026_2024_main_00213','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00214','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos').
clause_of('c026_2024_main_00214','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',214,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos').
contract_source_location('doc_ocs_026_2024',214,pages([8])).
contract_provenance('c026_2024_main_00214','doc_ocs_026_2024',paragraphs([214])).
contract_provenance_page('c026_2024_main_00214','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00215','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; O').
clause_of('c026_2024_main_00215','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',215,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; O').
contract_source_location('doc_ocs_026_2024',215,pages([8])).
contract_provenance('c026_2024_main_00215','doc_ocs_026_2024',paragraphs([215])).
contract_provenance_page('c026_2024_main_00215','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00216','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, X B sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: XX A').
clause_of('c026_2024_main_00216','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',216,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, X B sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: XX A').
contract_source_location('doc_ocs_026_2024',216,pages([8])).
contract_provenance('c026_2024_main_00216','doc_ocs_026_2024',paragraphs([216])).
contract_provenance_page('c026_2024_main_00216','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00217','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei .X 2. IN').
clause_of('c026_2024_main_00217','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',217,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei .X 2. IN').
contract_source_location('doc_ocs_026_2024',217,pages([8])).
contract_provenance('c026_2024_main_00217','doc_ocs_026_2024',paragraphs([217])).
contract_provenance_page('c026_2024_main_00217','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00218','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei T').
clause_of('c026_2024_main_00218','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',218,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei T').
contract_source_location('doc_ocs_026_2024',218,pages([8])).
contract_provenance('c026_2024_main_00218','doc_ocs_026_2024',paragraphs([218])).
contract_provenance_page('c026_2024_main_00218','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00219','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Complementar nº 123/2006; IS').
clause_of('c026_2024_main_00219','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',219,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Complementar nº 123/2006; IS').
contract_source_location('doc_ocs_026_2024',219,pages([8])).
contract_provenance('c026_2024_main_00219','doc_ocs_026_2024',paragraphs([219])).
contract_provenance_page('c026_2024_main_00219','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00220','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; CR').
clause_of('c026_2024_main_00220','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',220,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; CR').
contract_source_location('doc_ocs_026_2024',220,pages([8])).
contract_provenance('c026_2024_main_00220','doc_ocs_026_2024',paragraphs([220])).
contract_provenance_page('c026_2024_main_00220','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00221','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c026_2024_main_00221','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',221,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_026_2024',221,pages([8])).
contract_provenance('c026_2024_main_00221','doc_ocs_026_2024',paragraphs([221])).
contract_provenance_page('c026_2024_main_00221','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00222','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES,').
clause_of('c026_2024_main_00222','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',222,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES,').
contract_source_location('doc_ocs_026_2024',222,pages([8])).
contract_provenance('c026_2024_main_00222','doc_ocs_026_2024',paragraphs([222])).
contract_provenance_page('c026_2024_main_00222','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00223','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando LA').
clause_of('c026_2024_main_00223','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',223,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando LA').
contract_source_location('doc_ocs_026_2024',223,pages([8])).
contract_provenance('c026_2024_main_00223','doc_ocs_026_2024',paragraphs([223])).
contract_provenance_page('c026_2024_main_00223','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00224','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas; EL').
clause_of('c026_2024_main_00224','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',224,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas; EL').
contract_source_location('doc_ocs_026_2024',224,pages([8])).
contract_provenance('c026_2024_main_00224','doc_ocs_026_2024',paragraphs([224])).
contract_provenance_page('c026_2024_main_00224','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00225','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de').
clause_of('c026_2024_main_00225','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',225,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de').
contract_source_location('doc_ocs_026_2024',225,pages([8])).
contract_provenance('c026_2024_main_00225','doc_ocs_026_2024',paragraphs([225])).
contract_provenance_page('c026_2024_main_00225','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00226','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de :5').
clause_of('c026_2024_main_00226','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',226,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de :5').
contract_source_location('doc_ocs_026_2024',226,pages([8])).
contract_provenance('c026_2024_main_00226','doc_ocs_026_2024',paragraphs([226])).
contract_provenance_page('c026_2024_main_00226','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00227','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','instauração de procedimento punitivo para aplicação de penalidade, e de retenção AB').
clause_of('c026_2024_main_00227','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',227,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','instauração de procedimento punitivo para aplicação de penalidade, e de retenção AB').
contract_source_location('doc_ocs_026_2024',227,pages([8])).
contract_provenance('c026_2024_main_00227','doc_ocs_026_2024',paragraphs([227])).
contract_provenance_page('c026_2024_main_00227','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00228','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – IS').
clause_of('c026_2024_main_00228','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',228,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – IS').
contract_source_location('doc_ocs_026_2024',228,pages([8])).
contract_provenance('c026_2024_main_00228','doc_ocs_026_2024',paragraphs([228])).
contract_provenance_page('c026_2024_main_00228','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00229','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c026_2024_main_00229','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',229,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_026_2024',229,pages([8])).
contract_provenance('c026_2024_main_00229','doc_ocs_026_2024',paragraphs([229])).
contract_provenance_page('c026_2024_main_00229','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00230','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a /2').
clause_of('c026_2024_main_00230','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',230,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a /2').
contract_source_location('doc_ocs_026_2024',230,pages([8])).
contract_provenance('c026_2024_main_00230','doc_ocs_026_2024',paragraphs([230])).
contract_provenance_page('c026_2024_main_00230','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00231','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','responsabilidade por problemas ocorridos na execução do serviço. /0').
clause_of('c026_2024_main_00231','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',231,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','responsabilidade por problemas ocorridos na execução do serviço. /0').
contract_source_location('doc_ocs_026_2024',231,pages([8])).
contract_provenance('c026_2024_main_00231','doc_ocs_026_2024',paragraphs([231])).
contract_provenance_page('c026_2024_main_00231','doc_ocs_026_2024',pages([8])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00232','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
clause_of('c026_2024_main_00232','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',232,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
contract_source_location('doc_ocs_026_2024',232,pages([9])).
contract_provenance('c026_2024_main_00232','doc_ocs_026_2024',paragraphs([232])).
contract_provenance_page('c026_2024_main_00232','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00233','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c026_2024_main_00233','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',233,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_026_2024',233,pages([9])).
contract_provenance('c026_2024_main_00233','doc_ocs_026_2024',paragraphs([233])).
contract_provenance_page('c026_2024_main_00233','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00234','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','A').
clause_of('c026_2024_main_00234','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',234,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','A').
contract_source_location('doc_ocs_026_2024',234,pages([9])).
contract_provenance('c026_2024_main_00234','doc_ocs_026_2024',paragraphs([234])).
contract_provenance_page('c026_2024_main_00234','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00235','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','U').
clause_of('c026_2024_main_00235','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',235,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','U').
contract_source_location('doc_ocs_026_2024',235,pages([9])).
contract_provenance('c026_2024_main_00235','doc_ocs_026_2024',paragraphs([235])).
contract_provenance_page('c026_2024_main_00235','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00236','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado.').
clause_of('c026_2024_main_00236','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',236,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado.').
contract_source_location('doc_ocs_026_2024',236,pages([9])).
contract_provenance('c026_2024_main_00236','doc_ocs_026_2024',paragraphs([236])).
contract_provenance_page('c026_2024_main_00236','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00237','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Q SI I').
clause_of('c026_2024_main_00237','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',237,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Q SI I').
contract_source_location('doc_ocs_026_2024',237,pages([9])).
contract_provenance('c026_2024_main_00237','doc_ocs_026_2024',paragraphs([237])).
contract_provenance_page('c026_2024_main_00237','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00238','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P BNDES').
clause_of('c026_2024_main_00238','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',238,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P BNDES').
contract_source_location('doc_ocs_026_2024',238,pages([9])).
contract_provenance('c026_2024_main_00238','doc_ocs_026_2024',paragraphs([238])).
contract_provenance_page('c026_2024_main_00238','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00239','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações').
clause_of('c026_2024_main_00239','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',239,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações').
contract_source_location('doc_ocs_026_2024',239,pages([9])).
contract_provenance('c026_2024_main_00239','doc_ocs_026_2024',paragraphs([239])).
contract_provenance_page('c026_2024_main_00239','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00240','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','E público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e,').
clause_of('c026_2024_main_00240','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',240,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','E público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e,').
contract_source_location('doc_ocs_026_2024',240,pages([9])).
contract_provenance('c026_2024_main_00240','doc_ocs_026_2024',paragraphs([240])).
contract_provenance_page('c026_2024_main_00240','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00241','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','-X ES em especial, por sua responsabilidade socioambiental. CÓ D').
clause_of('c026_2024_main_00241','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',241,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','-X ES em especial, por sua responsabilidade socioambiental. CÓ D').
contract_source_location('doc_ocs_026_2024',241,pages([9])).
contract_provenance('c026_2024_main_00241','doc_ocs_026_2024',paragraphs([241])).
contract_provenance_page('c026_2024_main_00241','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00242','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro').
clause_of('c026_2024_main_00242','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',242,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro').
contract_source_location('doc_ocs_026_2024',242,pages([9])).
contract_provenance('c026_2024_main_00242','doc_ocs_026_2024',paragraphs([242])).
contract_provenance_page('c026_2024_main_00242','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00243','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','XX RG Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c026_2024_main_00243','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',243,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','XX RG Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_026_2024',243,pages([9])).
contract_provenance('c026_2024_main_00243','doc_ocs_026_2024',paragraphs([243])).
contract_provenance_page('c026_2024_main_00243','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00244','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','X').
clause_of('c026_2024_main_00244','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',244,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','X').
contract_source_location('doc_ocs_026_2024',244,pages([9])).
contract_provenance('c026_2024_main_00244','doc_ocs_026_2024',paragraphs([244])).
contract_provenance_page('c026_2024_main_00244','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00245','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, X B O qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou XX A').
clause_of('c026_2024_main_00245','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',245,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, X B O qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou XX A').
contract_source_location('doc_ocs_026_2024',245,pages([9])).
contract_provenance('c026_2024_main_00245','doc_ocs_026_2024',paragraphs([245])).
contract_provenance_page('c026_2024_main_00245','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00246','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','subcontratados, seus ou de suas controladas, de fazê-lo; .X 2. IN').
clause_of('c026_2024_main_00246','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',246,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','subcontratados, seus ou de suas controladas, de fazê-lo; .X 2. IN').
contract_source_location('doc_ocs_026_2024',246,pages([9])).
contract_provenance('c026_2024_main_00246','doc_ocs_026_2024',paragraphs([246])).
contract_provenance_page('c026_2024_main_00246','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00247','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; T').
clause_of('c026_2024_main_00247','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',247,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; T').
contract_source_location('doc_ocs_026_2024',247,pages([9])).
contract_provenance('c026_2024_main_00247','doc_ocs_026_2024',paragraphs([247])).
contract_provenance_page('c026_2024_main_00247','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00248','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de IS').
clause_of('c026_2024_main_00248','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',248,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de IS').
contract_source_location('doc_ocs_026_2024',248,pages([9])).
contract_provenance('c026_2024_main_00248','doc_ocs_026_2024',paragraphs([248])).
contract_provenance_page('c026_2024_main_00248','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00249','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, CR').
clause_of('c026_2024_main_00249','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',249,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, CR').
contract_source_location('doc_ocs_026_2024',249,pages([9])).
contract_provenance('c026_2024_main_00249','doc_ocs_026_2024',paragraphs([249])).
contract_provenance_page('c026_2024_main_00249','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00250','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','até o terceiro grau;').
clause_of('c026_2024_main_00250','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',250,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','até o terceiro grau;').
contract_source_location('doc_ocs_026_2024',250,pages([9])).
contract_provenance('c026_2024_main_00250','doc_ocs_026_2024',paragraphs([250])).
contract_provenance_page('c026_2024_main_00250','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00251','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa').
clause_of('c026_2024_main_00251','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',251,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa').
contract_source_location('doc_ocs_026_2024',251,pages([9])).
contract_provenance('c026_2024_main_00251','doc_ocs_026_2024',paragraphs([251])).
contract_provenance_page('c026_2024_main_00251','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00252','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','de Integridade do Sistema BNDES, assegurando-se de que seus representantes, LA').
clause_of('c026_2024_main_00252','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',252,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','de Integridade do Sistema BNDES, assegurando-se de que seus representantes, LA').
contract_source_location('doc_ocs_026_2024',252,pages([9])).
contract_provenance('c026_2024_main_00252','doc_ocs_026_2024',paragraphs([252])).
contract_provenance_page('c026_2024_main_00252','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00253','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles EL').
clause_of('c026_2024_main_00253','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',253,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles EL').
contract_source_location('doc_ocs_026_2024',253,pages([9])).
contract_provenance('c026_2024_main_00253','doc_ocs_026_2024',paragraphs([253])).
contract_provenance_page('c026_2024_main_00253','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00254','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','constantes;').
clause_of('c026_2024_main_00254','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',254,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','constantes;').
contract_source_location('doc_ocs_026_2024',254,pages([9])).
contract_provenance('c026_2024_main_00254','doc_ocs_026_2024',paragraphs([254])).
contract_provenance_page('c026_2024_main_00254','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00255','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de :5').
clause_of('c026_2024_main_00255','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',255,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de :5').
contract_source_location('doc_ocs_026_2024',255,pages([9])).
contract_provenance('c026_2024_main_00255','doc_ocs_026_2024',paragraphs([255])).
contract_provenance_page('c026_2024_main_00255','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00256','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','otimização de recursos, de redução de desperdícios e de redução da poluição; AB').
clause_of('c026_2024_main_00256','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',256,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','otimização de recursos, de redução de desperdícios e de redução da poluição; AB').
contract_source_location('doc_ocs_026_2024',256,pages([9])).
contract_provenance('c026_2024_main_00256','doc_ocs_026_2024',paragraphs([256])).
contract_provenance_page('c026_2024_main_00256','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00257','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para IS').
clause_of('c026_2024_main_00257','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',257,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para IS').
contract_source_location('doc_ocs_026_2024',257,pages([9])).
contract_provenance('c026_2024_main_00257','doc_ocs_026_2024',paragraphs([257])).
contract_provenance_page('c026_2024_main_00257','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00258','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','o tratamento da questão; e').
clause_of('c026_2024_main_00258','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',258,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','o tratamento da questão; e').
contract_source_location('doc_ocs_026_2024',258,pages([9])).
contract_provenance('c026_2024_main_00258','doc_ocs_026_2024',paragraphs([258])).
contract_provenance_page('c026_2024_main_00258','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00259','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção /2').
clause_of('c026_2024_main_00259','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',259,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção /2').
contract_source_location('doc_ocs_026_2024',259,pages([9])).
contract_provenance('c026_2024_main_00259','doc_ocs_026_2024',paragraphs([259])).
contract_provenance_page('c026_2024_main_00259','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00260','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','(nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, /0').
clause_of('c026_2024_main_00260','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',260,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','(nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, /0').
contract_source_location('doc_ocs_026_2024',260,pages([9])).
contract_provenance('c026_2024_main_00260','doc_ocs_026_2024',paragraphs([260])).
contract_provenance_page('c026_2024_main_00260','doc_ocs_026_2024',pages([9])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00261','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c026_2024_main_00261','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',261,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_026_2024',261,pages([10])).
contract_provenance('c026_2024_main_00261','doc_ocs_026_2024',paragraphs([261])).
contract_provenance_page('c026_2024_main_00261','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00262','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a').
clause_of('c026_2024_main_00262','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',262,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a').
contract_source_location('doc_ocs_026_2024',262,pages([10])).
contract_provenance('c026_2024_main_00262','doc_ocs_026_2024',paragraphs([262])).
contract_provenance_page('c026_2024_main_00262','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00263','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','A').
clause_of('c026_2024_main_00263','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',263,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','A').
contract_source_location('doc_ocs_026_2024',263,pages([10])).
contract_provenance('c026_2024_main_00263','doc_ocs_026_2024',paragraphs([263])).
contract_provenance_page('c026_2024_main_00263','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00264','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','U implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c026_2024_main_00264','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',264,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','U implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_026_2024',264,pages([10])).
contract_provenance('c026_2024_main_00264','doc_ocs_026_2024',paragraphs([264])).
contract_provenance_page('c026_2024_main_00264','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00265','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Q SI').
clause_of('c026_2024_main_00265','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',265,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Q SI').
contract_source_location('doc_ocs_026_2024',265,pages([10])).
contract_provenance('c026_2024_main_00265','doc_ocs_026_2024',paragraphs([265])).
contract_provenance_page('c026_2024_main_00265','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00266','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro').
clause_of('c026_2024_main_00266','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',266,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro').
contract_source_location('doc_ocs_026_2024',266,pages([10])).
contract_provenance('c026_2024_main_00266','doc_ocs_026_2024',paragraphs([266])).
contract_provenance_page('c026_2024_main_00266','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00267','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro').
clause_of('c026_2024_main_00267','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',267,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro').
contract_source_location('doc_ocs_026_2024',267,pages([10])).
contract_provenance('c026_2024_main_00267','doc_ocs_026_2024',paragraphs([267])).
contract_provenance_page('c026_2024_main_00267','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00268','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do').
clause_of('c026_2024_main_00268','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',268,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do').
contract_source_location('doc_ocs_026_2024',268,pages([10])).
contract_provenance('c026_2024_main_00268','doc_ocs_026_2024',paragraphs([268])).
contract_provenance_page('c026_2024_main_00268','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00269','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos').
clause_of('c026_2024_main_00269','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',269,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos').
contract_source_location('doc_ocs_026_2024',269,pages([10])).
contract_provenance('c026_2024_main_00269','doc_ocs_026_2024',paragraphs([269])).
contract_provenance_page('c026_2024_main_00269','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00270','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','E aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c026_2024_main_00270','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',270,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','E aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_026_2024',270,pages([10])).
contract_provenance('c026_2024_main_00270','doc_ocs_026_2024',paragraphs([270])).
contract_provenance_page('c026_2024_main_00270','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00271','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','-X ES CÓ').
clause_of('c026_2024_main_00271','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',271,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','-X ES CÓ').
contract_source_location('doc_ocs_026_2024',271,pages([10])).
contract_provenance('c026_2024_main_00271','doc_ocs_026_2024',paragraphs([271])).
contract_provenance_page('c026_2024_main_00271','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00272','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto D O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES,').
clause_of('c026_2024_main_00272','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',272,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto D O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES,').
contract_source_location('doc_ocs_026_2024',272,pages([10])).
contract_provenance('c026_2024_main_00272','doc_ocs_026_2024',paragraphs([272])).
contract_provenance_page('c026_2024_main_00272','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00273','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','XX RG bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao').
clause_of('c026_2024_main_00273','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',273,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','XX RG bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao').
contract_source_location('doc_ocs_026_2024',273,pages([10])).
contract_provenance('c026_2024_main_00273','doc_ocs_026_2024',paragraphs([273])).
contract_provenance_page('c026_2024_main_00273','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00274','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','X Gestor do Contrato.').
clause_of('c026_2024_main_00274','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',274,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','X Gestor do Contrato.').
contract_source_location('doc_ocs_026_2024',274,pages([10])).
contract_provenance('c026_2024_main_00274','doc_ocs_026_2024',paragraphs([274])).
contract_provenance_page('c026_2024_main_00274','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00275','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto X B O Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através XX A').
clause_of('c026_2024_main_00275','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',275,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto X B O Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através XX A').
contract_source_location('doc_ocs_026_2024',275,pages([10])).
contract_provenance('c026_2024_main_00275','doc_ocs_026_2024',paragraphs([275])).
contract_provenance_page('c026_2024_main_00275','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00276','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa .X 2. IN').
clause_of('c026_2024_main_00276','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',276,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa .X 2. IN').
contract_source_location('doc_ocs_026_2024',276,pages([10])).
contract_provenance('c026_2024_main_00276','doc_ocs_026_2024',paragraphs([276])).
contract_provenance_page('c026_2024_main_00276','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00277','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). T IS').
clause_of('c026_2024_main_00277','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',277,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). T IS').
contract_source_location('doc_ocs_026_2024',277,pages([10])).
contract_provenance('c026_2024_main_00277','doc_ocs_026_2024',paragraphs([277])).
contract_provenance_page('c026_2024_main_00277','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00278','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação CR').
clause_of('c026_2024_main_00278','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',278,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação CR').
contract_source_location('doc_ocs_026_2024',278,pages([10])).
contract_provenance('c026_2024_main_00278','doc_ocs_026_2024',paragraphs([278])).
contract_provenance_page('c026_2024_main_00278','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00279','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c026_2024_main_00279','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',279,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_026_2024',279,pages([10])).
contract_provenance('c026_2024_main_00279','doc_ocs_026_2024',paragraphs([279])).
contract_provenance_page('c026_2024_main_00279','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00280','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação LA').
clause_of('c026_2024_main_00280','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',280,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação LA').
contract_source_location('doc_ocs_026_2024',280,pages([10])).
contract_provenance('c026_2024_main_00280','doc_ocs_026_2024',paragraphs([280])).
contract_provenance_page('c026_2024_main_00280','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00281','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c026_2024_main_00281','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',281,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_026_2024',281,pages([10])).
contract_provenance('c026_2024_main_00281','doc_ocs_026_2024',paragraphs([281])).
contract_provenance_page('c026_2024_main_00281','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00282','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado EL').
clause_of('c026_2024_main_00282','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',282,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado EL').
contract_source_location('doc_ocs_026_2024',282,pages([10])).
contract_provenance('c026_2024_main_00282','doc_ocs_026_2024',paragraphs([282])).
contract_provenance_page('c026_2024_main_00282','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00283','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','por escrito;').
clause_of('c026_2024_main_00283','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',283,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','por escrito;').
contract_source_location('doc_ocs_026_2024',283,pages([10])).
contract_provenance('c026_2024_main_00283','doc_ocs_026_2024',paragraphs([283])).
contract_provenance_page('c026_2024_main_00283','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00284','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: :5').
clause_of('c026_2024_main_00284','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',284,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: :5').
contract_source_location('doc_ocs_026_2024',284,pages([10])).
contract_provenance('c026_2024_main_00284','doc_ocs_026_2024',paragraphs([284])).
contract_provenance_page('c026_2024_main_00284','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00285','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- AB').
clause_of('c026_2024_main_00285','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',285,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- AB').
contract_source_location('doc_ocs_026_2024',285,pages([10])).
contract_provenance('c026_2024_main_00285','doc_ocs_026_2024',paragraphs([285])).
contract_provenance_page('c026_2024_main_00285','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00286','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; IS').
clause_of('c026_2024_main_00286','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',286,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; IS').
contract_source_location('doc_ocs_026_2024',286,pages([10])).
contract_provenance('c026_2024_main_00286','doc_ocs_026_2024',paragraphs([286])).
contract_provenance_page('c026_2024_main_00286','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00287','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos').
clause_of('c026_2024_main_00287','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',287,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos').
contract_source_location('doc_ocs_026_2024',287,pages([10])).
contract_provenance('c026_2024_main_00287','doc_ocs_026_2024',paragraphs([287])).
contract_provenance_page('c026_2024_main_00287','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00288','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas /2').
clause_of('c026_2024_main_00288','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',288,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas /2').
contract_source_location('doc_ocs_026_2024',288,pages([10])).
contract_provenance('c026_2024_main_00288','doc_ocs_026_2024',paragraphs([288])).
contract_provenance_page('c026_2024_main_00288','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00289','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','informações; e /0').
clause_of('c026_2024_main_00289','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',289,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','informações; e /0').
contract_source_location('doc_ocs_026_2024',289,pages([10])).
contract_provenance('c026_2024_main_00289','doc_ocs_026_2024',paragraphs([289])).
contract_provenance_page('c026_2024_main_00289','doc_ocs_026_2024',pages([10])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00290','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c026_2024_main_00290','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',290,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_026_2024',290,pages([11])).
contract_provenance('c026_2024_main_00290','doc_ocs_026_2024',paragraphs([290])).
contract_provenance_page('c026_2024_main_00290','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00291','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material').
clause_of('c026_2024_main_00291','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',291,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material').
contract_source_location('doc_ocs_026_2024',291,pages([11])).
contract_provenance('c026_2024_main_00291','doc_ocs_026_2024',paragraphs([291])).
contract_provenance_page('c026_2024_main_00291','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00292','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','A').
clause_of('c026_2024_main_00292','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',292,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','A').
contract_source_location('doc_ocs_026_2024',292,pages([11])).
contract_provenance('c026_2024_main_00292','doc_ocs_026_2024',paragraphs([292])).
contract_provenance_page('c026_2024_main_00292','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00293','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','U de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
clause_of('c026_2024_main_00293','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',293,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','U de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
contract_source_location('doc_ocs_026_2024',293,pages([11])).
contract_provenance('c026_2024_main_00293','doc_ocs_026_2024',paragraphs([293])).
contract_provenance_page('c026_2024_main_00293','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00294','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Q seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação').
clause_of('c026_2024_main_00294','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',294,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Q seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação').
contract_source_location('doc_ocs_026_2024',294,pages([11])).
contract_provenance('c026_2024_main_00294','doc_ocs_026_2024',paragraphs([294])).
contract_provenance_page('c026_2024_main_00294','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00295','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','SI sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c026_2024_main_00295','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',295,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','SI sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_026_2024',295,pages([11])).
contract_provenance('c026_2024_main_00295','doc_ocs_026_2024',paragraphs([295])).
contract_provenance_page('c026_2024_main_00295','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00296','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I').
clause_of('c026_2024_main_00296','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',296,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I').
contract_source_location('doc_ocs_026_2024',296,pages([11])).
contract_provenance('c026_2024_main_00296','doc_ocs_026_2024',paragraphs([296])).
contract_provenance_page('c026_2024_main_00296','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00297','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade,').
clause_of('c026_2024_main_00297','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',297,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade,').
contract_source_location('doc_ocs_026_2024',297,pages([11])).
contract_provenance('c026_2024_main_00297','doc_ocs_026_2024',paragraphs([297])).
contract_provenance_page('c026_2024_main_00297','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00298','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','S BN P conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para').
clause_of('c026_2024_main_00298','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',298,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','S BN P conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para').
contract_source_location('doc_ocs_026_2024',298,pages([11])).
contract_provenance('c026_2024_main_00298','doc_ocs_026_2024',paragraphs([298])).
contract_provenance_page('c026_2024_main_00298','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00299','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','DE Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações').
clause_of('c026_2024_main_00299','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',299,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','DE Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações').
contract_source_location('doc_ocs_026_2024',299,pages([11])).
contract_provenance('c026_2024_main_00299','doc_ocs_026_2024',paragraphs([299])).
contract_provenance_page('c026_2024_main_00299','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00300','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','E sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c026_2024_main_00300','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',300,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','E sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_026_2024',300,pages([11])).
contract_provenance('c026_2024_main_00300','doc_ocs_026_2024',paragraphs([300])).
contract_provenance_page('c026_2024_main_00300','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00301','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','-X ES').
clause_of('c026_2024_main_00301','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',301,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','-X ES').
contract_source_location('doc_ocs_026_2024',301,pages([11])).
contract_provenance('c026_2024_main_00301','doc_ocs_026_2024',paragraphs([301])).
contract_provenance_page('c026_2024_main_00301','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00302','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante CÓ D Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c026_2024_main_00302','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',302,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante CÓ D Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_026_2024',302,pages([11])).
contract_provenance('c026_2024_main_00302','doc_ocs_026_2024',paragraphs([302])).
contract_provenance_page('c026_2024_main_00302','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00303','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','XX RG X').
clause_of('c026_2024_main_00303','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',303,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','XX RG X').
contract_source_location('doc_ocs_026_2024',303,pages([11])).
contract_provenance('c026_2024_main_00303','doc_ocs_026_2024',paragraphs([303])).
contract_provenance_page('c026_2024_main_00303','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00304','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X B O As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: XX A').
clause_of('c026_2024_main_00304','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',304,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X B O As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: XX A').
contract_source_location('doc_ocs_026_2024',304,pages([11])).
contract_provenance('c026_2024_main_00304','doc_ocs_026_2024',paragraphs([304])).
contract_provenance_page('c026_2024_main_00304','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00305','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser .X 2. IN').
clause_of('c026_2024_main_00305','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',305,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser .X 2. IN').
contract_source_location('doc_ocs_026_2024',305,pages([11])).
contract_provenance('c026_2024_main_00305','doc_ocs_026_2024',paragraphs([305])).
contract_provenance_page('c026_2024_main_00305','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00306','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos T').
clause_of('c026_2024_main_00306','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',306,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos T').
contract_source_location('doc_ocs_026_2024',306,pages([11])).
contract_provenance('c026_2024_main_00306','doc_ocs_026_2024',paragraphs([306])).
contract_provenance_page('c026_2024_main_00306','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00307','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','legítimos, específicos, explícitos e informados ao titular; IS').
clause_of('c026_2024_main_00307','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',307,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','legítimos, específicos, explícitos e informados ao titular; IS').
contract_source_location('doc_ocs_026_2024',307,pages([11])).
contract_provenance('c026_2024_main_00307','doc_ocs_026_2024',paragraphs([307])).
contract_provenance_page('c026_2024_main_00307','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00308','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou CR').
clause_of('c026_2024_main_00308','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',308,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou CR').
contract_source_location('doc_ocs_026_2024',308,pages([11])).
contract_provenance('c026_2024_main_00308','doc_ocs_026_2024',paragraphs([308])).
contract_provenance_page('c026_2024_main_00308','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00309','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o').
clause_of('c026_2024_main_00309','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',309,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o').
contract_source_location('doc_ocs_026_2024',309,pages([11])).
contract_provenance('c026_2024_main_00309','doc_ocs_026_2024',paragraphs([309])).
contract_provenance_page('c026_2024_main_00309','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00310','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a LA').
clause_of('c026_2024_main_00310','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',310,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a LA').
contract_source_location('doc_ocs_026_2024',310,pages([11])).
contract_provenance('c026_2024_main_00310','doc_ocs_026_2024',paragraphs([310])).
contract_provenance_page('c026_2024_main_00310','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00311','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao EL').
clause_of('c026_2024_main_00311','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',311,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao EL').
contract_source_location('doc_ocs_026_2024',311,pages([11])).
contract_provenance('c026_2024_main_00311','doc_ocs_026_2024',paragraphs([311])).
contract_provenance_page('c026_2024_main_00311','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00312','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','tratamento de dados pessoais;').
clause_of('c026_2024_main_00312','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',312,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','tratamento de dados pessoais;').
contract_source_location('doc_ocs_026_2024',312,pages([11])).
contract_provenance('c026_2024_main_00312','doc_ocs_026_2024',paragraphs([312])).
contract_provenance_page('c026_2024_main_00312','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00313','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para :5').
clause_of('c026_2024_main_00313','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',313,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para :5').
contract_source_location('doc_ocs_026_2024',313,pages([11])).
contract_provenance('c026_2024_main_00313','doc_ocs_026_2024',paragraphs([313])).
contract_provenance_page('c026_2024_main_00313','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00314','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de suas obrigações legais ou para atendimento de suas próprias AB').
clause_of('c026_2024_main_00314','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',314,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de suas obrigações legais ou para atendimento de suas próprias AB').
contract_source_location('doc_ocs_026_2024',314,pages([11])).
contract_provenance('c026_2024_main_00314','doc_ocs_026_2024',paragraphs([314])).
contract_provenance_page('c026_2024_main_00314','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00315','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; IS').
clause_of('c026_2024_main_00315','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',315,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; IS').
contract_source_location('doc_ocs_026_2024',315,pages([11])).
contract_provenance('c026_2024_main_00315','doc_ocs_026_2024',paragraphs([315])).
contract_provenance_page('c026_2024_main_00315','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00316','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes,').
clause_of('c026_2024_main_00316','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',316,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes,').
contract_source_location('doc_ocs_026_2024',316,pages([11])).
contract_provenance('c026_2024_main_00316','doc_ocs_026_2024',paragraphs([316])).
contract_provenance_page('c026_2024_main_00316','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00317','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros /2').
clause_of('c026_2024_main_00317','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',317,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros /2').
contract_source_location('doc_ocs_026_2024',317,pages([11])).
contract_provenance('c026_2024_main_00317','doc_ocs_026_2024',paragraphs([317])).
contract_provenance_page('c026_2024_main_00317','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00318','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial,').
clause_of('c026_2024_main_00318','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',318,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial,').
contract_source_location('doc_ocs_026_2024',318,pages([11])).
contract_provenance('c026_2024_main_00318','doc_ocs_026_2024',paragraphs([318])).
contract_provenance_page('c026_2024_main_00318','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00319','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','observando-se as medidas legalmente previstas para tanto; /0').
clause_of('c026_2024_main_00319','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',319,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','observando-se as medidas legalmente previstas para tanto; /0').
contract_source_location('doc_ocs_026_2024',319,pages([11])).
contract_provenance('c026_2024_main_00319','doc_ocs_026_2024',paragraphs([319])).
contract_provenance_page('c026_2024_main_00319','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00320','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c026_2024_main_00320','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',320,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_026_2024',320,pages([12])).
contract_provenance('c026_2024_main_00320','doc_ocs_026_2024',paragraphs([320])).
contract_provenance_page('c026_2024_main_00320','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00321','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','A').
clause_of('c026_2024_main_00321','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',321,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','A').
contract_source_location('doc_ocs_026_2024',321,pages([12])).
contract_provenance('c026_2024_main_00321','doc_ocs_026_2024',paragraphs([321])).
contract_provenance_page('c026_2024_main_00321','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00322','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','U VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive').
clause_of('c026_2024_main_00322','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',322,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','U VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive').
contract_source_location('doc_ocs_026_2024',322,pages([12])).
contract_provenance('c026_2024_main_00322','doc_ocs_026_2024',paragraphs([322])).
contract_provenance_page('c026_2024_main_00322','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00323','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Q quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes').
clause_of('c026_2024_main_00323','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',323,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Q quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes').
contract_source_location('doc_ocs_026_2024',323,pages([12])).
contract_provenance('c026_2024_main_00323','doc_ocs_026_2024',paragraphs([323])).
contract_provenance_page('c026_2024_main_00323','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00324','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','SI de segurança da informação;').
clause_of('c026_2024_main_00324','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',324,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','SI de segurança da informação;').
contract_source_location('doc_ocs_026_2024',324,pages([12])).
contract_provenance('c026_2024_main_00324','doc_ocs_026_2024',paragraphs([324])).
contract_provenance_page('c026_2024_main_00324','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00325','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores').
clause_of('c026_2024_main_00325','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',325,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores').
contract_source_location('doc_ocs_026_2024',325,pages([12])).
contract_provenance('c026_2024_main_00325','doc_ocs_026_2024',paragraphs([325])).
contract_provenance_page('c026_2024_main_00325','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00326','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S BN P de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo').
clause_of('c026_2024_main_00326','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',326,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S BN P de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo').
contract_source_location('doc_ocs_026_2024',326,pages([12])).
contract_provenance('c026_2024_main_00326','doc_ocs_026_2024',paragraphs([326])).
contract_provenance_page('c026_2024_main_00326','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00327','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais,').
clause_of('c026_2024_main_00327','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',327,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais,').
contract_source_location('doc_ocs_026_2024',327,pages([12])).
contract_provenance('c026_2024_main_00327','doc_ocs_026_2024',paragraphs([327])).
contract_provenance_page('c026_2024_main_00327','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00328','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','E bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
clause_of('c026_2024_main_00328','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',328,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','E bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados;').
contract_source_location('doc_ocs_026_2024',328,pages([12])).
contract_provenance('c026_2024_main_00328','doc_ocs_026_2024',paragraphs([328])).
contract_provenance_page('c026_2024_main_00328','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00329','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','-X ES IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de CÓ D eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de').
clause_of('c026_2024_main_00329','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',329,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','-X ES IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de CÓ D eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de').
contract_source_location('doc_ocs_026_2024',329,pages([12])).
contract_provenance('c026_2024_main_00329','doc_ocs_026_2024',paragraphs([329])).
contract_provenance_page('c026_2024_main_00329','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00330','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XX RG Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que').
clause_of('c026_2024_main_00330','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',330,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XX RG Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que').
contract_source_location('doc_ocs_026_2024',330,pages([12])).
contract_provenance('c026_2024_main_00330','doc_ocs_026_2024',paragraphs([330])).
contract_provenance_page('c026_2024_main_00330','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00331','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações X B O recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para XX A').
clause_of('c026_2024_main_00331','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',331,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações X B O recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para XX A').
contract_source_location('doc_ocs_026_2024',331,pages([12])).
contract_provenance('c026_2024_main_00331','doc_ocs_026_2024',paragraphs([331])).
contract_provenance_page('c026_2024_main_00331','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00332','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','o adequado endereçamento das demandas; .X 2. IN').
clause_of('c026_2024_main_00332','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',332,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','o adequado endereçamento das demandas; .X 2. IN').
contract_source_location('doc_ocs_026_2024',332,pages([12])).
contract_provenance('c026_2024_main_00332','doc_ocs_026_2024',paragraphs([332])).
contract_provenance_page('c026_2024_main_00332','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00333','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que T').
clause_of('c026_2024_main_00333','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',333,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que T').
contract_source_location('doc_ocs_026_2024',333,pages([12])).
contract_provenance('c026_2024_main_00333','doc_ocs_026_2024',paragraphs([333])).
contract_provenance_page('c026_2024_main_00333','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00334','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','solicitado pelo BNDES, as informações necessárias à produção do Relatório de IS').
clause_of('c026_2024_main_00334','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',334,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','solicitado pelo BNDES, as informações necessárias à produção do Relatório de IS').
contract_source_location('doc_ocs_026_2024',334,pages([12])).
contract_provenance('c026_2024_main_00334','doc_ocs_026_2024',paragraphs([334])).
contract_provenance_page('c026_2024_main_00334','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00335','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; CR').
clause_of('c026_2024_main_00335','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',335,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; CR').
contract_source_location('doc_ocs_026_2024',335,pages([12])).
contract_provenance('c026_2024_main_00335','doc_ocs_026_2024',paragraphs([335])).
contract_provenance_page('c026_2024_main_00335','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00336','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências').
clause_of('c026_2024_main_00336','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',336,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências').
contract_source_location('doc_ocs_026_2024',336,pages([12])).
contract_provenance('c026_2024_main_00336','doc_ocs_026_2024',paragraphs([336])).
contract_provenance_page('c026_2024_main_00336','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00337','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO LA').
clause_of('c026_2024_main_00337','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',337,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO LA').
contract_source_location('doc_ocs_026_2024',337,pages([12])).
contract_provenance('c026_2024_main_00337','doc_ocs_026_2024',paragraphs([337])).
contract_provenance_page('c026_2024_main_00337','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00338','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; EL').
clause_of('c026_2024_main_00338','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',338,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; EL').
contract_source_location('doc_ocs_026_2024',338,pages([12])).
contract_provenance('c026_2024_main_00338','doc_ocs_026_2024',paragraphs([338])).
contract_provenance_page('c026_2024_main_00338','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00339','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de').
clause_of('c026_2024_main_00339','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',339,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de').
contract_source_location('doc_ocs_026_2024',339,pages([12])).
contract_provenance('c026_2024_main_00339','doc_ocs_026_2024',paragraphs([339])).
contract_provenance_page('c026_2024_main_00339','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00340','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações todo e qualquer dado pessoal que tenha tido acesso em razão da :5').
clause_of('c026_2024_main_00340','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',340,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações todo e qualquer dado pessoal que tenha tido acesso em razão da :5').
contract_source_location('doc_ocs_026_2024',340,pages([12])).
contract_provenance('c026_2024_main_00340','doc_ocs_026_2024',paragraphs([340])).
contract_provenance_page('c026_2024_main_00340','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00341','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o AB').
clause_of('c026_2024_main_00341','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',341,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o AB').
contract_source_location('doc_ocs_026_2024',341,pages([12])).
contract_provenance('c026_2024_main_00341','doc_ocs_026_2024',paragraphs([341])).
contract_provenance_page('c026_2024_main_00341','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00342','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de obrigação legal. IS').
clause_of('c026_2024_main_00342','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',342,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de obrigação legal. IS').
contract_source_location('doc_ocs_026_2024',342,pages([12])).
contract_provenance('c026_2024_main_00342','doc_ocs_026_2024',paragraphs([342])).
contract_provenance_page('c026_2024_main_00342','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00343','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro').
clause_of('c026_2024_main_00343','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',343,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro').
contract_source_location('doc_ocs_026_2024',343,pages([12])).
contract_provenance('c026_2024_main_00343','doc_ocs_026_2024',paragraphs([343])).
contract_provenance_page('c026_2024_main_00343','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00344','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no /2').
clause_of('c026_2024_main_00344','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',344,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no /2').
contract_source_location('doc_ocs_026_2024',344,pages([12])).
contract_provenance('c026_2024_main_00344','doc_ocs_026_2024',paragraphs([344])).
contract_provenance_page('c026_2024_main_00344','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00345','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador').
clause_of('c026_2024_main_00345','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',345,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador').
contract_source_location('doc_ocs_026_2024',345,pages([12])).
contract_provenance('c026_2024_main_00345','doc_ocs_026_2024',paragraphs([345])).
contract_provenance_page('c026_2024_main_00345','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00346','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas /0').
clause_of('c026_2024_main_00346','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',346,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas /0').
contract_source_location('doc_ocs_026_2024',346,pages([12])).
contract_provenance('c026_2024_main_00346','doc_ocs_026_2024',paragraphs([346])).
contract_provenance_page('c026_2024_main_00346','doc_ocs_026_2024',pages([12])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00347','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c026_2024_main_00347','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',347,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_026_2024',347,pages([13])).
contract_provenance('c026_2024_main_00347','doc_ocs_026_2024',paragraphs([347])).
contract_provenance_page('c026_2024_main_00347','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00348','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','A').
clause_of('c026_2024_main_00348','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',348,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','A').
contract_source_location('doc_ocs_026_2024',348,pages([13])).
contract_provenance('c026_2024_main_00348','doc_ocs_026_2024',paragraphs([348])).
contract_provenance_page('c026_2024_main_00348','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00349','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','U').
clause_of('c026_2024_main_00349','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',349,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','U').
contract_source_location('doc_ocs_026_2024',349,pages([13])).
contract_provenance('c026_2024_main_00349','doc_ocs_026_2024',paragraphs([349])).
contract_provenance_page('c026_2024_main_00349','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00350','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO,').
clause_of('c026_2024_main_00350','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',350,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO,').
contract_source_location('doc_ocs_026_2024',350,pages([13])).
contract_provenance('c026_2024_main_00350','doc_ocs_026_2024',paragraphs([350])).
contract_provenance_page('c026_2024_main_00350','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00351','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Q cabendo definir individualmente as bases legais apropriadas e diretrizes para as').
clause_of('c026_2024_main_00351','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',351,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Q cabendo definir individualmente as bases legais apropriadas e diretrizes para as').
contract_source_location('doc_ocs_026_2024',351,pages([13])).
contract_provenance('c026_2024_main_00351','doc_ocs_026_2024',paragraphs([351])).
contract_provenance_page('c026_2024_main_00351','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00352','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','SI operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
clause_of('c026_2024_main_00352','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',352,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','SI operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
contract_source_location('doc_ocs_026_2024',352,pages([13])).
contract_provenance('c026_2024_main_00352','doc_ocs_026_2024',paragraphs([352])).
contract_provenance_page('c026_2024_main_00352','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00353','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I coletar diretamente junto aos respectivos titulares, desde que essa operação de').
clause_of('c026_2024_main_00353','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',353,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I coletar diretamente junto aos respectivos titulares, desde que essa operação de').
contract_source_location('doc_ocs_026_2024',353,pages([13])).
contract_provenance('c026_2024_main_00353','doc_ocs_026_2024',paragraphs([353])).
contract_provenance_page('c026_2024_main_00353','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00354','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S BN P tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
clause_of('c026_2024_main_00354','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',354,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S BN P tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
contract_source_location('doc_ocs_026_2024',354,pages([13])).
contract_provenance('c026_2024_main_00354','doc_ocs_026_2024',paragraphs([354])).
contract_provenance_page('c026_2024_main_00354','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00355','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou').
clause_of('c026_2024_main_00355','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',355,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou').
contract_source_location('doc_ocs_026_2024',355,pages([13])).
contract_provenance('c026_2024_main_00355','doc_ocs_026_2024',paragraphs([355])).
contract_provenance_page('c026_2024_main_00355','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00356','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','E prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c026_2024_main_00356','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',356,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','E prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_026_2024',356,pages([13])).
contract_provenance('c026_2024_main_00356','doc_ocs_026_2024',paragraphs([356])).
contract_provenance_page('c026_2024_main_00356','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00357','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','-X ES').
clause_of('c026_2024_main_00357','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',357,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','-X ES').
contract_source_location('doc_ocs_026_2024',357,pages([13])).
contract_provenance('c026_2024_main_00357','doc_ocs_026_2024',paragraphs([357])).
contract_provenance_page('c026_2024_main_00357','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00358','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro CÓ D Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a').
clause_of('c026_2024_main_00358','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',358,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro CÓ D Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a').
contract_source_location('doc_ocs_026_2024',358,pages([13])).
contract_provenance('c026_2024_main_00358','doc_ocs_026_2024',paragraphs([358])).
contract_provenance_page('c026_2024_main_00358','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00359','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XX RG sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa,').
clause_of('c026_2024_main_00359','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',359,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XX RG sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa,').
contract_source_location('doc_ocs_026_2024',359,pages([13])).
contract_provenance('c026_2024_main_00359','doc_ocs_026_2024',paragraphs([359])).
contract_provenance_page('c026_2024_main_00359','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00360','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X descumprimento de regras previstas na legislação de proteção à privacidade e dados X B O pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c026_2024_main_00360','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',360,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X descumprimento de regras previstas na legislação de proteção à privacidade e dados X B O pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_026_2024',360,pages([13])).
contract_provenance('c026_2024_main_00360','doc_ocs_026_2024',paragraphs([360])).
contract_provenance_page('c026_2024_main_00360','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00361','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do XX A').
clause_of('c026_2024_main_00361','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',361,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do XX A').
contract_source_location('doc_ocs_026_2024',361,pages([13])).
contract_provenance('c026_2024_main_00361','doc_ocs_026_2024',paragraphs([361])).
contract_provenance_page('c026_2024_main_00361','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00362','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, .X 2. IN').
clause_of('c026_2024_main_00362','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',362,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, .X 2. IN').
contract_source_location('doc_ocs_026_2024',362,pages([13])).
contract_provenance('c026_2024_main_00362','doc_ocs_026_2024',paragraphs([362])).
contract_provenance_page('c026_2024_main_00362','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00363','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição T').
clause_of('c026_2024_main_00363','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',363,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição T').
contract_source_location('doc_ocs_026_2024',363,pages([13])).
contract_provenance('c026_2024_main_00363','doc_ocs_026_2024',paragraphs([363])).
contract_provenance_page('c026_2024_main_00363','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00364','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para participação na licitação e para contratação, para tratamento pelo BNDES, na IS').
clause_of('c026_2024_main_00364','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',364,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para participação na licitação e para contratação, para tratamento pelo BNDES, na IS').
contract_source_location('doc_ocs_026_2024',364,pages([13])).
contract_provenance('c026_2024_main_00364','doc_ocs_026_2024',paragraphs([364])).
contract_provenance_page('c026_2024_main_00364','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00365','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. CR').
clause_of('c026_2024_main_00365','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',365,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. CR').
contract_source_location('doc_ocs_026_2024',365,pages([13])).
contract_provenance('c026_2024_main_00365','doc_ocs_026_2024',paragraphs([365])).
contract_provenance_page('c026_2024_main_00365','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00366','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados').
clause_of('c026_2024_main_00366','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',366,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados').
contract_source_location('doc_ocs_026_2024',366,pages([13])).
contract_provenance('c026_2024_main_00366','doc_ocs_026_2024',paragraphs([366])).
contract_provenance_page('c026_2024_main_00366','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00367','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','pessoais expressamente contidos nos documentos decorrentes do procedimento de LA').
clause_of('c026_2024_main_00367','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',367,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','pessoais expressamente contidos nos documentos decorrentes do procedimento de LA').
contract_source_location('doc_ocs_026_2024',367,pages([13])).
contract_provenance('c026_2024_main_00367','doc_ocs_026_2024',paragraphs([367])).
contract_provenance_page('c026_2024_main_00367','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00368','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº EL').
clause_of('c026_2024_main_00368','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',368,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº EL').
contract_source_location('doc_ocs_026_2024',368,pages([13])).
contract_provenance('c026_2024_main_00368','doc_ocs_026_2024',paragraphs([368])).
contract_provenance_page('c026_2024_main_00368','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00369','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','12.527/ 2011 (Lei de Acesso à Informação). :5').
clause_of('c026_2024_main_00369','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',369,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','12.527/ 2011 (Lei de Acesso à Informação). :5').
contract_source_location('doc_ocs_026_2024',369,pages([13])).
contract_provenance('c026_2024_main_00369','doc_ocs_026_2024',paragraphs([369])).
contract_provenance_page('c026_2024_main_00369','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00370','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto AB').
clause_of('c026_2024_main_00370','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',370,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto AB').
contract_source_location('doc_ocs_026_2024',370,pages([13])).
contract_provenance('c026_2024_main_00370','doc_ocs_026_2024',paragraphs([370])).
contract_provenance_page('c026_2024_main_00370','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00371','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem IS').
clause_of('c026_2024_main_00371','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',371,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem IS').
contract_source_location('doc_ocs_026_2024',371,pages([13])).
contract_provenance('c026_2024_main_00371','doc_ocs_026_2024',paragraphs([371])).
contract_provenance_page('c026_2024_main_00371','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00372','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','como informar aos titulares dos dados pessoais mencionados no presente instrumento,').
clause_of('c026_2024_main_00372','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',372,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','como informar aos titulares dos dados pessoais mencionados no presente instrumento,').
contract_source_location('doc_ocs_026_2024',372,pages([13])).
contract_provenance('c026_2024_main_00372','doc_ocs_026_2024',paragraphs([372])).
contract_provenance_page('c026_2024_main_00372','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00373','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para as finalidades descritas no parágrafo acima. 1 /2 /0').
clause_of('c026_2024_main_00373','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',373,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para as finalidades descritas no parágrafo acima. 1 /2 /0').
contract_source_location('doc_ocs_026_2024',373,pages([13])).
contract_provenance('c026_2024_main_00373','doc_ocs_026_2024',paragraphs([373])).
contract_provenance_page('c026_2024_main_00373','doc_ocs_026_2024',pages([13])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00374','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c026_2024_main_00374','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',374,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_026_2024',374,pages([14])).
contract_provenance('c026_2024_main_00374','doc_ocs_026_2024',paragraphs([374])).
contract_provenance_page('c026_2024_main_00374','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00375','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas').
clause_of('c026_2024_main_00375','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',375,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas').
contract_source_location('doc_ocs_026_2024',375,pages([14])).
contract_provenance('c026_2024_main_00375','doc_ocs_026_2024',paragraphs([375])).
contract_provenance_page('c026_2024_main_00375','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00376','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','A').
clause_of('c026_2024_main_00376','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',376,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','A').
contract_source_location('doc_ocs_026_2024',376,pages([14])).
contract_provenance('c026_2024_main_00376','doc_ocs_026_2024',paragraphs([376])).
contract_provenance_page('c026_2024_main_00376','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00377','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','U neste Contrato;').
clause_of('c026_2024_main_00377','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',377,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','U neste Contrato;').
contract_source_location('doc_ocs_026_2024',377,pages([14])).
contract_provenance('c026_2024_main_00377','doc_ocs_026_2024',paragraphs([377])).
contract_provenance_page('c026_2024_main_00377','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00378','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente').
clause_of('c026_2024_main_00378','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',378,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente').
contract_source_location('doc_ocs_026_2024',378,pages([14])).
contract_provenance('c026_2024_main_00378','doc_ocs_026_2024',paragraphs([378])).
contract_provenance_page('c026_2024_main_00378','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00379','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Q exerce a função de Coordenador de Serviço da ATI/DESET/GINF, ou seu substituto, a').
clause_of('c026_2024_main_00379','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',379,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Q exerce a função de Coordenador de Serviço da ATI/DESET/GINF, ou seu substituto, a').
contract_source_location('doc_ocs_026_2024',379,pages([14])).
contract_provenance('c026_2024_main_00379','doc_ocs_026_2024',paragraphs([379])).
contract_provenance_page('c026_2024_main_00379','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00380','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','SI quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
clause_of('c026_2024_main_00380','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',380,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','SI quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
contract_source_location('doc_ocs_026_2024',380,pages([14])).
contract_provenance('c026_2024_main_00380','doc_ocs_026_2024',paragraphs([380])).
contract_provenance_page('c026_2024_main_00380','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00381','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I serviços, bem como a liquidação da despesa e o atestado de cumprimento das').
clause_of('c026_2024_main_00381','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',381,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I serviços, bem como a liquidação da despesa e o atestado de cumprimento das').
contract_source_location('doc_ocs_026_2024',381,pages([14])).
contract_provenance('c026_2024_main_00381','doc_ocs_026_2024',paragraphs([381])).
contract_provenance_page('c026_2024_main_00381','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00382','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','S BN P obrigações assumidas;').
clause_of('c026_2024_main_00382','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',382,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','S BN P obrigações assumidas;').
contract_source_location('doc_ocs_026_2024',382,pages([14])).
contract_provenance('c026_2024_main_00382','doc_ocs_026_2024',paragraphs([382])).
contract_provenance_page('c026_2024_main_00382','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00383','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','DE').
clause_of('c026_2024_main_00383','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',383,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','DE').
contract_source_location('doc_ocs_026_2024',383,pages([14])).
contract_provenance('c026_2024_main_00383','doc_ocs_026_2024',paragraphs([383])).
contract_provenance_page('c026_2024_main_00383','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00384','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro').
clause_of('c026_2024_main_00384','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',384,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro').
contract_source_location('doc_ocs_026_2024',384,pages([14])).
contract_provenance('c026_2024_main_00384','doc_ocs_026_2024',paragraphs([384])).
contract_provenance_page('c026_2024_main_00384','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00385','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','E profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c026_2024_main_00385','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',385,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','E profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_026_2024',385,pages([14])).
contract_provenance('c026_2024_main_00385','doc_ocs_026_2024',paragraphs([385])).
contract_provenance_page('c026_2024_main_00385','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00386','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no').
clause_of('c026_2024_main_00386','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',386,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no').
contract_source_location('doc_ocs_026_2024',386,pages([14])).
contract_provenance('c026_2024_main_00386','doc_ocs_026_2024',paragraphs([386])).
contract_provenance_page('c026_2024_main_00386','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00387','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','-X ES acompanhamento, na fiscalização e na avaliação da execução do objeto; CÓ D').
clause_of('c026_2024_main_00387','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',387,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','-X ES acompanhamento, na fiscalização e na avaliação da execução do objeto; CÓ D').
contract_source_location('doc_ocs_026_2024',387,pages([14])).
contract_provenance('c026_2024_main_00387','doc_ocs_026_2024',paragraphs([387])).
contract_provenance_page('c026_2024_main_00387','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00388','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema').
clause_of('c026_2024_main_00388','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',388,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema').
contract_source_location('doc_ocs_026_2024',388,pages([14])).
contract_provenance('c026_2024_main_00388','doc_ocs_026_2024',paragraphs([388])).
contract_provenance_page('c026_2024_main_00388','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00389','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','XX RG BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c026_2024_main_00389','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',389,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','XX RG BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_026_2024',389,pages([14])).
contract_provenance('c026_2024_main_00389','doc_ocs_026_2024',paragraphs([389])).
contract_provenance_page('c026_2024_main_00389','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00390','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita').
clause_of('c026_2024_main_00390','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',390,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita').
contract_source_location('doc_ocs_026_2024',390,pages([14])).
contract_provenance('c026_2024_main_00390','doc_ocs_026_2024',paragraphs([390])).
contract_provenance_page('c026_2024_main_00390','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00391','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','X execução dos serviços objeto deste Contrato; e').
clause_of('c026_2024_main_00391','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',391,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','X execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_026_2024',391,pages([14])).
contract_provenance('c026_2024_main_00391','doc_ocs_026_2024',paragraphs([391])).
contract_provenance_page('c026_2024_main_00391','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00392','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: O a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao X B Contrato; b) a abertura de procedimento administrativo para a apuração de condutas XX A').
clause_of('c026_2024_main_00392','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',392,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: O a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao X B Contrato; b) a abertura de procedimento administrativo para a apuração de condutas XX A').
contract_source_location('doc_ocs_026_2024',392,pages([14])).
contract_provenance('c026_2024_main_00392','doc_ocs_026_2024',paragraphs([392])).
contract_provenance_page('c026_2024_main_00392','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00393','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e .X 2. IN').
clause_of('c026_2024_main_00393','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',393,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e .X 2. IN').
contract_source_location('doc_ocs_026_2024',393,pages([14])).
contract_provenance('c026_2024_main_00393','doc_ocs_026_2024',paragraphs([393])).
contract_provenance_page('c026_2024_main_00393','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00394','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','c) a aplicação de eventual penalidade, nos termos deste Contrato. T IS').
clause_of('c026_2024_main_00394','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',394,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','c) a aplicação de eventual penalidade, nos termos deste Contrato. T IS').
contract_source_location('doc_ocs_026_2024',394,pages([14])).
contract_provenance('c026_2024_main_00394','doc_ocs_026_2024',paragraphs([394])).
contract_provenance_page('c026_2024_main_00394','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00395','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE CR').
clause_of('c026_2024_main_00395','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',395,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE CR').
contract_source_location('doc_ocs_026_2024',395,pages([14])).
contract_provenance('c026_2024_main_00395','doc_ocs_026_2024',paragraphs([395])).
contract_provenance_page('c026_2024_main_00395','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00396','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
clause_of('c026_2024_main_00396','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',396,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
contract_source_location('doc_ocs_026_2024',396,pages([14])).
contract_provenance('c026_2024_main_00396','doc_ocs_026_2024',paragraphs([396])).
contract_provenance_page('c026_2024_main_00396','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00397','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou LA').
clause_of('c026_2024_main_00397','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',397,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou LA').
contract_source_location('doc_ocs_026_2024',397,pages([14])).
contract_provenance('c026_2024_main_00397','doc_ocs_026_2024',paragraphs([397])).
contract_provenance_page('c026_2024_main_00397','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00398','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença EL').
clause_of('c026_2024_main_00398','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',398,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença EL').
contract_source_location('doc_ocs_026_2024',398,pages([14])).
contract_provenance('c026_2024_main_00398','doc_ocs_026_2024',paragraphs([398])).
contract_provenance_page('c026_2024_main_00398','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00399','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se').
clause_of('c026_2024_main_00399','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',399,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se').
contract_source_location('doc_ocs_026_2024',399,pages([14])).
contract_provenance('c026_2024_main_00399','doc_ocs_026_2024',paragraphs([399])).
contract_provenance_page('c026_2024_main_00399','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00400','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime :5').
clause_of('c026_2024_main_00400','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',400,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime :5').
contract_source_location('doc_ocs_026_2024',400,pages([14])).
contract_provenance('c026_2024_main_00400','doc_ocs_026_2024',paragraphs([400])).
contract_provenance_page('c026_2024_main_00400','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00401','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','contra o meio ambiente. AB').
clause_of('c026_2024_main_00401','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',401,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','contra o meio ambiente. AB').
contract_source_location('doc_ocs_026_2024',401,pages([14])).
contract_provenance('c026_2024_main_00401','doc_ocs_026_2024',paragraphs([401])).
contract_provenance_page('c026_2024_main_00401','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00402','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro IS').
clause_of('c026_2024_main_00402','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',402,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro IS').
contract_source_location('doc_ocs_026_2024',402,pages([14])).
contract_provenance('c026_2024_main_00402','doc_ocs_026_2024',paragraphs([402])).
contract_provenance_page('c026_2024_main_00402','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00403','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos').
clause_of('c026_2024_main_00403','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',403,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos').
contract_source_location('doc_ocs_026_2024',403,pages([14])).
contract_provenance('c026_2024_main_00403','doc_ocs_026_2024',paragraphs([403])).
contract_provenance_page('c026_2024_main_00403','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00404','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou /2').
clause_of('c026_2024_main_00404','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',404,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou /2').
contract_source_location('doc_ocs_026_2024',404,pages([14])).
contract_provenance('c026_2024_main_00404','doc_ocs_026_2024',paragraphs([404])).
contract_provenance_page('c026_2024_main_00404','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00405','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. /0').
clause_of('c026_2024_main_00405','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',405,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. /0').
contract_source_location('doc_ocs_026_2024',405,pages([14])).
contract_provenance('c026_2024_main_00405','doc_ocs_026_2024',paragraphs([405])).
contract_provenance_page('c026_2024_main_00405','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00406','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios').
clause_of('c026_2024_main_00406','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',406,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios').
contract_source_location('doc_ocs_026_2024',406,pages([15])).
contract_provenance('c026_2024_main_00406','doc_ocs_026_2024',paragraphs([406])).
contract_provenance_page('c026_2024_main_00406','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00407','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','A').
clause_of('c026_2024_main_00407','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',407,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','A').
contract_source_location('doc_ocs_026_2024',407,pages([15])).
contract_provenance('c026_2024_main_00407','doc_ocs_026_2024',paragraphs([407])).
contract_provenance_page('c026_2024_main_00407','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00408','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','U majoritários que impeça a contratação.').
clause_of('c026_2024_main_00408','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',408,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','U majoritários que impeça a contratação.').
contract_source_location('doc_ocs_026_2024',408,pages([15])).
contract_provenance('c026_2024_main_00408','doc_ocs_026_2024',paragraphs([408])).
contract_provenance_page('c026_2024_main_00408','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00409','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Q SI').
clause_of('c026_2024_main_00409','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',409,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Q SI').
contract_source_location('doc_ocs_026_2024',409,pages([15])).
contract_provenance('c026_2024_main_00409','doc_ocs_026_2024',paragraphs([409])).
contract_provenance_page('c026_2024_main_00409','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00410','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO').
clause_of('c026_2024_main_00410','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',410,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO').
contract_source_location('doc_ocs_026_2024',410,pages([15])).
contract_provenance('c026_2024_main_00410','doc_ocs_026_2024',paragraphs([410])).
contract_provenance_page('c026_2024_main_00410','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00411','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','S BN P É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele').
clause_of('c026_2024_main_00411','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',411,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','S BN P É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele').
contract_source_location('doc_ocs_026_2024',411,pages([15])).
contract_provenance('c026_2024_main_00411','doc_ocs_026_2024',paragraphs([411])).
contract_provenance_page('c026_2024_main_00411','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00412','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','DE decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de').
clause_of('c026_2024_main_00412','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',412,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','DE decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de').
contract_source_location('doc_ocs_026_2024',412,pages([15])).
contract_provenance('c026_2024_main_00412','doc_ocs_026_2024',paragraphs([412])).
contract_provenance_page('c026_2024_main_00412','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00413','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','E crédito em razão do mesmo.').
clause_of('c026_2024_main_00413','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',413,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','E crédito em razão do mesmo.').
contract_source_location('doc_ocs_026_2024',413,pages([15])).
contract_provenance('c026_2024_main_00413','doc_ocs_026_2024',paragraphs([413])).
contract_provenance_page('c026_2024_main_00413','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00414','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','-X ES').
clause_of('c026_2024_main_00414','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',414,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','-X ES').
contract_source_location('doc_ocs_026_2024',414,pages([15])).
contract_provenance('c026_2024_main_00414','doc_ocs_026_2024',paragraphs([414])).
contract_provenance_page('c026_2024_main_00414','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00415','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro CÓ D É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes').
clause_of('c026_2024_main_00415','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',415,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro CÓ D É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes').
contract_source_location('doc_ocs_026_2024',415,pages([15])).
contract_provenance('c026_2024_main_00415','doc_ocs_026_2024',paragraphs([415])).
contract_provenance_page('c026_2024_main_00415','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00416','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','XX RG requisitos:').
clause_of('c026_2024_main_00416','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',416,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','XX RG requisitos:').
contract_source_location('doc_ocs_026_2024',416,pages([15])).
contract_provenance('c026_2024_main_00416','doc_ocs_026_2024',paragraphs([416])).
contract_provenance_page('c026_2024_main_00416','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00417','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos').
clause_of('c026_2024_main_00417','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',417,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos').
contract_source_location('doc_ocs_026_2024',417,pages([15])).
contract_provenance('c026_2024_main_00417','doc_ocs_026_2024',paragraphs([417])).
contract_provenance_page('c026_2024_main_00417','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00418','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','X decorrentes de tal alteração contratual; e X B O').
clause_of('c026_2024_main_00418','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',418,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','X decorrentes de tal alteração contratual; e X B O').
contract_source_location('doc_ocs_026_2024',418,pages([15])).
contract_provenance('c026_2024_main_00418','doc_ocs_026_2024',paragraphs([418])).
contract_provenance_page('c026_2024_main_00418','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00419','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c026_2024_main_00419','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',419,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_026_2024',419,pages([15])).
contract_provenance('c026_2024_main_00419','doc_ocs_026_2024',paragraphs([419])).
contract_provenance_page('c026_2024_main_00419','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00420','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá XX A').
clause_of('c026_2024_main_00420','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',420,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá XX A').
contract_source_location('doc_ocs_026_2024',420,pages([15])).
contract_provenance('c026_2024_main_00420','doc_ocs_026_2024',paragraphs([420])).
contract_provenance_page('c026_2024_main_00420','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00421','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','integralmente a posição do sucedido, passando a ser responsável pela execução do .X 2. IN').
clause_of('c026_2024_main_00421','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',421,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','integralmente a posição do sucedido, passando a ser responsável pela execução do .X 2. IN').
contract_source_location('doc_ocs_026_2024',421,pages([15])).
contract_provenance('c026_2024_main_00421','doc_ocs_026_2024',paragraphs([421])).
contract_provenance_page('c026_2024_main_00421','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00422','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. T IS').
clause_of('c026_2024_main_00422','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',422,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. T IS').
contract_source_location('doc_ocs_026_2024',422,pages([15])).
contract_provenance('c026_2024_main_00422','doc_ocs_026_2024',paragraphs([422])).
contract_provenance_page('c026_2024_main_00422','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00423','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CR').
clause_of('c026_2024_main_00423','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',423,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CR').
contract_source_location('doc_ocs_026_2024',423,pages([15])).
contract_provenance('c026_2024_main_00423','doc_ocs_026_2024',paragraphs([423])).
contract_provenance_page('c026_2024_main_00423','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00424','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de LA').
clause_of('c026_2024_main_00424','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',424,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de LA').
contract_source_location('doc_ocs_026_2024',424,pages([15])).
contract_provenance('c026_2024_main_00424','doc_ocs_026_2024',paragraphs([424])).
contract_provenance_page('c026_2024_main_00424','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00425','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO EL').
clause_of('c026_2024_main_00425','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',425,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO EL').
contract_source_location('doc_ocs_026_2024',425,pages([15])).
contract_provenance('c026_2024_main_00425','doc_ocs_026_2024',paragraphs([425])).
contract_provenance_page('c026_2024_main_00425','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00426','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ficará sujeito às seguintes penalidades:').
clause_of('c026_2024_main_00426','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',426,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_026_2024',426,pages([15])).
contract_provenance('c026_2024_main_00426','doc_ocs_026_2024',paragraphs([426])).
contract_provenance_page('c026_2024_main_00426','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00427','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência; :5').
clause_of('c026_2024_main_00427','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',427,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência; :5').
contract_source_location('doc_ocs_026_2024',427,pages([15])).
contract_provenance('c026_2024_main_00427','doc_ocs_026_2024',paragraphs([427])).
contract_provenance_page('c026_2024_main_00427','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00428','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e AB').
clause_of('c026_2024_main_00428','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',428,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e AB').
contract_source_location('doc_ocs_026_2024',428,pages([15])).
contract_provenance('c026_2024_main_00428','doc_ocs_026_2024',paragraphs([428])).
contract_provenance_page('c026_2024_main_00428','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00429','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade IS').
clause_of('c026_2024_main_00429','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',429,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade IS').
contract_source_location('doc_ocs_026_2024',429,pages([15])).
contract_provenance('c026_2024_main_00429','doc_ocs_026_2024',paragraphs([429])).
contract_provenance_page('c026_2024_main_00429','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00430','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','da infração.').
clause_of('c026_2024_main_00430','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',430,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','da infração.').
contract_source_location('doc_ocs_026_2024',430,pages([15])).
contract_provenance('c026_2024_main_00430','doc_ocs_026_2024',paragraphs([430])).
contract_provenance_page('c026_2024_main_00430','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00431','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro /2').
clause_of('c026_2024_main_00431','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',431,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro /2').
contract_source_location('doc_ocs_026_2024',431,pages([15])).
contract_provenance('c026_2024_main_00431','doc_ocs_026_2024',paragraphs([431])).
contract_provenance_page('c026_2024_main_00431','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00432','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações').
clause_of('c026_2024_main_00432','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',432,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações').
contract_source_location('doc_ocs_026_2024',432,pages([15])).
contract_provenance('c026_2024_main_00432','doc_ocs_026_2024',paragraphs([432])).
contract_provenance_page('c026_2024_main_00432','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00433','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','e Contratos do SISTEMA BNDES. /0').
clause_of('c026_2024_main_00433','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',433,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','e Contratos do SISTEMA BNDES. /0').
contract_source_location('doc_ocs_026_2024',433,pages([15])).
contract_provenance('c026_2024_main_00433','doc_ocs_026_2024',paragraphs([433])).
contract_provenance_page('c026_2024_main_00433','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00434','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c026_2024_main_00434','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',434,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_026_2024',434,pages([16])).
contract_provenance('c026_2024_main_00434','doc_ocs_026_2024',paragraphs([434])).
contract_provenance_page('c026_2024_main_00434','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00435','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','A').
clause_of('c026_2024_main_00435','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',435,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','A').
contract_source_location('doc_ocs_026_2024',435,pages([16])).
contract_provenance('c026_2024_main_00435','doc_ocs_026_2024',paragraphs([435])).
contract_provenance_page('c026_2024_main_00435','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00436','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','U').
clause_of('c026_2024_main_00436','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',436,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','U').
contract_source_location('doc_ocs_026_2024',436,pages([16])).
contract_provenance('c026_2024_main_00436','doc_ocs_026_2024',paragraphs([436])).
contract_provenance_page('c026_2024_main_00436','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00437','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro').
clause_of('c026_2024_main_00437','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',437,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro').
contract_source_location('doc_ocs_026_2024',437,pages([16])).
contract_provenance('c026_2024_main_00437','doc_ocs_026_2024',paragraphs([437])).
contract_provenance_page('c026_2024_main_00437','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00438','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Q A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato').
clause_of('c026_2024_main_00438','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',438,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Q A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato').
contract_source_location('doc_ocs_026_2024',438,pages([16])).
contract_provenance('c026_2024_main_00438','doc_ocs_026_2024',paragraphs([438])).
contract_provenance_page('c026_2024_main_00438','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00439','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','SI pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c026_2024_main_00439','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',439,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','SI pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_026_2024',439,pages([16])).
contract_provenance('c026_2024_main_00439','doc_ocs_026_2024',paragraphs([439])).
contract_provenance_page('c026_2024_main_00439','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00440','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I S BN P').
clause_of('c026_2024_main_00440','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',440,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I S BN P').
contract_source_location('doc_ocs_026_2024',440,pages([16])).
contract_provenance('c026_2024_main_00440','doc_ocs_026_2024',paragraphs([440])).
contract_provenance_page('c026_2024_main_00440','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00441','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto').
clause_of('c026_2024_main_00441','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',441,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto').
contract_source_location('doc_ocs_026_2024',441,pages([16])).
contract_provenance('c026_2024_main_00441','doc_ocs_026_2024',paragraphs([441])).
contract_provenance_page('c026_2024_main_00441','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00442','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','DE A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c026_2024_main_00442','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',442,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','DE A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_026_2024',442,pages([16])).
contract_provenance('c026_2024_main_00442','doc_ocs_026_2024',paragraphs([442])).
contract_provenance_page('c026_2024_main_00442','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00443','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto').
clause_of('c026_2024_main_00443','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',443,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto').
contract_source_location('doc_ocs_026_2024',443,pages([16])).
contract_provenance('c026_2024_main_00443','doc_ocs_026_2024',paragraphs([443])).
contract_provenance_page('c026_2024_main_00443','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00444','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','E -X ES A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão CÓ D deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c026_2024_main_00444','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',444,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','E -X ES A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão CÓ D deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_026_2024',444,pages([16])).
contract_provenance('c026_2024_main_00444','doc_ocs_026_2024',paragraphs([444])).
contract_provenance_page('c026_2024_main_00444','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00445','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','XX RG').
clause_of('c026_2024_main_00445','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',445,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','XX RG').
contract_source_location('doc_ocs_026_2024',445,pages([16])).
contract_provenance('c026_2024_main_00445','doc_ocs_026_2024',paragraphs([445])).
contract_provenance_page('c026_2024_main_00445','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00446','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto').
clause_of('c026_2024_main_00446','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',446,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto').
contract_source_location('doc_ocs_026_2024',446,pages([16])).
contract_provenance('c026_2024_main_00446','doc_ocs_026_2024',paragraphs([446])).
contract_provenance_page('c026_2024_main_00446','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00447','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','X No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. X B O').
clause_of('c026_2024_main_00447','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',447,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','X No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. X B O').
contract_source_location('doc_ocs_026_2024',447,pages([16])).
contract_provenance('c026_2024_main_00447','doc_ocs_026_2024',paragraphs([447])).
contract_provenance_page('c026_2024_main_00447','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00448','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de XX A').
clause_of('c026_2024_main_00448','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',448,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de XX A').
contract_source_location('doc_ocs_026_2024',448,pages([16])).
contract_provenance('c026_2024_main_00448','doc_ocs_026_2024',paragraphs([448])).
contract_provenance_page('c026_2024_main_00448','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00449','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades .X 2. IN').
clause_of('c026_2024_main_00449','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',449,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades .X 2. IN').
contract_source_location('doc_ocs_026_2024',449,pages([16])).
contract_provenance('c026_2024_main_00449','doc_ocs_026_2024',paragraphs([449])).
contract_provenance_page('c026_2024_main_00449','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00450','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','prevista neste Contrato e no Anexo I (Termo de Referência). T').
clause_of('c026_2024_main_00450','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',450,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','prevista neste Contrato e no Anexo I (Termo de Referência). T').
contract_source_location('doc_ocs_026_2024',450,pages([16])).
contract_provenance('c026_2024_main_00450','doc_ocs_026_2024',paragraphs([450])).
contract_provenance_page('c026_2024_main_00450','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00451','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo IS').
clause_of('c026_2024_main_00451','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',451,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo IS').
contract_source_location('doc_ocs_026_2024',451,pages([16])).
contract_provenance('c026_2024_main_00451','doc_ocs_026_2024',paragraphs([451])).
contract_provenance_page('c026_2024_main_00451','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00452','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: CR').
clause_of('c026_2024_main_00452','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',452,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: CR').
contract_source_location('doc_ocs_026_2024',452,pages([16])).
contract_provenance('c026_2024_main_00452','doc_ocs_026_2024',paragraphs([452])).
contract_provenance_page('c026_2024_main_00452','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00453','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c026_2024_main_00453','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',453,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_026_2024',453,pages([16])).
contract_provenance('c026_2024_main_00453','doc_ocs_026_2024',paragraphs([453])).
contract_provenance_page('c026_2024_main_00453','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00454','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c026_2024_main_00454','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',454,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_026_2024',454,pages([16])).
contract_provenance('c026_2024_main_00454','doc_ocs_026_2024',paragraphs([454])).
contract_provenance_page('c026_2024_main_00454','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00455','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos LA').
clause_of('c026_2024_main_00455','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',455,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos LA').
contract_source_location('doc_ocs_026_2024',455,pages([16])).
contract_provenance('c026_2024_main_00455','doc_ocs_026_2024',paragraphs([455])).
contract_provenance_page('c026_2024_main_00455','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00456','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ilícitos praticados. EL').
clause_of('c026_2024_main_00456','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',456,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ilícitos praticados. EL').
contract_source_location('doc_ocs_026_2024',456,pages([16])).
contract_provenance('c026_2024_main_00456','doc_ocs_026_2024',paragraphs([456])).
contract_provenance_page('c026_2024_main_00456','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00457','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS',':5').
clause_of('c026_2024_main_00457','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',457,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS',':5').
contract_source_location('doc_ocs_026_2024',457,pages([16])).
contract_provenance('c026_2024_main_00457','doc_ocs_026_2024',paragraphs([457])).
contract_provenance_page('c026_2024_main_00457','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00458','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses AB').
clause_of('c026_2024_main_00458','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',458,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses AB').
contract_source_location('doc_ocs_026_2024',458,pages([16])).
contract_provenance('c026_2024_main_00458','doc_ocs_026_2024',paragraphs([458])).
contract_provenance_page('c026_2024_main_00458','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00459','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: IS').
clause_of('c026_2024_main_00459','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',459,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: IS').
contract_source_location('doc_ocs_026_2024',459,pages([16])).
contract_provenance('c026_2024_main_00459','doc_ocs_026_2024',paragraphs([459])).
contract_provenance_page('c026_2024_main_00459','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00460','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c026_2024_main_00460','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',460,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_026_2024',460,pages([16])).
contract_provenance('c026_2024_main_00460','doc_ocs_026_2024',paragraphs([460])).
contract_provenance_page('c026_2024_main_00460','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00461','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). 1 /2 /0').
clause_of('c026_2024_main_00461','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',461,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). 1 /2 /0').
contract_source_location('doc_ocs_026_2024',461,pages([16])).
contract_provenance('c026_2024_main_00461','doc_ocs_026_2024',paragraphs([461])).
contract_provenance_page('c026_2024_main_00461','doc_ocs_026_2024',pages([16])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00462','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela').
clause_of('c026_2024_main_00462','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',462,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela').
contract_source_location('doc_ocs_026_2024',462,pages([17])).
contract_provenance('c026_2024_main_00462','doc_ocs_026_2024',paragraphs([462])).
contract_provenance_page('c026_2024_main_00462','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00463','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','A').
clause_of('c026_2024_main_00463','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',463,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','A').
contract_source_location('doc_ocs_026_2024',463,pages([17])).
contract_provenance('c026_2024_main_00463','doc_ocs_026_2024',paragraphs([463])).
contract_provenance_page('c026_2024_main_00463','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00464','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','U parte que o alegar.').
clause_of('c026_2024_main_00464','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',464,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','U parte que o alegar.').
contract_source_location('doc_ocs_026_2024',464,pages([17])).
contract_provenance('c026_2024_main_00464','doc_ocs_026_2024',paragraphs([464])).
contract_provenance_page('c026_2024_main_00464','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00465','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Q').
clause_of('c026_2024_main_00465','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',465,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Q').
contract_source_location('doc_ocs_026_2024',465,pages([17])).
contract_provenance('c026_2024_main_00465','doc_ocs_026_2024',paragraphs([465])).
contract_provenance_page('c026_2024_main_00465','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00466','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo').
clause_of('c026_2024_main_00466','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',466,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo').
contract_source_location('doc_ocs_026_2024',466,pages([17])).
contract_provenance('c026_2024_main_00466','doc_ocs_026_2024',paragraphs([466])).
contract_provenance_page('c026_2024_main_00466','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00467','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','SI A parte que, injustificadamente, se recusar a promover a alteração contratual indicada').
clause_of('c026_2024_main_00467','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',467,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','SI A parte que, injustificadamente, se recusar a promover a alteração contratual indicada').
contract_source_location('doc_ocs_026_2024',467,pages([17])).
contract_provenance('c026_2024_main_00467','doc_ocs_026_2024',paragraphs([467])).
contract_provenance_page('c026_2024_main_00467','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00468','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem').
clause_of('c026_2024_main_00468','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',468,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem').
contract_source_location('doc_ocs_026_2024',468,pages([17])).
contract_provenance('c026_2024_main_00468','doc_ocs_026_2024',paragraphs([468])).
contract_provenance_page('c026_2024_main_00468','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00469','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','S BN P prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c026_2024_main_00469','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',469,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','S BN P prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_026_2024',469,pages([17])).
contract_provenance('c026_2024_main_00469','doc_ocs_026_2024',paragraphs([469])).
contract_provenance_page('c026_2024_main_00469','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00470','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','DE E').
clause_of('c026_2024_main_00470','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',470,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','DE E').
contract_source_location('doc_ocs_026_2024',470,pages([17])).
contract_provenance('c026_2024_main_00470','doc_ocs_026_2024',paragraphs([470])).
contract_provenance_page('c026_2024_main_00470','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00471','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas').
clause_of('c026_2024_main_00471','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',471,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas').
contract_source_location('doc_ocs_026_2024',471,pages([17])).
contract_provenance('c026_2024_main_00471','doc_ocs_026_2024',paragraphs([471])).
contract_provenance_page('c026_2024_main_00471','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00472','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','-X ES as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários CÓ D à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de').
clause_of('c026_2024_main_00472','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',472,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','-X ES as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários CÓ D à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de').
contract_source_location('doc_ocs_026_2024',472,pages([17])).
contract_provenance('c026_2024_main_00472','doc_ocs_026_2024',paragraphs([472])).
contract_provenance_page('c026_2024_main_00472','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00473','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','XX RG preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c026_2024_main_00473','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',473,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','XX RG preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_026_2024',473,pages([17])).
contract_provenance('c026_2024_main_00473','doc_ocs_026_2024',paragraphs([473])).
contract_provenance_page('c026_2024_main_00473','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00474','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','X').
clause_of('c026_2024_main_00474','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',474,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','X').
contract_source_location('doc_ocs_026_2024',474,pages([17])).
contract_provenance('c026_2024_main_00474','doc_ocs_026_2024',paragraphs([474])).
contract_provenance_page('c026_2024_main_00474','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00475','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X B O O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: XX A').
clause_of('c026_2024_main_00475','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',475,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X B O O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: XX A').
contract_source_location('doc_ocs_026_2024',475,pages([17])).
contract_provenance('c026_2024_main_00475','doc_ocs_026_2024',paragraphs([475])).
contract_provenance_page('c026_2024_main_00475','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00476','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, .X 2. IN').
clause_of('c026_2024_main_00476','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',476,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, .X 2. IN').
contract_source_location('doc_ocs_026_2024',476,pages([17])).
contract_provenance('c026_2024_main_00476','doc_ocs_026_2024',paragraphs([476])).
contract_provenance_page('c026_2024_main_00476','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00477','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; T').
clause_of('c026_2024_main_00477','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',477,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; T').
contract_source_location('doc_ocs_026_2024',477,pages([17])).
contract_provenance('c026_2024_main_00477','doc_ocs_026_2024',paragraphs([477])).
contract_provenance_page('c026_2024_main_00477','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00478','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, IS').
clause_of('c026_2024_main_00478','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',478,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, IS').
contract_source_location('doc_ocs_026_2024',478,pages([17])).
contract_provenance('c026_2024_main_00478','doc_ocs_026_2024',paragraphs([478])).
contract_provenance_page('c026_2024_main_00478','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00479','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste CR').
clause_of('c026_2024_main_00479','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',479,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste CR').
contract_source_location('doc_ocs_026_2024',479,pages([17])).
contract_provenance('c026_2024_main_00479','doc_ocs_026_2024',paragraphs([479])).
contract_provenance_page('c026_2024_main_00479','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00480','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','instrumento ou em seus anexos;').
clause_of('c026_2024_main_00480','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',480,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','instrumento ou em seus anexos;').
contract_source_location('doc_ocs_026_2024',480,pages([17])).
contract_provenance('c026_2024_main_00480','doc_ocs_026_2024',paragraphs([480])).
contract_provenance_page('c026_2024_main_00480','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00481','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c026_2024_main_00481','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',481,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_026_2024',481,pages([17])).
contract_provenance('c026_2024_main_00481','doc_ocs_026_2024',paragraphs([481])).
contract_provenance_page('c026_2024_main_00481','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00482','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, LA').
clause_of('c026_2024_main_00482','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',482,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, LA').
contract_source_location('doc_ocs_026_2024',482,pages([17])).
contract_provenance('c026_2024_main_00482','doc_ocs_026_2024',paragraphs([482])).
contract_provenance_page('c026_2024_main_00482','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00483','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; EL').
clause_of('c026_2024_main_00483','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',483,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; EL').
contract_source_location('doc_ocs_026_2024',483,pages([17])).
contract_provenance('c026_2024_main_00483','doc_ocs_026_2024',paragraphs([483])).
contract_provenance_page('c026_2024_main_00483','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00484','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c026_2024_main_00484','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',484,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_026_2024',484,pages([17])).
contract_provenance('c026_2024_main_00484','doc_ocs_026_2024',paragraphs([484])).
contract_provenance_page('c026_2024_main_00484','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00485','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da :5').
clause_of('c026_2024_main_00485','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',485,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da :5').
contract_source_location('doc_ocs_026_2024',485,pages([17])).
contract_provenance('c026_2024_main_00485','doc_ocs_026_2024',paragraphs([485])).
contract_provenance_page('c026_2024_main_00485','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00486','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','contratação; AB').
clause_of('c026_2024_main_00486','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',486,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','contratação; AB').
contract_source_location('doc_ocs_026_2024',486,pages([17])).
contract_provenance('c026_2024_main_00486','doc_ocs_026_2024',paragraphs([486])).
contract_provenance_page('c026_2024_main_00486','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00487','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; IS').
clause_of('c026_2024_main_00487','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',487,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; IS').
contract_source_location('doc_ocs_026_2024',487,pages([17])).
contract_provenance('c026_2024_main_00487','doc_ocs_026_2024',paragraphs([487])).
contract_provenance_page('c026_2024_main_00487','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00488','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo').
clause_of('c026_2024_main_00488','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',488,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo').
contract_source_location('doc_ocs_026_2024',488,pages([17])).
contract_provenance('c026_2024_main_00488','doc_ocs_026_2024',paragraphs([488])).
contract_provenance_page('c026_2024_main_00488','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00489','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Distrito Federal;').
clause_of('c026_2024_main_00489','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',489,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Distrito Federal;').
contract_source_location('doc_ocs_026_2024',489,pages([17])).
contract_provenance('c026_2024_main_00489','doc_ocs_026_2024',paragraphs([489])).
contract_provenance_page('c026_2024_main_00489','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00490','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o /2').
clause_of('c026_2024_main_00490','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',490,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o /2').
contract_source_location('doc_ocs_026_2024',490,pages([17])).
contract_provenance('c026_2024_main_00490','doc_ocs_026_2024',paragraphs([490])).
contract_provenance_page('c026_2024_main_00490','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00491','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','BNDES;').
clause_of('c026_2024_main_00491','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',491,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','BNDES;').
contract_source_location('doc_ocs_026_2024',491,pages([17])).
contract_provenance('c026_2024_main_00491','doc_ocs_026_2024',paragraphs([491])).
contract_provenance_page('c026_2024_main_00491','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00492','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da /0').
clause_of('c026_2024_main_00492','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',492,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da /0').
contract_source_location('doc_ocs_026_2024',492,pages([17])).
contract_provenance('c026_2024_main_00492','doc_ocs_026_2024',paragraphs([492])).
contract_provenance_page('c026_2024_main_00492','doc_ocs_026_2024',pages([17])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00493','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c026_2024_main_00493','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',493,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_026_2024',493,pages([18])).
contract_provenance('c026_2024_main_00493','doc_ocs_026_2024',paragraphs([493])).
contract_provenance_page('c026_2024_main_00493','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00494','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c026_2024_main_00494','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',494,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_026_2024',494,pages([18])).
contract_provenance('c026_2024_main_00494','doc_ocs_026_2024',paragraphs([494])).
contract_provenance_page('c026_2024_main_00494','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00495','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c026_2024_main_00495','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',495,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_026_2024',495,pages([18])).
contract_provenance('c026_2024_main_00495','doc_ocs_026_2024',paragraphs([495])).
contract_provenance_page('c026_2024_main_00495','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00496','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','A').
clause_of('c026_2024_main_00496','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',496,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','A').
contract_source_location('doc_ocs_026_2024',496,pages([18])).
contract_provenance('c026_2024_main_00496','doc_ocs_026_2024',paragraphs([496])).
contract_provenance_page('c026_2024_main_00496','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00497','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','U').
clause_of('c026_2024_main_00497','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',497,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','U').
contract_source_location('doc_ocs_026_2024',497,pages([18])).
contract_provenance('c026_2024_main_00497','doc_ocs_026_2024',paragraphs([497])).
contract_provenance_page('c026_2024_main_00497','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00498','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro').
clause_of('c026_2024_main_00498','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',498,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro').
contract_source_location('doc_ocs_026_2024',498,pages([18])).
contract_provenance('c026_2024_main_00498','doc_ocs_026_2024',paragraphs([498])).
contract_provenance_page('c026_2024_main_00498','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00499','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Q Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente').
clause_of('c026_2024_main_00499','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',499,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Q Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente').
contract_source_location('doc_ocs_026_2024',499,pages([18])).
contract_provenance('c026_2024_main_00499','doc_ocs_026_2024',paragraphs([499])).
contract_provenance_page('c026_2024_main_00499','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00500','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','SI Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c026_2024_main_00500','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',500,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','SI Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_026_2024',500,pages([18])).
contract_provenance('c026_2024_main_00500','doc_ocs_026_2024',paragraphs([500])).
contract_provenance_page('c026_2024_main_00500','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00501','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I S BN P').
clause_of('c026_2024_main_00501','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',501,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I S BN P').
contract_source_location('doc_ocs_026_2024',501,pages([18])).
contract_provenance('c026_2024_main_00501','doc_ocs_026_2024',paragraphs([501])).
contract_provenance_page('c026_2024_main_00501','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00502','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo').
clause_of('c026_2024_main_00502','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',502,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo').
contract_source_location('doc_ocs_026_2024',502,pages([18])).
contract_provenance('c026_2024_main_00502','doc_ocs_026_2024',paragraphs([502])).
contract_provenance_page('c026_2024_main_00502','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00503','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','DE Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser').
clause_of('c026_2024_main_00503','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',503,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','DE Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser').
contract_source_location('doc_ocs_026_2024',503,pages([18])).
contract_provenance('c026_2024_main_00503','doc_ocs_026_2024',paragraphs([503])).
contract_provenance_page('c026_2024_main_00503','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00504','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','E precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c026_2024_main_00504','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',504,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','E precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_026_2024',504,pages([18])).
contract_provenance('c026_2024_main_00504','doc_ocs_026_2024',paragraphs([504])).
contract_provenance_page('c026_2024_main_00504','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00505','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','-X ES CÓ D').
clause_of('c026_2024_main_00505','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',505,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','-X ES CÓ D').
contract_source_location('doc_ocs_026_2024',505,pages([18])).
contract_provenance('c026_2024_main_00505','doc_ocs_026_2024',paragraphs([505])).
contract_provenance_page('c026_2024_main_00505','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00506','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','XX RG Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c026_2024_main_00506','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',506,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','XX RG Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_026_2024',506,pages([18])).
contract_provenance('c026_2024_main_00506','doc_ocs_026_2024',paragraphs([506])).
contract_provenance_page('c026_2024_main_00506','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00507','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','X').
clause_of('c026_2024_main_00507','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',507,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','X').
contract_source_location('doc_ocs_026_2024',507,pages([18])).
contract_provenance('c026_2024_main_00507','doc_ocs_026_2024',paragraphs([507])).
contract_provenance_page('c026_2024_main_00507','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00508','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: X B O Anexo I - Termo de Referência Anexo II - Proposta XX A').
clause_of('c026_2024_main_00508','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',508,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: X B O Anexo I - Termo de Referência Anexo II - Proposta XX A').
contract_source_location('doc_ocs_026_2024',508,pages([18])).
contract_provenance('c026_2024_main_00508','doc_ocs_026_2024',paragraphs([508])).
contract_provenance_page('c026_2024_main_00508','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00509','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Anexo III - Matriz de Risco .X 2. IN').
clause_of('c026_2024_main_00509','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',509,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Anexo III - Matriz de Risco .X 2. IN').
contract_source_location('doc_ocs_026_2024',509,pages([18])).
contract_provenance('c026_2024_main_00509','doc_ocs_026_2024',paragraphs([509])).
contract_provenance_page('c026_2024_main_00509','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00510','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais T IS').
clause_of('c026_2024_main_00510','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',510,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais T IS').
contract_source_location('doc_ocs_026_2024',510,pages([18])).
contract_provenance('c026_2024_main_00510','doc_ocs_026_2024',paragraphs([510])).
contract_provenance_page('c026_2024_main_00510','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00511','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações CR').
clause_of('c026_2024_main_00511','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',511,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações CR').
contract_source_location('doc_ocs_026_2024',511,pages([18])).
contract_provenance('c026_2024_main_00511','doc_ocs_026_2024',paragraphs([511])).
contract_provenance_page('c026_2024_main_00511','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00512','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. LA').
clause_of('c026_2024_main_00512','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',512,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. LA').
contract_source_location('doc_ocs_026_2024',512,pages([18])).
contract_provenance('c026_2024_main_00512','doc_ocs_026_2024',paragraphs([512])).
contract_provenance_page('c026_2024_main_00512','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00513','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','EL').
clause_of('c026_2024_main_00513','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',513,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','EL').
contract_source_location('doc_ocs_026_2024',513,pages([18])).
contract_provenance('c026_2024_main_00513','doc_ocs_026_2024',paragraphs([513])).
contract_provenance_page('c026_2024_main_00513','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00514','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios').
clause_of('c026_2024_main_00514','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',514,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios').
contract_source_location('doc_ocs_026_2024',514,pages([18])).
contract_provenance('c026_2024_main_00514','doc_ocs_026_2024',paragraphs([514])).
contract_provenance_page('c026_2024_main_00514','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00515','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. :5 AB').
clause_of('c026_2024_main_00515','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',515,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. :5 AB').
contract_source_location('doc_ocs_026_2024',515,pages([18])).
contract_provenance('c026_2024_main_00515','doc_ocs_026_2024',paragraphs([515])).
contract_provenance_page('c026_2024_main_00515','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00516','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a IS').
clause_of('c026_2024_main_00516','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',516,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a IS').
contract_source_location('doc_ocs_026_2024',516,pages([18])).
contract_provenance('c026_2024_main_00516','doc_ocs_026_2024',paragraphs([516])).
contract_provenance_page('c026_2024_main_00516','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00517','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','data de formalização jurídica deste instrumento. 1 /2 /0').
clause_of('c026_2024_main_00517','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',517,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','data de formalização jurídica deste instrumento. 1 /2 /0').
contract_source_location('doc_ocs_026_2024',517,pages([18])).
contract_provenance('c026_2024_main_00517','doc_ocs_026_2024',paragraphs([517])).
contract_provenance_page('c026_2024_main_00517','doc_ocs_026_2024',pages([18])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00518','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c026_2024_main_00518','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',518,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_026_2024',518,pages([19])).
contract_provenance('c026_2024_main_00518','doc_ocs_026_2024',paragraphs([518])).
contract_provenance_page('c026_2024_main_00518','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00519','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','A').
clause_of('c026_2024_main_00519','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',519,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','A').
contract_source_location('doc_ocs_026_2024',519,pages([19])).
contract_provenance('c026_2024_main_00519','doc_ocs_026_2024',paragraphs([519])).
contract_provenance_page('c026_2024_main_00519','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00520','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','U _____________________________________________________________________').
clause_of('c026_2024_main_00520','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',520,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','U _____________________________________________________________________').
contract_source_location('doc_ocs_026_2024',520,pages([19])).
contract_provenance('c026_2024_main_00520','doc_ocs_026_2024',paragraphs([520])).
contract_provenance_page('c026_2024_main_00520','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00521','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Q BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c026_2024_main_00521','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',521,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Q BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_026_2024',521,pages([19])).
contract_provenance('c026_2024_main_00521','doc_ocs_026_2024',paragraphs([521])).
contract_provenance_page('c026_2024_main_00521','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00522','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','SI I S BN P').
clause_of('c026_2024_main_00522','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',522,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','SI I S BN P').
contract_source_location('doc_ocs_026_2024',522,pages([19])).
contract_provenance('c026_2024_main_00522','doc_ocs_026_2024',paragraphs([522])).
contract_provenance_page('c026_2024_main_00522','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00523','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DE E _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
clause_of('c026_2024_main_00523','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',523,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DE E _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
contract_source_location('doc_ocs_026_2024',523,pages([19])).
contract_provenance('c026_2024_main_00523','doc_ocs_026_2024',paragraphs([523])).
contract_provenance_page('c026_2024_main_00523','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00524','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','-X ES CÓ D Testemunhas:').
clause_of('c026_2024_main_00524','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',524,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','-X ES CÓ D Testemunhas:').
contract_source_location('doc_ocs_026_2024',524,pages([19])).
contract_provenance('c026_2024_main_00524','doc_ocs_026_2024',paragraphs([524])).
contract_provenance_page('c026_2024_main_00524','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00525','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','XX RG X __________________________________ __________________________________ X B O XX A .X 2. IN T IS CR LA EL').
clause_of('c026_2024_main_00525','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',525,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','XX RG X __________________________________ __________________________________ X B O XX A .X 2. IN T IS CR LA EL').
contract_source_location('doc_ocs_026_2024',525,pages([19])).
contract_provenance('c026_2024_main_00525','doc_ocs_026_2024',paragraphs([525])).
contract_provenance_page('c026_2024_main_00525','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00526','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO',':5 AB').
clause_of('c026_2024_main_00526','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',526,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO',':5 AB').
contract_source_location('doc_ocs_026_2024',526,pages([19])).
contract_provenance('c026_2024_main_00526','doc_ocs_026_2024',paragraphs([526])).
contract_provenance_page('c026_2024_main_00526','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00527','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','IS').
clause_of('c026_2024_main_00527','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',527,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','IS').
contract_source_location('doc_ocs_026_2024',527,pages([19])).
contract_provenance('c026_2024_main_00527','doc_ocs_026_2024',paragraphs([527])).
contract_provenance_page('c026_2024_main_00527','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_main_00528','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','1 /2 /0').
clause_of('c026_2024_main_00528','contrato_ocs_026_2024').
contract_source_unit('doc_ocs_026_2024',528,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','1 /2 /0').
contract_source_location('doc_ocs_026_2024',528,pages([19])).
contract_provenance('c026_2024_main_00528','doc_ocs_026_2024',paragraphs([528])).
contract_provenance_page('c026_2024_main_00528','doc_ocs_026_2024',pages([19])).
contract_clause('contrato_ocs_026_2024','c026_2024_et_00001','Preambulo','iA] Ss Classificagéo Documento Ostensivo (Lei n® 13 303/2016)').
clause_of('c026_2024_et_00001','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',1,'iA] Ss Classificagéo Documento Ostensivo (Lei n® 13 303/2016)').
et_source_item('et_ocs_026_2024',1,'pagina_20').
et_source_location('et_ocs_026_2024',1,pages([20])).
et_specification('et_ocs_026_2024',1,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','iA] Ss Classificagéo Documento Ostensivo (Lei n® 13 303/2016)').
et_provenance('c026_2024_et_00001','et_ocs_026_2024',paragraphs([1])).
et_provenance_page('c026_2024_et_00001','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00001','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00002','ET 8','8. BNDE. Unidade Gestora AJIJULIC/GLIC3').
clause_of('c026_2024_et_00002','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',2,'8. BNDE. Unidade Gestora AJIJULIC/GLIC3').
et_source_item('et_ocs_026_2024',2,'8').
et_source_location('et_ocs_026_2024',2,pages([20])).
et_specification('et_ocs_026_2024',2,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8. BNDE. Unidade Gestora AJIJULIC/GLIC3').
et_provenance('c026_2024_et_00002','et_ocs_026_2024',paragraphs([2])).
et_provenance_page('c026_2024_et_00002','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00002','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00003','ET 8','ANEXO | - ESPECIFICACGOES TECNICAS').
clause_of('c026_2024_et_00003','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',3,'ANEXO | - ESPECIFICACGOES TECNICAS').
et_source_item('et_ocs_026_2024',3,'pagina_20').
et_source_location('et_ocs_026_2024',3,pages([20])).
et_specification('et_ocs_026_2024',3,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','ANEXO | - ESPECIFICACGOES TECNICAS').
et_provenance('c026_2024_et_00003','et_ocs_026_2024',paragraphs([3])).
et_provenance_page('c026_2024_et_00003','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00003','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00004','ET 1','1. OBJETO').
clause_of('c026_2024_et_00004','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',4,'1. OBJETO').
et_source_item('et_ocs_026_2024',4,'1').
et_source_location('et_ocs_026_2024',4,pages([20])).
et_specification('et_ocs_026_2024',4,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1. OBJETO').
et_provenance('c026_2024_et_00004','et_ocs_026_2024',paragraphs([4])).
et_provenance_page('c026_2024_et_00004','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00004','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00005','ET 1.1','1.1. Prestacao de servicos continuados para emissao de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
clause_of('c026_2024_et_00005','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',5,'1.1. Prestacao de servicos continuados para emissao de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
et_source_item('et_ocs_026_2024',5,'1.1').
et_source_location('et_ocs_026_2024',5,pages([20])).
et_specification('et_ocs_026_2024',5,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.1. Prestacao de servicos continuados para emissao de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
et_provenance('c026_2024_et_00005','et_ocs_026_2024',paragraphs([5])).
et_provenance_page('c026_2024_et_00005','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00005','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00006','ET 1.2','1.2. Lote I: Certificados digitais padrao ICP-Brasil (A1 e A3) servidores e servicos Tabela 1- Lote!').
clause_of('c026_2024_et_00006','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',6,'1.2. Lote I: Certificados digitais padrao ICP-Brasil (A1 e A3) servidores e servicos Tabela 1- Lote!').
et_source_item('et_ocs_026_2024',6,'1.2').
et_source_location('et_ocs_026_2024',6,pages([20])).
et_specification('et_ocs_026_2024',6,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.2. Lote I: Certificados digitais padrao ICP-Brasil (A1 e A3) servidores e servicos Tabela 1- Lote!').
et_provenance('c026_2024_et_00006','et_ocs_026_2024',paragraphs([6])).
et_provenance_page('c026_2024_et_00006','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00006','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00007','ET 1.2','Descricao.do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
clause_of('c026_2024_et_00007','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',7,'Descricao.do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
et_source_item('et_ocs_026_2024',7,'pagina_20').
et_source_location('et_ocs_026_2024',7,pages([20])).
et_specification('et_ocs_026_2024',7,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao.do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
et_provenance('c026_2024_et_00007','et_ocs_026_2024',paragraphs([7])).
et_provenance_page('c026_2024_et_00007','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00007','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00008','ET 1.3','1.3. Lote Il: Certificados internacionais SSL para uso em servidores Web').
clause_of('c026_2024_et_00008','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',8,'1.3. Lote Il: Certificados internacionais SSL para uso em servidores Web').
et_source_item('et_ocs_026_2024',8,'1.3').
et_source_location('et_ocs_026_2024',8,pages([20])).
et_specification('et_ocs_026_2024',8,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.3. Lote Il: Certificados internacionais SSL para uso em servidores Web').
et_provenance('c026_2024_et_00008','et_ocs_026_2024',paragraphs([8])).
et_provenance_page('c026_2024_et_00008','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00008','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00009','ET 1.3','Tabela 2-Lote Il').
clause_of('c026_2024_et_00009','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',9,'Tabela 2-Lote Il').
et_source_item('et_ocs_026_2024',9,'pagina_20').
et_source_location('et_ocs_026_2024',9,pages([20])).
et_specification('et_ocs_026_2024',9,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 2-Lote Il').
et_provenance('c026_2024_et_00009','et_ocs_026_2024',paragraphs([9])).
et_provenance_page('c026_2024_et_00009','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00009','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00010','ET 1.3','Descricao do certificado Quantidade').
clause_of('c026_2024_et_00010','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',10,'Descricao do certificado Quantidade').
et_source_item('et_ocs_026_2024',10,'pagina_20').
et_source_location('et_ocs_026_2024',10,pages([20])).
et_specification('et_ocs_026_2024',10,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade').
et_provenance('c026_2024_et_00010','et_ocs_026_2024',paragraphs([10])).
et_provenance_page('c026_2024_et_00010','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00010','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00011','ET 1.3','1 Certificado digital internacional SSL OV (Organization. Validation) Até 30 Wildcard').
clause_of('c026_2024_et_00011','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',11,'1 Certificado digital internacional SSL OV (Organization. Validation) Até 30 Wildcard').
et_source_item('et_ocs_026_2024',11,'pagina_20').
et_source_location('et_ocs_026_2024',11,pages([20])).
et_specification('et_ocs_026_2024',11,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1 Certificado digital internacional SSL OV (Organization. Validation) Até 30 Wildcard').
et_provenance('c026_2024_et_00011','et_ocs_026_2024',paragraphs([11])).
et_provenance_page('c026_2024_et_00011','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00011','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00012','ET 1.3','2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propésito especifico').
clause_of('c026_2024_et_00012','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',12,'2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propésito especifico').
et_source_item('et_ocs_026_2024',12,'pagina_20').
et_source_location('et_ocs_026_2024',12,pages([20])).
et_specification('et_ocs_026_2024',12,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propésito especifico').
et_provenance('c026_2024_et_00012','et_ocs_026_2024',paragraphs([12])).
et_provenance_page('c026_2024_et_00012','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00012','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00013','ET 1.3','3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV').
clause_of('c026_2024_et_00013','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',13,'3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV').
et_source_item('et_ocs_026_2024',13,'pagina_20').
et_source_location('et_ocs_026_2024',13,pages([20])).
et_specification('et_ocs_026_2024',13,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV').
et_provenance('c026_2024_et_00013','et_ocs_026_2024',paragraphs([13])).
et_provenance_page('c026_2024_et_00013','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00013','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00014','ET 1.3','4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propésito especifico').
clause_of('c026_2024_et_00014','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',14,'4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propésito especifico').
et_source_item('et_ocs_026_2024',14,'pagina_20').
et_source_location('et_ocs_026_2024',14,pages([20])).
et_specification('et_ocs_026_2024',14,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propésito especifico').
et_provenance('c026_2024_et_00014','et_ocs_026_2024',paragraphs([14])).
et_provenance_page('c026_2024_et_00014','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00014','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00015','ET 1.4','1.4. Lote Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 3- Lote Il').
clause_of('c026_2024_et_00015','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',15,'1.4. Lote Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 3- Lote Il').
et_source_item('et_ocs_026_2024',15,'1.4').
et_source_location('et_ocs_026_2024',15,pages([20])).
et_specification('et_ocs_026_2024',15,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.4. Lote Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 3- Lote Il').
et_provenance('c026_2024_et_00015','et_ocs_026_2024',paragraphs([15])).
et_provenance_page('c026_2024_et_00015','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00015','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00016','ET 1.4','Descricao do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovacao de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
clause_of('c026_2024_et_00016','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',16,'Descricao do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovacao de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
et_source_item('et_ocs_026_2024',16,'pagina_20').
et_source_location('et_ocs_026_2024',16,pages([20])).
et_specification('et_ocs_026_2024',16,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovacao de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
et_provenance('c026_2024_et_00016','et_ocs_026_2024',paragraphs([16])).
et_provenance_page('c026_2024_et_00016','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00016','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00017','ET 1.5','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4. Lote IV').
clause_of('c026_2024_et_00017','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',17,'1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4. Lote IV').
et_source_item('et_ocs_026_2024',17,'1.5').
et_source_location('et_ocs_026_2024',17,pages([20])).
et_specification('et_ocs_026_2024',17,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4. Lote IV').
et_provenance('c026_2024_et_00017','et_ocs_026_2024',paragraphs([17])).
et_provenance_page('c026_2024_et_00017','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00017','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00018','ET 1.5','Descricao do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB - Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
clause_of('c026_2024_et_00018','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',18,'Descricao do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB - Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
et_source_item('et_ocs_026_2024',18,'pagina_20').
et_source_location('et_ocs_026_2024',18,pages([20])).
et_specification('et_ocs_026_2024',18,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB - Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
et_provenance('c026_2024_et_00018','et_ocs_026_2024',paragraphs([18])).
et_provenance_page('c026_2024_et_00018','et_ocs_026_2024',pages([20])).
et_clause_scope('c026_2024_et_00018','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00019','ET 1.5','Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
clause_of('c026_2024_et_00019','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',19,'Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_source_item('et_ocs_026_2024',19,'pagina_21').
et_source_location('et_ocs_026_2024',19,pages([21])).
et_specification('et_ocs_026_2024',19,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_provenance('c026_2024_et_00019','et_ocs_026_2024',paragraphs([19])).
et_provenance_page('c026_2024_et_00019','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00019','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00020','ET 8','8. BNDE: Unidade Gestora AJWJULIC/GLIC3').
clause_of('c026_2024_et_00020','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',20,'8. BNDE: Unidade Gestora AJWJULIC/GLIC3').
et_source_item('et_ocs_026_2024',20,'8').
et_source_location('et_ocs_026_2024',20,pages([21])).
et_specification('et_ocs_026_2024',20,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8. BNDE: Unidade Gestora AJWJULIC/GLIC3').
et_provenance('c026_2024_et_00020','et_ocs_026_2024',paragraphs([20])).
et_provenance_page('c026_2024_et_00020','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00020','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00021','ET 1.6','1.6. Lote V: Certificados digitais padrao ICP-Brasil do Modulo de compensagao de boletos de pagamento — CMP Tabela 5- Lote V').
clause_of('c026_2024_et_00021','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',21,'1.6. Lote V: Certificados digitais padrao ICP-Brasil do Modulo de compensagao de boletos de pagamento — CMP Tabela 5- Lote V').
et_source_item('et_ocs_026_2024',21,'1.6').
et_source_location('et_ocs_026_2024',21,pages([21])).
et_specification('et_ocs_026_2024',21,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.6. Lote V: Certificados digitais padrao ICP-Brasil do Modulo de compensagao de boletos de pagamento — CMP Tabela 5- Lote V').
et_provenance('c026_2024_et_00021','et_ocs_026_2024',paragraphs([21])).
et_provenance_page('c026_2024_et_00021','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00021','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00022','ET 1.6','Descricao do certificado Quantidade 1 Certificado digital Méddulo de compensagao de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
clause_of('c026_2024_et_00022','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',22,'Descricao do certificado Quantidade 1 Certificado digital Méddulo de compensagao de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
et_source_item('et_ocs_026_2024',22,'pagina_21').
et_source_location('et_ocs_026_2024',22,pages([21])).
et_specification('et_ocs_026_2024',22,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade 1 Certificado digital Méddulo de compensagao de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
et_provenance('c026_2024_et_00022','et_ocs_026_2024',paragraphs([22])).
et_provenance_page('c026_2024_et_00022','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00022','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00023','ET 1.7','1.7. Lote VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servigos Tabela 6 - Lote VI').
clause_of('c026_2024_et_00023','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',23,'1.7. Lote VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servigos Tabela 6 - Lote VI').
et_source_item('et_ocs_026_2024',23,'1.7').
et_source_location('et_ocs_026_2024',23,pages([21])).
et_specification('et_ocs_026_2024',23,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1.7. Lote VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servigos Tabela 6 - Lote VI').
et_provenance('c026_2024_et_00023','et_ocs_026_2024',paragraphs([23])).
et_provenance_page('c026_2024_et_00023','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00023','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00024','ET 1.7','Descricao do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
clause_of('c026_2024_et_00024','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',24,'Descricao do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
et_source_item('et_ocs_026_2024',24,'pagina_21').
et_source_location('et_ocs_026_2024',24,pages([21])).
et_specification('et_ocs_026_2024',24,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
et_provenance('c026_2024_et_00024','et_ocs_026_2024',paragraphs([24])).
et_provenance_page('c026_2024_et_00024','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00024','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00025','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c026_2024_et_00025','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',25,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_026_2024',25,'2').
et_source_location('et_ocs_026_2024',25,pages([21])).
et_specification('et_ocs_026_2024',25,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c026_2024_et_00025','et_ocs_026_2024',paragraphs([25])).
et_provenance_page('c026_2024_et_00025','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00025','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00026','ET 2.1','2.1. Os escritorios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c026_2024_et_00026','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',26,'2.1. Os escritorios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_026_2024',26,'2.1').
et_source_location('et_ocs_026_2024',26,pages([21])).
et_specification('et_ocs_026_2024',26,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2.1. Os escritorios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_provenance('c026_2024_et_00026','et_ocs_026_2024',paragraphs([26])).
et_provenance_page('c026_2024_et_00026','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00026','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00027','ET 2.1','Tabela 7- Unidades tuncionais').
clause_of('c026_2024_et_00027','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',27,'Tabela 7- Unidades tuncionais').
et_source_item('et_ocs_026_2024',27,'pagina_21').
et_source_location('et_ocs_026_2024',27,pages([21])).
et_specification('et_ocs_026_2024',27,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 7- Unidades tuncionais').
et_provenance('c026_2024_et_00027','et_ocs_026_2024',paragraphs([27])).
et_provenance_page('c026_2024_et_00027','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00027','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00028','ET 2.1','Unidades Funcionais').
clause_of('c026_2024_et_00028','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',28,'Unidades Funcionais').
et_source_item('et_ocs_026_2024',28,'pagina_21').
et_source_location('et_ocs_026_2024',28,pages([21])).
et_specification('et_ocs_026_2024',28,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Unidades Funcionais').
et_provenance('c026_2024_et_00028','et_ocs_026_2024',paragraphs([28])).
et_provenance_page('c026_2024_et_00028','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00028','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00029','ET 2.1','A. Rio de Janeiro').
clause_of('c026_2024_et_00029','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',29,'A. Rio de Janeiro').
et_source_item('et_ocs_026_2024',29,'pagina_21').
et_source_location('et_ocs_026_2024',29,pages([21])).
et_specification('et_ocs_026_2024',29,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','A. Rio de Janeiro').
et_provenance('c026_2024_et_00029','et_ocs_026_2024',paragraphs([29])).
et_provenance_page('c026_2024_et_00029','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00029','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00030','ET 2.1','EDSER4 - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
clause_of('c026_2024_et_00030','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',30,'EDSER4 - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
et_source_item('et_ocs_026_2024',30,'pagina_21').
et_source_location('et_ocs_026_2024',30,pages([21])).
et_specification('et_ocs_026_2024',30,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','EDSER4 - Edificio de Servigos do BNDES Avenida Republica do Chile 100').
et_provenance('c026_2024_et_00030','et_ocs_026_2024',paragraphs([30])).
et_provenance_page('c026_2024_et_00030','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00030','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00031','ET 2.1','Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
clause_of('c026_2024_et_00031','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',31,'Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
et_source_item('et_ocs_026_2024',31,'pagina_21').
et_source_location('et_ocs_026_2024',31,pages([21])).
et_specification('et_ocs_026_2024',31,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Centro - CEP: 20031-917 - Rio de Janeiro — RJ').
et_provenance('c026_2024_et_00031','et_ocs_026_2024',paragraphs([31])).
et_provenance_page('c026_2024_et_00031','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00031','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00032','ET 2.1','B. Sao Paulo').
clause_of('c026_2024_et_00032','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',32,'B. Sao Paulo').
et_source_item('et_ocs_026_2024',32,'pagina_21').
et_source_location('et_ocs_026_2024',32,pages([21])).
et_specification('et_ocs_026_2024',32,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','B. Sao Paulo').
et_provenance('c026_2024_et_00032','et_ocs_026_2024',paragraphs([32])).
et_provenance_page('c026_2024_et_00032','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00032','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00033','ET 2.1','DESUL — Departamento Regional Sul').
clause_of('c026_2024_et_00033','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',33,'DESUL — Departamento Regional Sul').
et_source_item('et_ocs_026_2024',33,'pagina_21').
et_source_location('et_ocs_026_2024',33,pages([21])).
et_specification('et_ocs_026_2024',33,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','DESUL — Departamento Regional Sul').
et_provenance('c026_2024_et_00033','et_ocs_026_2024',paragraphs([33])).
et_provenance_page('c026_2024_et_00033','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00033','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00034','ET 2.1','Av. Presidente Juscelino Kubitsheck 510, 5° andar').
clause_of('c026_2024_et_00034','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',34,'Av. Presidente Juscelino Kubitsheck 510, 5° andar').
et_source_item('et_ocs_026_2024',34,'pagina_21').
et_source_location('et_ocs_026_2024',34,pages([21])).
et_specification('et_ocs_026_2024',34,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Av. Presidente Juscelino Kubitsheck 510, 5° andar').
et_provenance('c026_2024_et_00034','et_ocs_026_2024',paragraphs([34])).
et_provenance_page('c026_2024_et_00034','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00034','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00035','ET 2.1','Vila Nova Conceigdo, - CEP: 04543-906 — Sao Paulo - SP').
clause_of('c026_2024_et_00035','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',35,'Vila Nova Conceigdo, - CEP: 04543-906 — Sao Paulo - SP').
et_source_item('et_ocs_026_2024',35,'pagina_21').
et_source_location('et_ocs_026_2024',35,pages([21])).
et_specification('et_ocs_026_2024',35,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Vila Nova Conceigdo, - CEP: 04543-906 — Sao Paulo - SP').
et_provenance('c026_2024_et_00035','et_ocs_026_2024',paragraphs([35])).
et_provenance_page('c026_2024_et_00035','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00035','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00036','ET 2.1','C. Brasilia').
clause_of('c026_2024_et_00036','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',36,'C. Brasilia').
et_source_item('et_ocs_026_2024',36,'pagina_21').
et_source_location('et_ocs_026_2024',36,pages([21])).
et_specification('et_ocs_026_2024',36,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','C. Brasilia').
et_provenance('c026_2024_et_00036','et_ocs_026_2024',paragraphs([36])).
et_provenance_page('c026_2024_et_00036','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00036','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00037','ET 2.1','DEREG — Departamento de Relagdes com o Governo').
clause_of('c026_2024_et_00037','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',37,'DEREG — Departamento de Relagdes com o Governo').
et_source_item('et_ocs_026_2024',37,'pagina_21').
et_source_location('et_ocs_026_2024',37,pages([21])).
et_specification('et_ocs_026_2024',37,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','DEREG — Departamento de Relagdes com o Governo').
et_provenance('c026_2024_et_00037','et_ocs_026_2024',paragraphs([37])).
et_provenance_page('c026_2024_et_00037','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00037','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00038','ET 2.1','Centro Empresarial Parque Cidade, Torre C, 12° andar').
clause_of('c026_2024_et_00038','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',38,'Centro Empresarial Parque Cidade, Torre C, 12° andar').
et_source_item('et_ocs_026_2024',38,'pagina_21').
et_source_location('et_ocs_026_2024',38,pages([21])).
et_specification('et_ocs_026_2024',38,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Centro Empresarial Parque Cidade, Torre C, 12° andar').
et_provenance('c026_2024_et_00038','et_ocs_026_2024',paragraphs([38])).
et_provenance_page('c026_2024_et_00038','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00038','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00039','ET 2.1','Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 — Brasilia - DF').
clause_of('c026_2024_et_00039','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',39,'Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 — Brasilia - DF').
et_source_item('et_ocs_026_2024',39,'pagina_21').
et_source_location('et_ocs_026_2024',39,pages([21])).
et_specification('et_ocs_026_2024',39,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 — Brasilia - DF').
et_provenance('c026_2024_et_00039','et_ocs_026_2024',paragraphs([39])).
et_provenance_page('c026_2024_et_00039','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00039','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00040','ET 2.1','D. Recife').
clause_of('c026_2024_et_00040','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',40,'D. Recife').
et_source_item('et_ocs_026_2024',40,'pagina_21').
et_source_location('et_ocs_026_2024',40,pages([21])).
et_specification('et_ocs_026_2024',40,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','D. Recife').
et_provenance('c026_2024_et_00040','et_ocs_026_2024',paragraphs([40])).
et_provenance_page('c026_2024_et_00040','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00040','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00041','ET 2.1','DENOR - Departamento Regional Nordeste').
clause_of('c026_2024_et_00041','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',41,'DENOR - Departamento Regional Nordeste').
et_source_item('et_ocs_026_2024',41,'pagina_21').
et_source_location('et_ocs_026_2024',41,pages([21])).
et_specification('et_ocs_026_2024',41,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','DENOR - Departamento Regional Nordeste').
et_provenance('c026_2024_et_00041','et_ocs_026_2024',paragraphs([41])).
et_provenance_page('c026_2024_et_00041','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00041','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00042','ET 2.1','Rua Padre Carapuceiro 858, Boa Viagem').
clause_of('c026_2024_et_00042','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',42,'Rua Padre Carapuceiro 858, Boa Viagem').
et_source_item('et_ocs_026_2024',42,'pagina_21').
et_source_location('et_ocs_026_2024',42,pages([21])).
et_specification('et_ocs_026_2024',42,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Rua Padre Carapuceiro 858, Boa Viagem').
et_provenance('c026_2024_et_00042','et_ocs_026_2024',paragraphs([42])).
et_provenance_page('c026_2024_et_00042','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00042','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00043','ET 2.1','Centro Empresarial Queiroz Galvao, Torre Cicero Dias, 18° e 19° andar CEP: 51020-280 — Recife - PE').
clause_of('c026_2024_et_00043','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',43,'Centro Empresarial Queiroz Galvao, Torre Cicero Dias, 18° e 19° andar CEP: 51020-280 — Recife - PE').
et_source_item('et_ocs_026_2024',43,'pagina_21').
et_source_location('et_ocs_026_2024',43,pages([21])).
et_specification('et_ocs_026_2024',43,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Centro Empresarial Queiroz Galvao, Torre Cicero Dias, 18° e 19° andar CEP: 51020-280 — Recife - PE').
et_provenance('c026_2024_et_00043','et_ocs_026_2024',paragraphs([43])).
et_provenance_page('c026_2024_et_00043','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00043','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00044','ET 2.1','aA').
clause_of('c026_2024_et_00044','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',44,'aA').
et_source_item('et_ocs_026_2024',44,'pagina_21').
et_source_location('et_ocs_026_2024',44,pages([21])).
et_specification('et_ocs_026_2024',44,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','aA').
et_provenance('c026_2024_et_00044','et_ocs_026_2024',paragraphs([44])).
et_provenance_page('c026_2024_et_00044','et_ocs_026_2024',pages([21])).
et_clause_scope('c026_2024_et_00044','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00045','ET 2.1','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00045','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',45,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',45,'pagina_22').
et_source_location('et_ocs_026_2024',45,pages([22])).
et_specification('et_ocs_026_2024',45,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00045','et_ocs_026_2024',paragraphs([45])).
et_provenance_page('c026_2024_et_00045','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00045','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00046','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
clause_of('c026_2024_et_00046','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',46,'2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_source_item('et_ocs_026_2024',46,'2.2').
et_source_location('et_ocs_026_2024',46,pages([22])).
et_specification('et_ocs_026_2024',46,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_provenance('c026_2024_et_00046','et_ocs_026_2024',paragraphs([46])).
et_provenance_page('c026_2024_et_00046','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00046','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00047','ET 3','3. DESCRIÇÃO DO OBJETO A U').
clause_of('c026_2024_et_00047','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',47,'3. DESCRIÇÃO DO OBJETO A U').
et_source_item('et_ocs_026_2024',47,'3').
et_source_location('et_ocs_026_2024',47,pages([22])).
et_specification('et_ocs_026_2024',47,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3. DESCRIÇÃO DO OBJETO A U').
et_provenance('c026_2024_et_00047','et_ocs_026_2024',paragraphs([47])).
et_provenance_page('c026_2024_et_00047','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00047','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00048','ET 3.1','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo Q A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em SI mídias portáteis, como tokens USB ou nuvem. I S').
clause_of('c026_2024_et_00048','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',48,'3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo Q A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em SI mídias portáteis, como tokens USB ou nuvem. I S').
et_source_item('et_ocs_026_2024',48,'3.1').
et_source_location('et_ocs_026_2024',48,pages([22])).
et_specification('et_ocs_026_2024',48,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo Q A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em SI mídias portáteis, como tokens USB ou nuvem. I S').
et_provenance('c026_2024_et_00048','et_ocs_026_2024',paragraphs([48])).
et_provenance_page('c026_2024_et_00048','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00048','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00049','ET 3.2','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P DE ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. E').
clause_of('c026_2024_et_00049','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',49,'3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P DE ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. E').
et_source_item('et_ocs_026_2024',49,'3.2').
et_source_location('et_ocs_026_2024',49,pages([22])).
et_specification('et_ocs_026_2024',49,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P DE ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. E').
et_provenance('c026_2024_et_00049','et_ocs_026_2024',paragraphs([49])).
et_provenance_page('c026_2024_et_00049','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00049','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00050','ET 3.3','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços -X ES CÓ D').
clause_of('c026_2024_et_00050','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',50,'3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços -X ES CÓ D').
et_source_item('et_ocs_026_2024',50,'3.3').
et_source_location('et_ocs_026_2024',50,pages([22])).
et_specification('et_ocs_026_2024',50,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços -X ES CÓ D').
et_provenance('c026_2024_et_00050','et_ocs_026_2024',paragraphs([50])).
et_provenance_page('c026_2024_et_00050','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00050','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00051','ET 3.3.1','3.3.1. Certificado digital e-Social (A1) XX RG').
clause_of('c026_2024_et_00051','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',51,'3.3.1. Certificado digital e-Social (A1) XX RG').
et_source_item('et_ocs_026_2024',51,'3.3.1').
et_source_location('et_ocs_026_2024',51,pages([22])).
et_specification('et_ocs_026_2024',51,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.1. Certificado digital e-Social (A1) XX RG').
et_provenance('c026_2024_et_00051','et_ocs_026_2024',paragraphs([51])).
et_provenance_page('c026_2024_et_00051','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00051','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00052','ET 3.3.1.1','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de X Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; do e-Social´1. X B O').
clause_of('c026_2024_et_00052','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',52,'3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de X Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; do e-Social´1. X B O').
et_source_item('et_ocs_026_2024',52,'3.3.1.1').
et_source_location('et_ocs_026_2024',52,pages([22])).
et_specification('et_ocs_026_2024',52,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de X Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; do e-Social´1. X B O').
et_provenance('c026_2024_et_00052','et_ocs_026_2024',paragraphs([52])).
et_provenance_page('c026_2024_et_00052','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00052','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00053','ET 3.3.1.2','3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação XX A .X').
clause_of('c026_2024_et_00053','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',53,'3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação XX A .X').
et_source_item('et_ocs_026_2024',53,'3.3.1.2').
et_source_location('et_ocs_026_2024',53,pages([22])).
et_specification('et_ocs_026_2024',53,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação XX A .X').
et_provenance('c026_2024_et_00053','et_ocs_026_2024',paragraphs([53])).
et_provenance_page('c026_2024_et_00053','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00053','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00054','ET 2','2. IN').
clause_of('c026_2024_et_00054','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',54,'2. IN').
et_source_item('et_ocs_026_2024',54,'2').
et_source_location('et_ocs_026_2024',54,pages([22])).
et_specification('et_ocs_026_2024',54,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00054','et_ocs_026_2024',paragraphs([54])).
et_provenance_page('c026_2024_et_00054','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00054','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00055','ET 3.3.2','3.3.2. Certificado digital e-CNPJ (A3)').
clause_of('c026_2024_et_00055','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',55,'3.3.2. Certificado digital e-CNPJ (A3)').
et_source_item('et_ocs_026_2024',55,'3.3.2').
et_source_location('et_ocs_026_2024',55,pages([22])).
et_specification('et_ocs_026_2024',55,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.2. Certificado digital e-CNPJ (A3)').
et_provenance('c026_2024_et_00055','et_ocs_026_2024',paragraphs([55])).
et_provenance_page('c026_2024_et_00055','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00055','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00056','ET 3.3.2.1','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; T IS').
clause_of('c026_2024_et_00056','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',56,'3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; T IS').
et_source_item('et_ocs_026_2024',56,'3.3.2.1').
et_source_location('et_ocs_026_2024',56,pages([22])).
et_specification('et_ocs_026_2024',56,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; T IS').
et_provenance('c026_2024_et_00056','et_ocs_026_2024',paragraphs([56])).
et_provenance_page('c026_2024_et_00056','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00056','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00057','ET 3.3.2.2','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e CR PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c026_2024_et_00057','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',57,'3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e CR PKCS#11 e utilitários de gerenciamento de certificados).').
et_source_item('et_ocs_026_2024',57,'3.3.2.2').
et_source_location('et_ocs_026_2024',57,pages([22])).
et_specification('et_ocs_026_2024',57,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e CR PKCS#11 e utilitários de gerenciamento de certificados).').
et_provenance('c026_2024_et_00057','et_ocs_026_2024',paragraphs([57])).
et_provenance_page('c026_2024_et_00057','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00057','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00058','ET 3.3.2.3','3.3.2.3. Gestão dos tokens no BNDES LA').
clause_of('c026_2024_et_00058','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',58,'3.3.2.3. Gestão dos tokens no BNDES LA').
et_source_item('et_ocs_026_2024',58,'3.3.2.3').
et_source_location('et_ocs_026_2024',58,pages([22])).
et_specification('et_ocs_026_2024',58,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.2.3. Gestão dos tokens no BNDES LA').
et_provenance('c026_2024_et_00058','et_ocs_026_2024',paragraphs([58])).
et_provenance_page('c026_2024_et_00058','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00058','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00059','ET 3.3.2.3.1','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens EL será conforme o estabelecido no item 3.9. :5 AB').
clause_of('c026_2024_et_00059','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',59,'3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens EL será conforme o estabelecido no item 3.9. :5 AB').
et_source_item('et_ocs_026_2024',59,'3.3.2.3.1').
et_source_location('et_ocs_026_2024',59,pages([22])).
et_specification('et_ocs_026_2024',59,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens EL será conforme o estabelecido no item 3.9. :5 AB').
et_provenance('c026_2024_et_00059','et_ocs_026_2024',paragraphs([59])).
et_provenance_page('c026_2024_et_00059','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00059','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00060','ET 3.3.3','3.3.3. Visitas solicitadas').
clause_of('c026_2024_et_00060','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',60,'3.3.3. Visitas solicitadas').
et_source_item('et_ocs_026_2024',60,'3.3.3').
et_source_location('et_ocs_026_2024',60,pages([22])).
et_specification('et_ocs_026_2024',60,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.3. Visitas solicitadas').
et_provenance('c026_2024_et_00060','et_ocs_026_2024',paragraphs([60])).
et_provenance_page('c026_2024_et_00060','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00060','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00061','ET 3.3.3.1','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, IS a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
clause_of('c026_2024_et_00061','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',61,'3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, IS a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_source_item('et_ocs_026_2024',61,'3.3.3.1').
et_source_location('et_ocs_026_2024',61,pages([22])).
et_specification('et_ocs_026_2024',61,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, IS a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_provenance('c026_2024_et_00061','et_ocs_026_2024',paragraphs([61])).
et_provenance_page('c026_2024_et_00061','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_et_00061','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00062','ET 3.3.3.1','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00062','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',62,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',62,'pagina_23').
et_source_location('et_ocs_026_2024',62,pages([23])).
et_specification('et_ocs_026_2024',62,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00062','et_ocs_026_2024',paragraphs([62])).
et_provenance_page('c026_2024_et_00062','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00062','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00063','ET 3.4','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
clause_of('c026_2024_et_00063','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',63,'3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_source_item('et_ocs_026_2024',63,'3.4').
et_source_location('et_ocs_026_2024',63,pages([23])).
et_specification('et_ocs_026_2024',63,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_provenance('c026_2024_et_00063','et_ocs_026_2024',paragraphs([63])).
et_provenance_page('c026_2024_et_00063','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00063','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00064','ET 3.4.1','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; A').
clause_of('c026_2024_et_00064','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',64,'3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; A').
et_source_item('et_ocs_026_2024',64,'3.4.1').
et_source_location('et_ocs_026_2024',64,pages([23])).
et_specification('et_ocs_026_2024',64,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; A').
et_provenance('c026_2024_et_00064','et_ocs_026_2024',paragraphs([64])).
et_provenance_page('c026_2024_et_00064','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00064','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00065','ET 3.4.2','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que U seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. Q').
clause_of('c026_2024_et_00065','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',65,'3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que U seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. Q').
et_source_item('et_ocs_026_2024',65,'3.4.2').
et_source_location('et_ocs_026_2024',65,pages([23])).
et_specification('et_ocs_026_2024',65,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que U seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. Q').
et_provenance('c026_2024_et_00065','et_ocs_026_2024',paragraphs([65])).
et_provenance_page('c026_2024_et_00065','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00065','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00066','ET 3.4.3','3.4.3. Certificado digital internacional SSL OV Wildcard SI I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um DE único domínio, com apenas um certificado. E').
clause_of('c026_2024_et_00066','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',66,'3.4.3. Certificado digital internacional SSL OV Wildcard SI I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um DE único domínio, com apenas um certificado. E').
et_source_item('et_ocs_026_2024',66,'3.4.3').
et_source_location('et_ocs_026_2024',66,pages([23])).
et_specification('et_ocs_026_2024',66,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.3. Certificado digital internacional SSL OV Wildcard SI I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um DE único domínio, com apenas um certificado. E').
et_provenance('c026_2024_et_00066','et_ocs_026_2024',paragraphs([66])).
et_provenance_page('c026_2024_et_00066','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00066','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00067','ET 3.4.4','3.4.4. Certificado digital internacional SSL OV de propósito específico -X ES CÓ').
clause_of('c026_2024_et_00067','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',67,'3.4.4. Certificado digital internacional SSL OV de propósito específico -X ES CÓ').
et_source_item('et_ocs_026_2024',67,'3.4.4').
et_source_location('et_ocs_026_2024',67,pages([23])).
et_specification('et_ocs_026_2024',67,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.4. Certificado digital internacional SSL OV de propósito específico -X ES CÓ').
et_provenance('c026_2024_et_00067','et_ocs_026_2024',paragraphs([67])).
et_provenance_page('c026_2024_et_00067','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00067','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00068','ET 3.4.4.1','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, D para atender domínios específicos, como por exemplo, bndes.gov.br. XX RG').
clause_of('c026_2024_et_00068','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',68,'3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, D para atender domínios específicos, como por exemplo, bndes.gov.br. XX RG').
et_source_item('et_ocs_026_2024',68,'3.4.4.1').
et_source_location('et_ocs_026_2024',68,pages([23])).
et_specification('et_ocs_026_2024',68,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, D para atender domínios específicos, como por exemplo, bndes.gov.br. XX RG').
et_provenance('c026_2024_et_00068','et_ocs_026_2024',paragraphs([68])).
et_provenance_page('c026_2024_et_00068','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00068','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00069','ET 3.4.4.2','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. X X B O').
clause_of('c026_2024_et_00069','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',69,'3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. X X B O').
et_source_item('et_ocs_026_2024',69,'3.4.4.2').
et_source_location('et_ocs_026_2024',69,pages([23])).
et_specification('et_ocs_026_2024',69,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. X X B O').
et_provenance('c026_2024_et_00069','et_ocs_026_2024',paragraphs([69])).
et_provenance_page('c026_2024_et_00069','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00069','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00070','ET 3.4.4.3','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; XX A').
clause_of('c026_2024_et_00070','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',70,'3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; XX A').
et_source_item('et_ocs_026_2024',70,'3.4.4.3').
et_source_location('et_ocs_026_2024',70,pages([23])).
et_specification('et_ocs_026_2024',70,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; XX A').
et_provenance('c026_2024_et_00070','et_ocs_026_2024',paragraphs([70])).
et_provenance_page('c026_2024_et_00070','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00070','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00071','ET 3.4.5','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV .X').
clause_of('c026_2024_et_00071','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',71,'3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV .X').
et_source_item('et_ocs_026_2024',71,'3.4.5').
et_source_location('et_ocs_026_2024',71,pages([23])).
et_specification('et_ocs_026_2024',71,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV .X').
et_provenance('c026_2024_et_00071','et_ocs_026_2024',paragraphs([71])).
et_provenance_page('c026_2024_et_00071','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00071','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00072','ET 2','2. IN').
clause_of('c026_2024_et_00072','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',72,'2. IN').
et_source_item('et_ocs_026_2024',72,'2').
et_source_location('et_ocs_026_2024',72,pages([23])).
et_specification('et_ocs_026_2024',72,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00072','et_ocs_026_2024',paragraphs([72])).
et_provenance_page('c026_2024_et_00072','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00072','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00073','ET 3.4.5.1','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN T (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 IS').
clause_of('c026_2024_et_00073','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',73,'3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN T (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 IS').
et_source_item('et_ocs_026_2024',73,'3.4.5.1').
et_source_location('et_ocs_026_2024',73,pages([23])).
et_specification('et_ocs_026_2024',73,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN T (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 IS').
et_provenance('c026_2024_et_00073','et_ocs_026_2024',paragraphs([73])).
et_provenance_page('c026_2024_et_00073','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00073','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00074','ET 3.4.5.2','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá CR corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; LA').
clause_of('c026_2024_et_00074','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',74,'3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá CR corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; LA').
et_source_item('et_ocs_026_2024',74,'3.4.5.2').
et_source_location('et_ocs_026_2024',74,pages([23])).
et_specification('et_ocs_026_2024',74,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá CR corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; LA').
et_provenance('c026_2024_et_00074','et_ocs_026_2024',paragraphs([74])).
et_provenance_page('c026_2024_et_00074','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00074','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00075','ET 3.4.6','3.4.6. Certificado digital internacional SSL EV de propósito específico EL').
clause_of('c026_2024_et_00075','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',75,'3.4.6. Certificado digital internacional SSL EV de propósito específico EL').
et_source_item('et_ocs_026_2024',75,'3.4.6').
et_source_location('et_ocs_026_2024',75,pages([23])).
et_specification('et_ocs_026_2024',75,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.6. Certificado digital internacional SSL EV de propósito específico EL').
et_provenance('c026_2024_et_00075','et_ocs_026_2024',paragraphs([75])).
et_provenance_page('c026_2024_et_00075','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00075','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00076','ET 3.4.6.1','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :5 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser AB internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; IS').
clause_of('c026_2024_et_00076','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',76,'3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :5 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser AB internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; IS').
et_source_item('et_ocs_026_2024',76,'3.4.6.1').
et_source_location('et_ocs_026_2024',76,pages([23])).
et_specification('et_ocs_026_2024',76,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :5 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser AB internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; IS').
et_provenance('c026_2024_et_00076','et_ocs_026_2024',paragraphs([76])).
et_provenance_page('c026_2024_et_00076','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00076','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00077','ET 3.4.6.2','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
clause_of('c026_2024_et_00077','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',77,'3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_source_item('et_ocs_026_2024',77,'3.4.6.2').
et_source_location('et_ocs_026_2024',77,pages([23])).
et_specification('et_ocs_026_2024',77,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_provenance('c026_2024_et_00077','et_ocs_026_2024',paragraphs([77])).
et_provenance_page('c026_2024_et_00077','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00077','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00078','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c026_2024_et_00078','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',78,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_026_2024',78,'5.2').
et_source_location('et_ocs_026_2024',78,pages([23])).
et_specification('et_ocs_026_2024',78,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c026_2024_et_00078','et_ocs_026_2024',paragraphs([78])).
et_provenance_page('c026_2024_et_00078','et_ocs_026_2024',pages([23])).
et_clause_scope('c026_2024_et_00078','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00079','ET 5.2','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00079','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',79,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',79,'pagina_24').
et_source_location('et_ocs_026_2024',79,pages([24])).
et_specification('et_ocs_026_2024',79,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00079','et_ocs_026_2024',paragraphs([79])).
et_provenance_page('c026_2024_et_00079','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00079','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00080','ET 3.5','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
clause_of('c026_2024_et_00080','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',80,'3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_source_item('et_ocs_026_2024',80,'3.5').
et_source_location('et_ocs_026_2024',80,pages([24])).
et_specification('et_ocs_026_2024',80,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_provenance('c026_2024_et_00080','et_ocs_026_2024',paragraphs([80])).
et_provenance_page('c026_2024_et_00080','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00080','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00081','ET 3.5.1','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF A em nuvem (A3); U').
clause_of('c026_2024_et_00081','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',81,'3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF A em nuvem (A3); U').
et_source_item('et_ocs_026_2024',81,'3.5.1').
et_source_location('et_ocs_026_2024',81,pages([24])).
et_specification('et_ocs_026_2024',81,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF A em nuvem (A3); U').
et_provenance('c026_2024_et_00081','et_ocs_026_2024',paragraphs([81])).
et_provenance_page('c026_2024_et_00081','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00081','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00082','ET 3.5.2','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) Q ou na nuvem, conforme a solicitação do BNDES; SI I').
clause_of('c026_2024_et_00082','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',82,'3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) Q ou na nuvem, conforme a solicitação do BNDES; SI I').
et_source_item('et_ocs_026_2024',82,'3.5.2').
et_source_location('et_ocs_026_2024',82,pages([24])).
et_specification('et_ocs_026_2024',82,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) Q ou na nuvem, conforme a solicitação do BNDES; SI I').
et_provenance('c026_2024_et_00082','et_ocs_026_2024',paragraphs([82])).
et_provenance_page('c026_2024_et_00082','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00082','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00083','ET 3.5.3','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 S (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). DE').
clause_of('c026_2024_et_00083','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',83,'3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 S (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). DE').
et_source_item('et_ocs_026_2024',83,'3.5.3').
et_source_location('et_ocs_026_2024',83,pages([24])).
et_specification('et_ocs_026_2024',83,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 S (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). DE').
et_provenance('c026_2024_et_00083','et_ocs_026_2024',paragraphs([83])).
et_provenance_page('c026_2024_et_00083','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00083','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00084','ET 3.5.4','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para E assinaturas através do Microsoft CryptoAPI. -X ES CÓ').
clause_of('c026_2024_et_00084','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',84,'3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para E assinaturas através do Microsoft CryptoAPI. -X ES CÓ').
et_source_item('et_ocs_026_2024',84,'3.5.4').
et_source_location('et_ocs_026_2024',84,pages([24])).
et_specification('et_ocs_026_2024',84,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para E assinaturas através do Microsoft CryptoAPI. -X ES CÓ').
et_provenance('c026_2024_et_00084','et_ocs_026_2024',paragraphs([84])).
et_provenance_page('c026_2024_et_00084','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00084','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00085','ET 3.5.5','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. D XX RG').
clause_of('c026_2024_et_00085','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',85,'3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. D XX RG').
et_source_item('et_ocs_026_2024',85,'3.5.5').
et_source_location('et_ocs_026_2024',85,pages([24])).
et_specification('et_ocs_026_2024',85,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. D XX RG').
et_provenance('c026_2024_et_00085','et_ocs_026_2024',paragraphs([85])).
et_provenance_page('c026_2024_et_00085','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00085','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00086','ET 3.5.6','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e X serviços de assinatura digital; X B O').
clause_of('c026_2024_et_00086','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',86,'3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e X serviços de assinatura digital; X B O').
et_source_item('et_ocs_026_2024',86,'3.5.6').
et_source_location('et_ocs_026_2024',86,pages([24])).
et_specification('et_ocs_026_2024',86,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e X serviços de assinatura digital; X B O').
et_provenance('c026_2024_et_00086','et_ocs_026_2024',paragraphs([86])).
et_provenance_page('c026_2024_et_00086','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00086','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00087','ET 3.5.6.1','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; XX A').
clause_of('c026_2024_et_00087','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',87,'3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; XX A').
et_source_item('et_ocs_026_2024',87,'3.5.6.1').
et_source_location('et_ocs_026_2024',87,pages([24])).
et_specification('et_ocs_026_2024',87,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; XX A').
et_provenance('c026_2024_et_00087','et_ocs_026_2024',paragraphs([87])).
et_provenance_page('c026_2024_et_00087','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00087','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00088','ET 3.5.6.2','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por .X').
clause_of('c026_2024_et_00088','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',88,'3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por .X').
et_source_item('et_ocs_026_2024',88,'3.5.6.2').
et_source_location('et_ocs_026_2024',88,pages([24])).
et_specification('et_ocs_026_2024',88,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por .X').
et_provenance('c026_2024_et_00088','et_ocs_026_2024',paragraphs([88])).
et_provenance_page('c026_2024_et_00088','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00088','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00089','ET 2','2. IN login, senha e 2º fator de autenticação; T').
clause_of('c026_2024_et_00089','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',89,'2. IN login, senha e 2º fator de autenticação; T').
et_source_item('et_ocs_026_2024',89,'2').
et_source_location('et_ocs_026_2024',89,pages([24])).
et_specification('et_ocs_026_2024',89,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN login, senha e 2º fator de autenticação; T').
et_provenance('c026_2024_et_00089','et_ocs_026_2024',paragraphs([89])).
et_provenance_page('c026_2024_et_00089','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00089','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00090','ET 3.5.6.3','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador IS (Windows e MacOS); CR').
clause_of('c026_2024_et_00090','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',90,'3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador IS (Windows e MacOS); CR').
et_source_item('et_ocs_026_2024',90,'3.5.6.3').
et_source_location('et_ocs_026_2024',90,pages([24])).
et_specification('et_ocs_026_2024',90,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador IS (Windows e MacOS); CR').
et_provenance('c026_2024_et_00090','et_ocs_026_2024',paragraphs([90])).
et_provenance_page('c026_2024_et_00090','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00090','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00091','ET 3.5.6.4','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; LA').
clause_of('c026_2024_et_00091','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',91,'3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; LA').
et_source_item('et_ocs_026_2024',91,'3.5.6.4').
et_source_location('et_ocs_026_2024',91,pages([24])).
et_specification('et_ocs_026_2024',91,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; LA').
et_provenance('c026_2024_et_00091','et_ocs_026_2024',paragraphs([91])).
et_provenance_page('c026_2024_et_00091','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00091','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00092','ET 3.5.7','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. EL').
clause_of('c026_2024_et_00092','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',92,'3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. EL').
et_source_item('et_ocs_026_2024',92,'3.5.7').
et_source_location('et_ocs_026_2024',92,pages([24])).
et_specification('et_ocs_026_2024',92,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. EL').
et_provenance('c026_2024_et_00092','et_ocs_026_2024',paragraphs([92])).
et_provenance_page('c026_2024_et_00092','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00092','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00093','ET 3.5.8','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência. :5 AB').
clause_of('c026_2024_et_00093','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',93,'3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência. :5 AB').
et_source_item('et_ocs_026_2024',93,'3.5.8').
et_source_location('et_ocs_026_2024',93,pages([24])).
et_specification('et_ocs_026_2024',93,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência. :5 AB').
et_provenance('c026_2024_et_00093','et_ocs_026_2024',paragraphs([93])).
et_provenance_page('c026_2024_et_00093','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00093','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00094','ET 3.5.9','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em IS qualquer uma das unidades funcionais do BNDES listadas no item 2.').
clause_of('c026_2024_et_00094','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',94,'3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em IS qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_source_item('et_ocs_026_2024',94,'3.5.9').
et_source_location('et_ocs_026_2024',94,pages([24])).
et_specification('et_ocs_026_2024',94,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em IS qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_provenance('c026_2024_et_00094','et_ocs_026_2024',paragraphs([94])).
et_provenance_page('c026_2024_et_00094','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00094','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00095','ET 3.5.9.1','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
clause_of('c026_2024_et_00095','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',95,'3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
et_source_item('et_ocs_026_2024',95,'3.5.9.1').
et_source_location('et_ocs_026_2024',95,pages([24])).
et_specification('et_ocs_026_2024',95,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
et_provenance('c026_2024_et_00095','et_ocs_026_2024',paragraphs([95])).
et_provenance_page('c026_2024_et_00095','et_ocs_026_2024',pages([24])).
et_clause_scope('c026_2024_et_00095','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00096','ET 3.5.9.1','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00096','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',96,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',96,'pagina_25').
et_source_location('et_ocs_026_2024',96,pages([25])).
et_specification('et_ocs_026_2024',96,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00096','et_ocs_026_2024',paragraphs([96])).
et_provenance_page('c026_2024_et_00096','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00096','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00097','ET 3.5.9.1','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
clause_of('c026_2024_et_00097','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',97,'3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_source_item('et_ocs_026_2024',97,'3.5.9.1').
et_source_location('et_ocs_026_2024',97,pages([25])).
et_specification('et_ocs_026_2024',97,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_provenance('c026_2024_et_00097','et_ocs_026_2024',paragraphs([97])).
et_provenance_page('c026_2024_et_00097','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00097','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00098','ET 3.5.9.2','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a A U prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. Q').
clause_of('c026_2024_et_00098','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',98,'3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a A U prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. Q').
et_source_item('et_ocs_026_2024',98,'3.5.9.2').
et_source_location('et_ocs_026_2024',98,pages([25])).
et_specification('et_ocs_026_2024',98,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a A U prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. Q').
et_provenance('c026_2024_et_00098','et_ocs_026_2024',paragraphs([98])).
et_provenance_page('c026_2024_et_00098','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00098','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00099','ET 3.5.10','3.5.10.Renovação de certificado digital e-CPF (A3) SI I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência S contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na BN P emissão do certificado. DE').
clause_of('c026_2024_et_00099','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',99,'3.5.10.Renovação de certificado digital e-CPF (A3) SI I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência S contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na BN P emissão do certificado. DE').
et_source_item('et_ocs_026_2024',99,'3.5.10').
et_source_location('et_ocs_026_2024',99,pages([25])).
et_specification('et_ocs_026_2024',99,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.10.Renovação de certificado digital e-CPF (A3) SI I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência S contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na BN P emissão do certificado. DE').
et_provenance('c026_2024_et_00099','et_ocs_026_2024',paragraphs([99])).
et_provenance_page('c026_2024_et_00099','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00099','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00100','ET 3.5.10.2','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente E pela própria Contratada. -X ES CÓ').
clause_of('c026_2024_et_00100','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',100,'3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente E pela própria Contratada. -X ES CÓ').
et_source_item('et_ocs_026_2024',100,'3.5.10.2').
et_source_location('et_ocs_026_2024',100,pages([25])).
et_specification('et_ocs_026_2024',100,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente E pela própria Contratada. -X ES CÓ').
et_provenance('c026_2024_et_00100','et_ocs_026_2024',paragraphs([100])).
et_provenance_page('c026_2024_et_00100','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00100','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00101','ET 3.5.10.3','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, token do usuário. D não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo XX RG').
clause_of('c026_2024_et_00101','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',101,'3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, token do usuário. D não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo XX RG').
et_source_item('et_ocs_026_2024',101,'3.5.10.3').
et_source_location('et_ocs_026_2024',101,pages([25])).
et_specification('et_ocs_026_2024',101,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, token do usuário. D não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo XX RG').
et_provenance('c026_2024_et_00101','et_ocs_026_2024',paragraphs([101])).
et_provenance_page('c026_2024_et_00101','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00101','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00102','ET 3.5.10.4','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da X entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
clause_of('c026_2024_et_00102','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',102,'3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da X entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_source_item('et_ocs_026_2024',102,'3.5.10.4').
et_source_location('et_ocs_026_2024',102,pages([25])).
et_specification('et_ocs_026_2024',102,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da X entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_provenance('c026_2024_et_00102','et_ocs_026_2024',paragraphs([102])).
et_provenance_page('c026_2024_et_00102','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00102','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00103','ET 3.5.11','3.5.11.Gestão dos tokens no BNDES X B O').
clause_of('c026_2024_et_00103','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',103,'3.5.11.Gestão dos tokens no BNDES X B O').
et_source_item('et_ocs_026_2024',103,'3.5.11').
et_source_location('et_ocs_026_2024',103,pages([25])).
et_specification('et_ocs_026_2024',103,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.11.Gestão dos tokens no BNDES X B O').
et_provenance('c026_2024_et_00103','et_ocs_026_2024',paragraphs([103])).
et_provenance_page('c026_2024_et_00103','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00103','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00104','ET 3.5.11.1','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por XX A videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens .X').
clause_of('c026_2024_et_00104','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',104,'3.5.11.1. Visando promover a emissão remota dos certificados via web ou por XX A videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens .X').
et_source_item('et_ocs_026_2024',104,'3.5.11.1').
et_source_location('et_ocs_026_2024',104,pages([25])).
et_specification('et_ocs_026_2024',104,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por XX A videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens .X').
et_provenance('c026_2024_et_00104','et_ocs_026_2024',paragraphs([104])).
et_provenance_page('c026_2024_et_00104','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00104','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00105','ET 2','2. IN será conforme o estabelecido no item 3.9. T IS').
clause_of('c026_2024_et_00105','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',105,'2. IN será conforme o estabelecido no item 3.9. T IS').
et_source_item('et_ocs_026_2024',105,'2').
et_source_location('et_ocs_026_2024',105,pages([25])).
et_specification('et_ocs_026_2024',105,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN será conforme o estabelecido no item 3.9. T IS').
et_provenance('c026_2024_et_00105','et_ocs_026_2024',paragraphs([105])).
et_provenance_page('c026_2024_et_00105','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00105','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00106','ET 3.5.12','3.5.12. Visitas solicitadas').
clause_of('c026_2024_et_00106','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',106,'3.5.12. Visitas solicitadas').
et_source_item('et_ocs_026_2024',106,'3.5.12').
et_source_location('et_ocs_026_2024',106,pages([25])).
et_specification('et_ocs_026_2024',106,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.12. Visitas solicitadas').
et_provenance('c026_2024_et_00106','et_ocs_026_2024',paragraphs([106])).
et_provenance_page('c026_2024_et_00106','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00106','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00107','ET 3.5.12.1','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu CR critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. LA').
clause_of('c026_2024_et_00107','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',107,'3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu CR critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. LA').
et_source_item('et_ocs_026_2024',107,'3.5.12.1').
et_source_location('et_ocs_026_2024',107,pages([25])).
et_specification('et_ocs_026_2024',107,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu CR critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. LA').
et_provenance('c026_2024_et_00107','et_ocs_026_2024',paragraphs([107])).
et_provenance_page('c026_2024_et_00107','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00107','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00108','ET 3.6','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
clause_of('c026_2024_et_00108','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',108,'3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_source_item('et_ocs_026_2024',108,'3.6').
et_source_location('et_ocs_026_2024',108,pages([25])).
et_specification('et_ocs_026_2024',108,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_provenance('c026_2024_et_00108','et_ocs_026_2024',paragraphs([108])).
et_provenance_page('c026_2024_et_00108','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00108','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00109','ET 3.6.1','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil EL').
clause_of('c026_2024_et_00109','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',109,'3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil EL').
et_source_item('et_ocs_026_2024',109,'3.6.1').
et_source_location('et_ocs_026_2024',109,pages([25])).
et_specification('et_ocs_026_2024',109,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil EL').
et_provenance('c026_2024_et_00109','et_ocs_026_2024',paragraphs([109])).
et_provenance_page('c026_2024_et_00109','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00109','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00110','ET 3.6.1.1','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :5 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open AB Finance Brasil3 ou documentação que vier a sucedê-lo.').
clause_of('c026_2024_et_00110','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',110,'3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :5 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open AB Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_026_2024',110,'3.6.1.1').
et_source_location('et_ocs_026_2024',110,pages([25])).
et_specification('et_ocs_026_2024',110,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :5 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open AB Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_provenance('c026_2024_et_00110','et_ocs_026_2024',paragraphs([110])).
et_provenance_page('c026_2024_et_00110','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00110','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00111','ET 3.6.2','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil IS /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
clause_of('c026_2024_et_00111','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',111,'3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil IS /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_source_item('et_ocs_026_2024',111,'3.6.2').
et_source_location('et_ocs_026_2024',111,pages([25])).
et_specification('et_ocs_026_2024',111,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil IS /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_provenance('c026_2024_et_00111','et_ocs_026_2024',paragraphs([111])).
et_provenance_page('c026_2024_et_00111','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00111','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00112','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c026_2024_et_00112','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',112,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_026_2024',112,'5.2').
et_source_location('et_ocs_026_2024',112,pages([25])).
et_specification('et_ocs_026_2024',112,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c026_2024_et_00112','et_ocs_026_2024',paragraphs([112])).
et_provenance_page('c026_2024_et_00112','et_ocs_026_2024',pages([25])).
et_clause_scope('c026_2024_et_00112','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00113','ET 5.2','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00113','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',113,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',113,'pagina_26').
et_source_location('et_ocs_026_2024',113,pages([26])).
et_specification('et_ocs_026_2024',113,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00113','et_ocs_026_2024',paragraphs([113])).
et_provenance_page('c026_2024_et_00113','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00113','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00114','ET 3.6.2.1','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
clause_of('c026_2024_et_00114','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',114,'3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_026_2024',114,'3.6.2.1').
et_source_location('et_ocs_026_2024',114,pages([26])).
et_specification('et_ocs_026_2024',114,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_provenance('c026_2024_et_00114','et_ocs_026_2024',paragraphs([114])).
et_provenance_page('c026_2024_et_00114','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00114','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00115','ET 3.6.3','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil A U').
clause_of('c026_2024_et_00115','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',115,'3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil A U').
et_source_item('et_ocs_026_2024',115,'3.6.3').
et_source_location('et_ocs_026_2024',115,pages([26])).
et_specification('et_ocs_026_2024',115,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil A U').
et_provenance('c026_2024_et_00115','et_ocs_026_2024',paragraphs([115])).
et_provenance_page('c026_2024_et_00115','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00115','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00116','ET 3.6.3.1','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações Q vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. SI').
clause_of('c026_2024_et_00116','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',116,'3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações Q vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. SI').
et_source_item('et_ocs_026_2024',116,'3.6.3.1').
et_source_location('et_ocs_026_2024',116,pages([26])).
et_specification('et_ocs_026_2024',116,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações Q vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. SI').
et_provenance('c026_2024_et_00116','et_ocs_026_2024',paragraphs([116])).
et_provenance_page('c026_2024_et_00116','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00116','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00117','ET 3.6.4','3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB DE ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; E').
clause_of('c026_2024_et_00117','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',117,'3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB DE ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; E').
et_source_item('et_ocs_026_2024',117,'3.6.4').
et_source_location('et_ocs_026_2024',117,pages([26])).
et_specification('et_ocs_026_2024',117,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB DE ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; E').
et_provenance('c026_2024_et_00117','et_ocs_026_2024',paragraphs([117])).
et_provenance_page('c026_2024_et_00117','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00117','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00118','ET 3.6.4.2','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o -X ES SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil; D XX RG').
clause_of('c026_2024_et_00118','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',118,'3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o -X ES SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil; D XX RG').
et_source_item('et_ocs_026_2024',118,'3.6.4.2').
et_source_location('et_ocs_026_2024',118,pages([26])).
et_specification('et_ocs_026_2024',118,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o -X ES SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil; D XX RG').
et_provenance('c026_2024_et_00118','et_ocs_026_2024',paragraphs([118])).
et_provenance_page('c026_2024_et_00118','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00118','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00119','ET 3.6.4.3','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que X vier a sucedê-lo.').
clause_of('c026_2024_et_00119','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',119,'3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que X vier a sucedê-lo.').
et_source_item('et_ocs_026_2024',119,'3.6.4.3').
et_source_location('et_ocs_026_2024',119,pages([26])).
et_specification('et_ocs_026_2024',119,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que X vier a sucedê-lo.').
et_provenance('c026_2024_et_00119','et_ocs_026_2024',paragraphs([119])).
et_provenance_page('c026_2024_et_00119','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00119','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00120','ET 3.6.5','3.6.5. Visitas solicitadas X B O XX A').
clause_of('c026_2024_et_00120','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',120,'3.6.5. Visitas solicitadas X B O XX A').
et_source_item('et_ocs_026_2024',120,'3.6.5').
et_source_location('et_ocs_026_2024',120,pages([26])).
et_specification('et_ocs_026_2024',120,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.5. Visitas solicitadas X B O XX A').
et_provenance('c026_2024_et_00120','et_ocs_026_2024',paragraphs([120])).
et_provenance_page('c026_2024_et_00120','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00120','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00121','ET 3.6.5.1','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, .X').
clause_of('c026_2024_et_00121','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',121,'3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, .X').
et_source_item('et_ocs_026_2024',121,'3.6.5.1').
et_source_location('et_ocs_026_2024',121,pages([26])).
et_specification('et_ocs_026_2024',121,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, .X').
et_provenance('c026_2024_et_00121','et_ocs_026_2024',paragraphs([121])).
et_provenance_page('c026_2024_et_00121','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00121','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00122','ET 2','2. IN a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. T IS').
clause_of('c026_2024_et_00122','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',122,'2. IN a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. T IS').
et_source_item('et_ocs_026_2024',122,'2').
et_source_location('et_ocs_026_2024',122,pages([26])).
et_specification('et_ocs_026_2024',122,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. T IS').
et_provenance('c026_2024_et_00122','et_ocs_026_2024',paragraphs([122])).
et_provenance_page('c026_2024_et_00122','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00122','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00123','ET 3.7','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP CR').
clause_of('c026_2024_et_00123','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',123,'3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP CR').
et_source_item('et_ocs_026_2024',123,'3.7').
et_source_location('et_ocs_026_2024',123,pages([26])).
et_specification('et_ocs_026_2024',123,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP CR').
et_provenance('c026_2024_et_00123','et_ocs_026_2024',paragraphs([123])).
et_provenance_page('c026_2024_et_00123','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00123','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00124','ET 3.7.1','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; LA').
clause_of('c026_2024_et_00124','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',124,'3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; LA').
et_source_item('et_ocs_026_2024',124,'3.7.1').
et_source_location('et_ocs_026_2024',124,pages([26])).
et_specification('et_ocs_026_2024',124,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; LA').
et_provenance('c026_2024_et_00124','et_ocs_026_2024',paragraphs([124])).
et_provenance_page('c026_2024_et_00124','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00124','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00125','ET 3.7.2','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação EL de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :5 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. AB IS Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c026_2024_et_00125','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',125,'3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação EL de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :5 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. AB IS Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_026_2024',125,'3.7.2').
et_source_location('et_ocs_026_2024',125,pages([26])).
et_specification('et_ocs_026_2024',125,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação EL de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :5 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. AB IS Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c026_2024_et_00125','et_ocs_026_2024',paragraphs([125])).
et_provenance_page('c026_2024_et_00125','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00125','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00126','ET 5.2','5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c026_2024_et_00126','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',126,'5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_026_2024',126,'5.2').
et_source_location('et_ocs_026_2024',126,pages([26])).
et_specification('et_ocs_026_2024',126,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c026_2024_et_00126','et_ocs_026_2024',paragraphs([126])).
et_provenance_page('c026_2024_et_00126','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00126','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00127','ET 5.2','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5 05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual de Redes do SFN Ver 9.2.pdf').
clause_of('c026_2024_et_00127','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',127,'5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5 05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual de Redes do SFN Ver 9.2.pdf').
et_source_item('et_ocs_026_2024',127,'5.2').
et_source_location('et_ocs_026_2024',127,pages([26])).
et_specification('et_ocs_026_2024',127,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5 05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual de Redes do SFN Ver 9.2.pdf').
et_provenance('c026_2024_et_00127','et_ocs_026_2024',paragraphs([127])).
et_provenance_page('c026_2024_et_00127','et_ocs_026_2024',pages([26])).
et_clause_scope('c026_2024_et_00127','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00128','ET 5.2','mu Classificagdo Documento Ostensivo (Lei n° 13 303/2016)').
clause_of('c026_2024_et_00128','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',128,'mu Classificagdo Documento Ostensivo (Lei n° 13 303/2016)').
et_source_item('et_ocs_026_2024',128,'pagina_27').
et_source_location('et_ocs_026_2024',128,pages([27])).
et_specification('et_ocs_026_2024',128,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','mu Classificagdo Documento Ostensivo (Lei n° 13 303/2016)').
et_provenance('c026_2024_et_00128','et_ocs_026_2024',paragraphs([128])).
et_provenance_page('c026_2024_et_00128','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00128','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00129','ET 3.7.3','3.7.3. Visitas solicitadas').
clause_of('c026_2024_et_00129','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',129,'3.7.3. Visitas solicitadas').
et_source_item('et_ocs_026_2024',129,'3.7.3').
et_source_location('et_ocs_026_2024',129,pages([27])).
et_specification('et_ocs_026_2024',129,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.7.3. Visitas solicitadas').
et_provenance('c026_2024_et_00129','et_ocs_026_2024',paragraphs([129])).
et_provenance_page('c026_2024_et_00129','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00129','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00130','ET 3.7.3.1','3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
clause_of('c026_2024_et_00130','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',130,'3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
et_source_item('et_ocs_026_2024',130,'3.7.3.1').
et_source_location('et_ocs_026_2024',130,pages([27])).
et_specification('et_ocs_026_2024',130,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
et_provenance('c026_2024_et_00130','et_ocs_026_2024',paragraphs([130])).
et_provenance_page('c026_2024_et_00130','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00130','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00131','ET 3.8','3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
clause_of('c026_2024_et_00131','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',131,'3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
et_source_item('et_ocs_026_2024',131,'3.8').
et_source_location('et_ocs_026_2024',131,pages([27])).
et_specification('et_ocs_026_2024',131,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
et_provenance('c026_2024_et_00131','et_ocs_026_2024',paragraphs([131])).
et_provenance_page('c026_2024_et_00131','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00131','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00132','ET 3.8.1','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
clause_of('c026_2024_et_00132','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',132,'3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_source_item('et_ocs_026_2024',132,'3.8.1').
et_source_location('et_ocs_026_2024',132,pages([27])).
et_specification('et_ocs_026_2024',132,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_provenance('c026_2024_et_00132','et_ocs_026_2024',paragraphs([132])).
et_provenance_page('c026_2024_et_00132','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00132','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00133','ET 3.8.1.1','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
clause_of('c026_2024_et_00133','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',133,'3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
et_source_item('et_ocs_026_2024',133,'3.8.1.1').
et_source_location('et_ocs_026_2024',133,pages([27])).
et_specification('et_ocs_026_2024',133,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
et_provenance('c026_2024_et_00133','et_ocs_026_2024',paragraphs([133])).
et_provenance_page('c026_2024_et_00133','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00133','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00134','ET 3.8.1.2','3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigdes” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
clause_of('c026_2024_et_00134','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',134,'3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigdes” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
et_source_item('et_ocs_026_2024',134,'3.8.1.2').
et_source_location('et_ocs_026_2024',134,pages([27])).
et_specification('et_ocs_026_2024',134,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigdes” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
et_provenance('c026_2024_et_00134','et_ocs_026_2024',paragraphs([134])).
et_provenance_page('c026_2024_et_00134','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00134','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00135','ET 3.8.1.2','EGC-Censo® FGC-Contribuigées? FGC-BB"°').
clause_of('c026_2024_et_00135','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',135,'EGC-Censo® FGC-Contribuigées? FGC-BB"°').
et_source_item('et_ocs_026_2024',135,'pagina_27').
et_source_location('et_ocs_026_2024',135,pages([27])).
et_specification('et_ocs_026_2024',135,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','EGC-Censo® FGC-Contribuigées? FGC-BB"°').
et_provenance('c026_2024_et_00135','et_ocs_026_2024',paragraphs([135])).
et_provenance_page('c026_2024_et_00135','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00135','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00136','ET 3.8.2','3.8.2. Certificado digital Cadastro Positivo (A1)').
clause_of('c026_2024_et_00136','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',136,'3.8.2. Certificado digital Cadastro Positivo (A1)').
et_source_item('et_ocs_026_2024',136,'3.8.2').
et_source_location('et_ocs_026_2024',136,pages([27])).
et_specification('et_ocs_026_2024',136,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.2. Certificado digital Cadastro Positivo (A1)').
et_provenance('c026_2024_et_00136','et_ocs_026_2024',paragraphs([136])).
et_provenance_page('c026_2024_et_00136','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00136','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00137','ET 3.8.2.1','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
clause_of('c026_2024_et_00137','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',137,'3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
et_source_item('et_ocs_026_2024',137,'3.8.2.1').
et_source_location('et_ocs_026_2024',137,pages([27])).
et_specification('et_ocs_026_2024',137,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
et_provenance('c026_2024_et_00137','et_ocs_026_2024',paragraphs([137])).
et_provenance_page('c026_2024_et_00137','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00137','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00138','ET 3.8.2.2','3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
clause_of('c026_2024_et_00138','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',138,'3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
et_source_item('et_ocs_026_2024',138,'3.8.2.2').
et_source_location('et_ocs_026_2024',138,pages([27])).
et_specification('et_ocs_026_2024',138,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
et_provenance('c026_2024_et_00138','et_ocs_026_2024',paragraphs([138])).
et_provenance_page('c026_2024_et_00138','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00138','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00139','ET 3.8.2.3','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é parte integrante da Nuclea.').
clause_of('c026_2024_et_00139','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',139,'3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é parte integrante da Nuclea.').
et_source_item('et_ocs_026_2024',139,'3.8.2.3').
et_source_location('et_ocs_026_2024',139,pages([27])).
et_specification('et_ocs_026_2024',139,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é parte integrante da Nuclea.').
et_provenance('c026_2024_et_00139','et_ocs_026_2024',paragraphs([139])).
et_provenance_page('c026_2024_et_00139','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00139','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00140','ET 3.8.3','3.8.3. Certificado digital Infoconv (A1)').
clause_of('c026_2024_et_00140','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',140,'3.8.3. Certificado digital Infoconv (A1)').
et_source_item('et_ocs_026_2024',140,'3.8.3').
et_source_location('et_ocs_026_2024',140,pages([27])).
et_specification('et_ocs_026_2024',140,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.3. Certificado digital Infoconv (A1)').
et_provenance('c026_2024_et_00140','et_ocs_026_2024',paragraphs([140])).
et_provenance_page('c026_2024_et_00140','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00140','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00141','ET 3.8.3.1','3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servico Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informag6es para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
clause_of('c026_2024_et_00141','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',141,'3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servico Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informag6es para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
et_source_item('et_ocs_026_2024',141,'3.8.3.1').
et_source_location('et_ocs_026_2024',141,pages([27])).
et_specification('et_ocs_026_2024',141,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servico Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informag6es para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
et_provenance('c026_2024_et_00141','et_ocs_026_2024',paragraphs([141])).
et_provenance_page('c026_2024_et_00141','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00141','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00142','ET 3.8.3.1','® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
clause_of('c026_2024_et_00142','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',142,'® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
et_source_item('et_ocs_026_2024',142,'pagina_27').
et_source_location('et_ocs_026_2024',142,pages([27])).
et_specification('et_ocs_026_2024',142,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
et_provenance('c026_2024_et_00142','et_ocs_026_2024',paragraphs([142])).
et_provenance_page('c026_2024_et_00142','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00142','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00143','ET 3.8.3.1','9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
clause_of('c026_2024_et_00143','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',143,'9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
et_source_item('et_ocs_026_2024',143,'pagina_27').
et_source_location('et_ocs_026_2024',143,pages([27])).
et_specification('et_ocs_026_2024',143,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
et_provenance('c026_2024_et_00143','et_ocs_026_2024',paragraphs([143])).
et_provenance_page('c026_2024_et_00143','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00143','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00144','ET 3.8.3.1','10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
clause_of('c026_2024_et_00144','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',144,'10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
et_source_item('et_ocs_026_2024',144,'pagina_27').
et_source_location('et_ocs_026_2024',144,pages([27])).
et_specification('et_ocs_026_2024',144,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
et_provenance('c026_2024_et_00144','et_ocs_026_2024',paragraphs([144])).
et_provenance_page('c026_2024_et_00144','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_et_00144','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00145','ET 3.8.3.1','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00145','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',145,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',145,'pagina_28').
et_source_location('et_ocs_026_2024',145,pages([28])).
et_specification('et_ocs_026_2024',145,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00145','et_ocs_026_2024',paragraphs([145])).
et_provenance_page('c026_2024_et_00145','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00145','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00146','ET 3.8.3.2','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. A').
clause_of('c026_2024_et_00146','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',146,'3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. A').
et_source_item('et_ocs_026_2024',146,'3.8.3.2').
et_source_location('et_ocs_026_2024',146,pages([28])).
et_specification('et_ocs_026_2024',146,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. A').
et_provenance('c026_2024_et_00146','et_ocs_026_2024',paragraphs([146])).
et_provenance_page('c026_2024_et_00146','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00146','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00147','ET 3.8.4','3.8.4. Visitas solicitadas U').
clause_of('c026_2024_et_00147','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',147,'3.8.4. Visitas solicitadas U').
et_source_item('et_ocs_026_2024',147,'3.8.4').
et_source_location('et_ocs_026_2024',147,pages([28])).
et_specification('et_ocs_026_2024',147,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.4. Visitas solicitadas U').
et_provenance('c026_2024_et_00147','et_ocs_026_2024',paragraphs([147])).
et_provenance_page('c026_2024_et_00147','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00147','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00148','ET 3.8.4.1','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, Q a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas SI visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P DE').
clause_of('c026_2024_et_00148','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',148,'3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, Q a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas SI visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P DE').
et_source_item('et_ocs_026_2024',148,'3.8.4.1').
et_source_location('et_ocs_026_2024',148,pages([28])).
et_specification('et_ocs_026_2024',148,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, Q a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas SI visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P DE').
et_provenance('c026_2024_et_00148','et_ocs_026_2024',paragraphs([148])).
et_provenance_page('c026_2024_et_00148','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00148','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00149','ET 3.9','3.9. Funcionamento e garantia dos tokens para certificados A3 E').
clause_of('c026_2024_et_00149','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',149,'3.9. Funcionamento e garantia dos tokens para certificados A3 E').
et_source_item('et_ocs_026_2024',149,'3.9').
et_source_location('et_ocs_026_2024',149,pages([28])).
et_specification('et_ocs_026_2024',149,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9. Funcionamento e garantia dos tokens para certificados A3 E').
et_provenance('c026_2024_et_00149','et_ocs_026_2024',paragraphs([149])).
et_provenance_page('c026_2024_et_00149','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00149','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00150','ET 3.9.1','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato -X ES CÓ D').
clause_of('c026_2024_et_00150','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',150,'3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato -X ES CÓ D').
et_source_item('et_ocs_026_2024',150,'3.9.1').
et_source_location('et_ocs_026_2024',150,pages([28])).
et_specification('et_ocs_026_2024',150,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato -X ES CÓ D').
et_provenance('c026_2024_et_00150','et_ocs_026_2024',paragraphs([150])).
et_provenance_page('c026_2024_et_00150','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00150','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00151','ET 3.9.2','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. XX RG').
clause_of('c026_2024_et_00151','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',151,'3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. XX RG').
et_source_item('et_ocs_026_2024',151,'3.9.2').
et_source_location('et_ocs_026_2024',151,pages([28])).
et_specification('et_ocs_026_2024',151,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. XX RG').
et_provenance('c026_2024_et_00151','et_ocs_026_2024',paragraphs([151])).
et_provenance_page('c026_2024_et_00151','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00151','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00152','ET 3.9.3','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a X quantidade e a forma de envio e recebimento dos tokens. Contratada. X B O').
clause_of('c026_2024_et_00152','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',152,'3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a X quantidade e a forma de envio e recebimento dos tokens. Contratada. X B O').
et_source_item('et_ocs_026_2024',152,'3.9.3').
et_source_location('et_ocs_026_2024',152,pages([28])).
et_specification('et_ocs_026_2024',152,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a X quantidade e a forma de envio e recebimento dos tokens. Contratada. X B O').
et_provenance('c026_2024_et_00152','et_ocs_026_2024',paragraphs([152])).
et_provenance_page('c026_2024_et_00152','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00152','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00153','ET 3.9.4','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da').
clause_of('c026_2024_et_00153','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',153,'3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da').
et_source_item('et_ocs_026_2024',153,'3.9.4').
et_source_location('et_ocs_026_2024',153,pages([28])).
et_specification('et_ocs_026_2024',153,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da').
et_provenance('c026_2024_et_00153','et_ocs_026_2024',paragraphs([153])).
et_provenance_page('c026_2024_et_00153','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00153','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00154','ET 3.9.5','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no XX A token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro .X').
clause_of('c026_2024_et_00154','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',154,'3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no XX A token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro .X').
et_source_item('et_ocs_026_2024',154,'3.9.5').
et_source_location('et_ocs_026_2024',154,pages([28])).
et_specification('et_ocs_026_2024',154,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no XX A token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro .X').
et_provenance('c026_2024_et_00154','et_ocs_026_2024',paragraphs([154])).
et_provenance_page('c026_2024_et_00154','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00154','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00155','ET 2','2. IN token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. T IS').
clause_of('c026_2024_et_00155','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',155,'2. IN token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. T IS').
et_source_item('et_ocs_026_2024',155,'2').
et_source_location('et_ocs_026_2024',155,pages([28])).
et_specification('et_ocs_026_2024',155,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. T IS').
et_provenance('c026_2024_et_00155','et_ocs_026_2024',paragraphs([155])).
et_provenance_page('c026_2024_et_00155','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00155','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00156','ET 3.9.6','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. CR').
clause_of('c026_2024_et_00156','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',156,'3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. CR').
et_source_item('et_ocs_026_2024',156,'3.9.6').
et_source_location('et_ocs_026_2024',156,pages([28])).
et_specification('et_ocs_026_2024',156,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. CR').
et_provenance('c026_2024_et_00156','et_ocs_026_2024',paragraphs([156])).
et_provenance_page('c026_2024_et_00156','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00156','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00157','ET 3.9.7','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
clause_of('c026_2024_et_00157','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',157,'3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_source_item('et_ocs_026_2024',157,'3.9.7').
et_source_location('et_ocs_026_2024',157,pages([28])).
et_specification('et_ocs_026_2024',157,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_provenance('c026_2024_et_00157','et_ocs_026_2024',paragraphs([157])).
et_provenance_page('c026_2024_et_00157','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00157','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00158','ET 3.9.8','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após LA o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. EL').
clause_of('c026_2024_et_00158','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',158,'3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após LA o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. EL').
et_source_item('et_ocs_026_2024',158,'3.9.8').
et_source_location('et_ocs_026_2024',158,pages([28])).
et_specification('et_ocs_026_2024',158,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após LA o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. EL').
et_provenance('c026_2024_et_00158','et_ocs_026_2024',paragraphs([158])).
et_provenance_page('c026_2024_et_00158','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00158','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00159','ET 3.9.9','3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN. :5 AB').
clause_of('c026_2024_et_00159','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',159,'3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN. :5 AB').
et_source_item('et_ocs_026_2024',159,'3.9.9').
et_source_location('et_ocs_026_2024',159,pages([28])).
et_specification('et_ocs_026_2024',159,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN. :5 AB').
et_provenance('c026_2024_et_00159','et_ocs_026_2024',paragraphs([159])).
et_provenance_page('c026_2024_et_00159','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00159','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00160','ET 3.9.10','3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. IS').
clause_of('c026_2024_et_00160','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',160,'3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. IS').
et_source_item('et_ocs_026_2024',160,'3.9.10').
et_source_location('et_ocs_026_2024',160,pages([28])).
et_specification('et_ocs_026_2024',160,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. IS').
et_provenance('c026_2024_et_00160','et_ocs_026_2024',paragraphs([160])).
et_provenance_page('c026_2024_et_00160','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00160','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00161','ET 3.9.11','3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
clause_of('c026_2024_et_00161','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',161,'3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
et_source_item('et_ocs_026_2024',161,'3.9.11').
et_source_location('et_ocs_026_2024',161,pages([28])).
et_specification('et_ocs_026_2024',161,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
et_provenance('c026_2024_et_00161','et_ocs_026_2024',paragraphs([161])).
et_provenance_page('c026_2024_et_00161','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00161','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00162','ET 3.9.11.1','3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
clause_of('c026_2024_et_00162','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',162,'3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
et_source_item('et_ocs_026_2024',162,'3.9.11.1').
et_source_location('et_ocs_026_2024',162,pages([28])).
et_specification('et_ocs_026_2024',162,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
et_provenance('c026_2024_et_00162','et_ocs_026_2024',paragraphs([162])).
et_provenance_page('c026_2024_et_00162','et_ocs_026_2024',pages([28])).
et_clause_scope('c026_2024_et_00162','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00163','ET 3.9.11.1','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00163','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',163,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',163,'pagina_29').
et_source_location('et_ocs_026_2024',163,pages([29])).
et_specification('et_ocs_026_2024',163,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00163','et_ocs_026_2024',paragraphs([163])).
et_provenance_page('c026_2024_et_00163','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00163','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00164','ET 3.9.11.2','3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
clause_of('c026_2024_et_00164','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',164,'3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_source_item('et_ocs_026_2024',164,'3.9.11.2').
et_source_location('et_ocs_026_2024',164,pages([29])).
et_specification('et_ocs_026_2024',164,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_provenance('c026_2024_et_00164','et_ocs_026_2024',paragraphs([164])).
et_provenance_page('c026_2024_et_00164','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00164','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00165','ET 3.9.12','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados U com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. Q').
clause_of('c026_2024_et_00165','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',165,'3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados U com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. Q').
et_source_item('et_ocs_026_2024',165,'3.9.12').
et_source_location('et_ocs_026_2024',165,pages([29])).
et_specification('et_ocs_026_2024',165,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados U com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. Q').
et_provenance('c026_2024_et_00165','et_ocs_026_2024',paragraphs([165])).
et_provenance_page('c026_2024_et_00165','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00165','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00166','ET 3.9.13','3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou SI I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P DE').
clause_of('c026_2024_et_00166','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',166,'3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou SI I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P DE').
et_source_item('et_ocs_026_2024',166,'3.9.13').
et_source_location('et_ocs_026_2024',166,pages([29])).
et_specification('et_ocs_026_2024',166,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou SI I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P DE').
et_provenance('c026_2024_et_00166','et_ocs_026_2024',paragraphs([166])).
et_provenance_page('c026_2024_et_00166','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00166','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00167','ET 3.9.14','3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser E fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. -X ES CÓ D').
clause_of('c026_2024_et_00167','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',167,'3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser E fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. -X ES CÓ D').
et_source_item('et_ocs_026_2024',167,'3.9.14').
et_source_location('et_ocs_026_2024',167,pages([29])).
et_specification('et_ocs_026_2024',167,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser E fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. -X ES CÓ D').
et_provenance('c026_2024_et_00167','et_ocs_026_2024',paragraphs([167])).
et_provenance_page('c026_2024_et_00167','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00167','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00168','ET 3.10','3.10. Visitas solicitadas pelo BNDES XX RG').
clause_of('c026_2024_et_00168','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',168,'3.10. Visitas solicitadas pelo BNDES XX RG').
et_source_item('et_ocs_026_2024',168,'3.10').
et_source_location('et_ocs_026_2024',168,pages([29])).
et_specification('et_ocs_026_2024',168,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10. Visitas solicitadas pelo BNDES XX RG').
et_provenance('c026_2024_et_00168','et_ocs_026_2024',paragraphs([168])).
et_provenance_page('c026_2024_et_00168','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00168','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00169','ET 3.10.1','3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente X a documentação para a emissão de certificados digitais padrão ICP-Brasil. X B O').
clause_of('c026_2024_et_00169','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',169,'3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente X a documentação para a emissão de certificados digitais padrão ICP-Brasil. X B O').
et_source_item('et_ocs_026_2024',169,'3.10.1').
et_source_location('et_ocs_026_2024',169,pages([29])).
et_specification('et_ocs_026_2024',169,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente X a documentação para a emissão de certificados digitais padrão ICP-Brasil. X B O').
et_provenance('c026_2024_et_00169','et_ocs_026_2024',paragraphs([169])).
et_provenance_page('c026_2024_et_00169','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00169','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00170','ET 3.10.2','3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único XX A momento do dia. .X').
clause_of('c026_2024_et_00170','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',170,'3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único XX A momento do dia. .X').
et_source_item('et_ocs_026_2024',170,'3.10.2').
et_source_location('et_ocs_026_2024',170,pages([29])).
et_specification('et_ocs_026_2024',170,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único XX A momento do dia. .X').
et_provenance('c026_2024_et_00170','et_ocs_026_2024',paragraphs([170])).
et_provenance_page('c026_2024_et_00170','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00170','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00171','ET 2','2. IN').
clause_of('c026_2024_et_00171','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',171,'2. IN').
et_source_item('et_ocs_026_2024',171,'2').
et_source_location('et_ocs_026_2024',171,pages([29])).
et_specification('et_ocs_026_2024',171,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00171','et_ocs_026_2024',paragraphs([171])).
et_provenance_page('c026_2024_et_00171','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00171','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00172','ET 3.10.3','3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do T BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta IS administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h CR e 18:00h (horário local).').
clause_of('c026_2024_et_00172','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',172,'3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do T BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta IS administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h CR e 18:00h (horário local).').
et_source_item('et_ocs_026_2024',172,'3.10.3').
et_source_location('et_ocs_026_2024',172,pages([29])).
et_specification('et_ocs_026_2024',172,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do T BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta IS administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h CR e 18:00h (horário local).').
et_provenance('c026_2024_et_00172','et_ocs_026_2024',paragraphs([172])).
et_provenance_page('c026_2024_et_00172','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00172','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00173','ET 3.10.4','3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar. LA').
clause_of('c026_2024_et_00173','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',173,'3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar. LA').
et_source_item('et_ocs_026_2024',173,'3.10.4').
et_source_location('et_ocs_026_2024',173,pages([29])).
et_specification('et_ocs_026_2024',173,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar. LA').
et_provenance('c026_2024_et_00173','et_ocs_026_2024',paragraphs([173])).
et_provenance_page('c026_2024_et_00173','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00173','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00174','ET 3.10.5','3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e EL assinatura do pedido: :5').
clause_of('c026_2024_et_00174','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',174,'3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e EL assinatura do pedido: :5').
et_source_item('et_ocs_026_2024',174,'3.10.5').
et_source_location('et_ocs_026_2024',174,pages([29])).
et_specification('et_ocs_026_2024',174,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e EL assinatura do pedido: :5').
et_provenance('c026_2024_et_00174','et_ocs_026_2024',paragraphs([174])).
et_provenance_page('c026_2024_et_00174','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00174','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00175','ET 3.10.5.1','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. AB').
clause_of('c026_2024_et_00175','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',175,'3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. AB').
et_source_item('et_ocs_026_2024',175,'3.10.5.1').
et_source_location('et_ocs_026_2024',175,pages([29])).
et_specification('et_ocs_026_2024',175,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. AB').
et_provenance('c026_2024_et_00175','et_ocs_026_2024',paragraphs([175])).
et_provenance_page('c026_2024_et_00175','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00175','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00176','ET 3.10.5.2','3.10.5.2. Segundo, por validação por videoconferência. IS').
clause_of('c026_2024_et_00176','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',176,'3.10.5.2. Segundo, por validação por videoconferência. IS').
et_source_item('et_ocs_026_2024',176,'3.10.5.2').
et_source_location('et_ocs_026_2024',176,pages([29])).
et_specification('et_ocs_026_2024',176,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.5.2. Segundo, por validação por videoconferência. IS').
et_provenance('c026_2024_et_00176','et_ocs_026_2024',paragraphs([176])).
et_provenance_page('c026_2024_et_00176','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00176','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00177','ET 3.10.5.3','3.10.5.3. Por último, a opção da validação por visita presencial solicitada. /2').
clause_of('c026_2024_et_00177','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',177,'3.10.5.3. Por último, a opção da validação por visita presencial solicitada. /2').
et_source_item('et_ocs_026_2024',177,'3.10.5.3').
et_source_location('et_ocs_026_2024',177,pages([29])).
et_specification('et_ocs_026_2024',177,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3.10.5.3. Por último, a opção da validação por visita presencial solicitada. /2').
et_provenance('c026_2024_et_00177','et_ocs_026_2024',paragraphs([177])).
et_provenance_page('c026_2024_et_00177','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00177','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00178','ET 4','4. CONDIÇÕES GERAIS /0').
clause_of('c026_2024_et_00178','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',178,'4. CONDIÇÕES GERAIS /0').
et_source_item('et_ocs_026_2024',178,'4').
et_source_location('et_ocs_026_2024',178,pages([29])).
et_specification('et_ocs_026_2024',178,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4. CONDIÇÕES GERAIS /0').
et_provenance('c026_2024_et_00178','et_ocs_026_2024',paragraphs([178])).
et_provenance_page('c026_2024_et_00178','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_et_00178','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00179','ET 4','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00179','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',179,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',179,'pagina_30').
et_source_location('et_ocs_026_2024',179,pages([30])).
et_specification('et_ocs_026_2024',179,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00179','et_ocs_026_2024',paragraphs([179])).
et_provenance_page('c026_2024_et_00179','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00179','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00180','ET 4.1','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
clause_of('c026_2024_et_00180','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',180,'4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_source_item('et_ocs_026_2024',180,'4.1').
et_source_location('et_ocs_026_2024',180,pages([30])).
et_specification('et_ocs_026_2024',180,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_provenance('c026_2024_et_00180','et_ocs_026_2024',paragraphs([180])).
et_provenance_page('c026_2024_et_00180','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00180','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00181','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou U planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, Q respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. SI I S').
clause_of('c026_2024_et_00181','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',181,'4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou U planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, Q respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. SI I S').
et_source_item('et_ocs_026_2024',181,'4.2').
et_source_location('et_ocs_026_2024',181,pages([30])).
et_specification('et_ocs_026_2024',181,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou U planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, Q respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. SI I S').
et_provenance('c026_2024_et_00181','et_ocs_026_2024',paragraphs([181])).
et_provenance_page('c026_2024_et_00181','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00181','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00182','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias DE corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. E').
clause_of('c026_2024_et_00182','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',182,'4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias DE corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. E').
et_source_item('et_ocs_026_2024',182,'4.3').
et_source_location('et_ocs_026_2024',182,pages([30])).
et_specification('et_ocs_026_2024',182,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias DE corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. E').
et_provenance('c026_2024_et_00182','et_ocs_026_2024',paragraphs([182])).
et_provenance_page('c026_2024_et_00182','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00182','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00183','ET 4.4','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de -X ES CÓ agendamento para validação e emissão dos certificados, seja presencial ou por certificados digitais de cada tipo. D videoconferências, bem como, a relação dos documentos necessários para a emissão dos XX RG').
clause_of('c026_2024_et_00183','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',183,'4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de -X ES CÓ agendamento para validação e emissão dos certificados, seja presencial ou por certificados digitais de cada tipo. D videoconferências, bem como, a relação dos documentos necessários para a emissão dos XX RG').
et_source_item('et_ocs_026_2024',183,'4.4').
et_source_location('et_ocs_026_2024',183,pages([30])).
et_specification('et_ocs_026_2024',183,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de -X ES CÓ agendamento para validação e emissão dos certificados, seja presencial ou por certificados digitais de cada tipo. D videoconferências, bem como, a relação dos documentos necessários para a emissão dos XX RG').
et_provenance('c026_2024_et_00183','et_ocs_026_2024',paragraphs([183])).
et_provenance_page('c026_2024_et_00183','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00183','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00184','ET 4.5','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade X com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. X B O').
clause_of('c026_2024_et_00184','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',184,'4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade X com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. X B O').
et_source_item('et_ocs_026_2024',184,'4.5').
et_source_location('et_ocs_026_2024',184,pages([30])).
et_specification('et_ocs_026_2024',184,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade X com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. X B O').
et_provenance('c026_2024_et_00184','et_ocs_026_2024',paragraphs([184])).
et_provenance_page('c026_2024_et_00184','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00184','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00185','ET 4.5.1','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. XX A').
clause_of('c026_2024_et_00185','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',185,'4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. XX A').
et_source_item('et_ocs_026_2024',185,'4.5.1').
et_source_location('et_ocs_026_2024',185,pages([30])).
et_specification('et_ocs_026_2024',185,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. XX A').
et_provenance('c026_2024_et_00185','et_ocs_026_2024',paragraphs([185])).
et_provenance_page('c026_2024_et_00185','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00185','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00186','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação .X').
clause_of('c026_2024_et_00186','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',186,'4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação .X').
et_source_item('et_ocs_026_2024',186,'4.6').
et_source_location('et_ocs_026_2024',186,pages([30])).
et_specification('et_ocs_026_2024',186,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação .X').
et_provenance('c026_2024_et_00186','et_ocs_026_2024',paragraphs([186])).
et_provenance_page('c026_2024_et_00186','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00186','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00187','ET 2','2. IN necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos T certificados; IS').
clause_of('c026_2024_et_00187','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',187,'2. IN necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos T certificados; IS').
et_source_item('et_ocs_026_2024',187,'2').
et_source_location('et_ocs_026_2024',187,pages([30])).
et_specification('et_ocs_026_2024',187,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos T certificados; IS').
et_provenance('c026_2024_et_00187','et_ocs_026_2024',paragraphs([187])).
et_provenance_page('c026_2024_et_00187','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00187','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00188','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de CR entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c026_2024_et_00188','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',188,'4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de CR entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_source_item('et_ocs_026_2024',188,'4.6.1').
et_source_location('et_ocs_026_2024',188,pages([30])).
et_specification('et_ocs_026_2024',188,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de CR entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_provenance('c026_2024_et_00188','et_ocs_026_2024',paragraphs([188])).
et_provenance_page('c026_2024_et_00188','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00188','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00189','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a LA emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. EL').
clause_of('c026_2024_et_00189','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',189,'4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a LA emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. EL').
et_source_item('et_ocs_026_2024',189,'4.7').
et_source_location('et_ocs_026_2024',189,pages([30])).
et_specification('et_ocs_026_2024',189,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a LA emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. EL').
et_provenance('c026_2024_et_00189','et_ocs_026_2024',paragraphs([189])).
et_provenance_page('c026_2024_et_00189','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00189','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00190','ET 4.8','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :5 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do AB responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. IS').
clause_of('c026_2024_et_00190','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',190,'4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :5 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do AB responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. IS').
et_source_item('et_ocs_026_2024',190,'4.8').
et_source_location('et_ocs_026_2024',190,pages([30])).
et_specification('et_ocs_026_2024',190,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :5 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do AB responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. IS').
et_provenance('c026_2024_et_00190','et_ocs_026_2024',paragraphs([190])).
et_provenance_page('c026_2024_et_00190','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00190','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00191','ET 4.9','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
clause_of('c026_2024_et_00191','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',191,'4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
et_source_item('et_ocs_026_2024',191,'4.9').
et_source_location('et_ocs_026_2024',191,pages([30])).
et_specification('et_ocs_026_2024',191,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
et_provenance('c026_2024_et_00191','et_ocs_026_2024',paragraphs([191])).
et_provenance_page('c026_2024_et_00191','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00191','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00192','ET 4.10','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
clause_of('c026_2024_et_00192','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',192,'4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
et_source_item('et_ocs_026_2024',192,'4.10').
et_source_location('et_ocs_026_2024',192,pages([30])).
et_specification('et_ocs_026_2024',192,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
et_provenance('c026_2024_et_00192','et_ocs_026_2024',paragraphs([192])).
et_provenance_page('c026_2024_et_00192','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_et_00192','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00193','ET 4.10','Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016) B. BNDE. Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00193','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',193,'Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016) B. BNDE. Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',193,'pagina_31').
et_source_location('et_ocs_026_2024',193,pages([31])).
et_specification('et_ocs_026_2024',193,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Ay | Ss Classificagéo Documento Ostensivo (Lei n° 13 303/2016) B. BNDE. Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00193','et_ocs_026_2024',paragraphs([193])).
et_provenance_page('c026_2024_et_00193','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00193','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00194','ET 4.10','execucao dos servicos, tais como a validagao presencial de certificados digitais nas localidades onde nao dispuser dos meios necessarios, sendo vedada a subcontrata¢ao total do objeto.').
clause_of('c026_2024_et_00194','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',194,'execucao dos servicos, tais como a validagao presencial de certificados digitais nas localidades onde nao dispuser dos meios necessarios, sendo vedada a subcontrata¢ao total do objeto.').
et_source_item('et_ocs_026_2024',194,'pagina_31').
et_source_location('et_ocs_026_2024',194,pages([31])).
et_specification('et_ocs_026_2024',194,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','execucao dos servicos, tais como a validagao presencial de certificados digitais nas localidades onde nao dispuser dos meios necessarios, sendo vedada a subcontrata¢ao total do objeto.').
et_provenance('c026_2024_et_00194','et_ocs_026_2024',paragraphs([194])).
et_provenance_page('c026_2024_et_00194','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00194','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00195','ET 4.11','4.11.A Contratada podera se utilizar de Autoridades de Registro e/ou Autoridade Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condi¢ées contratuais e a regulamentacao definida pelo ITI — Instituto Nacional de Tecnologia da Informacao.').
clause_of('c026_2024_et_00195','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',195,'4.11.A Contratada podera se utilizar de Autoridades de Registro e/ou Autoridade Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condi¢ées contratuais e a regulamentacao definida pelo ITI — Instituto Nacional de Tecnologia da Informacao.').
et_source_item('et_ocs_026_2024',195,'4.11').
et_source_location('et_ocs_026_2024',195,pages([31])).
et_specification('et_ocs_026_2024',195,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.11.A Contratada podera se utilizar de Autoridades de Registro e/ou Autoridade Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condi¢ées contratuais e a regulamentacao definida pelo ITI — Instituto Nacional de Tecnologia da Informacao.').
et_provenance('c026_2024_et_00195','et_ocs_026_2024',paragraphs([195])).
et_provenance_page('c026_2024_et_00195','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00195','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00196','ET 4.12','4.12.A Contratada podera utilizar uma Autoridade Certificadora internacional para emissao de certificados de validade internacional.').
clause_of('c026_2024_et_00196','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',196,'4.12.A Contratada podera utilizar uma Autoridade Certificadora internacional para emissao de certificados de validade internacional.').
et_source_item('et_ocs_026_2024',196,'4.12').
et_source_location('et_ocs_026_2024',196,pages([31])).
et_specification('et_ocs_026_2024',196,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.12.A Contratada podera utilizar uma Autoridade Certificadora internacional para emissao de certificados de validade internacional.').
et_provenance('c026_2024_et_00196','et_ocs_026_2024',paragraphs([196])).
et_provenance_page('c026_2024_et_00196','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00196','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00197','ET 4.13','4.13.Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias uteis apds a solicitagao do BNDES.').
clause_of('c026_2024_et_00197','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',197,'4.13.Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias uteis apds a solicitagao do BNDES.').
et_source_item('et_ocs_026_2024',197,'4.13').
et_source_location('et_ocs_026_2024',197,pages([31])).
et_specification('et_ocs_026_2024',197,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.13.Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias uteis apds a solicitagao do BNDES.').
et_provenance('c026_2024_et_00197','et_ocs_026_2024',paragraphs([197])).
et_provenance_page('c026_2024_et_00197','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00197','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00198','ET 4.14','4.14.Os tempos para atendimento sao sumarizados nas tabelas abaixo:').
clause_of('c026_2024_et_00198','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',198,'4.14.Os tempos para atendimento sao sumarizados nas tabelas abaixo:').
et_source_item('et_ocs_026_2024',198,'4.14').
et_source_location('et_ocs_026_2024',198,pages([31])).
et_specification('et_ocs_026_2024',198,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.14.Os tempos para atendimento sao sumarizados nas tabelas abaixo:').
et_provenance('c026_2024_et_00198','et_ocs_026_2024',paragraphs([198])).
et_provenance_page('c026_2024_et_00198','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00198','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00199','ET 4.14','Tabela 8- Prazos de execugao').
clause_of('c026_2024_et_00199','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',199,'Tabela 8- Prazos de execugao').
et_source_item('et_ocs_026_2024',199,'pagina_31').
et_source_location('et_ocs_026_2024',199,pages([31])).
et_specification('et_ocs_026_2024',199,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 8- Prazos de execugao').
et_provenance('c026_2024_et_00199','et_ocs_026_2024',paragraphs([199])).
et_provenance_page('c026_2024_et_00199','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00199','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00200','ET 4.14','Atividades gerais da contratada Tempo Pata afengimento mem (dias Uteis) Validar documentos e agendar emissao Ate 5 dias 46 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional apés validagao Até 5 dias 4.13 Emitir certificado A1 ou A3 apos a validagao Até 5 dias 49').
clause_of('c026_2024_et_00200','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',200,'Atividades gerais da contratada Tempo Pata afengimento mem (dias Uteis) Validar documentos e agendar emissao Ate 5 dias 46 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional apés validagao Até 5 dias 4.13 Emitir certificado A1 ou A3 apos a validagao Até 5 dias 49').
et_source_item('et_ocs_026_2024',200,'pagina_31').
et_source_location('et_ocs_026_2024',200,pages([31])).
et_specification('et_ocs_026_2024',200,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Atividades gerais da contratada Tempo Pata afengimento mem (dias Uteis) Validar documentos e agendar emissao Ate 5 dias 46 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional apés validagao Até 5 dias 4.13 Emitir certificado A1 ou A3 apos a validagao Até 5 dias 49').
et_provenance('c026_2024_et_00200','et_ocs_026_2024',paragraphs([200])).
et_provenance_page('c026_2024_et_00200','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00200','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00201','ET 4.14','Tabela 9 - Prazos administrativos').
clause_of('c026_2024_et_00201','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',201,'Tabela 9 - Prazos administrativos').
et_source_item('et_ocs_026_2024',201,'pagina_31').
et_source_location('et_ocs_026_2024',201,pages([31])).
et_specification('et_ocs_026_2024',201,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 9 - Prazos administrativos').
et_provenance('c026_2024_et_00201','et_ocs_026_2024',paragraphs([201])).
et_provenance_page('c026_2024_et_00201','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00201','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00202','ET 4.14','Tempo para atendimento').
clause_of('c026_2024_et_00202','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',202,'Tempo para atendimento').
et_source_item('et_ocs_026_2024',202,'pagina_31').
et_source_location('et_ocs_026_2024',202,pages([31])).
et_specification('et_ocs_026_2024',202,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tempo para atendimento').
et_provenance('c026_2024_et_00202','et_ocs_026_2024',paragraphs([202])).
et_provenance_page('c026_2024_et_00202','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00202','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00203','ET 4.14','Atividades gerais da contratada (dias UTEIS)').
clause_of('c026_2024_et_00203','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',203,'Atividades gerais da contratada (dias UTEIS)').
et_source_item('et_ocs_026_2024',203,'pagina_31').
et_source_location('et_ocs_026_2024',203,pages([31])).
et_specification('et_ocs_026_2024',203,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Atividades gerais da contratada (dias UTEIS)').
et_provenance('c026_2024_et_00203','et_ocs_026_2024',paragraphs([203])).
et_provenance_page('c026_2024_et_00203','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00203','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00204','ET 4.14','Disponibilizar procedimento Ate 5 dias').
clause_of('c026_2024_et_00204','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',204,'Disponibilizar procedimento Ate 5 dias').
et_source_item('et_ocs_026_2024',204,'pagina_31').
et_source_location('et_ocs_026_2024',204,pages([31])).
et_specification('et_ocs_026_2024',204,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Disponibilizar procedimento Ate 5 dias').
et_provenance('c026_2024_et_00204','et_ocs_026_2024',paragraphs([204])).
et_provenance_page('c026_2024_et_00204','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00204','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00205','ET 4.14','Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalagao de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalagao de Até 10 dias 3.9.12 software').
clause_of('c026_2024_et_00205','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',205,'Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalagao de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalagao de Até 10 dias 3.9.12 software').
et_source_item('et_ocs_026_2024',205,'pagina_31').
et_source_location('et_ocs_026_2024',205,pages([31])).
et_specification('et_ocs_026_2024',205,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalagao de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalagao de Até 10 dias 3.9.12 software').
et_provenance('c026_2024_et_00205','et_ocs_026_2024',paragraphs([205])).
et_provenance_page('c026_2024_et_00205','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00205','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00206','ET 4.14','Substituir token Até 10 dias').
clause_of('c026_2024_et_00206','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',206,'Substituir token Até 10 dias').
et_source_item('et_ocs_026_2024',206,'pagina_31').
et_source_location('et_ocs_026_2024',206,pages([31])).
et_specification('et_ocs_026_2024',206,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Substituir token Até 10 dias').
et_provenance('c026_2024_et_00206','et_ocs_026_2024',paragraphs([206])).
et_provenance_page('c026_2024_et_00206','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00206','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00207','ET 4.14','Tempo para atendimento (dias CORRIDOS) Até 10 dias antes da revogacao').
clause_of('c026_2024_et_00207','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',207,'Tempo para atendimento (dias CORRIDOS) Até 10 dias antes da revogacao').
et_source_item('et_ocs_026_2024',207,'pagina_31').
et_source_location('et_ocs_026_2024',207,pages([31])).
et_specification('et_ocs_026_2024',207,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tempo para atendimento (dias CORRIDOS) Até 10 dias antes da revogacao').
et_provenance('c026_2024_et_00207','et_ocs_026_2024',paragraphs([207])).
et_provenance_page('c026_2024_et_00207','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00207','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00208','ET 4.14','Atividades gerais da contratada').
clause_of('c026_2024_et_00208','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',208,'Atividades gerais da contratada').
et_source_item('et_ocs_026_2024',208,'pagina_31').
et_source_location('et_ocs_026_2024',208,pages([31])).
et_specification('et_ocs_026_2024',208,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Atividades gerais da contratada').
et_provenance('c026_2024_et_00208','et_ocs_026_2024',paragraphs([208])).
et_provenance_page('c026_2024_et_00208','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00208','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00209','ET 4.14','Reemitir certificado por revogacao planejada').
clause_of('c026_2024_et_00209','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',209,'Reemitir certificado por revogacao planejada').
et_source_item('et_ocs_026_2024',209,'pagina_31').
et_source_location('et_ocs_026_2024',209,pages([31])).
et_specification('et_ocs_026_2024',209,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Reemitir certificado por revogacao planejada').
et_provenance('c026_2024_et_00209','et_ocs_026_2024',paragraphs([209])).
et_provenance_page('c026_2024_et_00209','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00209','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00210','ET 4.14','Reemitir certificado por revogacdo inesperada Até 2 dias apdos revogacao 43').
clause_of('c026_2024_et_00210','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',210,'Reemitir certificado por revogacdo inesperada Até 2 dias apdos revogacao 43').
et_source_item('et_ocs_026_2024',210,'pagina_31').
et_source_location('et_ocs_026_2024',210,pages([31])).
et_specification('et_ocs_026_2024',210,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Reemitir certificado por revogacdo inesperada Até 2 dias apdos revogacao 43').
et_provenance('c026_2024_et_00210','et_ocs_026_2024',paragraphs([210])).
et_provenance_page('c026_2024_et_00210','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00210','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00211','ET 4.15','4.15.Os certificados ICP-Brasil devem ser emitidos em hierarquias validas e atuais, cabendo a Contratada qualquer substituicao que se faga necessaria devido a substitui¢ao, atualizag¢ao ou revogac4o de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
clause_of('c026_2024_et_00211','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',211,'4.15.Os certificados ICP-Brasil devem ser emitidos em hierarquias validas e atuais, cabendo a Contratada qualquer substituicao que se faga necessaria devido a substitui¢ao, atualizag¢ao ou revogac4o de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
et_source_item('et_ocs_026_2024',211,'4.15').
et_source_location('et_ocs_026_2024',211,pages([31])).
et_specification('et_ocs_026_2024',211,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.15.Os certificados ICP-Brasil devem ser emitidos em hierarquias validas e atuais, cabendo a Contratada qualquer substituicao que se faga necessaria devido a substitui¢ao, atualizag¢ao ou revogac4o de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
et_provenance('c026_2024_et_00211','et_ocs_026_2024',paragraphs([211])).
et_provenance_page('c026_2024_et_00211','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00211','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00212','ET 4.16','4.16.As caracteristicas técnicas descritas para todos os certificados solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes e com o correto funcionamento dos processos de certificagao digital.').
clause_of('c026_2024_et_00212','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',212,'4.16.As caracteristicas técnicas descritas para todos os certificados solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes e com o correto funcionamento dos processos de certificagao digital.').
et_source_item('et_ocs_026_2024',212,'4.16').
et_source_location('et_ocs_026_2024',212,pages([31])).
et_specification('et_ocs_026_2024',212,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.16.As caracteristicas técnicas descritas para todos os certificados solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes e com o correto funcionamento dos processos de certificagao digital.').
et_provenance('c026_2024_et_00212','et_ocs_026_2024',paragraphs([212])).
et_provenance_page('c026_2024_et_00212','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00212','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00213','ET 5','5. REQUISITOS DA PROPOSTA').
clause_of('c026_2024_et_00213','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',213,'5. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_026_2024',213,'5').
et_source_location('et_ocs_026_2024',213,pages([31])).
et_specification('et_ocs_026_2024',213,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5. REQUISITOS DA PROPOSTA').
et_provenance('c026_2024_et_00213','et_ocs_026_2024',paragraphs([213])).
et_provenance_page('c026_2024_et_00213','et_ocs_026_2024',pages([31])).
et_clause_scope('c026_2024_et_00213','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00214','ET 5','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00214','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',214,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',214,'pagina_32').
et_source_location('et_ocs_026_2024',214,pages([32])).
et_specification('et_ocs_026_2024',214,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00214','et_ocs_026_2024',paragraphs([214])).
et_provenance_page('c026_2024_et_00214','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00214','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00215','ET 5.1','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c026_2024_et_00215','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',215,'5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_026_2024',215,'5.1').
et_source_location('et_ocs_026_2024',215,pages([32])).
et_specification('et_ocs_026_2024',215,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c026_2024_et_00215','et_ocs_026_2024',paragraphs([215])).
et_provenance_page('c026_2024_et_00215','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00215','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00216','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo A relacionados: U').
clause_of('c026_2024_et_00216','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',216,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo A relacionados: U').
et_source_item('et_ocs_026_2024',216,'5.2').
et_source_location('et_ocs_026_2024',216,pages([32])).
et_specification('et_ocs_026_2024',216,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo A relacionados: U').
et_provenance('c026_2024_et_00216','et_ocs_026_2024',paragraphs([216])).
et_provenance_page('c026_2024_et_00216','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00216','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00217','ET 5.2.1','5.2.1. Descrição clara do Lote do OBJETO a que se refere. Q').
clause_of('c026_2024_et_00217','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',217,'5.2.1. Descrição clara do Lote do OBJETO a que se refere. Q').
et_source_item('et_ocs_026_2024',217,'5.2.1').
et_source_location('et_ocs_026_2024',217,pages([32])).
et_specification('et_ocs_026_2024',217,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.1. Descrição clara do Lote do OBJETO a que se refere. Q').
et_provenance('c026_2024_et_00217','et_ocs_026_2024',paragraphs([217])).
et_provenance_page('c026_2024_et_00217','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00217','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00218','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. SI I').
clause_of('c026_2024_et_00218','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',218,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. SI I').
et_source_item('et_ocs_026_2024',218,'5.2.2').
et_source_location('et_ocs_026_2024',218,pages([32])).
et_specification('et_ocs_026_2024',218,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. SI I').
et_provenance('c026_2024_et_00218','et_ocs_026_2024',paragraphs([218])).
et_provenance_page('c026_2024_et_00218','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00218','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00219','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P DE').
clause_of('c026_2024_et_00219','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',219,'5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P DE').
et_source_item('et_ocs_026_2024',219,'5.2.3').
et_source_location('et_ocs_026_2024',219,pages([32])).
et_specification('et_ocs_026_2024',219,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P DE').
et_provenance('c026_2024_et_00219','et_ocs_026_2024',paragraphs([219])).
et_provenance_page('c026_2024_et_00219','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00219','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00220','ET 5.2.4','5.2.4. Data e assinatura do responsável. E').
clause_of('c026_2024_et_00220','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',220,'5.2.4. Data e assinatura do responsável. E').
et_source_item('et_ocs_026_2024',220,'5.2.4').
et_source_location('et_ocs_026_2024',220,pages([32])).
et_specification('et_ocs_026_2024',220,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.4. Data e assinatura do responsável. E').
et_provenance('c026_2024_et_00220','et_ocs_026_2024',paragraphs([220])).
et_provenance_page('c026_2024_et_00220','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00220','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00221','ET 5.2.5','5.2.5. Prazo de validade da proposta. -X ES CÓ').
clause_of('c026_2024_et_00221','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',221,'5.2.5. Prazo de validade da proposta. -X ES CÓ').
et_source_item('et_ocs_026_2024',221,'5.2.5').
et_source_location('et_ocs_026_2024',221,pages([32])).
et_specification('et_ocs_026_2024',221,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.5. Prazo de validade da proposta. -X ES CÓ').
et_provenance('c026_2024_et_00221','et_ocs_026_2024',paragraphs([221])).
et_provenance_page('c026_2024_et_00221','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00221','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00222','ET 5.2.6','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. D').
clause_of('c026_2024_et_00222','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',222,'5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. D').
et_source_item('et_ocs_026_2024',222,'5.2.6').
et_source_location('et_ocs_026_2024',222,pages([32])).
et_specification('et_ocs_026_2024',222,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. D').
et_provenance('c026_2024_et_00222','et_ocs_026_2024',paragraphs([222])).
et_provenance_page('c026_2024_et_00222','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00222','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00223','ET 5.3','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da XX RG LICITANTE.').
clause_of('c026_2024_et_00223','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',223,'5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da XX RG LICITANTE.').
et_source_item('et_ocs_026_2024',223,'5.3').
et_source_location('et_ocs_026_2024',223,pages([32])).
et_specification('et_ocs_026_2024',223,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da XX RG LICITANTE.').
et_provenance('c026_2024_et_00223','et_ocs_026_2024',paragraphs([223])).
et_provenance_page('c026_2024_et_00223','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00223','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00224','ET 5.4','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo X de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica X B O das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c026_2024_et_00224','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',224,'5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo X de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica X B O das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_026_2024',224,'5.4').
et_source_location('et_ocs_026_2024',224,pages([32])).
et_specification('et_ocs_026_2024',224,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo X de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica X B O das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c026_2024_et_00224','et_ocs_026_2024',paragraphs([224])).
et_provenance_page('c026_2024_et_00224','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00224','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00225','ET 5.5','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste XX A documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. .X').
clause_of('c026_2024_et_00225','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',225,'5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste XX A documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. .X').
et_source_item('et_ocs_026_2024',225,'5.5').
et_source_location('et_ocs_026_2024',225,pages([32])).
et_specification('et_ocs_026_2024',225,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste XX A documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. .X').
et_provenance('c026_2024_et_00225','et_ocs_026_2024',paragraphs([225])).
et_provenance_page('c026_2024_et_00225','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00225','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00226','ET 2','2. IN').
clause_of('c026_2024_et_00226','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',226,'2. IN').
et_source_item('et_ocs_026_2024',226,'2').
et_source_location('et_ocs_026_2024',226,pages([32])).
et_specification('et_ocs_026_2024',226,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00226','et_ocs_026_2024',paragraphs([226])).
et_provenance_page('c026_2024_et_00226','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00226','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00227','ET 5.6','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. T').
clause_of('c026_2024_et_00227','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',227,'5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. T').
et_source_item('et_ocs_026_2024',227,'5.6').
et_source_location('et_ocs_026_2024',227,pages([32])).
et_specification('et_ocs_026_2024',227,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. T').
et_provenance('c026_2024_et_00227','et_ocs_026_2024',paragraphs([227])).
et_provenance_page('c026_2024_et_00227','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00227','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00228','ET 5.7','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo IS quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou CR qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c026_2024_et_00228','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',228,'5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo IS quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou CR qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_026_2024',228,'5.7').
et_source_location('et_ocs_026_2024',228,pages([32])).
et_specification('et_ocs_026_2024',228,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo IS quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou CR qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c026_2024_et_00228','et_ocs_026_2024',paragraphs([228])).
et_provenance_page('c026_2024_et_00228','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00228','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00229','ET 5.8','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. LA').
clause_of('c026_2024_et_00229','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',229,'5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. LA').
et_source_item('et_ocs_026_2024',229,'5.8').
et_source_location('et_ocs_026_2024',229,pages([32])).
et_specification('et_ocs_026_2024',229,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. LA').
et_provenance('c026_2024_et_00229','et_ocs_026_2024',paragraphs([229])).
et_provenance_page('c026_2024_et_00229','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00229','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00230','ET 5.9','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de EL Preços disponibilizada em arquivo digital no formato Excel. :5').
clause_of('c026_2024_et_00230','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',230,'5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de EL Preços disponibilizada em arquivo digital no formato Excel. :5').
et_source_item('et_ocs_026_2024',230,'5.9').
et_source_location('et_ocs_026_2024',230,pages([32])).
et_specification('et_ocs_026_2024',230,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de EL Preços disponibilizada em arquivo digital no formato Excel. :5').
et_provenance('c026_2024_et_00230','et_ocs_026_2024',paragraphs([230])).
et_provenance_page('c026_2024_et_00230','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00230','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00231','ET 5.10','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços AB sem anuência do BNDES.').
clause_of('c026_2024_et_00231','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',231,'5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços AB sem anuência do BNDES.').
et_source_item('et_ocs_026_2024',231,'5.10').
et_source_location('et_ocs_026_2024',231,pages([32])).
et_specification('et_ocs_026_2024',231,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços AB sem anuência do BNDES.').
et_provenance('c026_2024_et_00231','et_ocs_026_2024',paragraphs([231])).
et_provenance_page('c026_2024_et_00231','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00231','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00232','ET 5.11','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: IS').
clause_of('c026_2024_et_00232','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',232,'5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: IS').
et_source_item('et_ocs_026_2024',232,'5.11').
et_source_location('et_ocs_026_2024',232,pages([32])).
et_specification('et_ocs_026_2024',232,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: IS').
et_provenance('c026_2024_et_00232','et_ocs_026_2024',paragraphs([232])).
et_provenance_page('c026_2024_et_00232','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00232','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00233','ET 5.11.1','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
clause_of('c026_2024_et_00233','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',233,'5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
et_source_item('et_ocs_026_2024',233,'5.11.1').
et_source_location('et_ocs_026_2024',233,pages([32])).
et_specification('et_ocs_026_2024',233,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
et_provenance('c026_2024_et_00233','et_ocs_026_2024',paragraphs([233])).
et_provenance_page('c026_2024_et_00233','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00233','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00234','ET 5.11.2','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
clause_of('c026_2024_et_00234','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',234,'5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
et_source_item('et_ocs_026_2024',234,'5.11.2').
et_source_location('et_ocs_026_2024',234,pages([32])).
et_specification('et_ocs_026_2024',234,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
et_provenance('c026_2024_et_00234','et_ocs_026_2024',paragraphs([234])).
et_provenance_page('c026_2024_et_00234','et_ocs_026_2024',pages([32])).
et_clause_scope('c026_2024_et_00234','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00235','ET 5.11.2','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00235','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',235,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',235,'pagina_33').
et_source_location('et_ocs_026_2024',235,pages([33])).
et_specification('et_ocs_026_2024',235,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00235','et_ocs_026_2024',paragraphs([235])).
et_provenance_page('c026_2024_et_00235','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00235','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00236','ET 5.12','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c026_2024_et_00236','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',236,'5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_026_2024',236,'5.12').
et_source_location('et_ocs_026_2024',236,pages([33])).
et_specification('et_ocs_026_2024',236,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c026_2024_et_00236','et_ocs_026_2024',paragraphs([236])).
et_provenance_page('c026_2024_et_00236','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00236','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00237','ET 5.13','5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível A U em https://estrutura.iti.gov.br/. Q SI I S').
clause_of('c026_2024_et_00237','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',237,'5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível A U em https://estrutura.iti.gov.br/. Q SI I S').
et_source_item('et_ocs_026_2024',237,'5.13').
et_source_location('et_ocs_026_2024',237,pages([33])).
et_specification('et_ocs_026_2024',237,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível A U em https://estrutura.iti.gov.br/. Q SI I S').
et_provenance('c026_2024_et_00237','et_ocs_026_2024',paragraphs([237])).
et_provenance_page('c026_2024_et_00237','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00237','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00238','ET 6','6. AJUSTES DE PAGAMENTO BN P DE').
clause_of('c026_2024_et_00238','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',238,'6. AJUSTES DE PAGAMENTO BN P DE').
et_source_item('et_ocs_026_2024',238,'6').
et_source_location('et_ocs_026_2024',238,pages([33])).
et_specification('et_ocs_026_2024',238,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6. AJUSTES DE PAGAMENTO BN P DE').
et_provenance('c026_2024_et_00238','et_ocs_026_2024',paragraphs([238])).
et_provenance_page('c026_2024_et_00238','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00238','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00239','ET 6.1','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
clause_of('c026_2024_et_00239','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',239,'6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_source_item('et_ocs_026_2024',239,'6.1').
et_source_location('et_ocs_026_2024',239,pages([33])).
et_specification('et_ocs_026_2024',239,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_provenance('c026_2024_et_00239','et_ocs_026_2024',paragraphs([239])).
et_provenance_page('c026_2024_et_00239','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00239','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00240','ET 4.14','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil E de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de -X ES CÓ pagamento, à aplicação das penalidades previstas no item 7. D').
clause_of('c026_2024_et_00240','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',240,'4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil E de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de -X ES CÓ pagamento, à aplicação das penalidades previstas no item 7. D').
et_source_item('et_ocs_026_2024',240,'4.14').
et_source_location('et_ocs_026_2024',240,pages([33])).
et_specification('et_ocs_026_2024',240,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil E de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de -X ES CÓ pagamento, à aplicação das penalidades previstas no item 7. D').
et_provenance('c026_2024_et_00240','et_ocs_026_2024',paragraphs([240])).
et_provenance_page('c026_2024_et_00240','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00240','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00241','ET 6.2','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo XX RG BNDES, antes da emissão da respectiva fatura. X').
clause_of('c026_2024_et_00241','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',241,'6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo XX RG BNDES, antes da emissão da respectiva fatura. X').
et_source_item('et_ocs_026_2024',241,'6.2').
et_source_location('et_ocs_026_2024',241,pages([33])).
et_specification('et_ocs_026_2024',241,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo XX RG BNDES, antes da emissão da respectiva fatura. X').
et_provenance('c026_2024_et_00241','et_ocs_026_2024',paragraphs([241])).
et_provenance_page('c026_2024_et_00241','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00241','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00242','ET 6.3','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. X B O').
clause_of('c026_2024_et_00242','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',242,'6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. X B O').
et_source_item('et_ocs_026_2024',242,'6.3').
et_source_location('et_ocs_026_2024',242,pages([33])).
et_specification('et_ocs_026_2024',242,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. X B O').
et_provenance('c026_2024_et_00242','et_ocs_026_2024',paragraphs([242])).
et_provenance_page('c026_2024_et_00242','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00242','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00243','ET 6.4','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. XX A').
clause_of('c026_2024_et_00243','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',243,'6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. XX A').
et_source_item('et_ocs_026_2024',243,'6.4').
et_source_location('et_ocs_026_2024',243,pages([33])).
et_specification('et_ocs_026_2024',243,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. XX A').
et_provenance('c026_2024_et_00243','et_ocs_026_2024',paragraphs([243])).
et_provenance_page('c026_2024_et_00243','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00243','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00244','ET 6.5','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do .X').
clause_of('c026_2024_et_00244','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',244,'6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do .X').
et_source_item('et_ocs_026_2024',244,'6.5').
et_source_location('et_ocs_026_2024',244,pages([33])).
et_specification('et_ocs_026_2024',244,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do .X').
et_provenance('c026_2024_et_00244','et_ocs_026_2024',paragraphs([244])).
et_provenance_page('c026_2024_et_00244','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00244','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00245','ET 2','2. IN BNDES, também após justificativas formais da CONTRATADA. T IS').
clause_of('c026_2024_et_00245','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',245,'2. IN BNDES, também após justificativas formais da CONTRATADA. T IS').
et_source_item('et_ocs_026_2024',245,'2').
et_source_location('et_ocs_026_2024',245,pages([33])).
et_specification('et_ocs_026_2024',245,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN BNDES, também após justificativas formais da CONTRATADA. T IS').
et_provenance('c026_2024_et_00245','et_ocs_026_2024',paragraphs([245])).
et_provenance_page('c026_2024_et_00245','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00245','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00246','ET 7','7. PENALIDADES CR').
clause_of('c026_2024_et_00246','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',246,'7. PENALIDADES CR').
et_source_item('et_ocs_026_2024',246,'7').
et_source_location('et_ocs_026_2024',246,pages([33])).
et_specification('et_ocs_026_2024',246,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7. PENALIDADES CR').
et_provenance('c026_2024_et_00246','et_ocs_026_2024',paragraphs([246])).
et_provenance_page('c026_2024_et_00246','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00246','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00247','ET 7.1','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c026_2024_et_00247','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',247,'7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_026_2024',247,'7.1').
et_source_location('et_ocs_026_2024',247,pages([33])).
et_specification('et_ocs_026_2024',247,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c026_2024_et_00247','et_ocs_026_2024',paragraphs([247])).
et_provenance_page('c026_2024_et_00247','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00247','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00248','ET 7.1.1','7.1.1. Advertência; LA').
clause_of('c026_2024_et_00248','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',248,'7.1.1. Advertência; LA').
et_source_item('et_ocs_026_2024',248,'7.1.1').
et_source_location('et_ocs_026_2024',248,pages([33])).
et_specification('et_ocs_026_2024',248,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.1.1. Advertência; LA').
et_provenance('c026_2024_et_00248','et_ocs_026_2024',paragraphs([248])).
et_provenance_page('c026_2024_et_00248','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00248','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00249','ET 7.1.2','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento EL das obrigações contratuais; e :5').
clause_of('c026_2024_et_00249','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',249,'7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento EL das obrigações contratuais; e :5').
et_source_item('et_ocs_026_2024',249,'7.1.2').
et_source_location('et_ocs_026_2024',249,pages([33])).
et_specification('et_ocs_026_2024',249,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento EL das obrigações contratuais; e :5').
et_provenance('c026_2024_et_00249','et_ocs_026_2024',paragraphs([249])).
et_provenance_page('c026_2024_et_00249','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00249','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00250','ET 7.1.3','7.1.3. Suspensão temporária de participação em licitação e impedimento de AB contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. IS').
clause_of('c026_2024_et_00250','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',250,'7.1.3. Suspensão temporária de participação em licitação e impedimento de AB contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. IS').
et_source_item('et_ocs_026_2024',250,'7.1.3').
et_source_location('et_ocs_026_2024',250,pages([33])).
et_specification('et_ocs_026_2024',250,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.1.3. Suspensão temporária de participação em licitação e impedimento de AB contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. IS').
et_provenance('c026_2024_et_00250','et_ocs_026_2024',paragraphs([250])).
et_provenance_page('c026_2024_et_00250','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00250','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00251','ET 7.2','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
clause_of('c026_2024_et_00251','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',251,'7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
et_source_item('et_ocs_026_2024',251,'7.2').
et_source_location('et_ocs_026_2024',251,pages([33])).
et_specification('et_ocs_026_2024',251,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
et_provenance('c026_2024_et_00251','et_ocs_026_2024',paragraphs([251])).
et_provenance_page('c026_2024_et_00251','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00251','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00252','ET 7.3','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c026_2024_et_00252','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',252,'7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_026_2024',252,'7.3').
et_source_location('et_ocs_026_2024',252,pages([33])).
et_specification('et_ocs_026_2024',252,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c026_2024_et_00252','et_ocs_026_2024',paragraphs([252])).
et_provenance_page('c026_2024_et_00252','et_ocs_026_2024',pages([33])).
et_clause_scope('c026_2024_et_00252','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00253','ET 7.3','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00253','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',253,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',253,'pagina_34').
et_source_location('et_ocs_026_2024',253,pages([34])).
et_specification('et_ocs_026_2024',253,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00253','et_ocs_026_2024',paragraphs([253])).
et_provenance_page('c026_2024_et_00253','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00253','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00254','ET 7.4','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c026_2024_et_00254','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',254,'7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_026_2024',254,'7.4').
et_source_location('et_ocs_026_2024',254,pages([34])).
et_specification('et_ocs_026_2024',254,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c026_2024_et_00254','et_ocs_026_2024',paragraphs([254])).
et_provenance_page('c026_2024_et_00254','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00254','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00255','ET 7.5','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. A U Q').
clause_of('c026_2024_et_00255','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',255,'7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. A U Q').
et_source_item('et_ocs_026_2024',255,'7.5').
et_source_location('et_ocs_026_2024',255,pages([34])).
et_specification('et_ocs_026_2024',255,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. A U Q').
et_provenance('c026_2024_et_00255','et_ocs_026_2024',paragraphs([255])).
et_provenance_page('c026_2024_et_00255','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00255','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00256','ET 8','8. PRAZO DE VIGÊNCIA DO CONTRATO SI').
clause_of('c026_2024_et_00256','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',256,'8. PRAZO DE VIGÊNCIA DO CONTRATO SI').
et_source_item('et_ocs_026_2024',256,'8').
et_source_location('et_ocs_026_2024',256,pages([34])).
et_specification('et_ocs_026_2024',256,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8. PRAZO DE VIGÊNCIA DO CONTRATO SI').
et_provenance('c026_2024_et_00256','et_ocs_026_2024',paragraphs([256])).
et_provenance_page('c026_2024_et_00256','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00256','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00257','ET 8.1','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P DE').
clause_of('c026_2024_et_00257','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',257,'8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P DE').
et_source_item('et_ocs_026_2024',257,'8.1').
et_source_location('et_ocs_026_2024',257,pages([34])).
et_specification('et_ocs_026_2024',257,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P DE').
et_provenance('c026_2024_et_00257','et_ocs_026_2024',paragraphs([257])).
et_provenance_page('c026_2024_et_00257','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00257','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00258','ET 9','9. CONDIÇÕES DE PAGAMENTO E').
clause_of('c026_2024_et_00258','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',258,'9. CONDIÇÕES DE PAGAMENTO E').
et_source_item('et_ocs_026_2024',258,'9').
et_source_location('et_ocs_026_2024',258,pages([34])).
et_specification('et_ocs_026_2024',258,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9. CONDIÇÕES DE PAGAMENTO E').
et_provenance('c026_2024_et_00258','et_ocs_026_2024',paragraphs([258])).
et_provenance_page('c026_2024_et_00258','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00258','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00259','ET 9.1','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados -X ES CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, D através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de XX RG Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: X').
clause_of('c026_2024_et_00259','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',259,'9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados -X ES CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, D através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de XX RG Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: X').
et_source_item('et_ocs_026_2024',259,'9.1').
et_source_location('et_ocs_026_2024',259,pages([34])).
et_specification('et_ocs_026_2024',259,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados -X ES CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, D através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de XX RG Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: X').
et_provenance('c026_2024_et_00259','et_ocs_026_2024',paragraphs([259])).
et_provenance_page('c026_2024_et_00259','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00259','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00260','ET 9.1.1','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser X B O definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
clause_of('c026_2024_et_00260','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',260,'9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser X B O definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_source_item('et_ocs_026_2024',260,'9.1.1').
et_source_location('et_ocs_026_2024',260,pages([34])).
et_specification('et_ocs_026_2024',260,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser X B O definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_provenance('c026_2024_et_00260','et_ocs_026_2024',paragraphs([260])).
et_provenance_page('c026_2024_et_00260','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00260','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00261','ET 9.1.2','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido XX A novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e .X').
clause_of('c026_2024_et_00261','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',261,'9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido XX A novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e .X').
et_source_item('et_ocs_026_2024',261,'9.1.2').
et_source_location('et_ocs_026_2024',261,pages([34])).
et_specification('et_ocs_026_2024',261,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido XX A novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e .X').
et_provenance('c026_2024_et_00261','et_ocs_026_2024',paragraphs([261])).
et_provenance_page('c026_2024_et_00261','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00261','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00262','ET 2','2. IN').
clause_of('c026_2024_et_00262','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',262,'2. IN').
et_source_item('et_ocs_026_2024',262,'2').
et_source_location('et_ocs_026_2024',262,pages([34])).
et_specification('et_ocs_026_2024',262,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00262','et_ocs_026_2024',paragraphs([262])).
et_provenance_page('c026_2024_et_00262','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00262','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00263','ET 9.1.3','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, T total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. IS').
clause_of('c026_2024_et_00263','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',263,'9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, T total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. IS').
et_source_item('et_ocs_026_2024',263,'9.1.3').
et_source_location('et_ocs_026_2024',263,pages([34])).
et_specification('et_ocs_026_2024',263,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, T total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. IS').
et_provenance('c026_2024_et_00263','et_ocs_026_2024',paragraphs([263])).
et_provenance_page('c026_2024_et_00263','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00263','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00264','ET 9.2','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste CR Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: LA').
clause_of('c026_2024_et_00264','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',264,'9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste CR Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: LA').
et_source_item('et_ocs_026_2024',264,'9.2').
et_source_location('et_ocs_026_2024',264,pages([34])).
et_specification('et_ocs_026_2024',264,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste CR Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: LA').
et_provenance('c026_2024_et_00264','et_ocs_026_2024',paragraphs([264])).
et_provenance_page('c026_2024_et_00264','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00264','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00265','ET 9.2.1','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
clause_of('c026_2024_et_00265','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',265,'9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_source_item('et_ocs_026_2024',265,'9.2.1').
et_source_location('et_ocs_026_2024',265,pages([34])).
et_specification('et_ocs_026_2024',265,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_provenance('c026_2024_et_00265','et_ocs_026_2024',paragraphs([265])).
et_provenance_page('c026_2024_et_00265','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00265','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00266','ET 9.2.2','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, EL nem pela garantia dos bens entregues e/ou dos serviços realizados. :5').
clause_of('c026_2024_et_00266','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',266,'9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, EL nem pela garantia dos bens entregues e/ou dos serviços realizados. :5').
et_source_item('et_ocs_026_2024',266,'9.2.2').
et_source_location('et_ocs_026_2024',266,pages([34])).
et_specification('et_ocs_026_2024',266,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, EL nem pela garantia dos bens entregues e/ou dos serviços realizados. :5').
et_provenance('c026_2024_et_00266','et_ocs_026_2024',paragraphs([266])).
et_provenance_page('c026_2024_et_00266','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00266','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00267','ET 9.3','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a AB Nota Fiscal/Fatura correspondente ao objeto recebido.').
clause_of('c026_2024_et_00267','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',267,'9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a AB Nota Fiscal/Fatura correspondente ao objeto recebido.').
et_source_item('et_ocs_026_2024',267,'9.3').
et_source_location('et_ocs_026_2024',267,pages([34])).
et_specification('et_ocs_026_2024',267,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a AB Nota Fiscal/Fatura correspondente ao objeto recebido.').
et_provenance('c026_2024_et_00267','et_ocs_026_2024',paragraphs([267])).
et_provenance_page('c026_2024_et_00267','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00267','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00268','ET 9.4','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados IS digitais e as visitas destinadas à emissão dos certificados digitais.').
clause_of('c026_2024_et_00268','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',268,'9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados IS digitais e as visitas destinadas à emissão dos certificados digitais.').
et_source_item('et_ocs_026_2024',268,'9.4').
et_source_location('et_ocs_026_2024',268,pages([34])).
et_specification('et_ocs_026_2024',268,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados IS digitais e as visitas destinadas à emissão dos certificados digitais.').
et_provenance('c026_2024_et_00268','et_ocs_026_2024',paragraphs([268])).
et_provenance_page('c026_2024_et_00268','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00268','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00269','ET 9.5','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
clause_of('c026_2024_et_00269','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',269,'9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
et_source_item('et_ocs_026_2024',269,'9.5').
et_source_location('et_ocs_026_2024',269,pages([34])).
et_specification('et_ocs_026_2024',269,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
et_provenance('c026_2024_et_00269','et_ocs_026_2024',paragraphs([269])).
et_provenance_page('c026_2024_et_00269','et_ocs_026_2024',pages([34])).
et_clause_scope('c026_2024_et_00269','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00270','ET 9.5','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00270','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',270,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',270,'pagina_35').
et_source_location('et_ocs_026_2024',270,pages([35])).
et_specification('et_ocs_026_2024',270,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00270','et_ocs_026_2024',paragraphs([270])).
et_provenance_page('c026_2024_et_00270','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00270','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00271','ET 9.6','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
clause_of('c026_2024_et_00271','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',271,'9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_source_item('et_ocs_026_2024',271,'9.6').
et_source_location('et_ocs_026_2024',271,pages([35])).
et_specification('et_ocs_026_2024',271,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_provenance('c026_2024_et_00271','et_ocs_026_2024',paragraphs([271])).
et_provenance_page('c026_2024_et_00271','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00271','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00272','ET 10','10. REAJUSTE A').
clause_of('c026_2024_et_00272','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',272,'10. REAJUSTE A').
et_source_item('et_ocs_026_2024',272,'10').
et_source_location('et_ocs_026_2024',272,pages([35])).
et_specification('et_ocs_026_2024',272,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','10. REAJUSTE A').
et_provenance('c026_2024_et_00272','et_ocs_026_2024',paragraphs([272])).
et_provenance_page('c026_2024_et_00272','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00272','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00273','ET 10.1','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela U revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Q Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro SI índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P DE E').
clause_of('c026_2024_et_00273','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',273,'10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela U revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Q Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro SI índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P DE E').
et_source_item('et_ocs_026_2024',273,'10.1').
et_source_location('et_ocs_026_2024',273,pages([35])).
et_specification('et_ocs_026_2024',273,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela U revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Q Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro SI índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P DE E').
et_provenance('c026_2024_et_00273','et_ocs_026_2024',paragraphs([273])).
et_provenance_page('c026_2024_et_00273','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00273','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00274','ET 11','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) -X ES CÓ').
clause_of('c026_2024_et_00274','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',274,'11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) -X ES CÓ').
et_source_item('et_ocs_026_2024',274,'11').
et_source_location('et_ocs_026_2024',274,pages([35])).
et_specification('et_ocs_026_2024',274,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) -X ES CÓ').
et_provenance('c026_2024_et_00274','et_ocs_026_2024',paragraphs([274])).
et_provenance_page('c026_2024_et_00274','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00274','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00275','ET 11.1','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: D XX RG').
clause_of('c026_2024_et_00275','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',275,'11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: D XX RG').
et_source_item('et_ocs_026_2024',275,'11.1').
et_source_location('et_ocs_026_2024',275,pages([35])).
et_specification('et_ocs_026_2024',275,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: D XX RG').
et_provenance('c026_2024_et_00275','et_ocs_026_2024',paragraphs([275])).
et_provenance_page('c026_2024_et_00275','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00275','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00276','ET 11.1.1','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a X responsabilidade por problemas ocorridos na execução do serviço. X B O').
clause_of('c026_2024_et_00276','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',276,'11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a X responsabilidade por problemas ocorridos na execução do serviço. X B O').
et_source_item('et_ocs_026_2024',276,'11.1.1').
et_source_location('et_ocs_026_2024',276,pages([35])).
et_specification('et_ocs_026_2024',276,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a X responsabilidade por problemas ocorridos na execução do serviço. X B O').
et_provenance('c026_2024_et_00276','et_ocs_026_2024',paragraphs([276])).
et_provenance_page('c026_2024_et_00276','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00276','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00277','ET 11.1.2','11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. XX A .X').
clause_of('c026_2024_et_00277','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',277,'11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. XX A .X').
et_source_item('et_ocs_026_2024',277,'11.1.2').
et_source_location('et_ocs_026_2024',277,pages([35])).
et_specification('et_ocs_026_2024',277,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. XX A .X').
et_provenance('c026_2024_et_00277','et_ocs_026_2024',paragraphs([277])).
et_provenance_page('c026_2024_et_00277','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00277','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00278','ET 2','2. IN').
clause_of('c026_2024_et_00278','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',278,'2. IN').
et_source_item('et_ocs_026_2024',278,'2').
et_source_location('et_ocs_026_2024',278,pages([35])).
et_specification('et_ocs_026_2024',278,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00278','et_ocs_026_2024',paragraphs([278])).
et_provenance_page('c026_2024_et_00278','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00278','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00279','ET 11.1.2.1','11.1.2.1. É responsabilidade do preposto:').
clause_of('c026_2024_et_00279','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',279,'11.1.2.1. É responsabilidade do preposto:').
et_source_item('et_ocs_026_2024',279,'11.1.2.1').
et_source_location('et_ocs_026_2024',279,pages([35])).
et_specification('et_ocs_026_2024',279,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1. É responsabilidade do preposto:').
et_provenance('c026_2024_et_00279','et_ocs_026_2024',paragraphs([279])).
et_provenance_page('c026_2024_et_00279','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00279','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00280','ET 11.1.2.1.1','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; T IS').
clause_of('c026_2024_et_00280','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',280,'11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; T IS').
et_source_item('et_ocs_026_2024',280,'11.1.2.1.1').
et_source_location('et_ocs_026_2024',280,pages([35])).
et_specification('et_ocs_026_2024',280,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; T IS').
et_provenance('c026_2024_et_00280','et_ocs_026_2024',paragraphs([280])).
et_provenance_page('c026_2024_et_00280','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00280','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00281','ET 11.1.2.1.2','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
clause_of('c026_2024_et_00281','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',281,'11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_source_item('et_ocs_026_2024',281,'11.1.2.1.2').
et_source_location('et_ocs_026_2024',281,pages([35])).
et_specification('et_ocs_026_2024',281,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_provenance('c026_2024_et_00281','et_ocs_026_2024',paragraphs([281])).
et_provenance_page('c026_2024_et_00281','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00281','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00282','ET 11.1.2.1.3','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de CR criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
clause_of('c026_2024_et_00282','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',282,'11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de CR criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_source_item('et_ocs_026_2024',282,'11.1.2.1.3').
et_source_location('et_ocs_026_2024',282,pages([35])).
et_specification('et_ocs_026_2024',282,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de CR criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_provenance('c026_2024_et_00282','et_ocs_026_2024',paragraphs([282])).
et_provenance_page('c026_2024_et_00282','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00282','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00283','ET 11.1.2.1.4','11.1.2.1.4. Informar a documentação necessária para a validação do certificado; LA').
clause_of('c026_2024_et_00283','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',283,'11.1.2.1.4. Informar a documentação necessária para a validação do certificado; LA').
et_source_item('et_ocs_026_2024',283,'11.1.2.1.4').
et_source_location('et_ocs_026_2024',283,pages([35])).
et_specification('et_ocs_026_2024',283,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.4. Informar a documentação necessária para a validação do certificado; LA').
et_provenance('c026_2024_et_00283','et_ocs_026_2024',paragraphs([283])).
et_provenance_page('c026_2024_et_00283','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00283','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00284','ET 11.1.2.1.5','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; EL').
clause_of('c026_2024_et_00284','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',284,'11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; EL').
et_source_item('et_ocs_026_2024',284,'11.1.2.1.5').
et_source_location('et_ocs_026_2024',284,pages([35])).
et_specification('et_ocs_026_2024',284,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; EL').
et_provenance('c026_2024_et_00284','et_ocs_026_2024',paragraphs([284])).
et_provenance_page('c026_2024_et_00284','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00284','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00285','ET 11.1.2.1.6','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; :5').
clause_of('c026_2024_et_00285','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',285,'11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; :5').
et_source_item('et_ocs_026_2024',285,'11.1.2.1.6').
et_source_location('et_ocs_026_2024',285,pages([35])).
et_specification('et_ocs_026_2024',285,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; :5').
et_provenance('c026_2024_et_00285','et_ocs_026_2024',paragraphs([285])).
et_provenance_page('c026_2024_et_00285','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00285','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00286','ET 11.1.2.1.7','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; AB').
clause_of('c026_2024_et_00286','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',286,'11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; AB').
et_source_item('et_ocs_026_2024',286,'11.1.2.1.7').
et_source_location('et_ocs_026_2024',286,pages([35])).
et_specification('et_ocs_026_2024',286,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; AB').
et_provenance('c026_2024_et_00286','et_ocs_026_2024',paragraphs([286])).
et_provenance_page('c026_2024_et_00286','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00286','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00287','ET 11.1.2.1.8','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; IS').
clause_of('c026_2024_et_00287','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',287,'11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; IS').
et_source_item('et_ocs_026_2024',287,'11.1.2.1.8').
et_source_location('et_ocs_026_2024',287,pages([35])).
et_specification('et_ocs_026_2024',287,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; IS').
et_provenance('c026_2024_et_00287','et_ocs_026_2024',paragraphs([287])).
et_provenance_page('c026_2024_et_00287','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00287','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00288','ET 11.1.2.1.9','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
clause_of('c026_2024_et_00288','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',288,'11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
et_source_item('et_ocs_026_2024',288,'11.1.2.1.9').
et_source_location('et_ocs_026_2024',288,pages([35])).
et_specification('et_ocs_026_2024',288,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
et_provenance('c026_2024_et_00288','et_ocs_026_2024',paragraphs([288])).
et_provenance_page('c026_2024_et_00288','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00288','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00289','ET 11.1.2.1.10','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
clause_of('c026_2024_et_00289','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',289,'11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
et_source_item('et_ocs_026_2024',289,'11.1.2.1.10').
et_source_location('et_ocs_026_2024',289,pages([35])).
et_specification('et_ocs_026_2024',289,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
et_provenance('c026_2024_et_00289','et_ocs_026_2024',paragraphs([289])).
et_provenance_page('c026_2024_et_00289','et_ocs_026_2024',pages([35])).
et_clause_scope('c026_2024_et_00289','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00290','ET 11.1.2.1.10','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
clause_of('c026_2024_et_00290','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',290,'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_source_item('et_ocs_026_2024',290,'pagina_36').
et_source_location('et_ocs_026_2024',290,pages([36])).
et_specification('et_ocs_026_2024',290,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3').
et_provenance('c026_2024_et_00290','et_ocs_026_2024',paragraphs([290])).
et_provenance_page('c026_2024_et_00290','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00290','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00291','ET 11.1.3','11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
clause_of('c026_2024_et_00291','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',291,'11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_source_item('et_ocs_026_2024',291,'11.1.3').
et_source_location('et_ocs_026_2024',291,pages([36])).
et_specification('et_ocs_026_2024',291,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_provenance('c026_2024_et_00291','et_ocs_026_2024',paragraphs([291])).
et_provenance_page('c026_2024_et_00291','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00291','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00292','ET 11.1.4','11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo U vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; Q').
clause_of('c026_2024_et_00292','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',292,'11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo U vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; Q').
et_source_item('et_ocs_026_2024',292,'11.1.4').
et_source_location('et_ocs_026_2024',292,pages([36])).
et_specification('et_ocs_026_2024',292,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo U vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; Q').
et_provenance('c026_2024_et_00292','et_ocs_026_2024',paragraphs([292])).
et_provenance_page('c026_2024_et_00292','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00292','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00293','ET 11.1.5','11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade SI ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P DE').
clause_of('c026_2024_et_00293','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',293,'11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade SI ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P DE').
et_source_item('et_ocs_026_2024',293,'11.1.5').
et_source_location('et_ocs_026_2024',293,pages([36])).
et_specification('et_ocs_026_2024',293,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade SI ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P DE').
et_provenance('c026_2024_et_00293','et_ocs_026_2024',paragraphs([293])).
et_provenance_page('c026_2024_et_00293','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00293','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00294','ET 11.1.6','11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; E').
clause_of('c026_2024_et_00294','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',294,'11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; E').
et_source_item('et_ocs_026_2024',294,'11.1.6').
et_source_location('et_ocs_026_2024',294,pages([36])).
et_specification('et_ocs_026_2024',294,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; E').
et_provenance('c026_2024_et_00294','et_ocs_026_2024',paragraphs([294])).
et_provenance_page('c026_2024_et_00294','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00294','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00295','ET 11.1.7','11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; -X ES CÓ do objeto contratado; D').
clause_of('c026_2024_et_00295','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',295,'11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; -X ES CÓ do objeto contratado; D').
et_source_item('et_ocs_026_2024',295,'11.1.7').
et_source_location('et_ocs_026_2024',295,pages([36])).
et_specification('et_ocs_026_2024',295,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; -X ES CÓ do objeto contratado; D').
et_provenance('c026_2024_et_00295','et_ocs_026_2024',paragraphs([295])).
et_provenance_page('c026_2024_et_00295','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00295','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00296','ET 11.1.8','11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento XX RG').
clause_of('c026_2024_et_00296','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',296,'11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento XX RG').
et_source_item('et_ocs_026_2024',296,'11.1.8').
et_source_location('et_ocs_026_2024',296,pages([36])).
et_specification('et_ocs_026_2024',296,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento XX RG').
et_provenance('c026_2024_et_00296','et_ocs_026_2024',paragraphs([296])).
et_provenance_page('c026_2024_et_00296','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00296','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00297','ET 11.1.9','11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização X ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; X B O').
clause_of('c026_2024_et_00297','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',297,'11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização X ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; X B O').
et_source_item('et_ocs_026_2024',297,'11.1.9').
et_source_location('et_ocs_026_2024',297,pages([36])).
et_specification('et_ocs_026_2024',297,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização X ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; X B O').
et_provenance('c026_2024_et_00297','et_ocs_026_2024',paragraphs([297])).
et_provenance_page('c026_2024_et_00297','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00297','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00298','ET 12','12. VALOR ESTIMADO DA LICITAÇÃO XX A .X').
clause_of('c026_2024_et_00298','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',298,'12. VALOR ESTIMADO DA LICITAÇÃO XX A .X').
et_source_item('et_ocs_026_2024',298,'12').
et_source_location('et_ocs_026_2024',298,pages([36])).
et_specification('et_ocs_026_2024',298,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12. VALOR ESTIMADO DA LICITAÇÃO XX A .X').
et_provenance('c026_2024_et_00298','et_ocs_026_2024',paragraphs([298])).
et_provenance_page('c026_2024_et_00298','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00298','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00299','ET 2','2. IN').
clause_of('c026_2024_et_00299','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',299,'2. IN').
et_source_item('et_ocs_026_2024',299,'2').
et_source_location('et_ocs_026_2024',299,pages([36])).
et_specification('et_ocs_026_2024',299,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2. IN').
et_provenance('c026_2024_et_00299','et_ocs_026_2024',paragraphs([299])).
et_provenance_page('c026_2024_et_00299','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00299','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00300','ET 12.1','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), T distribuídos conforme a seguir: IS Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e CR quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete LA reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); EL Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e :5 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). AB').
clause_of('c026_2024_et_00300','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',300,'12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), T distribuídos conforme a seguir: IS Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e CR quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete LA reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); EL Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e :5 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). AB').
et_source_item('et_ocs_026_2024',300,'12.1').
et_source_location('et_ocs_026_2024',300,pages([36])).
et_specification('et_ocs_026_2024',300,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), T distribuídos conforme a seguir: IS Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e CR quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete LA reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); EL Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e :5 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). AB').
et_provenance('c026_2024_et_00300','et_ocs_026_2024',paragraphs([300])).
et_provenance_page('c026_2024_et_00300','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00300','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00301','ET 12.2','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: IS').
clause_of('c026_2024_et_00301','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',301,'12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: IS').
et_source_item('et_ocs_026_2024',301,'12.2').
et_source_location('et_ocs_026_2024',301,pages([36])).
et_specification('et_ocs_026_2024',301,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: IS').
et_provenance('c026_2024_et_00301','et_ocs_026_2024',paragraphs([301])).
et_provenance_page('c026_2024_et_00301','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00301','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00302','ET 12.3','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
clause_of('c026_2024_et_00302','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',302,'12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
et_source_item('et_ocs_026_2024',302,'12.3').
et_source_location('et_ocs_026_2024',302,pages([36])).
et_specification('et_ocs_026_2024',302,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
et_provenance('c026_2024_et_00302','et_ocs_026_2024',paragraphs([302])).
et_provenance_page('c026_2024_et_00302','et_ocs_026_2024',pages([36])).
et_clause_scope('c026_2024_et_00302','contracted_lot_i').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00303','ET 12.3','Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
clause_of('c026_2024_et_00303','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',303,'Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_source_item('et_ocs_026_2024',303,'pagina_37').
et_source_location('et_ocs_026_2024',303,pages([37])).
et_specification('et_ocs_026_2024',303,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_provenance('c026_2024_et_00303','et_ocs_026_2024',paragraphs([303])).
et_provenance_page('c026_2024_et_00303','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00303','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00304','ET 8','8. Unidade Gestora AJVJULIC/GLIC3').
clause_of('c026_2024_et_00304','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',304,'8. Unidade Gestora AJVJULIC/GLIC3').
et_source_item('et_ocs_026_2024',304,'8').
et_source_location('et_ocs_026_2024',304,pages([37])).
et_specification('et_ocs_026_2024',304,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8. Unidade Gestora AJVJULIC/GLIC3').
et_provenance('c026_2024_et_00304','et_ocs_026_2024',paragraphs([304])).
et_provenance_page('c026_2024_et_00304','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00304','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00305','ET 8','Tabela 10- Estimativa lote |').
clause_of('c026_2024_et_00305','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',305,'Tabela 10- Estimativa lote |').
et_source_item('et_ocs_026_2024',305,'pagina_37').
et_source_location('et_ocs_026_2024',305,pages([37])).
et_specification('et_ocs_026_2024',305,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 10- Estimativa lote |').
et_provenance('c026_2024_et_00305','et_ocs_026_2024',paragraphs([305])).
et_provenance_page('c026_2024_et_00305','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00305','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00306','ET 8','Valor total do Id').
clause_of('c026_2024_et_00306','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',306,'Valor total do Id').
et_source_item('et_ocs_026_2024',306,'pagina_37').
et_source_location('et_ocs_026_2024',306,pages([37])).
et_specification('et_ocs_026_2024',306,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do Id').
et_provenance('c026_2024_et_00306','et_ocs_026_2024',paragraphs([306])).
et_provenance_page('c026_2024_et_00306','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00306','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00307','ET 8','io do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
clause_of('c026_2024_et_00307','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',307,'io do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_source_item('et_ocs_026_2024',307,'pagina_37').
et_source_location('et_ocs_026_2024',307,pages([37])).
et_specification('et_ocs_026_2024',307,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','io do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_provenance('c026_2024_et_00307','et_ocs_026_2024',paragraphs([307])).
et_provenance_page('c026_2024_et_00307','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00307','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00308','ET 8','ae digital e-Social Até 40 R$ 208,31 RS 8.332,40 2 ~~ digital e-CNPI). ate 120 R$ 369,50 R$ 44 340,00 3 | Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
clause_of('c026_2024_et_00308','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',308,'ae digital e-Social Até 40 R$ 208,31 RS 8.332,40 2 ~~ digital e-CNPI). ate 120 R$ 369,50 R$ 44 340,00 3 | Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
et_source_item('et_ocs_026_2024',308,'pagina_37').
et_source_location('et_ocs_026_2024',308,pages([37])).
et_specification('et_ocs_026_2024',308,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','ae digital e-Social Até 40 R$ 208,31 RS 8.332,40 2 ~~ digital e-CNPI). ate 120 R$ 369,50 R$ 44 340,00 3 | Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
et_provenance('c026_2024_et_00308','et_ocs_026_2024',paragraphs([308])).
et_provenance_page('c026_2024_et_00308','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00308','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00309','ET 8','Valor total global').
clause_of('c026_2024_et_00309','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',309,'Valor total global').
et_source_item('et_ocs_026_2024',309,'pagina_37').
et_source_location('et_ocs_026_2024',309,pages([37])).
et_specification('et_ocs_026_2024',309,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global').
et_provenance('c026_2024_et_00309','et_ocs_026_2024',paragraphs([309])).
et_provenance_page('c026_2024_et_00309','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00309','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00310','ET 12.4','12.4.LOTE Il: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote If').
clause_of('c026_2024_et_00310','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',310,'12.4.LOTE Il: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote If').
et_source_item('et_ocs_026_2024',310,'12.4').
et_source_location('et_ocs_026_2024',310,pages([37])).
et_specification('et_ocs_026_2024',310,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.4.LOTE Il: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote If').
et_provenance('c026_2024_et_00310','et_ocs_026_2024',paragraphs([310])).
et_provenance_page('c026_2024_et_00310','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00310','noncontracted_lot_ii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00311','ET 12.4','Valor total do Id').
clause_of('c026_2024_et_00311','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',311,'Valor total do Id').
et_source_item('et_ocs_026_2024',311,'pagina_37').
et_source_location('et_ocs_026_2024',311,pages([37])).
et_specification('et_ocs_026_2024',311,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do Id').
et_provenance('c026_2024_et_00311','et_ocs_026_2024',paragraphs([311])).
et_provenance_page('c026_2024_et_00311','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00311','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00312','ET 12.4','Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
clause_of('c026_2024_et_00312','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',312,'Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_source_item('et_ocs_026_2024',312,'pagina_37').
et_source_location('et_ocs_026_2024',312,pages([37])).
et_specification('et_ocs_026_2024',312,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_provenance('c026_2024_et_00312','et_ocs_026_2024',paragraphs([312])).
et_provenance_page('c026_2024_et_00312','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00312','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00313','ET 12.4','Certificado digital internacional SSL OV Wildcard').
clause_of('c026_2024_et_00313','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',313,'Certificado digital internacional SSL OV Wildcard').
et_source_item('et_ocs_026_2024',313,'pagina_37').
et_source_location('et_ocs_026_2024',313,pages([37])).
et_specification('et_ocs_026_2024',313,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital internacional SSL OV Wildcard').
et_provenance('c026_2024_et_00313','et_ocs_026_2024',paragraphs([313])).
et_provenance_page('c026_2024_et_00313','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00313','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00314','ET 12.4','Certificado digital internacional SSL OV de').
clause_of('c026_2024_et_00314','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',314,'Certificado digital internacional SSL OV de').
et_source_item('et_ocs_026_2024',314,'pagina_37').
et_source_location('et_ocs_026_2024',314,pages([37])).
et_specification('et_ocs_026_2024',314,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital internacional SSL OV de').
et_provenance('c026_2024_et_00314','et_ocs_026_2024',paragraphs([314])).
et_provenance_page('c026_2024_et_00314','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00314','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00315','ET 12.4','Até 30 R$ 2.128,30 | R$ 63.849,00').
clause_of('c026_2024_et_00315','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',315,'Até 30 R$ 2.128,30 | R$ 63.849,00').
et_source_item('et_ocs_026_2024',315,'pagina_37').
et_source_location('et_ocs_026_2024',315,pages([37])).
et_specification('et_ocs_026_2024',315,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Até 30 R$ 2.128,30 | R$ 63.849,00').
et_provenance('c026_2024_et_00315','et_ocs_026_2024',paragraphs([315])).
et_provenance_page('c026_2024_et_00315','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00315','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00316','ET 12.4','2 AB ps Até 100 R$ 654,53 R$ 65.453,00 proposito especifico SAN (subject alternative name) para P').
clause_of('c026_2024_et_00316','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',316,'2 AB ps Até 100 R$ 654,53 R$ 65.453,00 proposito especifico SAN (subject alternative name) para P').
et_source_item('et_ocs_026_2024',316,'pagina_37').
et_source_location('et_ocs_026_2024',316,pages([37])).
et_specification('et_ocs_026_2024',316,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2 AB ps Até 100 R$ 654,53 R$ 65.453,00 proposito especifico SAN (subject alternative name) para P').
et_provenance('c026_2024_et_00316','et_ocs_026_2024',paragraphs([316])).
et_provenance_page('c026_2024_et_00316','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00316','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00317','ET 12.4','3 Até 140 R$ 375,00 R$ 52.500,00 Certificado digital internacional SSL OV ‘ $ $').
clause_of('c026_2024_et_00317','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',317,'3 Até 140 R$ 375,00 R$ 52.500,00 Certificado digital internacional SSL OV ‘ $ $').
et_source_item('et_ocs_026_2024',317,'pagina_37').
et_source_location('et_ocs_026_2024',317,pages([37])).
et_specification('et_ocs_026_2024',317,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3 Até 140 R$ 375,00 R$ 52.500,00 Certificado digital internacional SSL OV ‘ $ $').
et_provenance('c026_2024_et_00317','et_ocs_026_2024',paragraphs([317])).
et_provenance_page('c026_2024_et_00317','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00317','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00318','ET 12.4','4 Certificado digital SSL EV de propdsito Até 20 R$ 2.399,00 | R$ 47.980,00').
clause_of('c026_2024_et_00318','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',318,'4 Certificado digital SSL EV de propdsito Até 20 R$ 2.399,00 | R$ 47.980,00').
et_source_item('et_ocs_026_2024',318,'pagina_37').
et_source_location('et_ocs_026_2024',318,pages([37])).
et_specification('et_ocs_026_2024',318,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4 Certificado digital SSL EV de propdsito Até 20 R$ 2.399,00 | R$ 47.980,00').
et_provenance('c026_2024_et_00318','et_ocs_026_2024',paragraphs([318])).
et_provenance_page('c026_2024_et_00318','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00318','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00319','ET 12.4','especffico').
clause_of('c026_2024_et_00319','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',319,'especffico').
et_source_item('et_ocs_026_2024',319,'pagina_37').
et_source_location('et_ocs_026_2024',319,pages([37])).
et_specification('et_ocs_026_2024',319,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','especffico').
et_provenance('c026_2024_et_00319','et_ocs_026_2024',paragraphs([319])).
et_provenance_page('c026_2024_et_00319','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00319','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00320','ET 12.4','Valor total global =>').
clause_of('c026_2024_et_00320','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',320,'Valor total global =>').
et_source_item('et_ocs_026_2024',320,'pagina_37').
et_source_location('et_ocs_026_2024',320,pages([37])).
et_specification('et_ocs_026_2024',320,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global =>').
et_provenance('c026_2024_et_00320','et_ocs_026_2024',paragraphs([320])).
et_provenance_page('c026_2024_et_00320','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00320','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00321','ET 12.5','12.5.LOTE Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 12- Estimativa /ote III').
clause_of('c026_2024_et_00321','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',321,'12.5.LOTE Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 12- Estimativa /ote III').
et_source_item('et_ocs_026_2024',321,'12.5').
et_source_location('et_ocs_026_2024',321,pages([37])).
et_specification('et_ocs_026_2024',321,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.5.LOTE Ill: Certificados digitais padrao ICP-Brasil pessoa fisica Tabela 12- Estimativa /ote III').
et_provenance('c026_2024_et_00321','et_ocs_026_2024',paragraphs([321])).
et_provenance_page('c026_2024_et_00321','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00321','noncontracted_lot_iii').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00322','ET 12.5','Valor total do Id (Quantidade x Valor unitario)').
clause_of('c026_2024_et_00322','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',322,'Valor total do Id (Quantidade x Valor unitario)').
et_source_item('et_ocs_026_2024',322,'pagina_37').
et_source_location('et_ocs_026_2024',322,pages([37])).
et_specification('et_ocs_026_2024',322,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do Id (Quantidade x Valor unitario)').
et_provenance('c026_2024_et_00322','et_ocs_026_2024',paragraphs([322])).
et_provenance_page('c026_2024_et_00322','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00322','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00323','ET 12.5','Valor unitario').
clause_of('c026_2024_et_00323','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',323,'Valor unitario').
et_source_item('et_ocs_026_2024',323,'pagina_37').
et_source_location('et_ocs_026_2024',323,pages([37])).
et_specification('et_ocs_026_2024',323,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor unitario').
et_provenance('c026_2024_et_00323','et_ocs_026_2024',paragraphs([323])).
et_provenance_page('c026_2024_et_00323','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00323','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00324','ET 12.5','Descricao do certificado Quantidade').
clause_of('c026_2024_et_00324','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',324,'Descricao do certificado Quantidade').
et_source_item('et_ocs_026_2024',324,'pagina_37').
et_source_location('et_ocs_026_2024',324,pages([37])).
et_specification('et_ocs_026_2024',324,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade').
et_provenance('c026_2024_et_00324','et_ocs_026_2024',paragraphs([324])).
et_provenance_page('c026_2024_et_00324','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00324','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00325','ET 12.5','Certificado digital e-CPF (A3) Até 1.500 |R$ 254,00 R$ 381.000,00 Certificado digital e-CPF em nuvem (A3)| Até 2.500 | R$ 204,95 R$ 512.375,00 Renovacao certificado digital e-CPF (A3)]|_ Até 750 |R$ 260,63 R$ 195.472,50 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00').
clause_of('c026_2024_et_00325','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',325,'Certificado digital e-CPF (A3) Até 1.500 |R$ 254,00 R$ 381.000,00 Certificado digital e-CPF em nuvem (A3)| Até 2.500 | R$ 204,95 R$ 512.375,00 Renovacao certificado digital e-CPF (A3)]|_ Até 750 |R$ 260,63 R$ 195.472,50 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00').
et_source_item('et_ocs_026_2024',325,'pagina_37').
et_source_location('et_ocs_026_2024',325,pages([37])).
et_specification('et_ocs_026_2024',325,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital e-CPF (A3) Até 1.500 |R$ 254,00 R$ 381.000,00 Certificado digital e-CPF em nuvem (A3)| Até 2.500 | R$ 204,95 R$ 512.375,00 Renovacao certificado digital e-CPF (A3)]|_ Até 750 |R$ 260,63 R$ 195.472,50 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00').
et_provenance('c026_2024_et_00325','et_ocs_026_2024',paragraphs([325])).
et_provenance_page('c026_2024_et_00325','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00325','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00326','ET 12.5','Valor total global ==> R$ 1.112.247,50').
clause_of('c026_2024_et_00326','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',326,'Valor total global ==> R$ 1.112.247,50').
et_source_item('et_ocs_026_2024',326,'pagina_37').
et_source_location('et_ocs_026_2024',326,pages([37])).
et_specification('et_ocs_026_2024',326,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global ==> R$ 1.112.247,50').
et_provenance('c026_2024_et_00326','et_ocs_026_2024',paragraphs([326])).
et_provenance_page('c026_2024_et_00326','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00326','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00327','ET 12.5','OS he oe eed').
clause_of('c026_2024_et_00327','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',327,'OS he oe eed').
et_source_item('et_ocs_026_2024',327,'pagina_37').
et_source_location('et_ocs_026_2024',327,pages([37])).
et_specification('et_ocs_026_2024',327,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','OS he oe eed').
et_provenance('c026_2024_et_00327','et_ocs_026_2024',paragraphs([327])).
et_provenance_page('c026_2024_et_00327','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00327','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00328','ET 12.6','12.6.LOTE IV: Certificados digitais Open Finance e SPB (A1)').
clause_of('c026_2024_et_00328','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',328,'12.6.LOTE IV: Certificados digitais Open Finance e SPB (A1)').
et_source_item('et_ocs_026_2024',328,'12.6').
et_source_location('et_ocs_026_2024',328,pages([37])).
et_specification('et_ocs_026_2024',328,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.6.LOTE IV: Certificados digitais Open Finance e SPB (A1)').
et_provenance('c026_2024_et_00328','et_ocs_026_2024',paragraphs([328])).
et_provenance_page('c026_2024_et_00328','et_ocs_026_2024',pages([37])).
et_clause_scope('c026_2024_et_00328','noncontracted_lot_iv').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00329','ET 12.6','Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
clause_of('c026_2024_et_00329','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',329,'Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_source_item('et_ocs_026_2024',329,'pagina_38').
et_source_location('et_ocs_026_2024',329,pages([38])).
et_specification('et_ocs_026_2024',329,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Ay | BNDES Classificagéo Documento Ostensivo (Lei n° 13 303/2016)').
et_provenance('c026_2024_et_00329','et_ocs_026_2024',paragraphs([329])).
et_provenance_page('c026_2024_et_00329','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00329','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00330','ET 8','8. Unidade Gestora AJVJULIC/GLIC3').
clause_of('c026_2024_et_00330','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',330,'8. Unidade Gestora AJVJULIC/GLIC3').
et_source_item('et_ocs_026_2024',330,'8').
et_source_location('et_ocs_026_2024',330,pages([38])).
et_specification('et_ocs_026_2024',330,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','8. Unidade Gestora AJVJULIC/GLIC3').
et_provenance('c026_2024_et_00330','et_ocs_026_2024',paragraphs([330])).
et_provenance_page('c026_2024_et_00330','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00330','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00331','ET 8','Tabela 13- Estimativa lote IV').
clause_of('c026_2024_et_00331','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',331,'Tabela 13- Estimativa lote IV').
et_source_item('et_ocs_026_2024',331,'pagina_38').
et_source_location('et_ocs_026_2024',331,pages([38])).
et_specification('et_ocs_026_2024',331,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 13- Estimativa lote IV').
et_provenance('c026_2024_et_00331','et_ocs_026_2024',paragraphs([331])).
et_provenance_page('c026_2024_et_00331','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00331','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00332','ET 8','Valor total do').
clause_of('c026_2024_et_00332','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',332,'Valor total do').
et_source_item('et_ocs_026_2024',332,'pagina_38').
et_source_location('et_ocs_026_2024',332,pages([38])).
et_specification('et_ocs_026_2024',332,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do').
et_provenance('c026_2024_et_00332','et_ocs_026_2024',paragraphs([332])).
et_provenance_page('c026_2024_et_00332','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00332','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00333','ET 8','Id').
clause_of('c026_2024_et_00333','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',333,'Id').
et_source_item('et_ocs_026_2024',333,'pagina_38').
et_source_location('et_ocs_026_2024',333,pages([38])).
et_specification('et_ocs_026_2024',333,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Id').
et_provenance('c026_2024_et_00333','et_ocs_026_2024',paragraphs([333])).
et_provenance_page('c026_2024_et_00333','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00333','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00334','ET 8','Id Descricao do certificado Quantidade Valor unitario (Qiiantiaadex Valor unitario)').
clause_of('c026_2024_et_00334','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',334,'Id Descricao do certificado Quantidade Valor unitario (Qiiantiaadex Valor unitario)').
et_source_item('et_ocs_026_2024',334,'pagina_38').
et_source_location('et_ocs_026_2024',334,pages([38])).
et_specification('et_ocs_026_2024',334,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Id Descricao do certificado Quantidade Valor unitario (Qiiantiaadex Valor unitario)').
et_provenance('c026_2024_et_00334','et_ocs_026_2024',paragraphs([334])).
et_provenance_page('c026_2024_et_00334','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00334','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00335','ET 8','Certificado digital SSL de 7').
clause_of('c026_2024_et_00335','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',335,'Certificado digital SSL de 7').
et_source_item('et_ocs_026_2024',335,'pagina_38').
et_source_location('et_ocs_026_2024',335,pages([38])).
et_specification('et_ocs_026_2024',335,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital SSL de 7').
et_provenance('c026_2024_et_00335','et_ocs_026_2024',paragraphs([335])).
et_provenance_page('c026_2024_et_00335','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00335','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00336','ET 8','1 Servidor ICP Brasil (A1) steel RE 1.205,00 R9.25.584,00 Certificado digital SSL de 7').
clause_of('c026_2024_et_00336','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',336,'1 Servidor ICP Brasil (A1) steel RE 1.205,00 R9.25.584,00 Certificado digital SSL de 7').
et_source_item('et_ocs_026_2024',336,'pagina_38').
et_source_location('et_ocs_026_2024',336,pages([38])).
et_specification('et_ocs_026_2024',336,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','1 Servidor ICP Brasil (A1) steel RE 1.205,00 R9.25.584,00 Certificado digital SSL de 7').
et_provenance('c026_2024_et_00336','et_ocs_026_2024',paragraphs([336])).
et_provenance_page('c026_2024_et_00336','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00336','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00337','ET 8','2 Cliente ICP-Brasil (A1) Até 10 R$ 1.650,00 R$ 16.500,00 Certificado digital para .').
clause_of('c026_2024_et_00337','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',337,'2 Cliente ICP-Brasil (A1) Até 10 R$ 1.650,00 R$ 16.500,00 Certificado digital para .').
et_source_item('et_ocs_026_2024',337,'pagina_38').
et_source_location('et_ocs_026_2024',337,pages([38])).
et_specification('et_ocs_026_2024',337,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2 Cliente ICP-Brasil (A1) Até 10 R$ 1.650,00 R$ 16.500,00 Certificado digital para .').
et_provenance('c026_2024_et_00337','et_ocs_026_2024',paragraphs([337])).
et_provenance_page('c026_2024_et_00337','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00337','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00338','ET 8','3 Assinatura ICP Brasil (Ai Até 10 R$ 1.967,50 R$ 19.675,00 Certificado digital SPB -').
clause_of('c026_2024_et_00338','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',338,'3 Assinatura ICP Brasil (Ai Até 10 R$ 1.967,50 R$ 19.675,00 Certificado digital SPB -').
et_source_item('et_ocs_026_2024',338,'pagina_38').
et_source_location('et_ocs_026_2024',338,pages([38])).
et_specification('et_ocs_026_2024',338,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','3 Assinatura ICP Brasil (Ai Até 10 R$ 1.967,50 R$ 19.675,00 Certificado digital SPB -').
et_provenance('c026_2024_et_00338','et_ocs_026_2024',paragraphs([338])).
et_provenance_page('c026_2024_et_00338','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00338','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00339','ET 8','4 | Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1)').
clause_of('c026_2024_et_00339','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',339,'4 | Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1)').
et_source_item('et_ocs_026_2024',339,'pagina_38').
et_source_location('et_ocs_026_2024',339,pages([38])).
et_specification('et_ocs_026_2024',339,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','4 | Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1)').
et_provenance('c026_2024_et_00339','et_ocs_026_2024',paragraphs([339])).
et_provenance_page('c026_2024_et_00339','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00339','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00340','ET 8','5 | Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00').
clause_of('c026_2024_et_00340','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',340,'5 | Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00').
et_source_item('et_ocs_026_2024',340,'pagina_38').
et_source_location('et_ocs_026_2024',340,pages([38])).
et_specification('et_ocs_026_2024',340,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','5 | Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00').
et_provenance('c026_2024_et_00340','et_ocs_026_2024',paragraphs([340])).
et_provenance_page('c026_2024_et_00340','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00340','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00341','ET 8','Valor total global ==> R$ 107.179,00').
clause_of('c026_2024_et_00341','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',341,'Valor total global ==> R$ 107.179,00').
et_source_item('et_ocs_026_2024',341,'pagina_38').
et_source_location('et_ocs_026_2024',341,pages([38])).
et_specification('et_ocs_026_2024',341,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global ==> R$ 107.179,00').
et_provenance('c026_2024_et_00341','et_ocs_026_2024',paragraphs([341])).
et_provenance_page('c026_2024_et_00341','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00341','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00342','ET 12.7','12.7.LOTE V: Certificado digital M6dulo de compensacao de boletos de pagamento - CMP (A1)').
clause_of('c026_2024_et_00342','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',342,'12.7.LOTE V: Certificado digital M6dulo de compensacao de boletos de pagamento - CMP (A1)').
et_source_item('et_ocs_026_2024',342,'12.7').
et_source_location('et_ocs_026_2024',342,pages([38])).
et_specification('et_ocs_026_2024',342,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.7.LOTE V: Certificado digital M6dulo de compensacao de boletos de pagamento - CMP (A1)').
et_provenance('c026_2024_et_00342','et_ocs_026_2024',paragraphs([342])).
et_provenance_page('c026_2024_et_00342','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00342','noncontracted_lot_v').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00343','ET 12.7','Tabela 14- Estimativa lote V').
clause_of('c026_2024_et_00343','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',343,'Tabela 14- Estimativa lote V').
et_source_item('et_ocs_026_2024',343,'pagina_38').
et_source_location('et_ocs_026_2024',343,pages([38])).
et_specification('et_ocs_026_2024',343,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 14- Estimativa lote V').
et_provenance('c026_2024_et_00343','et_ocs_026_2024',paragraphs([343])).
et_provenance_page('c026_2024_et_00343','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00343','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00344','ET 12.7','Valor total do Id (Quantidade x Valor unitario)').
clause_of('c026_2024_et_00344','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',344,'Valor total do Id (Quantidade x Valor unitario)').
et_source_item('et_ocs_026_2024',344,'pagina_38').
et_source_location('et_ocs_026_2024',344,pages([38])).
et_specification('et_ocs_026_2024',344,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do Id (Quantidade x Valor unitario)').
et_provenance('c026_2024_et_00344','et_ocs_026_2024',paragraphs([344])).
et_provenance_page('c026_2024_et_00344','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00344','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00345','ET 12.7','Valor').
clause_of('c026_2024_et_00345','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',345,'Valor').
et_source_item('et_ocs_026_2024',345,'pagina_38').
et_source_location('et_ocs_026_2024',345,pages([38])).
et_specification('et_ocs_026_2024',345,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor').
et_provenance('c026_2024_et_00345','et_ocs_026_2024',paragraphs([345])).
et_provenance_page('c026_2024_et_00345','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00345','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00346','ET 12.7','Descricao do certificado Quantidade suees * unitario').
clause_of('c026_2024_et_00346','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',346,'Descricao do certificado Quantidade suees * unitario').
et_source_item('et_ocs_026_2024',346,'pagina_38').
et_source_location('et_ocs_026_2024',346,pages([38])).
et_specification('et_ocs_026_2024',346,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade suees * unitario').
et_provenance('c026_2024_et_00346','et_ocs_026_2024',paragraphs([346])).
et_provenance_page('c026_2024_et_00346','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00346','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00347','ET 12.7','Certificado digital Médulo de 1 | compensacao de boletos de pagamento - CMP (A1)').
clause_of('c026_2024_et_00347','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',347,'Certificado digital Médulo de 1 | compensacao de boletos de pagamento - CMP (A1)').
et_source_item('et_ocs_026_2024',347,'pagina_38').
et_source_location('et_ocs_026_2024',347,pages([38])).
et_specification('et_ocs_026_2024',347,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital Médulo de 1 | compensacao de boletos de pagamento - CMP (A1)').
et_provenance('c026_2024_et_00347','et_ocs_026_2024',paragraphs([347])).
et_provenance_page('c026_2024_et_00347','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00347','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00348','ET 12.7','R$ 1.890,00 | R$ 37.800,00').
clause_of('c026_2024_et_00348','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',348,'R$ 1.890,00 | R$ 37.800,00').
et_source_item('et_ocs_026_2024',348,'pagina_38').
et_source_location('et_ocs_026_2024',348,pages([38])).
et_specification('et_ocs_026_2024',348,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','R$ 1.890,00 | R$ 37.800,00').
et_provenance('c026_2024_et_00348','et_ocs_026_2024',paragraphs([348])).
et_provenance_page('c026_2024_et_00348','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00348','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00349','ET 12.7','R$ 700,00 | R$ 7.000,00').
clause_of('c026_2024_et_00349','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',349,'R$ 700,00 | R$ 7.000,00').
et_source_item('et_ocs_026_2024',349,'pagina_38').
et_source_location('et_ocs_026_2024',349,pages([38])).
et_specification('et_ocs_026_2024',349,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','R$ 700,00 | R$ 7.000,00').
et_provenance('c026_2024_et_00349','et_ocs_026_2024',paragraphs([349])).
et_provenance_page('c026_2024_et_00349','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00349','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00350','ET 12.7','2 | Visitas solicitadas').
clause_of('c026_2024_et_00350','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',350,'2 | Visitas solicitadas').
et_source_item('et_ocs_026_2024',350,'pagina_38').
et_source_location('et_ocs_026_2024',350,pages([38])).
et_specification('et_ocs_026_2024',350,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','2 | Visitas solicitadas').
et_provenance('c026_2024_et_00350','et_ocs_026_2024',paragraphs([350])).
et_provenance_page('c026_2024_et_00350','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00350','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00351','ET 12.7','Valor total global => R$ 44.800,00').
clause_of('c026_2024_et_00351','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',351,'Valor total global => R$ 44.800,00').
et_source_item('et_ocs_026_2024',351,'pagina_38').
et_source_location('et_ocs_026_2024',351,pages([38])).
et_specification('et_ocs_026_2024',351,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global => R$ 44.800,00').
et_provenance('c026_2024_et_00351','et_ocs_026_2024',paragraphs([351])).
et_provenance_page('c026_2024_et_00351','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00351','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00352','ET 12.8','12.8.LOTE VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servicos').
clause_of('c026_2024_et_00352','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',352,'12.8.LOTE VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servicos').
et_source_item('et_ocs_026_2024',352,'12.8').
et_source_location('et_ocs_026_2024',352,pages([38])).
et_specification('et_ocs_026_2024',352,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','12.8.LOTE VI: Certificados digitais padrao ICP-Brasil (A1) servidores e servicos').
et_provenance('c026_2024_et_00352','et_ocs_026_2024',paragraphs([352])).
et_provenance_page('c026_2024_et_00352','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00352','contracted_lot_vi').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00353','ET 12.8','Tabela 15 - Estimativa lote VI').
clause_of('c026_2024_et_00353','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',353,'Tabela 15 - Estimativa lote VI').
et_source_item('et_ocs_026_2024',353,'pagina_38').
et_source_location('et_ocs_026_2024',353,pages([38])).
et_specification('et_ocs_026_2024',353,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Tabela 15 - Estimativa lote VI').
et_provenance('c026_2024_et_00353','et_ocs_026_2024',paragraphs([353])).
et_provenance_page('c026_2024_et_00353','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00353','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00354','ET 12.8','Valor total do Id').
clause_of('c026_2024_et_00354','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',354,'Valor total do Id').
et_source_item('et_ocs_026_2024',354,'pagina_38').
et_source_location('et_ocs_026_2024',354,pages([38])).
et_specification('et_ocs_026_2024',354,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total do Id').
et_provenance('c026_2024_et_00354','et_ocs_026_2024',paragraphs([354])).
et_provenance_page('c026_2024_et_00354','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00354','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00355','ET 12.8','Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
clause_of('c026_2024_et_00355','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',355,'Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_source_item('et_ocs_026_2024',355,'pagina_38').
et_source_location('et_ocs_026_2024',355,pages([38])).
et_specification('et_ocs_026_2024',355,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Descricao do certificado Quantidade Valor unitario (Quantidade x Valor unitario)').
et_provenance('c026_2024_et_00355','et_ocs_026_2024',paragraphs([355])).
et_provenance_page('c026_2024_et_00355','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00355','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00356','ET 12.8','Certificado digital FGC - Fundo F . Garantidor de Crédito (A1) ate 20 R$ 1.890,00 R$ 37.800,00 2 ane digital Cadastro Positivo Até 20 R$ 1.883,00 R$ 37.660,00 3 | Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 4 | Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
clause_of('c026_2024_et_00356','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',356,'Certificado digital FGC - Fundo F . Garantidor de Crédito (A1) ate 20 R$ 1.890,00 R$ 37.800,00 2 ane digital Cadastro Positivo Até 20 R$ 1.883,00 R$ 37.660,00 3 | Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 4 | Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
et_source_item('et_ocs_026_2024',356,'pagina_38').
et_source_location('et_ocs_026_2024',356,pages([38])).
et_specification('et_ocs_026_2024',356,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Certificado digital FGC - Fundo F . Garantidor de Crédito (A1) ate 20 R$ 1.890,00 R$ 37.800,00 2 ane digital Cadastro Positivo Até 20 R$ 1.883,00 R$ 37.660,00 3 | Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 4 | Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
et_provenance('c026_2024_et_00356','et_ocs_026_2024',paragraphs([356])).
et_provenance_page('c026_2024_et_00356','et_ocs_026_2024',pages([38])).
et_clause_scope('c026_2024_et_00356','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00357','ET 12.8','ry BNDES Ciassiicagio Documenta oss (Lei n® 13 303/2016)').
clause_of('c026_2024_et_00357','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',357,'ry BNDES Ciassiicagio Documenta oss (Lei n® 13 303/2016)').
et_source_item('et_ocs_026_2024',357,'pagina_39').
et_source_location('et_ocs_026_2024',357,pages([39])).
et_specification('et_ocs_026_2024',357,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','ry BNDES Ciassiicagio Documenta oss (Lei n® 13 303/2016)').
et_provenance('c026_2024_et_00357','et_ocs_026_2024',paragraphs([357])).
et_provenance_page('c026_2024_et_00357','et_ocs_026_2024',pages([39])).
et_clause_scope('c026_2024_et_00357','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00358','ET 12.8','Valor total global RS 114.370,00').
clause_of('c026_2024_et_00358','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',358,'Valor total global RS 114.370,00').
et_source_item('et_ocs_026_2024',358,'pagina_39').
et_source_location('et_ocs_026_2024',358,pages([39])).
et_specification('et_ocs_026_2024',358,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Valor total global RS 114.370,00').
et_provenance('c026_2024_et_00358','et_ocs_026_2024',paragraphs([358])).
et_provenance_page('c026_2024_et_00358','et_ocs_026_2024',pages([39])).
et_clause_scope('c026_2024_et_00358','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00359','ET 12.8','@: BNDE.').
clause_of('c026_2024_et_00359','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',359,'@: BNDE.').
et_source_item('et_ocs_026_2024',359,'pagina_40').
et_source_location('et_ocs_026_2024',359,pages([40])).
et_specification('et_ocs_026_2024',359,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','@: BNDE.').
et_provenance('c026_2024_et_00359','et_ocs_026_2024',paragraphs([359])).
et_provenance_page('c026_2024_et_00359','et_ocs_026_2024',pages([40])).
et_clause_scope('c026_2024_et_00359','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00360','ET 12.8','Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJWJULIC/GLIC3').
clause_of('c026_2024_et_00360','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',360,'Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJWJULIC/GLIC3').
et_source_item('et_ocs_026_2024',360,'pagina_40').
et_source_location('et_ocs_026_2024',360,pages([40])).
et_specification('et_ocs_026_2024',360,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJWJULIC/GLIC3').
et_provenance('c026_2024_et_00360','et_ocs_026_2024',paragraphs([360])).
et_provenance_page('c026_2024_et_00360','et_ocs_026_2024',pages([40])).
et_clause_scope('c026_2024_et_00360','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00361','ET 13','13. MATRIZ DE RISCO').
clause_of('c026_2024_et_00361','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',361,'13. MATRIZ DE RISCO').
et_source_item('et_ocs_026_2024',361,'13').
et_source_location('et_ocs_026_2024',361,pages([40])).
et_specification('et_ocs_026_2024',361,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','13. MATRIZ DE RISCO').
et_provenance('c026_2024_et_00361','et_ocs_026_2024',paragraphs([361])).
et_provenance_page('c026_2024_et_00361','et_ocs_026_2024',pages([40])).
et_clause_scope('c026_2024_et_00361','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00362','ET 13','Categoria do ee ant . ees Alocagao ee Descricao Consequéncia Medidas Mitigadoras do Ren z a adage Diligéncia da Atraso na execugao do objeto certificado digital e Connauans Contratads: contratual por culpa da Contratada. aplicagao de execuckorcomiatall penalidades. S . Fatos retardadores ou impeditivos da Perfodo sem execucgao do Contrato préprios do certificado digital e Planejamento opmerdtix risco ordindrio da atividade aplicacao de empresarial. empresarial ou da execucao penalidades . . Cumprimento pelo Risco Atihente : z BNDES das Ao Tempo da Atraso na execucao do objeto Perfodo sem winndades BNDES Execucao contratual por culpa do BNDES certificado digital. necesssnasiares the execucao contratual. Fatos retardadores ou impeditivos da execucgao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de forca maior, bem como o do produto e/ou do Revisao de preco. BNDES retardamento dete minado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributario, em razao do resultado ou A _ de mudanga da atividade empresarial, pean Planejamento diminuigao do lucro sees Contratada bem como por erro da Contratada na tributario. ee ars epee ge da Contratada. avaliagao da hipétese de incidéncia tributdria. Instrumentos Aumento do custo Enancudos Variagao da taxa de cambio do produto e/ou do da''praseau‘carnbial Contratada servico. (hedge). Reonda Elevacao dos custos operacionais Atvidade para o desenvolvimento da atividade ~ empresarial em geral e para a Aumento do custo - ial : / EES execucao do objeto em particular, do produto e/ou do ag anual de BNDES tais como aumento de preco de servico. BISSe insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Planej ‘ superior ao indice de reajuste Aumento do custo coastal od Contratada previsto na Clausula de Equilibrio do produto e/ou do empresanal. Econémico- Financeiro do Contrato. servico. Geracao de custos ies Jaa pea A y Responsabilizagao do BNDES por trabalhistas e/ou retencao de 2 E s poe previdencidrios para Riscos verbas trabalhistas e previdencidrias © BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada P,! Be compensacao com Contratada z 7 6G 2 é eventuais honordrios Previdenciario alocados na execucao do objeto ado aticios :nittss valores a esta contratual. votes " devidos, da quantia sucumbenciais deserminainelo - BNDES.').
clause_of('c026_2024_et_00362','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',362,'Categoria do ee ant . ees Alocagao ee Descricao Consequéncia Medidas Mitigadoras do Ren z a adage Diligéncia da Atraso na execugao do objeto certificado digital e Connauans Contratads: contratual por culpa da Contratada. aplicagao de execuckorcomiatall penalidades. S . Fatos retardadores ou impeditivos da Perfodo sem execucgao do Contrato préprios do certificado digital e Planejamento opmerdtix risco ordindrio da atividade aplicacao de empresarial. empresarial ou da execucao penalidades . . Cumprimento pelo Risco Atihente : z BNDES das Ao Tempo da Atraso na execucao do objeto Perfodo sem winndades BNDES Execucao contratual por culpa do BNDES certificado digital. necesssnasiares the execucao contratual. Fatos retardadores ou impeditivos da execucgao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de forca maior, bem como o do produto e/ou do Revisao de preco. BNDES retardamento dete minado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributario, em razao do resultado ou A _ de mudanga da atividade empresarial, pean Planejamento diminuigao do lucro sees Contratada bem como por erro da Contratada na tributario. ee ars epee ge da Contratada. avaliagao da hipétese de incidéncia tributdria. Instrumentos Aumento do custo Enancudos Variagao da taxa de cambio do produto e/ou do da''praseau‘carnbial Contratada servico. (hedge). Reonda Elevacao dos custos operacionais Atvidade para o desenvolvimento da atividade ~ empresarial em geral e para a Aumento do custo - ial : / EES execucao do objeto em particular, do produto e/ou do ag anual de BNDES tais como aumento de preco de servico. BISSe insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Planej ‘ superior ao indice de reajuste Aumento do custo coastal od Contratada previsto na Clausula de Equilibrio do produto e/ou do empresanal. Econémico- Financeiro do Contrato. servico. Geracao de custos ies Jaa pea A y Responsabilizagao do BNDES por trabalhistas e/ou retencao de 2 E s poe previdencidrios para Riscos verbas trabalhistas e previdencidrias © BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada P,! Be compensacao com Contratada z 7 6G 2 é eventuais honordrios Previdenciario alocados na execucao do objeto ado aticios :nittss valores a esta contratual. votes " devidos, da quantia sucumbenciais deserminainelo - BNDES.').
et_source_item('et_ocs_026_2024',362,'pagina_40').
et_source_location('et_ocs_026_2024',362,pages([40])).
et_specification('et_ocs_026_2024',362,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Categoria do ee ant . ees Alocagao ee Descricao Consequéncia Medidas Mitigadoras do Ren z a adage Diligéncia da Atraso na execugao do objeto certificado digital e Connauans Contratads: contratual por culpa da Contratada. aplicagao de execuckorcomiatall penalidades. S . Fatos retardadores ou impeditivos da Perfodo sem execucgao do Contrato préprios do certificado digital e Planejamento opmerdtix risco ordindrio da atividade aplicacao de empresarial. empresarial ou da execucao penalidades . . Cumprimento pelo Risco Atihente : z BNDES das Ao Tempo da Atraso na execucao do objeto Perfodo sem winndades BNDES Execucao contratual por culpa do BNDES certificado digital. necesssnasiares the execucao contratual. Fatos retardadores ou impeditivos da execucgao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de forca maior, bem como o do produto e/ou do Revisao de preco. BNDES retardamento dete minado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributario, em razao do resultado ou A _ de mudanga da atividade empresarial, pean Planejamento diminuigao do lucro sees Contratada bem como por erro da Contratada na tributario. ee ars epee ge da Contratada. avaliagao da hipétese de incidéncia tributdria. Instrumentos Aumento do custo Enancudos Variagao da taxa de cambio do produto e/ou do da''praseau‘carnbial Contratada servico. (hedge). Reonda Elevacao dos custos operacionais Atvidade para o desenvolvimento da atividade ~ empresarial em geral e para a Aumento do custo - ial : / EES execucao do objeto em particular, do produto e/ou do ag anual de BNDES tais como aumento de preco de servico. BISSe insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Planej ‘ superior ao indice de reajuste Aumento do custo coastal od Contratada previsto na Clausula de Equilibrio do produto e/ou do empresanal. Econémico- Financeiro do Contrato. servico. Geracao de custos ies Jaa pea A y Responsabilizagao do BNDES por trabalhistas e/ou retencao de 2 E s poe previdencidrios para Riscos verbas trabalhistas e previdencidrias © BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada P,! Be compensacao com Contratada z 7 6G 2 é eventuais honordrios Previdenciario alocados na execucao do objeto ado aticios :nittss valores a esta contratual. votes " devidos, da quantia sucumbenciais deserminainelo - BNDES.').
et_provenance('c026_2024_et_00362','et_ocs_026_2024',paragraphs([362])).
et_provenance_page('c026_2024_et_00362','et_ocs_026_2024',pages([40])).
et_clause_scope('c026_2024_et_00362','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00363','ET 13','a: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) A').
clause_of('c026_2024_et_00363','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',363,'a: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) A').
et_source_item('et_ocs_026_2024',363,'pagina_41').
et_source_location('et_ocs_026_2024',363,pages([41])).
et_specification('et_ocs_026_2024',363,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','a: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) A').
et_provenance('c026_2024_et_00363','et_ocs_026_2024',paragraphs([363])).
et_provenance_page('c026_2024_et_00363','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00363','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00364','ET 13','Unidade Gestora AJWJULIC/GLIC3').
clause_of('c026_2024_et_00364','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',364,'Unidade Gestora AJWJULIC/GLIC3').
et_source_item('et_ocs_026_2024',364,'pagina_41').
et_source_location('et_ocs_026_2024',364,pages([41])).
et_specification('et_ocs_026_2024',364,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Unidade Gestora AJWJULIC/GLIC3').
et_provenance('c026_2024_et_00364','et_ocs_026_2024',paragraphs([364])).
et_provenance_page('c026_2024_et_00364','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00364','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00365','ET 13','Ressarcimento, pela Contratada, Responsabilizagao do BNDES por ou retencao de . j . recolhimento indevido em valor Débito ou pagamento e Risco Tributario E << ates = : a menor ou maior que o necessdrio, ou crédito tributario compensacao e Fiscal (nao as i = Contratada inbutano) ainda de auséncia de recolhimento, ou fiscal (nao com valores a . quando devido, sem que haja culpa tributdrio)- esta devidos, da do BNDES. quantia despendida pelo BNDES.').
clause_of('c026_2024_et_00365','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',365,'Ressarcimento, pela Contratada, Responsabilizagao do BNDES por ou retencao de . j . recolhimento indevido em valor Débito ou pagamento e Risco Tributario E << ates = : a menor ou maior que o necessdrio, ou crédito tributario compensacao e Fiscal (nao as i = Contratada inbutano) ainda de auséncia de recolhimento, ou fiscal (nao com valores a . quando devido, sem que haja culpa tributdrio)- esta devidos, da do BNDES. quantia despendida pelo BNDES.').
et_source_item('et_ocs_026_2024',365,'pagina_41').
et_source_location('et_ocs_026_2024',365,pages([41])).
et_specification('et_ocs_026_2024',365,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Ressarcimento, pela Contratada, Responsabilizagao do BNDES por ou retencao de . j . recolhimento indevido em valor Débito ou pagamento e Risco Tributario E << ates = : a menor ou maior que o necessdrio, ou crédito tributario compensacao e Fiscal (nao as i = Contratada inbutano) ainda de auséncia de recolhimento, ou fiscal (nao com valores a . quando devido, sem que haja culpa tributdrio)- esta devidos, da do BNDES. quantia despendida pelo BNDES.').
et_provenance('c026_2024_et_00365','et_ocs_026_2024',paragraphs([365])).
et_provenance_page('c026_2024_et_00365','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00365','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00366','ET 14','14. MODELO DE DECLARACAO DE ATENDIMENTO AOS REQUISITOS').
clause_of('c026_2024_et_00366','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',366,'14. MODELO DE DECLARACAO DE ATENDIMENTO AOS REQUISITOS').
et_source_item('et_ocs_026_2024',366,'14').
et_source_location('et_ocs_026_2024',366,pages([41])).
et_specification('et_ocs_026_2024',366,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','14. MODELO DE DECLARACAO DE ATENDIMENTO AOS REQUISITOS').
et_provenance('c026_2024_et_00366','et_ocs_026_2024',paragraphs([366])).
et_provenance_page('c026_2024_et_00366','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00366','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00367','ET 14','DECLARAGAO DE ATENDIMENTO AOS REQUISITOS').
clause_of('c026_2024_et_00367','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',367,'DECLARAGAO DE ATENDIMENTO AOS REQUISITOS').
et_source_item('et_ocs_026_2024',367,'pagina_41').
et_source_location('et_ocs_026_2024',367,pages([41])).
et_specification('et_ocs_026_2024',367,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','DECLARAGAO DE ATENDIMENTO AOS REQUISITOS').
et_provenance('c026_2024_et_00367','et_ocs_026_2024',paragraphs([367])).
et_provenance_page('c026_2024_et_00367','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00367','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00368','ET 14','Referéncia: (numero da Licitagao) Data: /__/20__').
clause_of('c026_2024_et_00368','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',368,'Referéncia: (numero da Licitagao) Data: /__/20__').
et_source_item('et_ocs_026_2024',368,'pagina_41').
et_source_location('et_ocs_026_2024',368,pages([41])).
et_specification('et_ocs_026_2024',368,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Referéncia: (numero da Licitagao) Data: /__/20__').
et_provenance('c026_2024_et_00368','et_ocs_026_2024',paragraphs([368])).
et_provenance_page('c026_2024_et_00368','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00368','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00369','ET 14','Empresa: (nome da Licitante)').
clause_of('c026_2024_et_00369','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',369,'Empresa: (nome da Licitante)').
et_source_item('et_ocs_026_2024',369,'pagina_41').
et_source_location('et_ocs_026_2024',369,pages([41])).
et_specification('et_ocs_026_2024',369,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Empresa: (nome da Licitante)').
et_provenance('c026_2024_et_00369','et_ocs_026_2024',paragraphs([369])).
et_provenance_page('c026_2024_et_00369','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00369','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00370','ET 14','Declaro, na qualidade de representante legal da empresa : que a proposta comercial referente ao pregao / atende a todos os prazos,').
clause_of('c026_2024_et_00370','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',370,'Declaro, na qualidade de representante legal da empresa : que a proposta comercial referente ao pregao / atende a todos os prazos,').
et_source_item('et_ocs_026_2024',370,'pagina_41').
et_source_location('et_ocs_026_2024',370,pages([41])).
et_specification('et_ocs_026_2024',370,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Declaro, na qualidade de representante legal da empresa : que a proposta comercial referente ao pregao / atende a todos os prazos,').
et_provenance('c026_2024_et_00370','et_ocs_026_2024',paragraphs([370])).
et_provenance_page('c026_2024_et_00370','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00370','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00371','ET 14','requisitos e especificagdes do Termo de Referéncia (ANEXO 1) do edital.').
clause_of('c026_2024_et_00371','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',371,'requisitos e especificagdes do Termo de Referéncia (ANEXO 1) do edital.').
et_source_item('et_ocs_026_2024',371,'pagina_41').
et_source_location('et_ocs_026_2024',371,pages([41])).
et_specification('et_ocs_026_2024',371,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','requisitos e especificagdes do Termo de Referéncia (ANEXO 1) do edital.').
et_provenance('c026_2024_et_00371','et_ocs_026_2024',paragraphs([371])).
et_provenance_page('c026_2024_et_00371','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00371','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00372','ET 14','(nome e assinatura)').
clause_of('c026_2024_et_00372','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',372,'(nome e assinatura)').
et_source_item('et_ocs_026_2024',372,'pagina_41').
et_source_location('et_ocs_026_2024',372,pages([41])).
et_specification('et_ocs_026_2024',372,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','(nome e assinatura)').
et_provenance('c026_2024_et_00372','et_ocs_026_2024',paragraphs([372])).
et_provenance_page('c026_2024_et_00372','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00372','general').
contract_clause('contrato_ocs_026_2024','c026_2024_et_00373','ET 14','Nome completo, telefone e e-mail').
clause_of('c026_2024_et_00373','contrato_ocs_026_2024').
et_source_paragraph('et_ocs_026_2024',373,'Nome completo, telefone e e-mail').
et_source_item('et_ocs_026_2024',373,'pagina_41').
et_source_location('et_ocs_026_2024',373,pages([41])).
et_specification('et_ocs_026_2024',373,'icp_brasil_server_and_service_certificates_lots_i_vi','documented_item','Nome completo, telefone e e-mail').
et_provenance('c026_2024_et_00373','et_ocs_026_2024',paragraphs([373])).
et_provenance_page('c026_2024_et_00373','et_ocs_026_2024',pages([41])).
et_clause_scope('c026_2024_et_00373','general').
et_document('et_ocs_026_2024','Contrato_OCS_026_2024.pdf','ef7ae42eeb84bc6faa82424e0e9da9011c0a911e0ee5800524b4a035be480ca6').
et_document_for_contract('et_ocs_026_2024','contrato_ocs_026_2024').
et_document_pdf_pages('et_ocs_026_2024',[20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]).
et_document_link('et_ocs_026_2024','contrato_ocs_026_2024','c026_2024_main_00018').
annex_document_status('contrato_ocs_026_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_026_2024',2,'page_42',[42],'Classificação Documento Ostensivo (Lei nº 13 303/2016) Unidade Gestora AJI/JULIC/GLIC3 ANEXO II ± PROPOSTAS COMERCIAIS A U Q SI I S BN P DE E -X ES CÓ D XX RG X X B O XX A .X 2. IN T IS CR 70 LA EL 3 :5 AB 14 4 IS 02 1 /2 /0 23 42').
annex_source_unit('doc_ocs_026_2024',2,'page_43',[43],'a soluti BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregio Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 LIBERDADE DIGITAL Licitante: SOLUTI — SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscricéo Estadual: 10.427.182-5 Inscri¢fo Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econémica Federal Agéncia n° 4520 OP:003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, ; Assistente Administrativo, procuradora, CPF: a eRG : ESTABELECIMENTOS VINCULADOS A. EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI —- SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Enderego: RDONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: contratacao de servigos continuados para emissao de certificados digitais de clientes e servidores. LOTE 01 Item Descri¢ao Quant. Waly Valor Total 5 * | Unitario 01 Certificado digital do tipo Al e-Social. 40 R$ 75,00 R$ 3.000,00 02 Certificado digital do tipo A3, e-social c/ Token 120 R$120,00 R$14.400,00 UBIO 441 BHO" ‘ Aoriristrativa: &y. 20, i797, “9 arcdar. Foe ulice: fig lu © souticez 3a -BG55 GOCEP: 708 Yors, scour Se at soluti.com.br 43').
annex_source_unit('doc_ocs_026_2024',2,'page_44',[44],'TCIEERDADE Drettat Jj Visitas 30 R$10,00 R$300,00 Valor total: Dezessete mil e setecentos reais. R$ 17.700,00 > Marca da Certificado: AC SOLUTI - ICP-Brasil; > Marca/Modelo Token: Feitian, e-PASS 2003; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigées de execucao do objeto, propondo sua execug¢ao pelo valor global de R$ 17.700,00 (dezessete mil e setecentos reais, observado(s) 0(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acdérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao 4 garantia dos principios da isonomia e da selecao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara o Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: vi or a Residente e domiciliado em: Goiania~-GO ASINMURADOCONIRAION | Preencher link com as informagées do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/forn/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizagao de compra: > https://soluti.movidesk.com/form/7653/. OBO 341 BHO” Foe ulice: fig lu BD souti-e: soluti.com.br 44').
annex_source_unit('doc_ocs_026_2024',2,'page_45',[45],'Goiania, 02 de janeiro de 2.024 a4 solu tl LIBERDADE ™~ Atenciosamente, T%9.461.647/0001-95 1 SOLUTI SOLUCOES EM NEGOCIOS INTELIGENTES LTDA ° ‘Si, 103A Ged Ne su Cr 1083250 Isabella Cristina Borges de Siqueira I GOIANIA- GO Procuradora 09.464.647/0001-95 Fd ey ulice tig tu Dsoutice: soluti.com.br 45').
annex_source_unit('doc_ocs_026_2024',2,'page_46',[46],'a soluti secnonse neva BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregio Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 Empresa: SOLUTI — SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscrigao Estadual: 10.427.182-5 Inscricao Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econémica Federal Agéncia n° 4520 OP:003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, ; Assistente Administrativo, procuradora, CPF: a eRG : ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI—- SOLUCOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goidnia — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: Contratagao de servigos continuados para emissao de certificados digitais de clientes e servidores, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes do Edital e anexos. LOTE 06 9 Valor Item Descri¢io Quant. Unitario Valor Total 01 | Certificado digital FGC — Fundo Garantidor de Crédito Al. 20 R$ 1.700,00 | R$ 34.000.00 02 Certificado digital Cadastro Positivo Al. 20 R$1.700.00 | R$ 34.000.00 UBIO 441 BHO" ‘ Aoriristrativa: &y. 20, i797, “9 arcdar. Ed sv ulice: tig lu Ma "BEDS Yor''s, Scuor Sel 7 BD souti-e: GOCEP: 7082 250 soluti.com.br 46').
annex_source_unit('doc_ocs_026_2024',2,'page_47',[47],'CIEERDADE BTettAt Certificado Digital Infoconv. 20 R$1.750.00 | R$35.000,00 04 Visitas 10 R$20.00 R$200,00 Valor total: Cento e trés mil e duzentos reais. RS 103.200,00 > Marca da Certificado: AC SOLUTI —- ICP-Brasil; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigées de execugao do objeto, propondo sua execugao pelo valor global de R$ 103.200,00 (cento e trés mil e duzentos reais), observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acordao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao 4 garantia dos principios da isonomia e da selecao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara 0 Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: rm rr Residente e domiciliado em: Goiania~-GO ASINMURADOCOTRATON | Preencher link com as informagées do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/form/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizacao de compra: > https://soluti.movidesk.com/form/7653/. OBO 941 BHO" Foe ulice: fig lu BD souti-e: soluti.com.br 47').
annex_source_unit('doc_ocs_026_2024',2,'page_48',[48],'Goiania, 02 de janeiro de 2.024 a4 solu tl LIBERDADE ™~ Atenciosamente, T%9.461.647/0001-95 1 SOLUTI SOLUCOES EM NEGOCIOS INTELIGENTES LTDA ° ‘Si, 103A Ged Ne su Cr 1083250 Isabella Cristina Borges de Siqueira I GOIANIA- GO Procuradora 09.464.647/0001-95 Fd ey ulice tig tu Dsoutice: soluti.com.br 48').
annex_document_status('contrato_ocs_026_2024',3,'contract_annex_document').
annex_source_unit('doc_ocs_026_2024',3,'page_49',[49],'@: BNDE Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJV/JULIC/GLIC3 ANEXO Ill —- MATRIZ DE RISCOS Categoria do aie anrd ses Alocagao maa Descricao Consequéncia Medidas Mitigadoras dG om Perfodo sem ae Atraso na execucao do objeto certificado digital e pierce a Coiftratall contratual por culpa da Contratada. aplicagao de ails cain CN execucao contratual. penalidades. Fatos retardadores ou impeditivos da Perfodo sem execucao do Contrato préprios do certificado digital e Planejamento Conwstada risco ordindrio da atividade aplicagao de empresarial. empresarial ou da execucao. penalidades. : 4 Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execucao do objeto Periodo sem ase 5 tratual por culpa do BNDES rtificado digital alividyges == Execucao contratual por culpa do certificado digital. ighaceaigh wweuubar execugao contratual. Fatos retardadores ou impeditivos da execucao do Contrato que nao estejam na sua dlea ordindria, tais como fatos do principe, caso fortuito Aumento do custo ou de for¢ga maior, bem como 0 do produto e/ou do Revisao de preco. BNDES retardamento determinado pelo servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragao de enquadramento tributdrio, em razao do resultado ou pa) eee de mudanga da atividade empresarial, oh We Planejamento diminuigao do lucro Saat Contratada bem como por erro da Contratada na tributario. pee eg ieee da Contratada. avaliacao da hipétese de incidéncia tributaria. Instrumentos Aumento do custo Foanciiros Variagao da taxa de cambio do produto e/ou do a - Contratada de protecao cambial servico. (hedge). Ricco da Elevacao dos custos operacionais ‘Atvidade para o desenvolvimento da atividade en ial empresarial em geral e para a Aumento do custo Resist Id Pr execucao do objeto em particular, do produto e/ou do a ee BNDES tais como aumento de preco de servico. DIECo! insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Piiaveiareienita superior ao indice de reajuste Aumento do custo ane ih maa Contratada previsto na Clausula de Equilibrio do produto e/ou do Pi = Econémico- Financeiro do Contrato. Servico. a Ressarcimento, pela Geracao de custos Consiratncd chicos trabalhistas e/ou Spratage OU Responsabilizacao do BNDES por Saline retencdo de = : i previdencidrios para Riscos verbas trabalhistas e previdencidrias o BNDES, além de pagamento e Trabalhista e dos profissionais da Contratada Averitusis honorkiaos compensagao com Contratada Previdencidrio alocados na execucao do objeto ee valores a esta advocaticios, multas = 5 contratual. a vedas devidos, da quantia ze despendida pelo sucumbenciais. BNDES. 49').
annex_source_unit('doc_ocs_026_2024',3,'page_50',[50],'ry BNDE: Classificagéo Documento Ostensivo (Lei n° 13 303/2016) Unidade Gestora AJV/JULIC/GLIC3 Risco Tributdrio e Fiscal (nao tributério). Responsabilizagao do BNDES por recolhimento indevido em valor menor ou maior que o necessdrio, ou ainda de auséncia de recolhimento, quando devido, sem que haja culpa do BNDES. Débito ou crédito tributario ou fiscal (nao tributdrio). Ressarcimento, pela Contratada, ou retencao de pagamento e compensagao com valores a esta devidos, da quantia despendida pelo BNDES. Contratada 50').
annex_document_status('contrato_ocs_026_2024',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_026_2024',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- A U 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, Q se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não SI I divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de S Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações BN P DE S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante E simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: -X ES CÓ D XX RG CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS X DO SISTEMA BNDES – Contrato OCS nº 026/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas O como segredo de indústria ou de negócio. Estas informações devem ser tratadas X B confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES XX A e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário .X 2. IN do Contrato ora referido. T IS CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no CR âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a 70 ter acesso; LA II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, EL armazenadas sob qualquer forma, inclusive informatizadas; 3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados :5 pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO AB 14 SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e 4 jurídica; IS 02 V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 026/2024. 1 /2 /0 23 51').
annex_source_unit('doc_ocs_026_2024',4,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. A U Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o Q RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS SI I nº 026/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação S expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de BN P DE qualquer dos compromissos ora assumidos. E -X ES CLÁUSULA QUARTA CÓ D O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 026/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade XX RG deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou X mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de X B O serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. XX A Parágrafo Único .X 2. IN O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto T do Contrato OCS nº 026/2024, a observância do presente Termo, adotando todas as IS precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CR CLÁUSULA QUINTA 70 O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA LA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, EL prepostos e prestadores de serviço. 3 :5 AB 14 CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu 4 relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades IS 02 informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados /2 Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação 1 do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o /0 seguinte: 23 52').
annex_source_unit('doc_ocs_026_2024',4,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do A U titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo Q 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou SI I político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e S b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas BN P DE na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve E acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. -X ES CÓ D CLÁUSULA SÉTIMA XX RG O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no X descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA X B O As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo XX A contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as .X 2. IN informações presentes e futuras. T IS CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a CR apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados 70 no Contrato OCS nº 026/2024. LA EL DE ACORDO, 3 :5 AB 14 4 IS 02 RESPONSÁVEL 1 /2 /0 23 53').
annex_document_status('contrato_ocs_026_2024',5,'template_only').
annex_source_unit('doc_ocs_026_2024',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS A U Q (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE SI I CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente S os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade BN P DE do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias E BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em -X ES conformidade com as seguintes cláusulas e condições: CÓ D XX RG CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS X DO SISTEMA BNDES – Contrato OCS nº 026/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas O como segredo de indústria ou de negócio. Estas informações devem ser tratadas X B confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES XX A e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário .X 2. IN do Contrato ora referido. T IS CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no CR âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a 70 ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO LA SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de EL captações de recursos, de marketing, de clientes e respectivas informações, 3 armazenadas sob qualquer forma, inclusive informatizadas; :5 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas AB 14 EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 4 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e IS 02 jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº /2 026/2024. 1 /0 23 54').
annex_source_unit('doc_ocs_026_2024',5,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. A U Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o Q RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS SI I nº 026/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação S expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de BN P DE qualquer dos compromissos ora assumidos. E -X ES CLÁUSULA QUARTA CÓ D O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 026/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade XX RG destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou X mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer pelas EMPRESAS DO SISTEMA BNDES. O informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado X B Parágrafo Único XX A O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas .X 2. IN do presente instrumento sejam efetivamente observadas. T IS CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA CR BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 70 LA CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do EL Contrato OCS nº 026/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as 3 finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das :5 situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção AB 14 de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem 4 como o seguinte: IS 02 a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por /2 exemplo, o consentimento específico do titular de dados pessoais, quando necessário 1 ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao /0 23 55').
annex_source_unit('doc_ocs_026_2024',5,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou A U político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas Q na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste SI I Termo, inclusive sobre o vazamento de dados pessoais. S BN P DE E CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará -X ES responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no CÓ descumprimento ou violação. D XX RG CLÁUSULA OITAVA X As obrigações a que alude este instrumento perdurarão inclusive após a cessação da presentes e futuras. O prestação de serviços objeto do Contrato OCS nº 026/2024, e abrangem as informações X B XX A DE ACORDO, .X 2. IN T Rio de Janeiro, de de 20 . IS CR 70 LA RESPONSÁVEL EL 3 :5 AB 14 4 IS 02 1 /2 /0 23 56').
document_unit_parent('c026_2024_norm_0001','c026_2024_main_00018').
contract_provenance('c026_2024_norm_0001','doc_ocs_026_2024',paragraphs([18])).
contract_provenance_page('c026_2024_norm_0001','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de AB').
clause_of('c026_2024_norm_0001','contrato_ocs_026_2024').
contract_legal_relation('c026_2024_norm_0001','duty_to_act','c026_2024_provider','perform_contracted_service','none','general').
contract_action_target('c026_2024_norm_0001','perform_contracted_service','icp_brasil_server_and_service_certificates_lots_i_vi').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c026_2024_lm_0001','duty_to_act').
instance_of('c026_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0001','c026_2024_norm_0001').
legal_moment_bearer('c026_2024_lm_0001','c026_2024_provider').
legal_moment_action('c026_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c026_2024_lm_0001','none').
legal_moment_part_of_agreement('c026_2024_lm_0001','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0001','duty_to_act','c026_2024_provider','perform_contracted_service').
document_unit_parent('c026_2024_norm_0002','c026_2024_main_00380').
contract_provenance('c026_2024_norm_0002','doc_ocs_026_2024',paragraphs([380])).
contract_provenance_page('c026_2024_norm_0002','doc_ocs_026_2024',pages([14])).
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','SI quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
clause_of('c026_2024_norm_0002','contrato_ocs_026_2024').
contract_legal_relation('c026_2024_norm_0002','right_to_action','c026_2024_customer','audit_contract_execution','none','general').
contract_action_target('c026_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c026_2024_lm_0002','right_to_action').
instance_of('c026_2024_lm_0002','sc_entitlement').
legal_moment_source('c026_2024_lm_0002','c026_2024_norm_0002').
legal_moment_bearer('c026_2024_lm_0002','c026_2024_customer').
legal_moment_action('c026_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c026_2024_lm_0002','none').
legal_moment_part_of_agreement('c026_2024_lm_0002','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0002','right_to_action','c026_2024_customer','audit_contract_execution').
document_unit_parent('c026_2024_norm_0003','c026_2024_main_00302').
contract_provenance('c026_2024_norm_0003','doc_ocs_026_2024',paragraphs([302])).
contract_provenance_page('c026_2024_norm_0003','doc_ocs_026_2024',pages([11])).
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante CÓ D Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c026_2024_norm_0003','contrato_ocs_026_2024').
contract_legal_relation('c026_2024_norm_0003','duty_to_act','c026_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c026_2024_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c026_2024_lm_0003','duty_to_act').
instance_of('c026_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0003','c026_2024_norm_0003').
legal_moment_bearer('c026_2024_lm_0003','c026_2024_provider').
legal_moment_action('c026_2024_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c026_2024_lm_0003','none').
legal_moment_part_of_agreement('c026_2024_lm_0003','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0003','duty_to_act','c026_2024_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c026_2024_norm_0004','c026_2024_main_00018').
contract_provenance('c026_2024_norm_0004','doc_ocs_026_2024',paragraphs([18])).
contract_provenance_page('c026_2024_norm_0004','doc_ocs_026_2024',pages([1])).
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de AB').
clause_of('c026_2024_norm_0004','contrato_ocs_026_2024').
contract_legal_relation('c026_2024_norm_0004','duty_to_act','c026_2024_provider','issue_icp_brasil_digital_certificates','none','general').
contract_action_target('c026_2024_norm_0004','issue_icp_brasil_digital_certificates','customer_digital_certificates').
action_type('issue_icp_brasil_digital_certificates').
action_label('issue_icp_brasil_digital_certificates','issue icp brasil digital certificates').
instance_of('c026_2024_lm_0004','duty_to_act').
instance_of('c026_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0004','c026_2024_norm_0004').
legal_moment_bearer('c026_2024_lm_0004','c026_2024_provider').
legal_moment_action('c026_2024_lm_0004','issue_icp_brasil_digital_certificates').
legal_moment_condition('c026_2024_lm_0004','none').
legal_moment_part_of_agreement('c026_2024_lm_0004','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0004','duty_to_act','c026_2024_provider','issue_icp_brasil_digital_certificates').
document_unit_parent('c026_2024_norm_0005','c026_2024_et_00188').
et_provenance('c026_2024_norm_0005','et_ocs_026_2024',paragraphs([188])).
et_provenance_page('c026_2024_norm_0005','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0005','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0005','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de CR entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c026_2024_norm_0005','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0005','duty_to_act','c026_2024_provider','validate_certificate_request_documents','none','general').
et_action_target('c026_2024_norm_0005','validate_certificate_request_documents','customer_certificate_request_documents').
action_type('validate_certificate_request_documents').
action_label('validate_certificate_request_documents','validate certificate request documents').
instance_of('c026_2024_lm_0005','duty_to_act').
instance_of('c026_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0005','c026_2024_norm_0005').
legal_moment_bearer('c026_2024_lm_0005','c026_2024_provider').
legal_moment_action('c026_2024_lm_0005','validate_certificate_request_documents').
legal_moment_condition('c026_2024_lm_0005','none').
legal_moment_part_of_agreement('c026_2024_lm_0005','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0005','duty_to_act','c026_2024_provider','validate_certificate_request_documents').
document_unit_parent('c026_2024_norm_0006','c026_2024_et_00186').
et_provenance('c026_2024_norm_0006','et_ocs_026_2024',paragraphs([186])).
et_provenance_page('c026_2024_norm_0006','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0006','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0006','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação .X').
clause_of('c026_2024_norm_0006','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0006','duty_to_act','c026_2024_customer','send_certificate_request_documents_to_provider','none','general').
et_action_target('c026_2024_norm_0006','send_certificate_request_documents_to_provider','customer_certificate_request_documents').
action_type('send_certificate_request_documents_to_provider').
action_label('send_certificate_request_documents_to_provider','send certificate request documents to provider').
instance_of('c026_2024_lm_0006','duty_to_act').
instance_of('c026_2024_lm_0006','sc_burden_or_lack').
legal_moment_source('c026_2024_lm_0006','c026_2024_norm_0006').
legal_moment_bearer('c026_2024_lm_0006','c026_2024_customer').
legal_moment_action('c026_2024_lm_0006','send_certificate_request_documents_to_provider').
legal_moment_condition('c026_2024_lm_0006','none').
legal_moment_part_of_agreement('c026_2024_lm_0006','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0006','duty_to_act','c026_2024_customer','send_certificate_request_documents_to_provider').
document_unit_parent('c026_2024_norm_0007','c026_2024_et_00189').
et_provenance('c026_2024_norm_0007','et_ocs_026_2024',paragraphs([189])).
et_provenance_page('c026_2024_norm_0007','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0007','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0007','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a LA emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. EL').
clause_of('c026_2024_norm_0007','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0007','duty_to_act','c026_2024_provider','deliver_certificate_request_and_issuance_instructions','none','general').
et_action_target('c026_2024_norm_0007','deliver_certificate_request_and_issuance_instructions','customer_certificate_request_procedures').
action_type('deliver_certificate_request_and_issuance_instructions').
action_label('deliver_certificate_request_and_issuance_instructions','deliver certificate request and issuance instructions').
instance_of('c026_2024_lm_0007','duty_to_act').
instance_of('c026_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0007','c026_2024_norm_0007').
legal_moment_bearer('c026_2024_lm_0007','c026_2024_provider').
legal_moment_action('c026_2024_lm_0007','deliver_certificate_request_and_issuance_instructions').
legal_moment_condition('c026_2024_lm_0007','none').
legal_moment_part_of_agreement('c026_2024_lm_0007','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0007','duty_to_act','c026_2024_provider','deliver_certificate_request_and_issuance_instructions').
document_unit_parent('c026_2024_norm_0008','c026_2024_et_00181').
et_provenance('c026_2024_norm_0008','et_ocs_026_2024',paragraphs([181])).
et_provenance_page('c026_2024_norm_0008','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0008','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0008','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou U planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, Q respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. SI I S').
clause_of('c026_2024_norm_0008','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0008','duty_to_act','c026_2024_provider','notify_and_reissue_or_replace_revoked_certificates','if_planned_revocation_not_caused_by_customer','general').
et_action_target('c026_2024_norm_0008','notify_and_reissue_or_replace_revoked_certificates','customer_digital_certificates').
action_type('notify_and_reissue_or_replace_revoked_certificates').
action_label('notify_and_reissue_or_replace_revoked_certificates','notify and reissue or replace revoked certificates').
instance_of('c026_2024_lm_0008','duty_to_act').
instance_of('c026_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0008','c026_2024_norm_0008').
legal_moment_bearer('c026_2024_lm_0008','c026_2024_provider').
legal_moment_action('c026_2024_lm_0008','notify_and_reissue_or_replace_revoked_certificates').
legal_moment_condition('c026_2024_lm_0008','if_planned_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c026_2024_lm_0008','contrato_ocs_026_2024').
document_unit_parent('c026_2024_norm_0009','c026_2024_et_00182').
et_provenance('c026_2024_norm_0009','et_ocs_026_2024',paragraphs([182])).
et_provenance_page('c026_2024_norm_0009','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0009','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0009','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias DE corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. E').
clause_of('c026_2024_norm_0009','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0009','duty_to_act','c026_2024_provider','reissue_or_replace_revoked_certificates','if_unexpected_revocation_not_caused_by_customer','general').
et_action_target('c026_2024_norm_0009','reissue_or_replace_revoked_certificates','customer_digital_certificates').
action_type('reissue_or_replace_revoked_certificates').
action_label('reissue_or_replace_revoked_certificates','reissue or replace revoked certificates').
instance_of('c026_2024_lm_0009','duty_to_act').
instance_of('c026_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0009','c026_2024_norm_0009').
legal_moment_bearer('c026_2024_lm_0009','c026_2024_provider').
legal_moment_action('c026_2024_lm_0009','reissue_or_replace_revoked_certificates').
legal_moment_condition('c026_2024_lm_0009','if_unexpected_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c026_2024_lm_0009','contrato_ocs_026_2024').
document_unit_parent('c026_2024_norm_0010','c026_2024_et_00165').
et_provenance('c026_2024_norm_0010','et_ocs_026_2024',paragraphs([165])).
et_provenance_page('c026_2024_norm_0010','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_norm_0010','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0010','ET 3.9.12','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados U com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. Q').
clause_of('c026_2024_norm_0010','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0010','duty_to_act','c026_2024_provider','provide_technical_support','none','general').
et_action_target('c026_2024_norm_0010','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c026_2024_lm_0010','duty_to_act').
instance_of('c026_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0010','c026_2024_norm_0010').
legal_moment_bearer('c026_2024_lm_0010','c026_2024_provider').
legal_moment_action('c026_2024_lm_0010','provide_technical_support').
legal_moment_condition('c026_2024_lm_0010','none').
legal_moment_part_of_agreement('c026_2024_lm_0010','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0010','duty_to_act','c026_2024_provider','provide_technical_support').
document_unit_parent('c026_2024_norm_0011','c026_2024_main_00423').
contract_provenance('c026_2024_norm_0011','doc_ocs_026_2024',paragraphs([423])).
contract_provenance_page('c026_2024_norm_0011','doc_ocs_026_2024',pages([15])).
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0011','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CR').
clause_of('c026_2024_norm_0011','contrato_ocs_026_2024').
contract_legal_relation('c026_2024_norm_0011','duty_to_omit','c026_2024_provider','subcontract_contracted_services','none','general').
contract_action_target('c026_2024_norm_0011','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c026_2024_lm_0011','duty_to_omit').
instance_of('c026_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0011','c026_2024_norm_0011').
legal_moment_bearer('c026_2024_lm_0011','c026_2024_provider').
legal_moment_action('c026_2024_lm_0011','subcontract_contracted_services').
legal_moment_condition('c026_2024_lm_0011','none').
legal_moment_part_of_agreement('c026_2024_lm_0011','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0011','duty_to_omit','c026_2024_provider','subcontract_contracted_services').
document_unit_parent('c026_2024_norm_0012','c026_2024_et_00192').
et_provenance('c026_2024_norm_0012','et_ocs_026_2024',paragraphs([192])).
et_provenance_page('c026_2024_norm_0012','et_ocs_026_2024',pages([30])).
et_clause_scope('c026_2024_norm_0012','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0012','ET 4.10','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
clause_of('c026_2024_norm_0012','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0012','permission_to_act','c026_2024_provider','subcontract_accessory_certificate_services','with_prior_express_customer_consent','general').
et_action_target('c026_2024_norm_0012','subcontract_accessory_certificate_services','accessory_certificate_validation_services').
action_type('subcontract_accessory_certificate_services').
action_label('subcontract_accessory_certificate_services','subcontract accessory certificate services').
instance_of('c026_2024_lm_0012','permission_to_act').
instance_of('c026_2024_lm_0012','hsp_entitlement').
legal_moment_source('c026_2024_lm_0012','c026_2024_norm_0012').
legal_moment_bearer('c026_2024_lm_0012','c026_2024_provider').
legal_moment_action('c026_2024_lm_0012','subcontract_accessory_certificate_services').
legal_moment_condition('c026_2024_lm_0012','with_prior_express_customer_consent').
legal_moment_part_of_agreement('c026_2024_lm_0012','contrato_ocs_026_2024').
document_unit_parent('c026_2024_norm_0013','c026_2024_et_00052').
et_provenance('c026_2024_norm_0013','et_ocs_026_2024',paragraphs([52])).
et_provenance_page('c026_2024_norm_0013','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_norm_0013','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0013','ET 3.3.1.1','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de X Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; do e-Social´1. X B O').
clause_of('c026_2024_norm_0013','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0013','duty_to_act','c026_2024_provider','issue_esocial_a1_certificates','none','general').
et_action_target('c026_2024_norm_0013','issue_esocial_a1_certificates','customer_esocial_certificates').
action_type('issue_esocial_a1_certificates').
action_label('issue_esocial_a1_certificates','issue esocial a1 certificates').
instance_of('c026_2024_lm_0013','duty_to_act').
instance_of('c026_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0013','c026_2024_norm_0013').
legal_moment_bearer('c026_2024_lm_0013','c026_2024_provider').
legal_moment_action('c026_2024_lm_0013','issue_esocial_a1_certificates').
legal_moment_condition('c026_2024_lm_0013','none').
legal_moment_part_of_agreement('c026_2024_lm_0013','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0013','duty_to_act','c026_2024_provider','issue_esocial_a1_certificates').
document_unit_parent('c026_2024_norm_0014','c026_2024_et_00057').
et_provenance('c026_2024_norm_0014','et_ocs_026_2024',paragraphs([57])).
et_provenance_page('c026_2024_norm_0014','et_ocs_026_2024',pages([22])).
et_clause_scope('c026_2024_norm_0014','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0014','ET 3.3.2.2','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e CR PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c026_2024_norm_0014','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0014','duty_to_act','c026_2024_provider','deliver_ecnpj_a3_certificate_in_usb_token','none','general').
et_action_target('c026_2024_norm_0014','deliver_ecnpj_a3_certificate_in_usb_token','customer_ecnpj_certificates').
action_type('deliver_ecnpj_a3_certificate_in_usb_token').
action_label('deliver_ecnpj_a3_certificate_in_usb_token','deliver ecnpj a3 certificate in usb token').
instance_of('c026_2024_lm_0014','duty_to_act').
instance_of('c026_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0014','c026_2024_norm_0014').
legal_moment_bearer('c026_2024_lm_0014','c026_2024_provider').
legal_moment_action('c026_2024_lm_0014','deliver_ecnpj_a3_certificate_in_usb_token').
legal_moment_condition('c026_2024_lm_0014','none').
legal_moment_part_of_agreement('c026_2024_lm_0014','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0014','duty_to_act','c026_2024_provider','deliver_ecnpj_a3_certificate_in_usb_token').
document_unit_parent('c026_2024_norm_0015','c026_2024_et_00133').
et_provenance('c026_2024_norm_0015','et_ocs_026_2024',paragraphs([133])).
et_provenance_page('c026_2024_norm_0015','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_norm_0015','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0015','ET 3.8.1.1','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
clause_of('c026_2024_norm_0015','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0015','duty_to_act','c026_2024_provider','issue_fgc_a1_certificates','none','general').
et_action_target('c026_2024_norm_0015','issue_fgc_a1_certificates','customer_fgc_integration_certificates').
action_type('issue_fgc_a1_certificates').
action_label('issue_fgc_a1_certificates','issue fgc a1 certificates').
instance_of('c026_2024_lm_0015','duty_to_act').
instance_of('c026_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0015','c026_2024_norm_0015').
legal_moment_bearer('c026_2024_lm_0015','c026_2024_provider').
legal_moment_action('c026_2024_lm_0015','issue_fgc_a1_certificates').
legal_moment_condition('c026_2024_lm_0015','none').
legal_moment_part_of_agreement('c026_2024_lm_0015','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0015','duty_to_act','c026_2024_provider','issue_fgc_a1_certificates').
document_unit_parent('c026_2024_norm_0016','c026_2024_et_00137').
et_provenance('c026_2024_norm_0016','et_ocs_026_2024',paragraphs([137])).
et_provenance_page('c026_2024_norm_0016','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_norm_0016','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0016','ET 3.8.2.1','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
clause_of('c026_2024_norm_0016','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0016','duty_to_act','c026_2024_provider','issue_cadastro_positivo_a1_certificates','none','general').
et_action_target('c026_2024_norm_0016','issue_cadastro_positivo_a1_certificates','customer_cadastro_positivo_certificates').
action_type('issue_cadastro_positivo_a1_certificates').
action_label('issue_cadastro_positivo_a1_certificates','issue cadastro positivo a1 certificates').
instance_of('c026_2024_lm_0016','duty_to_act').
instance_of('c026_2024_lm_0016','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0016','c026_2024_norm_0016').
legal_moment_bearer('c026_2024_lm_0016','c026_2024_provider').
legal_moment_action('c026_2024_lm_0016','issue_cadastro_positivo_a1_certificates').
legal_moment_condition('c026_2024_lm_0016','none').
legal_moment_part_of_agreement('c026_2024_lm_0016','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0016','duty_to_act','c026_2024_provider','issue_cadastro_positivo_a1_certificates').
document_unit_parent('c026_2024_norm_0017','c026_2024_et_00141').
et_provenance('c026_2024_norm_0017','et_ocs_026_2024',paragraphs([141])).
et_provenance_page('c026_2024_norm_0017','et_ocs_026_2024',pages([27])).
et_clause_scope('c026_2024_norm_0017','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0017','ET 3.8.3.1','3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servico Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informag6es para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
clause_of('c026_2024_norm_0017','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0017','duty_to_act','c026_2024_provider','issue_infoconv_a1_certificates','none','general').
et_action_target('c026_2024_norm_0017','issue_infoconv_a1_certificates','customer_infoconv_certificates').
action_type('issue_infoconv_a1_certificates').
action_label('issue_infoconv_a1_certificates','issue infoconv a1 certificates').
instance_of('c026_2024_lm_0017','duty_to_act').
instance_of('c026_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0017','c026_2024_norm_0017').
legal_moment_bearer('c026_2024_lm_0017','c026_2024_provider').
legal_moment_action('c026_2024_lm_0017','issue_infoconv_a1_certificates').
legal_moment_condition('c026_2024_lm_0017','none').
legal_moment_part_of_agreement('c026_2024_lm_0017','contrato_ocs_026_2024').
legal_relation_instance('c026_2024_norm_0017','duty_to_act','c026_2024_provider','issue_infoconv_a1_certificates').
document_unit_parent('c026_2024_norm_0018','c026_2024_et_00172').
et_provenance('c026_2024_norm_0018','et_ocs_026_2024',paragraphs([172])).
et_provenance_page('c026_2024_norm_0018','et_ocs_026_2024',pages([29])).
et_clause_scope('c026_2024_norm_0018','general').
contract_clause('contrato_ocs_026_2024','c026_2024_norm_0018','ET 3.10.3','3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do T BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta IS administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h CR e 18:00h (horário local).').
clause_of('c026_2024_norm_0018','contrato_ocs_026_2024').
et_legal_relation('c026_2024_norm_0018','duty_to_act','c026_2024_provider','perform_certificate_validation_visit','upon_customer_request_and_exceptional_need','general').
et_action_target('c026_2024_norm_0018','perform_certificate_validation_visit','customer_facilities').
action_type('perform_certificate_validation_visit').
action_label('perform_certificate_validation_visit','perform certificate validation visit').
instance_of('c026_2024_lm_0018','duty_to_act').
instance_of('c026_2024_lm_0018','hsp_burden_or_lack').
legal_moment_source('c026_2024_lm_0018','c026_2024_norm_0018').
legal_moment_bearer('c026_2024_lm_0018','c026_2024_provider').
legal_moment_action('c026_2024_lm_0018','perform_certificate_validation_visit').
legal_moment_condition('c026_2024_lm_0018','upon_customer_request_and_exceptional_need').
legal_moment_part_of_agreement('c026_2024_lm_0018','contrato_ocs_026_2024').
