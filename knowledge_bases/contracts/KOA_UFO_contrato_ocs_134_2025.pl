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

% === ABox: OCS 134/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_134_2025','Contrato_OCS_134_2025.pdf','9b7389401da429773173edbb346a736fbbfbcf7954a6291839cdbadaa0a45e91',82).
fkm_document_for_contract('doc_ocs_134_2025','contrato_ocs_134_2025').
source_page('doc_ocs_134_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 134/2025 CONTRATO SAP Nº 4400006402 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA., filial com sede na Rua do Passeio, 38 – Torre 2 - 15º Andar - Sala 1560 – Centro, Rio de Janeiro – RJ – 20021-290, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0002-40, juntamente com a respectiva matriz, com sede na Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 – Cidade Monções – São Paulo – SP– 04571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0001-60, doravante denominadas simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 002/2025 - BNDES, autorizado em 14/01/2025, por intermédio da IP ATI/DESET nº 01/2025, de 03/01/2025, conforme previsão orçamentária sob as rubricas: n° 20000163, Conta Contábil nº 1750100071, centro de custo nº BN30005000 – ATI DESET (Equipamento de comunicação); n° 3010701, Conta Contábil nº 3101300005, centro de custo nº BN00004000 – CC TI1 (Suporte); n° 3010701, Conta Contábil nº 3101700040, centro de custo nº BN00004000 – CC TI1 (Implantação, instalação e treinamento), observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_134_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de: i. Até 6 (seis) meses, contados da assinatura do Contrato, para a entrega dos equipamentos e execução dos serviços de treinamento, instalação e migração, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos; e ii. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. 2').
source_page('doc_ocs_134_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 5.926.890,00 (cinco milhões, novecentos e vinte e seis mil, oitocentos e noventa reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do 3').
source_page('doc_ocs_134_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. 4').
source_page('doc_ocs_134_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto Em se tratando de Consórcio, a sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula. Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; 5').
source_page('doc_ocs_134_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; 6').
source_page('doc_ocs_134_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 7').
source_page('doc_ocs_134_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 20/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: 8').
source_page('doc_ocs_134_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 296.344,50 (duzentos e noventa e seis mil, trezentos e quarenta e quatro 9').
source_page('doc_ocs_134_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 reais e cinquenta centavos, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. 10').
source_page('doc_ocs_134_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. 11').
source_page('doc_ocs_134_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. Parágrafo Oitavo No caso de Consórcio, somente será aceita uma única garantia. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição, a si ou a qualquer consorciada, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; 12').
source_page('doc_ocs_134_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação ou consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado/consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato. 13').
source_page('doc_ocs_134_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, 14').
source_page('doc_ocs_134_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; 15').
source_page('doc_ocs_134_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, quando solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; 16').
source_page('doc_ocs_134_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; 17').
source_page('doc_ocs_134_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a 18').
source_page('doc_ocs_134_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 19').
source_page('doc_ocs_134_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 20').
source_page('doc_ocs_134_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. 21').
source_page('doc_ocs_134_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, observado o disposto no Termo de Referência – Anexo I deste Contrato, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. 22').
source_page('doc_ocs_134_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 23').
source_page('doc_ocs_134_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 24').
source_page('doc_ocs_134_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; 25').
source_page('doc_ocs_134_2025',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 26').
source_page('doc_ocs_134_2025',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA. Testemunhas: __________________________________ __________________________________ 27').
source_page('doc_ocs_134_2025',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, de acordo com as especificações constantes deste documento. 1.2. O objeto será composto por um item, conforme detalhamento a seguir: 1.2.1. Item I 1.2.1.1. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 192 portas de 32 Gbps cada. 1.2.1.2. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 144 portas de 32 Gbps cada. 1.2.1.3. Licenças de uso dos aplicativos (softwares) para gestão, controle e monitoração da solução dos comutadores SAN. 1.2.1.4. Serviço de instalação da solução nos CPDs principal e secundário do BNDES. 1.2.1.5. Serviço de treinamento nas tecnologias da solução. 1.2.1.6. Serviços de migração para a nova solução fornecida. 1.2.1.7. Serviço de suporte e assistência técnica por 60 meses para a solução fornecida. 1.2.1.8. Serviço de manutenção evolutiva. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.2.1. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço durante a vigência do CONTRATO, devendo ser mantidas as obrigações da 28').
source_page('doc_ocs_134_2025',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. O novo endereço estará localizado dentro da região metropolitana do Rio de Janeiro. 3. CONDIÇÕES GERAIS 3.1. Todo o material, equipamentos e softwares, deverão fazer parte da linha de produção do respectivo fabricante na data da sessão de abertura das propostas e no momento da entrega e não devem possuir data de fim de suporte anunciada. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção. 3.2. Todos os equipamentos fornecidos deverão ser novos e acondicionados em suas embalagens originais de fábrica, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês podendo ser impressos ou em mídia digital. 3.3. Deverão ser fornecidos em conjunto com a solução ofertada, todos os acessórios, softwares, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas especificações. 3.4. Todos os softwares integrantes da solução ofertada devem ser fornecidos na versão mais nova comercializada na data da abertura das propostas. 3.5. As características técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalente ou superior, desde que compatíveis com os requisitos destas especificações. 3.6. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 4. VISTORIA 4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas. 4.3. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br. 4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas. 4.5. A vistoria poderá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como: 4.5.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalação. 29').
source_page('doc_ocs_134_2025',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.5.2. A viabilidade e forma de uso da infraestrutura elétrica já existente no local designado do CPD para instalação dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifásicos, a tensão elétrica e as demais características técnicas necessárias para o pleno funcionamento da solução. 4.5.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado já existente no local designado do CPD para instalação dos equipamentos, tal como: compatibilidade e existência da infraestrutura para conectar o(s) equipamento(s) e as demais características técnicas necessárias para o pleno funcionamento dos mesmos. 4.5.4. A viabilidade e forma de posicionar as saídas de ventilação dos equipamentos de forma a respeitar o conceito de corredor quente e corredor frio do CPD. 4.5.5. A viabilidade e forma de instalação dos equipamentos no espaço físico designado pelo BNDES no CPD. 4.5.6. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES. 4.6. Nesta vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes; 4.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado; 5. PROPOSTA DE PREÇOS 5.1. A LICITANTE deverá cotar em valores unitários e globais, o fornecimento, treinamento, instalação e demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 5.2.1. Descrição do OBJETO. 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 5.2.3. Identificação do responsável, com seu CPF e e-mail. 5.2.4. Data e assinatura do responsável. 30').
source_page('doc_ocs_134_2025',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.2.5. Prazo de validade da proposta. 5.2.6. Descrição das características dos equipamentos que serão utilizados. 5.2.7. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital. 5.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição dos equipamentos, softwares e acessórios, em conjunto com o preço dos serviços, além do valor correspondente a 60 (sessenta) meses do serviço de assistência técnica e o máximo de horas previsto para o serviço de manutenção evolutiva, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços. 6. REQUISITOS PARA HABILITAÇÃO 6.1. Deverão ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatória, objeto da mesma natureza ou similar ao respectivo item da presente licitação. 6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação o fornecimento, instalação e prestação de serviços de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, de comutador(es) SAN . 6.3. Não será aceito somatório de atestados para a comprovação da capacidade técnica. 6.4. O(s) atestado(s) deverá(ao) conter as seguintes informações mínimas: 6.4.1. Nome comercial da(s) sociedade(s) atestante(s); 6.4.2. O período de execução do serviço; 31').
source_page('doc_ocs_134_2025',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.4.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e 6.4.4. Data da emissão do(s) atestado(s). 6.5. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor estimado da contratação. 7. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA 7.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 7.1.1. Planilha de preços, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado; 7.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 26 deste Anexo. 7.1.2.1. A declaração deverá conter uma comprovação ponto a ponto, do atendimento aos requisitos e características técnicas exigidas neste documento, por meio de referência a documento oficial do fabricante, incluindo página e parágrafo onde pode ser encontrada a menção expressa ao atendimento da funcionalidade. 7.1.3. Caso o licitante não seja o próprio fabricante da solução, declaração do próprio licitante de que a garantia e o serviço de assistência técnica serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todo o material e equipamentos fornecidos durante toda a vigência do serviço de assistência técnica, na qual deverá constar a rede de assistência técnica do fabricante no território nacional, nome do responsável pelo atendimento ao BNDES e dados de contato, e-mail e números de telefone para abertura de chamados técnicos, conforme modelo definido no item 27 destas especificações. 7.1.4. Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação. 7.1.5. Documentação complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou à Comissão, tais como catálogos, manuais, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações. 7.1.5.1. Caso não seja possível comprovar a adequação às especificações técnicas através dos documentos acima citados, será aceita a apresentação de “Declaração do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigência. Deverá ser enviado o documento comprobatório de que o signatário da declaração tem os poderes necessários para assiná-la. 32').
source_page('doc_ocs_134_2025',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.1.5.2. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na “Declaração do Fabricante”, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada. 7.2. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas para os equipamentos e softwares. 8. ESPECIFICAÇÕES TÉCNICAS DOS COMUTADORES SAN 8.1. A CONTRATADA deverá fornecer 04 (quatro) novos equipamentos comutadores de rede SAN de classe “Director”, de mesma marca e modelo, respeitando todos os requisitos especificados no item 8 e seus subitens de forma que a nova infraestrutura seja constituída destes 04 (quatro) novos equipamentos comutadores de rede SAN, com 02 (dois) comutadores em cada CPD, formando dois Dual Fabrics estendidos entre os dois CPDs. 8.2. Na configuração final oferecida, cada um dos 04 (quatro) equipamentos comutadores que constituirão a infraestrutura da rede SAN do BNDES deverá atender aos seguintes requisitos: 8.2.1. possuir todos os componentes do equipamento redundantes, impedindo que a falha de um único componente interrompa o funcionamento do equipamento como um todo; 8.2.2. no CPD principal, cada chassi deverá possuir pelo menos, 192 (cento e noventa e duas) portas operando a 32 Gbps e distribuídas em 04 (quatro) cartões Fibre Channel (FC); 8.2.3. no CPD alternativo, cada chassi deverá possuir pelo menos, 144 (cento e quarenta e quatro) portas operando a 32 Gbps e distribuídas em 03 (três) cartões Fibre Channel (FC); 8.2.4. todas as portas do equipamento deverão acompanhar SFPs (small form-factor pluggable) ShortWave com velocidade de 32Gbps, devendo estas portas ser compatíveis com velocidades de 32 Gbps, 16Gbps e 8 Gbps sem necessidade de troca do SFP; 8.2.5. todos os SFPs fornecidos devem suportar conectores do tipo LC; 8.2.6. possuir capacidade de 1536 Gbps (mil quinhentos e trinta e seis) de banda full-duplex (1536 Gbps de entrada e 1536 Gbps de saída) por cartão de portas FC considerando a utilização de SFPs de 32 Gbps em todas as portas; 8.2.7. cada chassi deverá ter pelo menos a capacidade de 6.144 Gbps (seis mil cento e quarenta e quatro) e suportar a comunicação em todas as portas de forma simultânea na velocidade máxima suportada (non-blocking) considerando a utilização de SFPs de 32 Gbps em todas as portas; 8.2.8. possuir largura de banda (bandwidth) interna suficiente para a utilização de todas as portas do tipo fibre channel (FC), em sua velocidade máxima (32 Gbps), sem a utilização de oversubscription de quaisquer componentes internos, considerando-se inclusive o tráfego interno entre as portas do equipamento; 8.2.9. suportar e fornecer no mínimo 8 (oito) Fabrics virtuais com serviços Fibre Channel independentes em cada um deles (FSPF, login manager, domain ID, zone manager), já habilitadas e disponíveis; 8.2.10.implementar classes de serviço: Class 2, Class 3 e Class F; 33').
source_page('doc_ocs_134_2025',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.2.11.implementar configuração de portas: F_Port, E_Port, EX_Port e D_Port. com descoberta automática; 8.2.12.suportar conexão de dispositivos que utilizam o protocolo FICON; 8.2.13.suportar conexões com NPIV (N_port ID Virtualization) ativo; 8.2.14.suportar conexões NVMe over Fibre Channel (FC-NVMe | NVMe/FC); 8.2.15.suportar a interligação de comutadores SAN a longas distâncias (extended fabric) por meio da utilização de canais DWDM para a conectividade de equipamentos; 8.2.15.1. possuir créditos de buffer (Buffer Credit) suficientes para o funcionamento na velocidade máxima de até 10 canais fibre channel com distância de 100 km considerando o tamanho médio de frames de 1500 bytes; 8.2.16.suportar implementação de cluster geográfico em ambientes metropolitanos composto por servidores conectados aos comutadores SAN; 8.2.17.permitir configuração de portas como D_Port para diagnóstico e validação dos componentes físicos ou tecnologia similar; 8.2.18.permitir agregar múltiplas conexões entre switches (ISL Trunking) com os switches existentes no ambiente; 8.2.19.implementar agregação de portas (“trunking”) com até 8 portas no mesmo grupo; 8.2.20.implementar balanceamento de carga entre trunkings; 8.2.21.implementar mecanismos de compactação e criptografia do tráfego entre ISLs; 8.2.22.implementar QoS (Qualidade de Serviço) possibilitando tratamento do tráfego originado e “rate limit”; 8.2.23.possuir mecanismo de correção no alinhamento de frames no envio de tráfego via ISL (FEC- Foward Error Correction); 8.2.24.implementar segmentação através de múltiplas zonas baseadas em WWN; 8.2.25.possuir porta Ethernet 100/1000 auto negociável com conector RJ-45 para gerenciamento, configuração e upgrade de firmware; 8.2.26.possuir porta USB para gerenciamento, configuração e upgrade de firmware; 8.2.27.possuir capacidade de upgrade não-disruptiva de firmware; 8.2.28.deve possuir altura máxima de 14U, ser compatível com rack padrão EIA 19” e vir acompanhado de trilhos e acessórios para instalação nesse tipo de rack; 8.2.29.possuir fontes internas de alimentação redundantes e hot swap para operação em 220V-240V. O equipamento deverá ser fornecido com todas as fontes necessárias para operação em sua carga máxima apresentando um consumo máximo de 3 KW por chassi, na configuração fornecida; 8.2.30.possuir sistema redundante de ventilação interna e “hot-swappable”, ou seja, com no mínimo 2 (dois) módulos separados para ventilação do equipamento. O esquema de 34').
source_page('doc_ocs_134_2025',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 refrigeração deve receber o ar frio do lado do equipamento que possui as portas FC e liberar o ar quente do lado oposto, respeitando os corredores quentes e frios do CPD; 8.2.31.possuir gerenciamento via SNMP v2c ou v3; 8.2.32.implementar controle de acesso baseado em regras configuráveis (“Role-Based Access Control” – RBAC); 8.2.33.implementar zoning baseado em hardware (Hardware-enforced zoning); 8.2.34.implementar NTP (Network Time Protocol); 8.2.35.possuir serviços de isolamento de tráfego, forçando um determinado caminho de acesso entre ISLs; 8.2.36.possuir mecanismo de controle de Buffer Credit “Buffer credit Recovery”; 8.2.37.possuir mecanismo de detecção de congestionamento entre dispositivos conectados ao fabric; 8.2.38.ser compatível com os equipamentos de origem (initiators) e destino (targets) atualmente conectados na SAN de produção sem perda de nenhuma funcionalidade. No mínimo os equipamentos/configurações listados a seguir devem ser suportados: 8.2.38.1. Servidores com as configurações detalhadas na tabela a seguir: Equipamento Modelo HBA Sistema Operacional Emulex LPe12000 8Gb ESXi 7.0, RedHat Servidor Huawei PCIe Fibre Channel Enterprise Linux 7.0 e RH2288H V3 Adapter Windows Server 2016 Emulex LPe12000 8Gb Servidor Huawei ESXi 7.0 e RedHat PCIe Fibre Channel RH5885H V3 Enterprise Linux 7.0 Adapter ISP2532-based 8Gb Fibre Servidor Dell Channel to PCI Express ESXi 7.0 PowerEdge R740 HBA 8.2.38.2. Storage Huawei OceanStor Dorado 6000 V6; 8.2.38.3. Storage Hitachi VSP 5200; 8.2.38.4. Storage IBM FS5035; 8.2.38.5. NAS EMC/DELL VNX 5600; 8.2.38.6. Fitoteca IBM TS4500; 8.2.38.7. DWDM Ciena 6500. 8.3. O software de gerência da solução deve possuir as seguintes funcionalidades: 8.3.1. permitir o gerenciamento de todos os comutadores SAN de forma centralizada em uma mesma interface; 8.3.2. permitir o gerenciamento de zonings dos comutadores SAN; 35').
source_page('doc_ocs_134_2025',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.3.3. fornecer uma visualização gráfica da topologia do ambiente com contadores de desempenho em tempo real, ou seja, as conexões da topologia deverão mudar de cor de acordo com o estado delas; 8.3.4. possuir capacidade de gerar diagnósticos “online”; 8.3.5. exibir condições de erro, tais como portas off-line e erros CRC (Cyclic Redundancy Check); 8.3.6. possuir capacidade de atualizar o firmware dos comutadores SAN; 8.3.7. permitir a monitoração de desempenho “fim a fim” dos componentes do fabric; 8.3.8. possuir estatísticas de utilização e erros, por interface e por porta; 8.3.9. possuir ferramenta de gerência nativa, acessível através de protocolo http ou ssh; 8.3.10.possuir recurso de monitoramento de uso e performance da SAN, Lâminas e Portas; 8.3.11.deve ser possível acessar o histórico dos dados de performance e eventos dos últimos 30 (trinta) dias; 8.3.12.possuir mecanismo de armazenar as configurações dos comutadores SAN e permitir restaurar versões anteriores; 8.3.13.possuir mecanismo de envios de alertas decorrentes de monitoração pró-ativa dos componentes físicos e lógicos do switch. O envio de alertas deverá ser feito através de email e syslog; 8.3.14.ser disponibilizado em formato de appliance virtual ou rodar em máquina virtual compatível com a plataforma de virtualização VMware ESXi 8.0 existente no BNDES; 8.3.14.1. caso o software de gerência não seja fornecido em formato de appliance virtual, deve ser compatível com os sistemas operacionais em uso pelo BNDES: 8.3.14.1.1. Red Hat Enterprise Linux 8 ou 9; 8.3.14.1.2. Windows Server 2019. 8.4. CARACTERÍSTICAS FÍSICAS E ELÉTRICAS 8.4.1. Alimentação redundante: cada comutador SAN deverá operar utilizando duas linhas de fornecimento de energia elétrica de forma que a solução continue em operação em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentação do Datacenter irá fornecer no máximo 10 kW, com configuração de circuitos bifásicos (2 fases + neutro + terra) ou trifásicos (3 fases + neutro + terra), ambos com frequência de 60Hz e diferença de tensão de 220V entre fases. 8.4.1.1. O funcionamento da alimentação e fonte redundante, deve ser testada antes da solução entrar em produção. 8.4.1.2. Consumo de energia: O consumo de cada comutador SAN não poderá ultrapassar 3 (três) kW. 36').
source_page('doc_ocs_134_2025',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.4.1.3. Peso máximo: cada comutador SAN deverá atender as restrições de carga do piso elevado conforme abaixo: • Carga concentrada máxima de 500 kg. • Carga distribuída máxima de 1.400 kg/m2. • Carga rolante máxima de 300 kg (roda de 3”). 8.4.1.4. Dimensões físicas e bastidores (racks): A CONTRATADA deverá instalar os comutadores SAN em racks já existentes nos datacenters do BNDES e, na capacidade máxima solicitada, não deverá ocupar mais do que 14 U. 8.4.1.5. A CONTRATADA deverá observar que a solução e quaisquer componentes necessários à sua instalação (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensões limite são 2,0 m de altura e 0,9 m de largura e deverão ser observados todos os espaços disponíveis para sua movimentação até a localização definitiva dentro dos CPDs. 8.4.1.6. Refrigeração a ar: deve ser totalmente refrigerado a ar e possuir exaustão do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustão for feita pelo topo dos racks, deverá ser fornecido e instalado pela CONTRATADA os rebatedores e acessórios necessários para preservar a segregação de corredores quentes e frios do CPD do BNDES. 8.4.1.7. A solução deve ser capaz de operar entre 18°C e 32°C. 8.4.1.8. As soluções deverão possuir ventiladores hot-pluggable, com redundância N+1, ou seja, deve haver um ventilador adicional para redundância, de forma que seja possível substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento 9. PRAZOS E CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS DE TREINAMENTO, INSTALAÇÃO E MIGRAÇÃO 9.1. O BNDES encaminhará à CONTRATADA uma solicitação formal de entrega para os dois CPDs autorizando a CONTRATADA a tomar as providências necessárias para a entrega dos materiais nas Unidades Funcionais do BNDES. 9.2. A entrega em cada localidade deverá ser comunicada ao Gestor do Contrato com antecedência prévia de 24 (vinte e quatro) horas. Nesta comunicação, deverá ser enviada ao Gestor do Contrato a relação dos materiais a serem entregues, identificados pelos respectivos part-numbers e números de série, dimensões, peso e quantidade de volumes que serão entregues, bem como, cópia das notas fiscais de remessa que acompanharão as mercadorias durante o transporte. 9.3. A entrega deverá ser realizada de segunda a sexta-feira, nos seguintes horários: das 10h30min às 12h30min e das 13h30min às 16h30min. Entregas fora destes dias e horários só poderão ser realizadas com a anuência do gestor do contrato. 9.4. A CONTRATADA será responsável pela entrega das mercadorias nas áreas indicadas pelo BNDES em cada endereço, devendo prover a equipe, as ferramentas e os equipamentos necessários para realizar o transporte. 37').
source_page('doc_ocs_134_2025',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.5. Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA não apresenta os recursos necessários para realizar o serviço de maneira adequada, a entrega poderá ser cancelada, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. A CONTRATADA deverá corrigir as falhas apontadas pelo BNDES e reagendar o serviço de entrega. 9.6. A CONTRATADA deverá cumprir em até 30 (trinta) dias corridos, contados a partir da solicitação formal de entrega, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão dos “Termos de Recebimento Provisório”: 9.6.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto; 9.6.2. Realizar a comprovação de vínculo jurídico de um profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega, treinamento e instalação, até a emissão do “Termo de Recebimento Definitivo”. 9.6.3. Realizar a comprovação de vínculo jurídico de um profissional que será o Gerente Técnico, responsável pelo treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada; 9.6.4. A CONTRATADA poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 9.6.2 e 9.6.3 acima. 9.6.5. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital; 9.7. A CONTRATADA deverá cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitação formal de entrega da solução em cada localidade, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão do “Termo de Recebimento Provisório”: 9.7.1. Realizar uma reunião de planejamento da entrega, com a equipe do BNDES, onde serão apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES. 9.7.2. Entregar todos os componentes da solução ofertada, relacionados com a solicitação de entrega emitida, conforme quantidades e localidades estabelecidas no item 2; 9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentação da nota fiscal, para equipamentos fabricados em território nacional ou importados que tenham sido adquiridos diretamente pela representação do fabricante dos equipamentos estabelecida em território nacional. Para equipamentos fabricados no exterior que tenham sido importados 38').
source_page('doc_ocs_134_2025',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diretamente pela CONTRATADA ou que não tenham sido adquiridos junto à representação do fabricante dos equipamentos em território nacional, será obrigatório apresentar, também, a guia de importação emitida pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente (ICMS – importação) ou documento equivalente; 9.7.4. Entregar declaração do fabricante dos equipamentos ofertados que os mesmos serão suportados durante toda a vigência do contrato. 9.7.5. Entregar documentação comprobatória da contratação da garantia e da assistência técnica junto ao fabricante da solução ofertada, pelo prazo previsto nestas Especificações Técnicas e conforme declaração prestada para atendimento ao item 7.1.3 destas Especificações; 9.8. A CONTRATADA deverá concluir a prestação do Serviço de Treinamento, conforme previsto no item 11 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da solicitação formal de início do serviço, emitida através de email ou carta pelo Gestor do Contrato. 9.9. A CONTRATADA deverá concluir a prestação do Serviço de Instalação da Solução, conforme previsto no item 12 destas especificações, em até 15 (quinze) dias corridos, contados a partir da data de emissão do “Termo de Recebimento Provisório” (ver item 10.1.1) 9.10. A CONTRATADA deverá concluir a prestação do Serviço de Migração, conforme previsto no item 13 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da data de emissão do “Termo de Recebimento do Serviço de Instalação” (ver item 10.1.3) 9.11. A CONTRATADA deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com o treinamento, instalação e assistência técnica durante o período de testes, por outro profissional igualmente qualificado, por motivo de ausência de qualquer natureza. A substituição deverá ocorrer em no máximo 24 horas do início da ausência verificada; 10. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO 10.1. Serão observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e serviços contratados: 10.1.1. Após a conclusão da etapa descrita no item 9.7, será emitido o “Termo de Recebimento Provisório”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços; 10.1.2. Após a conclusão da etapa descrita no item 9.8, será emitido o “Termo de Recebimento do Treinamento”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços, e será pago o valor do Serviço de Treinamento (item 2 da Planilha de Formação de Preços); 10.1.3. Após a conclusão da etapa descrita no item 9.9, será emitido o “Termo de Recebimento da Instalação”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Instalação (item 3 da Planilha de Formação de Preços); 39').
source_page('doc_ocs_134_2025',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.1.4. Após a conclusão da etapa descrita no item 9.10, será emitido o “Termo de Recebimento do Serviço de Migração”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Migração (item 4 da Planilha de Formação de Preços); 10.1.5. A partir da data de emissão do “Termo de Recebimento do Serviço de Migração”, a Comissão de Recebimento de Materiais e Serviços realizará os testes das funcionalidades implementadas com a configuração dos equipamentos, devendo os testes ser concluídos em até 30 (trinta) dias corridos. 10.1.6. Uma vez aprovados os testes de funcionalidades pela Comissão de Recebimento de Materiais e Serviços, será emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e softwares da solução ofertada (item 1 da Planilha de Formação de Preços). 10.1.7. A CONTRATADA deverá solucionar, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento de Materiais e Serviços, referentes ao funcionamento e às funcionalidades implementadas com a configuração dos equipamentos, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES. 10.2. Serão observados os seguintes procedimentos relativos ao Serviço de Assistência Técnica (item 6 da Planilha de Formação de Preços): 10.2.1. O início da prestação do serviço de assistência técnica, a ser prestado pela CONTRATADA, para cada um dos CPDs do BNDES, de acordo com as características e prazos descritos no item 15, e, consequentemente, a contagem da vigência contratual e do prazo para fins de pagamento, coincidirá com a data de emissão do respectivo ”Termo de Recebimento da Instalação” (item 10.1.3) 10.2.2. O prazo da prestação do serviço de assistência técnica será de 60 (sessenta) meses, contados a partir da emissão do “Termo de Recebimento da Instalação”; 10.2.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore); 10.2.4. O valor correspondente ao serviço de assistência técnica será pago, após ateste do gestor do contrato, mensalmente em até 10 dias úteis após a apresentação da nota fiscal / fatura dos serviços; 10.2.5. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. 10.2.6. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 40').
source_page('doc_ocs_134_2025',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.3. As atividades de manutenção evolutiva deverão estar subordinadas a solicitações de abertura e relatórios de fechamento destes tipos de serviço, considerando sempre uma solicitação prévia formal do BNDES e posterior aceite das atividades realizadas. Tais procedimentos serão acordados no início da utilização do serviço, conforme detalhado no item 14. 10.3.1. O consumo de horas em quantidade superior à quantidade aprovada pelo BNDES ficará sob inteira responsabilidade da CONTRATADA, não gerando ônus algum para o BNDES. 10.3.2. O BNDES pagará, no máximo, pela quantidade de horas orçadas na Ordem de Serviço. Caso seja utilizada uma quantidade de horas menor do que a aprovada, o BNDES pagará somente pela quantidade de horas efetivamente trabalhadas. 11. SERVIÇO DE TREINAMENTO 11.1. A CONTRATADA deverá prestar treinamento para duas turmas de profissionais do BNDES, não concomitantes em horário. Uma turma utilizará o período da manhã, das 09:00 às 13:00, e outra o período da tarde, das 15:00 às 19:00. Cada turma poderá ter até 8 participantes. 11.2. A carga horária mínima do treinamento é de 20 (vinte) horas para cada turma, devendo ser realizado nas dependências do BNDES no Rio de Janeiro ou de forma on-line através de ferramenta de videoconferência, conforme acordo com o BNDES. 11.3. O treinamento deve ser realizado em datas acordadas com o BNDES e dentro do prazo estabelecido no item 9.8. 11.4. O conteúdo programático do treinamento deverá abordar os procedimentos referentes à instalação, configuração e operação da solução de comutadores SAN, incluindo os softwares de gerenciamento da solução, e deverá ser discutido com a equipe técnica do BNDES e aprovado pelo Gestor do Contrato antes do início do treinamento. 11.5. A CONTRATADA deverá fornecer material didático impresso ou em formato eletrônico oficial do fabricante ou aprovado pelo Gestor do Contrato, em português ou inglês, cobrindo o conteúdo aprovado, e que será utilizado pelos alunos em sala de aula. 11.6. Esse treinamento deverá ser ministrado por instrutor(es) devidamente preparados(s), com comprovação documental de que possui(em) treinamento oficial do fabricante para prestar(em) serviços de treinamento da solução ofertada. 11.7. A CONTRATADA deverá submeter ao BNDES, em até 15 dias, contados a partir da solicitação formal do BNDES, os seguintes itens: 11.7.1. A ementa e o material didático do treinamento para análise e aprovação do BNDES; 11.7.2. Relação dos profissionais que irão ministrar o treinamento, com a comprovação documental aludida no item 11.6; 11.8. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, a CONTRATADA deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos, 41').
source_page('doc_ocs_134_2025',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES. 11.9. O BNDES poderá solicitar a seu critério que o treinamento seja realizado de forma on- line ou presencial. Caso seja realizado presencialmente, deve ocorrer nas dependências do BNDES e será fornecido o espaço físico com projetor, microcomputadores e infraestrutura de rede e cabeamento para a execução dos treinamentos, que necessariamente deverão ser ministrados em suas dependências, situadas na cidade do Rio de Janeiro. Quaisquer outros recursos necessários à realização dos treinamentos deverão ser disponibilizados pela CONTRATADA, sem ônus adicional ao BNDES. 11.10. O BNDES disponibilizará os recursos mencionados no subitem 11.9 à CONTRATADA até 2 (dois) dias úteis antes da data agendada para início do treinamento, de modo que seja possível, nesse prazo, preparar adequadamente o ambiente previamente à realização das aulas. 11.11. O treinamento deverá, minimamente, contemplar os seguintes tópicos: 11.11.1. Configuração básica dos comutadores SAN; 11.11.2. Criação, alteração e gestão de zoning; 11.11.3. Monitoração de desempenho e disponibilidade; 11.11.4. Demais funcionalidades dos equipamentos. 11.12. O treinamento deve incluir atividades práticas em simuladores ou equipamentos semelhantes às soluções adquiridas com o objetivo de facilitar o entendimento dos conceitos teóricos. 11.13. A CONTRATADA não deverá considerar a solução fornecida como parte dos recursos disponíveis para o treinamento. 11.14. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA. 12. SERVIÇO DE INSTALAÇÃO 12.1. A instalação constitui-se na execução de todas as atividades necessárias à colocação dos equipamentos em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; englobam esta operação, entre outras atividades: a desembalagem dos equipamentos; a movimentação e fixação dos mesmos nos locais adequados; a ativação e configuração lógica dos mesmos; as conexões de rede solicitadas, atualizações de softwares recomendadas e os testes operacionais; 12.2. A CONTRATADA deve providenciar o transporte das soluções e de quaisquer componentes necessários à sua instalação, tal como bastidores, até as localidades dos CPDs do BNDES, que poderão ser avaliados através de vistoria; 12.3. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações dos comutadores SAN que serão implantadas durante a execução dos 42').
source_page('doc_ocs_134_2025',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 serviços de instalação e configuração. Esse documento deverá considerar os requisitos técnicos especificados nas seções anteriores, bem como deverá conter, no mínimo: 12.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligações das soluções de armazenamento de dados, servidores e DWDM com os comutadores da rede SAN; 12.3.2. Descrição da configuração recomendada da interligação entre datacenters; 12.3.3. Descrição da configuração recomendada de zoneamento (zoning); 12.3.4. Descrição da configuração recomendada dos comutadores SAN; 12.3.5. Lista de todos os equipamentos, componentes, peças, acessórios, softwares e demais itens fornecidos com: quantidade, identificação (part-number) e descrição. 12.4. A instalação deverá ser dividida em duas etapas principais quais sejam: 12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES; 12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES; 12.5. A instalação deverá contemplar a movimentação dos componentes físicos da solução (equipamentos), desde os locais de armazenamento até os locais definitivos dentro das instalações dos CPDs do BNDES. A CONTRATADA deverá providenciar a proteção adequada para o piso elevado em toda a extensão do deslocamento. 12.6. A instalação deverá contemplar a verificação da infraestrutura elétrica e lógica existentes nos locais de instalação; 12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA; 12.8. Todo o processo de instalação deverá ser acompanhado pelos técnicos do BNDES e a CONTRATADA deverá, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados; 12.9. Deverá contemplar todo o hardware da solução. Todos os cabos de rede, fibras óticas, organizadores de cabos necessários além do que previsto nesta especificação como responsabilidade do BNDES deverão ser fornecidos pela CONTRATADA; 12.10. A instalação dos equipamentos e componentes de cada solução deverá levar em consideração o ambiente e instalações existentes (espaço físico, sistema de refrigeração e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessórios) deverão proporcionar condições ideais de funcionamento no que diz respeito à disposição física, evitando problemas de refrigeração e de acesso físico aos equipamentos; 12.11. As instalações de cabeamento de dados deverão atender às normas TIA/EIA 568 e 569 aplicáveis. Todo o cabeamento deverá ser certificado com emissão dos respectivos relatórios comprobatórios; 12.12. As instalações elétricas deverão atender às normas NBR aplicáveis. Os equipamentos deverão ser compatíveis com os padrões de tomadas elétricas já instaladas nos datacenters do BNDES. Eventuais adaptações em plugues ou cabos existentes nos 43').
source_page('doc_ocs_134_2025',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 locais de instalação serão de responsabilidade da CONTRATADA, sem ônus para o BNDES. 12.13. A CONTRATADA deverá fornecer conjuntos de plugues móveis positivo (macho) e plugues móveis negativo (fêmea tipo acoplamento), ambos com grau de proteção IP- 67, no Datacenter Principal e no Datacenter Alternativo. 12.14. Todas as partes metálicas deverão ser corretamente aterradas; 12.15. Após a instalação dos equipamentos, alimentação elétrica e conexões com a rede de dados, não poderá haver cabos sem proteção mecânica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade dos equipamentos instalados; 12.16. Cabos de dados e de energia não poderão passar juntos, devendo existir uma distância ou separação física entre eles; 12.17. Cabos ou outros dispositivos não deverão ser instalados de maneira a obstruir a ventilação de ar refrigerado e exaustão de ar quente dos equipamentos; 12.18. O conjunto físico deverá apresentar uma correta disposição de seus componentes, segurança física e estabilidade estrutural, devendo permitir um fácil acesso a todos os equipamentos e dispositivos instalados; 12.19. Todos os softwares de gerência da solução deverão ser instalados nos seus respectivos recursos de hardware e configurados para ativação de suas licenças e funcionalidades. 12.20. A CONTRATADA deverá realizar todas as configurações lógicas planejadas para a solução de forma a implantar a solução com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES. 12.21. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das soluções e de quaisquer componentes necessários à sua instalação (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado. 13. SERVIÇO DE MIGRAÇÃO 13.1. A CONTRATADA deverá executar o Serviço de Migração das configurações dos comutadores SAN atualmente em utilização no BNDES para a nova solução de comutadores SAN. Os equipamentos ligados nos comutadores SAN deverão também serem desconectados dos comutadores SAN em uso atualmente e serem conectados aos novos comutadores SAN. 13.2. A CONTRATADA deverá realizar reuniões de planejamento junto com a equipe técnica do BNDES em que apresentará sua proposta de método para migração. Esta proposta deverá ser ajustada e aprovada pela equipe do BNDES, definindo-se um cronograma para a implantação das migrações. 13.3. O processo de migração deverá ser realizado sob constante supervisão e acompanhamento de profissionais do BNDES e poderá ocorrer em finais de semana, feriados ou em dias úteis, fora do horário compreendido entre 9:00 e 20:00, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. 44').
source_page('doc_ocs_134_2025',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13.4. A critério do BNDES, a migração deverá ser realizada gradualmente (em fases), observadas as condições dispostas no item anterior, com aprovação do cronograma de migração pelo BNDES e pela CONTRATADA, sem prejuízo do prazo de término. 13.4.1. A Migração deverá ser iniciada, executada e supervisionada a partir das dependências do BNDES ou através de uma plataforma de acesso remoto de acordo com a anuência do BNDES. 13.5. Durante a Migração, a CONTRATADA deverá realizar as seguintes atividades: 13.5.1. Migração das configurações de alias, zones e zoneset ativos nos comutadores SAN atuais; 13.5.2. Configuração das portas utilizadas da interconexão entre os datacenters através do DWDM; 13.5.3. De acordo com a estratégia escolhida pelo BNDES para a migração poderá ser necessário realocar os novos comutadores SAN dos locais onde tenham sido instalados inicialmente para outra posição em outro rack dentro do mesmo datacenter; 13.5.4. Desconexão dos equipamentos ligados nos comutadores SAN em uso atualmente e conexão aos novos comutadores SAN; 13.5.5. O processo de migração deve ser realizado de forma a minimizar o tempo de indisponibilidade dos servidores e usuários; 13.5.6. A verificação da correta conexão e comunicação entre os equipamentos migrados. 13.6. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA. 14. SERVIÇO DE MANUTENÇÃO EVOLUTIVA 14.1. A CONTRATADA deverá, conforme estimativa feita pelo BNDES, fornecer até 56 (cinquenta e seis) homens-hora a serem utilizados em atividades de Manutenção Evolutiva da solução de comutadores SAN. 14.2. O quantitativo de homens-hora previstos para esse serviço não poderá ser utilizado pela CONTRATADA para prestação dos demais serviços previstos nestas Especificações Técnicas. 14.3. A estimativa de homens-hora definida para esse serviço não representa qualquer obrigação de uso, parcial ou total, por parte do BNDES, ao longo do prazo de vigência do CONTRATO. 14.4. A Manutenção Evolutiva deverá ocorrer, predominantemente, em dias úteis, no horário compreendido entre 10:00 e 18:00. 14.4.1. O BNDES se reserva ao direito de solicitar a execução de atividades de Manutenção Evolutiva em outro horário, incluindo horário noturno, finais de semana e feriados, por razões técnicas. 45').
source_page('doc_ocs_134_2025',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 14.5. As seguintes atividades integram o escopo da Manutenção Evolutiva: 14.5.1. Prestar orientação e consultoria quanto ao uso, configuração, monitoração e administração da solução de comutadores SAN (hardware e software), com vistas a otimizar a produtividade dos profissionais do BNDES responsáveis pela gestão do ambiente de Tecnologia da Informação. 14.5.2. Realizar análises de desempenho com a geração de relatórios e recomendações para implementação de ajustes nas configurações dos comutadores SAN. 14.5.3. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários na configuração dos comutadores SAN para implantar melhorias na alocação de recursos do hardware com vistas a aprimorar o desempenho da solução. 14.5.4. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários à integração dos comutadores SAN com os demais ativos de hardware e software utilizados no ambiente de Tecnologia da Informação do BNDES. 14.5.5. Acompanhar presencialmente manutenções preventivas e testes de redundância no CPD que afetem o ambiente dos equipamentos; 14.5.6. Verificar as condições e integridade dos equipamentos com emissão de lista de verificação e resultados obtidos; 14.5.7. Montagem e desmontagem de todos os componentes dos comutadores de rede SAN de modo que possam ser transportados e posteriormente restaurados. 14.6. Para todo e qualquer encaminhamento de demanda relacionada ao uso de banco de horas, o BNDES adotará o uso de ordens de serviço (OS). 14.6.1. Os serviços serão solicitados pelo BNDES, por escrito, através de uma OS. Este documento detalhará a solicitação de manutenção, bem como procedimentos de acompanhamento e de recebimento dos serviços de Manutenção Evolutiva. 14.6.2. Após o recebimento da solicitação através do OS, a CONTRATADA deverá complementar a OS, incluindo, pelo menos, a descrição dos recursos envolvidos, com a devida documentação comprobatória para os perfis necessários, o escopo dos serviços, o quantitativo de horas necessárias e o correspondente cronograma de execução. A OS complementada deverá ser entregue ao BNDES, em até cinco dias úteis. 14.6.3. O BNDES avaliará a OS complementada pela CONTRATADA e os documentos de comprovação de perfil mínimo dos profissionais que executarão os serviços. 14.6.4. Uma vez aprovada a OS pelo BNDES, a Equipe Técnica da CONTRATADA deverá iniciar a sua execução na data prevista no cronograma de execução contido na OS. 14.7. O BNDES poderá demandar à CONTRATADA o serviço de Manutenção Evolutiva a partir da data de emissão do Termo de Recebimento Definitivo da Solução adquirida. 46').
source_page('doc_ocs_134_2025',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 14.8. O serviço de Manutenção Evolutiva poderá ser demandado à CONTRATADA pelo BNDES até 1 (um) mês de antecedência da data de término do CONTRATO. 14.9. A CONTRATADA deverá designar um profissional responsável pelo recebimento e pelo acompanhamento das solicitações de manutenção evolutiva do BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pela execução do serviço. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos ao serviço de manutenção evolutiva. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. 14.10. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA. 15. SERVIÇO DE ASSISTÊNCIA TÉCNICA 15.1. A prestação do serviço de assistência técnica abrangerá todos os componentes, de software e de hardware, fornecidos como parte da solução de comutadores SAN. 15.2. São obrigações do serviço de assistência técnica: 15.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitações em qualquer componente da solução de comutadores SAN; 15.2.2. Disponibilizar e instalar todas as atualizações, correções (patches) e novas versões de todos os firmwares que integrem a solução de comutadores SAN ou outros softwares que somente possam ser instalados pelo fabricante; 15.2.3. Disponibilizar todas as atualizações, correções (patches) e novas versões de todos os softwares que integrem a solução de comutadores SAN e que não são abrangidos pelo item 15.2.2; 15.2.4. Instalar os softwares abrangidos no item 15.2.3 caso o BNDES não consiga realizar tal instalação; 15.2.5. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos; 15.2.6. Resolver quaisquer problemas na solução de comutadores SAN que limitem ou impeçam o seu funcionamento; 15.2.7. Instalar, atualizar e substituir peças, componentes e softwares da solução quando da constatação de falhas ou defeitos nestes itens; 15.2.8. Gerar, disponibilizar, atualizar e instalar modificações em arquivos de configuração ou microcódigos dos equipamentos, quando necessário para implantação de modificações planejadas na solução de comutadores SAN; 15.2.9. Solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha; 15.2.10. Caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA deverá utilizar elementos de reposição novos 47').
source_page('doc_ocs_134_2025',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e originais, com características iguais ou superiores, dentro do tempo de resposta estabelecido. 15.3. O BNDES deverá ser comunicado de cada lançamento de patch de correção dos produtos. As correções lançadas deverão estar disponíveis para download, via Internet, no prazo máximo de 10 dias úteis, a contar da data do lançamento do patch. 15.3.1. O BNDES deverá ter como opção, executar ou não as atualizações de softwares disponibilizadas. 15.4. A cada lançamento de nova versão ou release, a CONTRATADA entregará ao BNDES, num prazo máximo de 30 (trinta) dias corridos, um conjunto de mídias ou proverá endereço para download via Internet, contendo a nova versão ou release do produto atualizado, sem ônus adicional para o BNDES. 15.4.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) versão(ões) de um ou mais dos softwares componentes da solução de comutadores SAN. 15.5. As mídias entregues, caso estejam defeituosas, deverão ser substituídas em até 10 dias úteis a partir da comunicação do BNDES à CONTRATADA. 15.6. O BNDES terá o direito de uso, suporte e atualização dos softwares durante o prazo contratual da assistência técnica. 15.7. O serviço de assistência técnica deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana. 15.8. O serviço de assistência técnica deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 16, a qualquer hora do dia. 15.9. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores SAN, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução. 15.9.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação. 15.9.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade 15.9.3. O procedimento de desligamento lógico e físico antes da movimentação e posterior ligamento após a movimentação deverá ser realizado pela CONTRATADA. 15.9.4. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. 48').
source_page('doc_ocs_134_2025',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.10. Mediante solicitação do BNDES, ao final do contrato, a CONTRATADA deverá realizar a remoção definitiva dos dados e configurações dos comutadores SAN de forma a permitir que eles sejam desativados sem pôr em risco a confidencialidade dos dados, de acordo com os procedimentos recomendados do fabricante da solução, incluindo a geração de relatório que comprove a execução do procedimento que será submetido à avaliação da equipe técnica do BNDES. 15.11. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de assistência técnica. 15.12. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo: 15.12.1. Data e hora em que ocorreu o problema; 15.12.2. Data e hora da abertura do chamado; 15.12.3. Classificação da gravidade do problema; 15.12.4. Descrição do problema; 15.12.5. Componentes afetados (quantidade e descrição); 15.12.6. Componentes trocados, se houver (quantidade e descrição); 15.12.7. Data e hora da resolução do problema (fechamento do chamado); 15.13. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha. 15.14. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 15.15. O serviço de Assistência técnica também será utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir. 15.16. Deverá ser disponibilizada a funcionalidade de acionamento automático de assistência técnica (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos comutadores SAN. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada. 15.17. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resolução que garanta os níveis de serviço detalhados no item 16. 15.18. A CONTRATADA será responsável pela atualização do software de gerenciamento e call home, durante o prazo de vigência do contrato. 15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento: 49').
source_page('doc_ocs_134_2025',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.19.1. operacionalização da atualização do Sistema Operacional (aplicação de “patches”) e dos demais softwares instalados. 15.19.2. verificação e remoção de serviços do Sistema Operacional desnecessários para o call home; 15.19.3. verificação e remoção de usuários do Sistema Operacional desnecessários para o call home; 15.19.4. configuração, sob supervisão do BNDES, de todos os recursos de segurança oferecidos pelo software de call home para auxílio na proteção da confidencialidade, integridade e disponibilidade do serviço; 15.19.5. adequação dos itens de software e hardware às demais normas de administração e segurança de sistemas de informação do BNDES. 15.20. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES. 15.21. A CONTRATADA deverá informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento. 15.22. O BNDES poderá, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuração e uso indevido do mesmo. A CONTRATADA deverá corrigir as falhas indicadas. 15.22.1. Caso o BNDES verifique a ocorrência de falhas, este abrirá um chamado de suporte técnico de severidade média para a CONTRATADA solucionar o(s) problema(s) indicado(s). 15.23. O BNDES poderá solicitar, com antecedência mínima de cinco dias úteis, uma quantidade ilimitada de visitas durante a vigência do contrato para resolução de problemas que impossibilitem o completo funcionamento do sistema de call home. 15.24. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet. 15.25. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home. 15.26. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante a Tabela disposta no item 16. 15.27. A funcionalidade de acionamento automático da assistência técnica deverá ser prestada durante a vigência do contrato. Este serviço deverá ser prestado em regime de 24 horas por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana. 16. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 16.1. Na hipótese do não atendimento das metas estabelecidas no Item 9 por fase ou demanda de execução realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos: 50').
source_page('doc_ocs_134_2025',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Período de Ajuste no pagamento do fornecimento descumprimento dos equipamentos e softwares, subitem 9.7 De 1(um) até 30 Redução de 0,1% (um décimo por cento) (trinta) dias corridos do pagamento referente ao valor total do de atraso fornecimento por dia corrido de atraso. Superior a 30 (trinta) Redução de 3% (três por cento) do dias corridos de atraso pagamento referente ao valor total do fornecimento, relativamente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 17.1.2. Período de Ajuste no pagamento do serviço de descumprimento treinamento, subitem 9.8 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso do treinamento por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor do treinamento, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2. Período de Ajuste no pagamento do serviço de descumprimento instalação, subitem 9.9 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da instalação por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da instalação, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2. Período de Ajuste no pagamento do serviço de descumprimento migração, subitem 9.10 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da migração por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da migração, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de 51').
source_page('doc_ocs_134_2025',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aplicação das penalidades previstas no item 17.1.2. 16.2. Os ajustes estabelecidos no item 16.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura. 16.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da respectiva fase não seja ultrapassado e a alteração não prejudique as atividades do BNDES. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação, por exemplo. 16.4. Os Níveis de Serviço para o serviço de suporte técnico, item 15, e demais demandas, apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. 16.5. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas na solução que resultem em indisponibilidade CRÍTICA dos serviços no ambiente de produção. Chamados referentes a falhas na solução que resultem em degradação ou ALTA risco eminente dos serviços no ambiente de produção. Chamados referentes a falhas na solução que não resultem em indisponibilidade ou degradação dos serviços no ambiente de produção, mas MÉDIA que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de ajustes ou novas configurações na solução não relacionados à indisponibilidade ou BAIXA degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. 16.6. A cada uma das faixas de prioridade elencadas no item 16.5 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado CRÍTICA Até 4 (quatro) horas corridas da abertura do chamado ALTA Até 12 (doze) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado 52').
source_page('doc_ocs_134_2025',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 16.7. A coluna “Tempo de Atendimento/Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. 16.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 16.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. 16.9. Os chamados de prioridade MÉDIA e BAIXA, baseados em dias corridos, consideram que o prazo terá sua contagem iniciada no dia seguinte ao da abertura do chamado. 16.10. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 16.11. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 16.12. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 16.13. Na hipótese do não atendimento das metas estabelecidas no Item 16.6 para o serviço de suporte e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos: 16.13.1. Serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte descumprimento por técnico por chamado com nível de serviço não chamado atendido Redução de 7,5% (sete vírgula cinco por cento) do Até 4 (quatro) horas pagamento referente ao valor mensal do serviço corridas de atraso por hora corrida de atraso ou fração proporcional. CRÍTICA e Redução de 30% (trinta por cento) do pagamento ALTA Superior a 4 (quatro) referente ao valor mensal do serviço, devido às 4 horas corridas de primeiras horas corridas de atraso, e sujeição de atraso aplicação das penalidades previstas no subitem 17.1.2. Até 60 (sessenta) Redução de 0,5% (cinco décimos percentuais) do horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 60 referente ao valor mensal do serviço, devido às 60 (sessenta) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2. Até 300 (trezentas) Redução de 0,1% (um décimo percentual) do BAIXA horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional. 53').
source_page('doc_ocs_134_2025',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Redução de 30% (trinta por cento) do pagamento Superior a 300 referente ao valor mensal do serviço, devido às 300 (trezentas) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2. 16.13.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar, dentre outras penalidades, na aplicação da multa prevista no item 17.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 16.13.2.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 16.13.2.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 16.13.3. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 17. PENALIDADES 17.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 17.1.1. Advertência; 17.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 17.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 17.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 54').
source_page('doc_ocs_134_2025',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 17.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 17.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 17.4. O somatório de todas as penalidades aplicadas em razão do item 17.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 17.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 18. PRAZO DE VIGÊNCIA DO CONTRATO 18.1. O Contrato a ser celebrado com a vencedora do certame deverá ter a vigência a seguir: 18.1.1. Até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega dos equipamentos, treinamento, instalação e migração, conforme prazos estabelecidos no item 9, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos; 18.1.2. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN. 19. SUBCONTRATAÇÃO E CONSÓRCIO 19.1. A CONTRATADA poderá, atendidas as exigências previstas nos itens abaixo, promover a subcontratação do serviço de migração e treinamento, sendo mantida toda a responsabilidade pela prestação dos serviços com a CONTRATADA. Cabe à CONTRATADA assumir todos os riscos inerentes a referida subcontratação, não podendo, em hipótese alguma, repassar para a prestadora de serviço subcontratada a responsabilidade pela execução destes serviços. 19.1.1.Em caso de subcontratação do serviço mencionado, o LICITANTE deverá especificá- lo e informar o nome da empresa por ele responsável. O valor total da subcontratação, nos termos do item anterior, deverá ser limitado a 10% (dez por cento) do valor global do Contrato. 19.1.2.Caso tal opção ocorra durante a execução contratual, a CONTRATADA deverá apresentar o Termo de Confidencialidade, conforme modelo anexados ao Edital, previamente à efetivação da subcontratação, para aprovação do BNDES. 19.2. Não será aceita a subcontratação dos serviços se a(s) sociedade(s) a ser(em) subcontratada(s) estiver(em) suspensa(s) ou impedida(s) de contratar e licitar com o BNDES; e/ou se estiver(em) impedida(s), por qualquer motivo, de receber recursos públicos. 19.3. Adicionalmente, será admitida a participação de sociedades em consórcio, por aumentar a competitividade do certame e não representar qualquer prejuízo à contratação. Nesse caso, será exigida de todas as consorciadas a assinatura do Termo de Confidencialidade pelo respectivo representante legal, conforme modelos anexados ao Edital. 55').
source_page('doc_ocs_134_2025',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 20. REAJUSTE 20.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 20.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 21. VALOR ESTIMADO DA LICITAÇÃO 21.1. O valor global máximo estimado para a contratação é de até R$ 5.932.823,36 (cinco milhões, novecentos e trinta e dois mil, oitocentos e vinte e três reais e trinta e seis centavos). 21.2. Cabe ressaltar que o valor global estimado constitui o máximo aceitável pelo BNDES no procedimento licitatório, devendo ser respeitados os valores unitários máximos, conforme tabela a seguir: VALOR UNITÁRIO QUANTIDADE TOTAL COMUTADOR 192 R$ PORTAS 1.385.779,22 2 R$ 2.771.558,43 COMUTADOR 144 R$ PORTAS 1.132.172,56 2 R$ 2.264.345,12 SUPORTE TÉCNICO 60 R$ MESES 13.117,02 60 MESES R$ 787.020,93 R$ INSTALAÇÃO 23.750,00 1 R$ 23.750,00 R$ MIGRAÇÃO 22.250,00 1 R$ 22.250,00 TREINAMENTO /HORA R$ 992,28 40 HORAS R$ 39.691,20 MANUTENÇÃO EVOLUTIVA R$ 432,28 56 H/H R$ 24.207,68 TOTAL R$ 5.932.823,36 22. GARANTIA CONTRATUAL 22.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 23. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Constituem obrigações especiais da CONTRATADA: 56').
source_page('doc_ocs_134_2025',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 23.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 23.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 23.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 23.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 23.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 23.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 23.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 23.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 23.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; 24. MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na Risco Atinente ao por culpa da cobertura execução Tempo da Contratada. dos serviços contratual. Execução contratuais previstos e aplicação de penalidades. 57').
source_page('doc_ocs_134_2025',58,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da Risco da atividade Atividade empresarial, bem Empresarial como por erro da Contratada na avaliação da hipótese de incidência tributária. 58').
source_page('doc_ocs_134_2025',59,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se acima do do serviço. índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. 59').
source_page('doc_ocs_134_2025',60,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal 60').
source_page('doc_ocs_134_2025',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 25. MODELO DE ATESTADO DE CAPACIDADE TÉCNICA ATESTADO DE CAPACIDADE TÉCNICA _____, sociedade inscrita no CNPJ sob o nº ___, e situada à _____, por seu representante, ATESTA, para fins de comprovação junto ao Banco Econômico de Desenvolvimento Econômico e Social – BNDES, que a sociedade _____, inscrita no CNPJ sob o nº ___, [executou / executa / forneceu] _____ para esta atestante, de forma satisfatória, não havendo em nossos registros nenhum fato que desabone a conduta da sociedade e sua responsabilidade em relação aos compromissos assumidos. Dados do Contrato: Contrato nº _______________________ Local de execução do objeto contratado: ______________________________ Data de início de execução do objeto: ___/___/___ Data de término da execução do objeto: ___/___/___ (real ou prevista) Descrição do Objeto Contratado: ___________________________________________________________________________ ___________________________________________________________________________ _______________________________________________________________ Dados de contato do Representante do Atestante: Nome: ____________________________________ Cargo/Função: ______________________________ Telefone: _______________________ E-mail: __________________________________ Local e data: ______________________________ assinatura do representante do Atestante Obs.: A descrição do objeto deverá conter dados suficientes à aferição, pelo BNDES, de sua similaridade com o objeto ora licitado, nos termos do Edital. Obs.: Este atestado deve ser emitido em papel timbrado da sociedade atestante. 61').
source_page('doc_ocs_134_2025',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 26. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto (Exemplo de formato e conteúdo de tabela. Conteúdo completo da tabela está disponibilizado em formato Excel em conjunto com o edital) Código do Referência na item das Descrição documentação Observações especificações oficial (...) Proposta 8.1 Comercial, página yy (...) Instalation 8.2 Guide pág.xx, parágrafo yy 8.2.1 (...) Datasheet pág.xx, parágrafo yy ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax 62').
source_page('doc_ocs_134_2025',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 27. MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que esta contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia e assistência técnica, nas condições definidas no item 15 do ANEXO I ao edital, a serem prestados através da rede de assistência técnica autorizada pelo fabricante em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. ____________ (relação de assistências técnicas) ______________ Os chamados deverão ser abertos através dos telefones: ___(relação de telefones) ___ Ou através dos e-mails: ____ (relação de e-mails) ____ ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax 63').
source_page('doc_ocs_134_2025',64,'@) BNDES Classificacao: Documento Ostensivo (Lei n’ 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 64').
source_page('doc_ocs_134_2025',65,'PREGÃO ELETRÔNICO Nº 002/2025 BNDES LICITANTE: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0002-40 Endereço: Rua do Passeio, 38 Torre 2 - 15º Andar - Sala 1560 Centro Rio de Janeiro RJ 20021-290 Telefone: +55 (21) / (21) E-MAIL: @q13.tech REPRESENTANTE LEGAL: Alberto Pittigliani Junior NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Engenheiro Eletrônico FUNÇÃO NA SOCIEDADE: Sócio, Diretor e Administrador RG: CPF: REPRESENTANTE LEGAL: Marcelo Antônio Vassalo NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Contador FUNÇÃO NA SOCIEDADE: Sócio e Administrador RG: CPF: REPRESENTANTE LEGAL: Elinton Cunha Lazzuri NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Matemático FUNÇÃO NA SOCIEDADE: Sócio e Administrador RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): Matriz RAZÃO SOCIAL: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0001-60 Endereço: Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 Cidade Monções São Paulo SP 04571-936 Filial RAZÃO SOCIAL: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0002-40 Endereço: Rua do Passeio, 38 Torre 2 - 15º Andar - Sala 1560 Centro Rio de Janeiro RJ 20021-290 DESCRIÇÃO DO OBJETO OFERTADO: Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme as especificações do edital e seus anexos.').
source_page('doc_ocs_134_2025',66,'()13 O Licitante QUANTUM13 Solugdes em Tecnologia Ltda declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigées de execucao do objeto, propondo sua execugdo pelo valor global de R$ 5.926.890,00 (Cinco milhdes novecentos e vinte e seis mil oitocentos e noventa reais), observados os valores unitarios cotados na tabela a seguir: 1. Fornecimento dos equipamentos, acessérios e softwares de acordo com as especificagoes técnicas do objeto. |\\Valbr dos componentes de hardware da solu¢éo no CPD Principel (A1) [Valor dos Componentes de hardware da solugéo no CPD Secundario (AT'') |Valor des componentes de software da solugdo no CPD Principal (A2) Valor des Componentes Ge Software 6a solugao no CPD Secundaio (A2’) Valor Total do fornecimento para o CPD Principal (A= Ai + A2) 2.768.786,88 [Valor Total do fornecimento para ¢ CPD Secundério (A’ = At’ + AZ’) 2.262.080,76 |2. Treinamento para ate 16 pessoas, dividicas em duas turmas, com carga horaria minima de 20 horas para cada turma, de acordo com as especificacoes do item 11. Valor do Servico de Treinamento por turma (B1) [Valor Total do Treinamento (8 = B1°2) 3. Instalagao dos equipamentos e softwares ofertados, de acordo com as Valor do Servico de Instalagéio da Scluco em cada CPD (C1) [Valor Total do servico de i (C=C1"2) [&. Servigo de migracio, de acordo com as especificagoes do item 13. Valor Total do servico de mgracaéo (D) 5. Servigo de manutengio evolutiva, de acordo com as especificagdes do item 14. Valor maximo do servico de manutencdo evolutiva (E) 6. Servico de ‘durante 60 de ‘com as especificacbes do Valor mensal do servico de assisténcia técnice para o CPD Principal (F1) Valor mensal do servico de assisténcia técnice para o CPD Secundério (FT) [Valor Total do servico de assisténcia tecnica para o CPD Principal (F = F1 x 60) [Valor Total do servico de assisténcia técnica para o CPD Secundario (F’ = F1" x 60) 393.116,40 Valor Global da Proposta (A+ A’+B+C+O0+E+F+F’) 5.926.890,00 Valor Global da Proposta por extenso ‘Cinco milhées novecentos e vinte e seis mil oitocentos e noventa reais 1.854 056.24 151475182 91473064 141 328.94 Fired ra aed 1982575 39.651,50 Hog i i 11.863.43 23.726,86 [3] Ja| fale 2229775 24.183,45 15 Hi 6551.94 655194 393.116,40 Blalaiala Declara ainda, conforme disposto no Anexo | da Instrucao Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em aten¢ao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante QUANTUM13 Solugdes em Tecnologia Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 27 de marco de 2025. Digitally signed by ALBERTO PITTIGLIANI JUNIOR| Date: 2025.03.27 16:23:44 -03''00'' Alberto Pittigliani Junior @q13.tech crn! +55 21 +55 21 Rie de Jancire - RJ Sie Paulo - SP Brasilia - OF Serra - ES Curitiba - PR Rua do Passeio. 38 Av. das Naz6es Unidas, SCNQD 4.8L Rua Francisco Souza dos Av. Candido de Abreu, Torre 2 - 18* andar 12495 - 15* angar NUMBER 100 Santos, 03 - Sala 276 776 - 8* angar Centro Brooklin Novo 12° andar Jardim Limoeiro Centro Civico CEP 20021-290 CEP 04578-000 CEP 70714-020 CEP 29164-153 ‘CEP 80530-0900').
source_page('doc_ocs_134_2025',67,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na por culpa da cobertura execução Contratada. dos serviços contratual. contratuais previstos e aplicação de penalidades. Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades Risco Atinente ao por culpa do cobertura necessárias a Tempo da BNDES. dos serviços regular Execução contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina 67').
source_page('doc_ocs_134_2025',68,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se Risco da acima do Atividade do serviço. índice de Empresarial reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de 68').
source_page('doc_ocs_134_2025',69,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. 69').
source_page('doc_ocs_134_2025',70,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal 70').
source_page('doc_ocs_134_2025',71,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA., filial com sede na Rua do Passeio, 38 – Torre 2 - 15º Andar - Sala 1560 – Centro, Rio de Janeiro – RJ – 20021- 290, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0002-40, juntamente com a respectiva matriz, com sede na Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 – Cidade Monções – São Paulo – SP– 04571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0001-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 71').
source_page('doc_ocs_134_2025',72,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 72').
source_page('doc_ocs_134_2025',73,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS 134/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados 73').
source_page('doc_ocs_134_2025',74,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS 134/2025. DE ACORDO, RESPONSÁVEL 74').
source_page('doc_ocs_134_2025',75,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MODELO DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 75').
source_page('doc_ocs_134_2025',76,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 76').
source_page('doc_ocs_134_2025',77,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 134/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 77').
source_page('doc_ocs_134_2025',78,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 134/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 78').
source_page('doc_ocs_134_2025',79,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI – MODELO DE TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA. para a prestação de parcela(s) dos serviços do Contrato OCS nº 134/2025 (SRM 4400006402) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 79').
source_page('doc_ocs_134_2025',80,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 80').
source_page('doc_ocs_134_2025',81,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 134/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA. e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 81').
source_page('doc_ocs_134_2025',82,'Lista de Assinaturas Sistema SMD / Trâmite: 169698').
source_page_extraction_method('doc_ocs_134_2025',64,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_134_2025',66,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_134_2025','legal_service_agreement').
instance_of('c134_2025_provider','agent').
instance_of('c134_2025_customer','agent').
contract('contrato_ocs_134_2025').
plays_role('c134_2025_provider','hired_service_provider_role','contrato_ocs_134_2025').
plays_role('c134_2025_customer','service_customer_role','contrato_ocs_134_2025').
contract_metadata('contrato_ocs_134_2025','numero_ocs','134/2025').
contract_metadata_source('contrato_ocs_134_2025','numero_ocs','doc_ocs_134_2025',1).
contract_metadata('contrato_ocs_134_2025','numero_sap','4400006402').
contract_metadata_source('contrato_ocs_134_2025','numero_sap','doc_ocs_134_2025',1).
contract_metadata('contrato_ocs_134_2025','contratado','QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA.').
contract_metadata_source('contrato_ocs_134_2025','contratado','doc_ocs_134_2025',1).
contract_metadata('contrato_ocs_134_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_134_2025','contratante','doc_ocs_134_2025',1).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00001','Preambulo','CONTRATO SAP Nº 4400006402').
clause_of('c134_2025_main_00001','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',1,'Preambulo','CONTRATO SAP Nº 4400006402').
contract_source_location('doc_ocs_134_2025',1,pages([1])).
contract_provenance('c134_2025_main_00001','doc_ocs_134_2025',paragraphs([1])).
contract_provenance_page('c134_2025_main_00001','doc_ocs_134_2025',pages([1])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA., NA FORMA ABAIXO:').
clause_of('c134_2025_main_00002','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_134_2025',2,pages([1])).
contract_provenance('c134_2025_main_00002','doc_ocs_134_2025',paragraphs([2])).
contract_provenance_page('c134_2025_main_00002','doc_ocs_134_2025',pages([1])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA., filial com sede na Rua do Passeio, 38 – Torre 2 - 15º Andar - Sala 1560 – Centro, Rio de Janeiro – RJ – 20021-290, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0002-40, juntamente com a respectiva matriz, com sede na Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 – Cidade Monções – São Paulo – SP– 04571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0001-60, doravante denominadas simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 002/2025 - BNDES, autorizado em 14/01/2025, por intermédio da IP ATI/DESET nº 01/2025, de 03/01/2025, conforme previsão orçamentária sob as rubricas: n° 20000163, Conta Contábil nº 1750100071, centro de custo nº BN30005000 – ATI DESET (Equipamento de comunicação); n° 3010701, Conta Contábil nº 3101300005, centro de custo nº BN00004000 – CC TI1 (Suporte); n° 3010701, Conta Contábil nº 3101700040, centro de custo nº BN00004000 – CC TI1 (Implantação, instalação e treinamento), observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c134_2025_main_00003','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA., filial com sede na Rua do Passeio, 38 – Torre 2 - 15º Andar - Sala 1560 – Centro, Rio de Janeiro – RJ – 20021-290, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0002-40, juntamente com a respectiva matriz, com sede na Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 – Cidade Monções – São Paulo – SP– 04571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0001-60, doravante denominadas simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 002/2025 - BNDES, autorizado em 14/01/2025, por intermédio da IP ATI/DESET nº 01/2025, de 03/01/2025, conforme previsão orçamentária sob as rubricas: n° 20000163, Conta Contábil nº 1750100071, centro de custo nº BN30005000 – ATI DESET (Equipamento de comunicação); n° 3010701, Conta Contábil nº 3101300005, centro de custo nº BN00004000 – CC TI1 (Suporte); n° 3010701, Conta Contábil nº 3101700040, centro de custo nº BN00004000 – CC TI1 (Implantação, instalação e treinamento), observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_134_2025',3,pages([1])).
contract_provenance('c134_2025_main_00003','doc_ocs_134_2025',paragraphs([3])).
contract_provenance_page('c134_2025_main_00003','doc_ocs_134_2025',pages([1])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c134_2025_main_00004','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_134_2025',4,pages([2])).
contract_provenance('c134_2025_main_00004','doc_ocs_134_2025',paragraphs([4])).
contract_provenance_page('c134_2025_main_00004','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de: i. Até 6 (seis) meses, contados da assinatura do Contrato, para a entrega dos equipamentos e execução dos serviços de treinamento, instalação e migração, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos; e ii. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN.').
clause_of('c134_2025_main_00005','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de: i. Até 6 (seis) meses, contados da assinatura do Contrato, para a entrega dos equipamentos e execução dos serviços de treinamento, instalação e migração, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos; e ii. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN.').
contract_source_location('doc_ocs_134_2025',5,pages([2])).
contract_provenance('c134_2025_main_00005','doc_ocs_134_2025',paragraphs([5])).
contract_provenance_page('c134_2025_main_00005','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c134_2025_main_00006','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_134_2025',6,pages([2])).
contract_provenance('c134_2025_main_00006','doc_ocs_134_2025',paragraphs([6])).
contract_provenance_page('c134_2025_main_00006','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c134_2025_main_00007','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_134_2025',7,pages([2])).
contract_provenance('c134_2025_main_00007','doc_ocs_134_2025',paragraphs([7])).
contract_provenance_page('c134_2025_main_00007','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c134_2025_main_00008','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_134_2025',8,pages([2])).
contract_provenance('c134_2025_main_00008','doc_ocs_134_2025',paragraphs([8])).
contract_provenance_page('c134_2025_main_00008','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na').
clause_of('c134_2025_main_00009','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato e/ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na').
contract_source_location('doc_ocs_134_2025',9,pages([3])).
contract_provenance('c134_2025_main_00009','doc_ocs_134_2025',paragraphs([9])).
contract_provenance_page('c134_2025_main_00009','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00010','Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
clause_of('c134_2025_main_00010','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',10,'Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_134_2025',10,pages([3])).
contract_provenance('c134_2025_main_00010','doc_ocs_134_2025',paragraphs([10])).
contract_provenance_page('c134_2025_main_00010','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00011','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 5.926.890,00 (cinco milhões, novecentos e vinte e seis mil, oitocentos e noventa reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c134_2025_main_00011','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',11,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 5.926.890,00 (cinco milhões, novecentos e vinte e seis mil, oitocentos e noventa reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_134_2025',11,pages([3])).
contract_provenance('c134_2025_main_00011','doc_ocs_134_2025',paragraphs([11])).
contract_provenance_page('c134_2025_main_00011','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c134_2025_main_00012','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_134_2025',12,pages([3])).
contract_provenance('c134_2025_main_00012','doc_ocs_134_2025',paragraphs([12])).
contract_provenance_page('c134_2025_main_00012','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c134_2025_main_00013','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_134_2025',13,pages([3])).
contract_provenance('c134_2025_main_00013','doc_ocs_134_2025',paragraphs([13])).
contract_provenance_page('c134_2025_main_00013','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00014','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c134_2025_main_00014','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',14,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_134_2025',14,pages([3])).
contract_provenance('c134_2025_main_00014','doc_ocs_134_2025',paragraphs([14])).
contract_provenance_page('c134_2025_main_00014','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c134_2025_main_00015','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_134_2025',15,pages([3])).
contract_provenance('c134_2025_main_00015','doc_ocs_134_2025',paragraphs([15])).
contract_provenance_page('c134_2025_main_00015','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00016','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do').
clause_of('c134_2025_main_00016','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',16,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do').
contract_source_location('doc_ocs_134_2025',16,pages([3])).
contract_provenance('c134_2025_main_00016','doc_ocs_134_2025',paragraphs([16])).
contract_provenance_page('c134_2025_main_00016','doc_ocs_134_2025',pages([3])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00017','CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c134_2025_main_00017','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',17,'CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_134_2025',17,pages([4])).
contract_provenance('c134_2025_main_00017','doc_ocs_134_2025',paragraphs([17])).
contract_provenance_page('c134_2025_main_00017','doc_ocs_134_2025',pages([4])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00018','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c134_2025_main_00018','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',18,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_134_2025',18,pages([4])).
contract_provenance('c134_2025_main_00018','doc_ocs_134_2025',paragraphs([18])).
contract_provenance_page('c134_2025_main_00018','doc_ocs_134_2025',pages([4])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c134_2025_main_00019','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',19,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_134_2025',19,pages([4])).
contract_provenance('c134_2025_main_00019','doc_ocs_134_2025',paragraphs([19])).
contract_provenance_page('c134_2025_main_00019','doc_ocs_134_2025',pages([4])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c134_2025_main_00020','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_134_2025',20,pages([4])).
contract_provenance('c134_2025_main_00020','doc_ocs_134_2025',paragraphs([20])).
contract_provenance_page('c134_2025_main_00020','doc_ocs_134_2025',pages([4])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c134_2025_main_00021','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_134_2025',21,pages([4])).
contract_provenance('c134_2025_main_00021','doc_ocs_134_2025',paragraphs([21])).
contract_provenance_page('c134_2025_main_00021','doc_ocs_134_2025',pages([4])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c134_2025_main_00022','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_134_2025',22,pages([5])).
contract_provenance('c134_2025_main_00022','doc_ocs_134_2025',paragraphs([22])).
contract_provenance_page('c134_2025_main_00022','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Em se tratando de Consórcio, a sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula.').
clause_of('c134_2025_main_00023','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Em se tratando de Consórcio, a sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula.').
contract_source_location('doc_ocs_134_2025',23,pages([5])).
contract_provenance('c134_2025_main_00023','doc_ocs_134_2025',paragraphs([23])).
contract_provenance_page('c134_2025_main_00023','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c134_2025_main_00024','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_134_2025',24,pages([5])).
contract_provenance('c134_2025_main_00024','doc_ocs_134_2025',paragraphs([24])).
contract_provenance_page('c134_2025_main_00024','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c134_2025_main_00025','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_134_2025',25,pages([5])).
contract_provenance('c134_2025_main_00025','doc_ocs_134_2025',paragraphs([25])).
contract_provenance_page('c134_2025_main_00025','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c134_2025_main_00026','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_134_2025',26,pages([5])).
contract_provenance('c134_2025_main_00026','doc_ocs_134_2025',paragraphs([26])).
contract_provenance_page('c134_2025_main_00026','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c134_2025_main_00027','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_134_2025',27,pages([5])).
contract_provenance('c134_2025_main_00027','doc_ocs_134_2025',paragraphs([27])).
contract_provenance_page('c134_2025_main_00027','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c134_2025_main_00028','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_134_2025',28,pages([5])).
contract_provenance('c134_2025_main_00028','doc_ocs_134_2025',paragraphs([28])).
contract_provenance_page('c134_2025_main_00028','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c134_2025_main_00029','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_134_2025',29,pages([5])).
contract_provenance('c134_2025_main_00029','doc_ocs_134_2025',paragraphs([29])).
contract_provenance_page('c134_2025_main_00029','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c134_2025_main_00030','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_134_2025',30,pages([5])).
contract_provenance('c134_2025_main_00030','doc_ocs_134_2025',paragraphs([30])).
contract_provenance_page('c134_2025_main_00030','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c134_2025_main_00031','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_134_2025',31,pages([5])).
contract_provenance('c134_2025_main_00031','doc_ocs_134_2025',paragraphs([31])).
contract_provenance_page('c134_2025_main_00031','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c134_2025_main_00032','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_134_2025',32,pages([5])).
contract_provenance('c134_2025_main_00032','doc_ocs_134_2025',paragraphs([32])).
contract_provenance_page('c134_2025_main_00032','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c134_2025_main_00033','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_134_2025',33,pages([5])).
contract_provenance('c134_2025_main_00033','doc_ocs_134_2025',paragraphs([33])).
contract_provenance_page('c134_2025_main_00033','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c134_2025_main_00034','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_134_2025',34,pages([5])).
contract_provenance('c134_2025_main_00034','doc_ocs_134_2025',paragraphs([34])).
contract_provenance_page('c134_2025_main_00034','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c134_2025_main_00035','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_134_2025',35,pages([5])).
contract_provenance('c134_2025_main_00035','doc_ocs_134_2025',paragraphs([35])).
contract_provenance_page('c134_2025_main_00035','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c134_2025_main_00036','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_134_2025',36,pages([5])).
contract_provenance('c134_2025_main_00036','doc_ocs_134_2025',paragraphs([36])).
contract_provenance_page('c134_2025_main_00036','doc_ocs_134_2025',pages([5])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c134_2025_main_00037','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_134_2025',37,pages([6])).
contract_provenance('c134_2025_main_00037','doc_ocs_134_2025',paragraphs([37])).
contract_provenance_page('c134_2025_main_00037','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c134_2025_main_00038','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_134_2025',38,pages([6])).
contract_provenance('c134_2025_main_00038','doc_ocs_134_2025',paragraphs([38])).
contract_provenance_page('c134_2025_main_00038','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c134_2025_main_00039','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_134_2025',39,pages([6])).
contract_provenance('c134_2025_main_00039','doc_ocs_134_2025',paragraphs([39])).
contract_provenance_page('c134_2025_main_00039','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c134_2025_main_00040','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_134_2025',40,pages([6])).
contract_provenance('c134_2025_main_00040','doc_ocs_134_2025',paragraphs([40])).
contract_provenance_page('c134_2025_main_00040','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c134_2025_main_00041','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_134_2025',41,pages([6])).
contract_provenance('c134_2025_main_00041','doc_ocs_134_2025',paragraphs([41])).
contract_provenance_page('c134_2025_main_00041','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c134_2025_main_00042','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_134_2025',42,pages([6])).
contract_provenance('c134_2025_main_00042','doc_ocs_134_2025',paragraphs([42])).
contract_provenance_page('c134_2025_main_00042','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c134_2025_main_00043','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_134_2025',43,pages([6])).
contract_provenance('c134_2025_main_00043','doc_ocs_134_2025',paragraphs([43])).
contract_provenance_page('c134_2025_main_00043','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c134_2025_main_00044','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',44,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_134_2025',44,pages([6])).
contract_provenance('c134_2025_main_00044','doc_ocs_134_2025',paragraphs([44])).
contract_provenance_page('c134_2025_main_00044','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c134_2025_main_00045','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',45,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_134_2025',45,pages([6])).
contract_provenance('c134_2025_main_00045','doc_ocs_134_2025',paragraphs([45])).
contract_provenance_page('c134_2025_main_00045','doc_ocs_134_2025',pages([6])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c134_2025_main_00046','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',46,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_134_2025',46,pages([7])).
contract_provenance('c134_2025_main_00046','doc_ocs_134_2025',paragraphs([46])).
contract_provenance_page('c134_2025_main_00046','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c134_2025_main_00047','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',47,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_134_2025',47,pages([7])).
contract_provenance('c134_2025_main_00047','doc_ocs_134_2025',paragraphs([47])).
contract_provenance_page('c134_2025_main_00047','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c134_2025_main_00048','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_134_2025',48,pages([7])).
contract_provenance('c134_2025_main_00048','doc_ocs_134_2025',paragraphs([48])).
contract_provenance_page('c134_2025_main_00048','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c134_2025_main_00049','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_134_2025',49,pages([7])).
contract_provenance('c134_2025_main_00049','doc_ocs_134_2025',paragraphs([49])).
contract_provenance_page('c134_2025_main_00049','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c134_2025_main_00050','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_134_2025',50,pages([7])).
contract_provenance('c134_2025_main_00050','doc_ocs_134_2025',paragraphs([50])).
contract_provenance_page('c134_2025_main_00050','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c134_2025_main_00051','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_134_2025',51,pages([7])).
contract_provenance('c134_2025_main_00051','doc_ocs_134_2025',paragraphs([51])).
contract_provenance_page('c134_2025_main_00051','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c134_2025_main_00052','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_134_2025',52,pages([7])).
contract_provenance('c134_2025_main_00052','doc_ocs_134_2025',paragraphs([52])).
contract_provenance_page('c134_2025_main_00052','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia').
clause_of('c134_2025_main_00053','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia').
contract_source_location('doc_ocs_134_2025',53,pages([7])).
contract_provenance('c134_2025_main_00053','doc_ocs_134_2025',paragraphs([53])).
contract_provenance_page('c134_2025_main_00053','doc_ocs_134_2025',pages([7])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','20/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c134_2025_main_00054','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','20/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_134_2025',54,pages([8])).
contract_provenance('c134_2025_main_00054','doc_ocs_134_2025',paragraphs([54])).
contract_provenance_page('c134_2025_main_00054','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c134_2025_main_00055','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_134_2025',55,pages([8])).
contract_provenance('c134_2025_main_00055','doc_ocs_134_2025',paragraphs([55])).
contract_provenance_page('c134_2025_main_00055','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c134_2025_main_00056','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_134_2025',56,pages([8])).
contract_provenance('c134_2025_main_00056','doc_ocs_134_2025',paragraphs([56])).
contract_provenance_page('c134_2025_main_00056','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c134_2025_main_00057','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_134_2025',57,pages([8])).
contract_provenance('c134_2025_main_00057','doc_ocs_134_2025',paragraphs([57])).
contract_provenance_page('c134_2025_main_00057','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c134_2025_main_00058','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_134_2025',58,pages([8])).
contract_provenance('c134_2025_main_00058','doc_ocs_134_2025',paragraphs([58])).
contract_provenance_page('c134_2025_main_00058','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c134_2025_main_00059','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_134_2025',59,pages([8])).
contract_provenance('c134_2025_main_00059','doc_ocs_134_2025',paragraphs([59])).
contract_provenance_page('c134_2025_main_00059','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c134_2025_main_00060','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_134_2025',60,pages([8])).
contract_provenance('c134_2025_main_00060','doc_ocs_134_2025',paragraphs([60])).
contract_provenance_page('c134_2025_main_00060','doc_ocs_134_2025',pages([8])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c134_2025_main_00061','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_134_2025',61,pages([9])).
contract_provenance('c134_2025_main_00061','doc_ocs_134_2025',paragraphs([61])).
contract_provenance_page('c134_2025_main_00061','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c134_2025_main_00062','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_134_2025',62,pages([9])).
contract_provenance('c134_2025_main_00062','doc_ocs_134_2025',paragraphs([62])).
contract_provenance_page('c134_2025_main_00062','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c134_2025_main_00063','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_134_2025',63,pages([9])).
contract_provenance('c134_2025_main_00063','doc_ocs_134_2025',paragraphs([63])).
contract_provenance_page('c134_2025_main_00063','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c134_2025_main_00064','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_134_2025',64,pages([9])).
contract_provenance('c134_2025_main_00064','doc_ocs_134_2025',paragraphs([64])).
contract_provenance_page('c134_2025_main_00064','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00065','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c134_2025_main_00065','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',65,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_134_2025',65,pages([9])).
contract_provenance('c134_2025_main_00065','doc_ocs_134_2025',paragraphs([65])).
contract_provenance_page('c134_2025_main_00065','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00066','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c134_2025_main_00066','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',66,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_134_2025',66,pages([9])).
contract_provenance('c134_2025_main_00066','doc_ocs_134_2025',paragraphs([66])).
contract_provenance_page('c134_2025_main_00066','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00067','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c134_2025_main_00067','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',67,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_134_2025',67,pages([9])).
contract_provenance('c134_2025_main_00067','doc_ocs_134_2025',paragraphs([67])).
contract_provenance_page('c134_2025_main_00067','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 296.344,50 (duzentos e noventa e seis mil, trezentos e quarenta e quatro').
clause_of('c134_2025_main_00068','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 296.344,50 (duzentos e noventa e seis mil, trezentos e quarenta e quatro').
contract_source_location('doc_ocs_134_2025',68,pages([9])).
contract_provenance('c134_2025_main_00068','doc_ocs_134_2025',paragraphs([68])).
contract_provenance_page('c134_2025_main_00068','doc_ocs_134_2025',pages([9])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','reais e cinquenta centavos, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c134_2025_main_00069','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','reais e cinquenta centavos, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_134_2025',69,pages([10])).
contract_provenance('c134_2025_main_00069','doc_ocs_134_2025',paragraphs([69])).
contract_provenance_page('c134_2025_main_00069','doc_ocs_134_2025',pages([10])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c134_2025_main_00070','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_134_2025',70,pages([10])).
contract_provenance('c134_2025_main_00070','doc_ocs_134_2025',paragraphs([70])).
contract_provenance_page('c134_2025_main_00070','doc_ocs_134_2025',pages([10])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c134_2025_main_00071','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_134_2025',71,pages([10])).
contract_provenance('c134_2025_main_00071','doc_ocs_134_2025',paragraphs([71])).
contract_provenance_page('c134_2025_main_00071','doc_ocs_134_2025',pages([10])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c134_2025_main_00072','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_134_2025',72,pages([10])).
contract_provenance('c134_2025_main_00072','doc_ocs_134_2025',paragraphs([72])).
contract_provenance_page('c134_2025_main_00072','doc_ocs_134_2025',pages([10])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c134_2025_main_00073','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_134_2025',73,pages([10])).
contract_provenance('c134_2025_main_00073','doc_ocs_134_2025',paragraphs([73])).
contract_provenance_page('c134_2025_main_00073','doc_ocs_134_2025',pages([10])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c134_2025_main_00074','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2025',74,pages([11])).
contract_provenance('c134_2025_main_00074','doc_ocs_134_2025',paragraphs([74])).
contract_provenance_page('c134_2025_main_00074','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c134_2025_main_00075','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_134_2025',75,pages([11])).
contract_provenance('c134_2025_main_00075','doc_ocs_134_2025',paragraphs([75])).
contract_provenance_page('c134_2025_main_00075','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c134_2025_main_00076','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_134_2025',76,pages([11])).
contract_provenance('c134_2025_main_00076','doc_ocs_134_2025',paragraphs([76])).
contract_provenance_page('c134_2025_main_00076','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c134_2025_main_00077','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_134_2025',77,pages([11])).
contract_provenance('c134_2025_main_00077','doc_ocs_134_2025',paragraphs([77])).
contract_provenance_page('c134_2025_main_00077','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c134_2025_main_00078','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_134_2025',78,pages([11])).
contract_provenance('c134_2025_main_00078','doc_ocs_134_2025',paragraphs([78])).
contract_provenance_page('c134_2025_main_00078','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c134_2025_main_00079','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_134_2025',79,pages([11])).
contract_provenance('c134_2025_main_00079','doc_ocs_134_2025',paragraphs([79])).
contract_provenance_page('c134_2025_main_00079','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c134_2025_main_00080','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_134_2025',80,pages([11])).
contract_provenance('c134_2025_main_00080','doc_ocs_134_2025',paragraphs([80])).
contract_provenance_page('c134_2025_main_00080','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c134_2025_main_00081','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_134_2025',81,pages([11])).
contract_provenance('c134_2025_main_00081','doc_ocs_134_2025',paragraphs([81])).
contract_provenance_page('c134_2025_main_00081','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c134_2025_main_00082','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_134_2025',82,pages([11])).
contract_provenance('c134_2025_main_00082','doc_ocs_134_2025',paragraphs([82])).
contract_provenance_page('c134_2025_main_00082','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c134_2025_main_00083','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_134_2025',83,pages([11])).
contract_provenance('c134_2025_main_00083','doc_ocs_134_2025',paragraphs([83])).
contract_provenance_page('c134_2025_main_00083','doc_ocs_134_2025',pages([11])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c134_2025_main_00084','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_134_2025',84,pages([12])).
contract_provenance('c134_2025_main_00084','doc_ocs_134_2025',paragraphs([84])).
contract_provenance_page('c134_2025_main_00084','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c134_2025_main_00085','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_134_2025',85,pages([12])).
contract_provenance('c134_2025_main_00085','doc_ocs_134_2025',paragraphs([85])).
contract_provenance_page('c134_2025_main_00085','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Oitavo No caso de Consórcio, somente será aceita uma única garantia.').
clause_of('c134_2025_main_00086','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Oitavo No caso de Consórcio, somente será aceita uma única garantia.').
contract_source_location('doc_ocs_134_2025',86,pages([12])).
contract_provenance('c134_2025_main_00086','doc_ocs_134_2025',paragraphs([86])).
contract_provenance_page('c134_2025_main_00086','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c134_2025_main_00087','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_134_2025',87,pages([12])).
contract_provenance('c134_2025_main_00087','doc_ocs_134_2025',paragraphs([87])).
contract_provenance_page('c134_2025_main_00087','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c134_2025_main_00088','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_134_2025',88,pages([12])).
contract_provenance('c134_2025_main_00088','doc_ocs_134_2025',paragraphs([88])).
contract_provenance_page('c134_2025_main_00088','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição, a si ou a qualquer consorciada, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c134_2025_main_00089','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição, a si ou a qualquer consorciada, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_134_2025',89,pages([12])).
contract_provenance('c134_2025_main_00089','doc_ocs_134_2025',paragraphs([89])).
contract_provenance_page('c134_2025_main_00089','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c134_2025_main_00090','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_134_2025',90,pages([12])).
contract_provenance('c134_2025_main_00090','doc_ocs_134_2025',paragraphs([90])).
contract_provenance_page('c134_2025_main_00090','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c134_2025_main_00091','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_134_2025',91,pages([12])).
contract_provenance('c134_2025_main_00091','doc_ocs_134_2025',paragraphs([91])).
contract_provenance_page('c134_2025_main_00091','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c134_2025_main_00092','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_134_2025',92,pages([12])).
contract_provenance('c134_2025_main_00092','doc_ocs_134_2025',paragraphs([92])).
contract_provenance_page('c134_2025_main_00092','doc_ocs_134_2025',pages([12])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c134_2025_main_00093','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_134_2025',93,pages([13])).
contract_provenance('c134_2025_main_00093','doc_ocs_134_2025',paragraphs([93])).
contract_provenance_page('c134_2025_main_00093','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c134_2025_main_00094','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_134_2025',94,pages([13])).
contract_provenance('c134_2025_main_00094','doc_ocs_134_2025',paragraphs([94])).
contract_provenance_page('c134_2025_main_00094','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c134_2025_main_00095','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_134_2025',95,pages([13])).
contract_provenance('c134_2025_main_00095','doc_ocs_134_2025',paragraphs([95])).
contract_provenance_page('c134_2025_main_00095','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c134_2025_main_00096','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_134_2025',96,pages([13])).
contract_provenance('c134_2025_main_00096','doc_ocs_134_2025',paragraphs([96])).
contract_provenance_page('c134_2025_main_00096','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c134_2025_main_00097','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_134_2025',97,pages([13])).
contract_provenance('c134_2025_main_00097','doc_ocs_134_2025',paragraphs([97])).
contract_provenance_page('c134_2025_main_00097','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c134_2025_main_00098','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_134_2025',98,pages([13])).
contract_provenance('c134_2025_main_00098','doc_ocs_134_2025',paragraphs([98])).
contract_provenance_page('c134_2025_main_00098','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação ou consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado/consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c134_2025_main_00099','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação ou consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado/consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_134_2025',99,pages([13])).
contract_provenance('c134_2025_main_00099','doc_ocs_134_2025',paragraphs([99])).
contract_provenance_page('c134_2025_main_00099','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c134_2025_main_00100','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
contract_source_location('doc_ocs_134_2025',100,pages([13])).
contract_provenance('c134_2025_main_00100','doc_ocs_134_2025',paragraphs([100])).
contract_provenance_page('c134_2025_main_00100','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c134_2025_main_00101','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_134_2025',101,pages([14])).
contract_provenance('c134_2025_main_00101','doc_ocs_134_2025',paragraphs([101])).
contract_provenance_page('c134_2025_main_00101','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c134_2025_main_00102','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_134_2025',102,pages([14])).
contract_provenance('c134_2025_main_00102','doc_ocs_134_2025',paragraphs([102])).
contract_provenance_page('c134_2025_main_00102','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c134_2025_main_00103','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_134_2025',103,pages([14])).
contract_provenance('c134_2025_main_00103','doc_ocs_134_2025',paragraphs([103])).
contract_provenance_page('c134_2025_main_00103','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c134_2025_main_00104','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_134_2025',104,pages([14])).
contract_provenance('c134_2025_main_00104','doc_ocs_134_2025',paragraphs([104])).
contract_provenance_page('c134_2025_main_00104','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c134_2025_main_00105','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_134_2025',105,pages([14])).
contract_provenance('c134_2025_main_00105','doc_ocs_134_2025',paragraphs([105])).
contract_provenance_page('c134_2025_main_00105','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c134_2025_main_00106','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_134_2025',106,pages([14])).
contract_provenance('c134_2025_main_00106','doc_ocs_134_2025',paragraphs([106])).
contract_provenance_page('c134_2025_main_00106','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c134_2025_main_00107','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_134_2025',107,pages([14])).
contract_provenance('c134_2025_main_00107','doc_ocs_134_2025',paragraphs([107])).
contract_provenance_page('c134_2025_main_00107','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c134_2025_main_00108','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_134_2025',108,pages([14])).
contract_provenance('c134_2025_main_00108','doc_ocs_134_2025',paragraphs([108])).
contract_provenance_page('c134_2025_main_00108','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores,').
clause_of('c134_2025_main_00109','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores,').
contract_source_location('doc_ocs_134_2025',109,pages([14])).
contract_provenance('c134_2025_main_00109','doc_ocs_134_2025',paragraphs([109])).
contract_provenance_page('c134_2025_main_00109','doc_ocs_134_2025',pages([14])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c134_2025_main_00110','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_134_2025',110,pages([15])).
contract_provenance('c134_2025_main_00110','doc_ocs_134_2025',paragraphs([110])).
contract_provenance_page('c134_2025_main_00110','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c134_2025_main_00111','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_134_2025',111,pages([15])).
contract_provenance('c134_2025_main_00111','doc_ocs_134_2025',paragraphs([111])).
contract_provenance_page('c134_2025_main_00111','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c134_2025_main_00112','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_134_2025',112,pages([15])).
contract_provenance('c134_2025_main_00112','doc_ocs_134_2025',paragraphs([112])).
contract_provenance_page('c134_2025_main_00112','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c134_2025_main_00113','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_134_2025',113,pages([15])).
contract_provenance('c134_2025_main_00113','doc_ocs_134_2025',paragraphs([113])).
contract_provenance_page('c134_2025_main_00113','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c134_2025_main_00114','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_134_2025',114,pages([15])).
contract_provenance('c134_2025_main_00114','doc_ocs_134_2025',paragraphs([114])).
contract_provenance_page('c134_2025_main_00114','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00115','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c134_2025_main_00115','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',115,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_134_2025',115,pages([15])).
contract_provenance('c134_2025_main_00115','doc_ocs_134_2025',paragraphs([115])).
contract_provenance_page('c134_2025_main_00115','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00116','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c134_2025_main_00116','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',116,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_134_2025',116,pages([15])).
contract_provenance('c134_2025_main_00116','doc_ocs_134_2025',paragraphs([116])).
contract_provenance_page('c134_2025_main_00116','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c134_2025_main_00117','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',117,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_134_2025',117,pages([15])).
contract_provenance('c134_2025_main_00117','doc_ocs_134_2025',paragraphs([117])).
contract_provenance_page('c134_2025_main_00117','doc_ocs_134_2025',pages([15])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c134_2025_main_00118','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',118,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_134_2025',118,pages([16])).
contract_provenance('c134_2025_main_00118','doc_ocs_134_2025',paragraphs([118])).
contract_provenance_page('c134_2025_main_00118','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c134_2025_main_00119','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_134_2025',119,pages([16])).
contract_provenance('c134_2025_main_00119','doc_ocs_134_2025',paragraphs([119])).
contract_provenance_page('c134_2025_main_00119','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, quando solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c134_2025_main_00120','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, quando solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_134_2025',120,pages([16])).
contract_provenance('c134_2025_main_00120','doc_ocs_134_2025',paragraphs([120])).
contract_provenance_page('c134_2025_main_00120','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c134_2025_main_00121','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_134_2025',121,pages([16])).
contract_provenance('c134_2025_main_00121','doc_ocs_134_2025',paragraphs([121])).
contract_provenance_page('c134_2025_main_00121','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c134_2025_main_00122','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',122,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_134_2025',122,pages([16])).
contract_provenance('c134_2025_main_00122','doc_ocs_134_2025',paragraphs([122])).
contract_provenance_page('c134_2025_main_00122','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00123','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c134_2025_main_00123','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',123,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_134_2025',123,pages([17])).
contract_provenance('c134_2025_main_00123','doc_ocs_134_2025',paragraphs([123])).
contract_provenance_page('c134_2025_main_00123','doc_ocs_134_2025',pages([17])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c134_2025_main_00124','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',124,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_134_2025',124,pages([18])).
contract_provenance('c134_2025_main_00124','doc_ocs_134_2025',paragraphs([124])).
contract_provenance_page('c134_2025_main_00124','doc_ocs_134_2025',pages([18])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c134_2025_main_00125','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',125,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_134_2025',125,pages([18])).
contract_provenance('c134_2025_main_00125','doc_ocs_134_2025',paragraphs([125])).
contract_provenance_page('c134_2025_main_00125','doc_ocs_134_2025',pages([18])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
clause_of('c134_2025_main_00126','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
contract_source_location('doc_ocs_134_2025',126,pages([18])).
contract_provenance('c134_2025_main_00126','doc_ocs_134_2025',paragraphs([126])).
contract_provenance_page('c134_2025_main_00126','doc_ocs_134_2025',pages([18])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c134_2025_main_00127','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_134_2025',127,pages([19])).
contract_provenance('c134_2025_main_00127','doc_ocs_134_2025',paragraphs([127])).
contract_provenance_page('c134_2025_main_00127','doc_ocs_134_2025',pages([19])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c134_2025_main_00128','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_134_2025',128,pages([19])).
contract_provenance('c134_2025_main_00128','doc_ocs_134_2025',paragraphs([128])).
contract_provenance_page('c134_2025_main_00128','doc_ocs_134_2025',pages([19])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c134_2025_main_00129','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_134_2025',129,pages([19])).
contract_provenance('c134_2025_main_00129','doc_ocs_134_2025',paragraphs([129])).
contract_provenance_page('c134_2025_main_00129','doc_ocs_134_2025',pages([19])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c134_2025_main_00130','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_134_2025',130,pages([19])).
contract_provenance('c134_2025_main_00130','doc_ocs_134_2025',paragraphs([130])).
contract_provenance_page('c134_2025_main_00130','doc_ocs_134_2025',pages([19])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c134_2025_main_00131','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_134_2025',131,pages([19])).
contract_provenance('c134_2025_main_00131','doc_ocs_134_2025',paragraphs([131])).
contract_provenance_page('c134_2025_main_00131','doc_ocs_134_2025',pages([19])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00132','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c134_2025_main_00132','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',132,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_134_2025',132,pages([20])).
contract_provenance('c134_2025_main_00132','doc_ocs_134_2025',paragraphs([132])).
contract_provenance_page('c134_2025_main_00132','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00133','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c134_2025_main_00133','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',133,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_134_2025',133,pages([20])).
contract_provenance('c134_2025_main_00133','doc_ocs_134_2025',paragraphs([133])).
contract_provenance_page('c134_2025_main_00133','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00134','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c134_2025_main_00134','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',134,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_134_2025',134,pages([20])).
contract_provenance('c134_2025_main_00134','doc_ocs_134_2025',paragraphs([134])).
contract_provenance_page('c134_2025_main_00134','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00135','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
clause_of('c134_2025_main_00135','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',135,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
contract_source_location('doc_ocs_134_2025',135,pages([20])).
contract_provenance('c134_2025_main_00135','doc_ocs_134_2025',paragraphs([135])).
contract_provenance_page('c134_2025_main_00135','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c134_2025_main_00136','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',136,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_134_2025',136,pages([20])).
contract_provenance('c134_2025_main_00136','doc_ocs_134_2025',paragraphs([136])).
contract_provenance_page('c134_2025_main_00136','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c134_2025_main_00137','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_134_2025',137,pages([20])).
contract_provenance('c134_2025_main_00137','doc_ocs_134_2025',paragraphs([137])).
contract_provenance_page('c134_2025_main_00137','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c134_2025_main_00138','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_134_2025',138,pages([20])).
contract_provenance('c134_2025_main_00138','doc_ocs_134_2025',paragraphs([138])).
contract_provenance_page('c134_2025_main_00138','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c134_2025_main_00139','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_134_2025',139,pages([20])).
contract_provenance('c134_2025_main_00139','doc_ocs_134_2025',paragraphs([139])).
contract_provenance_page('c134_2025_main_00139','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c134_2025_main_00140','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_134_2025',140,pages([20])).
contract_provenance('c134_2025_main_00140','doc_ocs_134_2025',paragraphs([140])).
contract_provenance_page('c134_2025_main_00140','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c134_2025_main_00141','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_134_2025',141,pages([20])).
contract_provenance('c134_2025_main_00141','doc_ocs_134_2025',paragraphs([141])).
contract_provenance_page('c134_2025_main_00141','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00142','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
clause_of('c134_2025_main_00142','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',142,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
contract_source_location('doc_ocs_134_2025',142,pages([20])).
contract_provenance('c134_2025_main_00142','doc_ocs_134_2025',paragraphs([142])).
contract_provenance_page('c134_2025_main_00142','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00143','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c134_2025_main_00143','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',143,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_134_2025',143,pages([21])).
contract_provenance('c134_2025_main_00143','doc_ocs_134_2025',paragraphs([143])).
contract_provenance_page('c134_2025_main_00143','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00144','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c134_2025_main_00144','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',144,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_134_2025',144,pages([21])).
contract_provenance('c134_2025_main_00144','doc_ocs_134_2025',paragraphs([144])).
contract_provenance_page('c134_2025_main_00144','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00145','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c134_2025_main_00145','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',145,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_134_2025',145,pages([21])).
contract_provenance('c134_2025_main_00145','doc_ocs_134_2025',paragraphs([145])).
contract_provenance_page('c134_2025_main_00145','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00146','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c134_2025_main_00146','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',146,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_134_2025',146,pages([21])).
contract_provenance('c134_2025_main_00146','doc_ocs_134_2025',paragraphs([146])).
contract_provenance_page('c134_2025_main_00146','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00147','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c134_2025_main_00147','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',147,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_134_2025',147,pages([21])).
contract_provenance('c134_2025_main_00147','doc_ocs_134_2025',paragraphs([147])).
contract_provenance_page('c134_2025_main_00147','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00148','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c134_2025_main_00148','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',148,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_134_2025',148,pages([21])).
contract_provenance('c134_2025_main_00148','doc_ocs_134_2025',paragraphs([148])).
contract_provenance_page('c134_2025_main_00148','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00149','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c134_2025_main_00149','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',149,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_134_2025',149,pages([21])).
contract_provenance('c134_2025_main_00149','doc_ocs_134_2025',paragraphs([149])).
contract_provenance_page('c134_2025_main_00149','doc_ocs_134_2025',pages([21])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00150','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c134_2025_main_00150','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',150,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_134_2025',150,pages([22])).
contract_provenance('c134_2025_main_00150','doc_ocs_134_2025',paragraphs([150])).
contract_provenance_page('c134_2025_main_00150','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, observado o disposto no Termo de Referência – Anexo I deste Contrato, condicionada aos seguintes requisitos:').
clause_of('c134_2025_main_00151','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, observado o disposto no Termo de Referência – Anexo I deste Contrato, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_134_2025',151,pages([22])).
contract_provenance('c134_2025_main_00151','doc_ocs_134_2025',paragraphs([151])).
contract_provenance_page('c134_2025_main_00151','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c134_2025_main_00152','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',152,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_134_2025',152,pages([22])).
contract_provenance('c134_2025_main_00152','doc_ocs_134_2025',paragraphs([152])).
contract_provenance_page('c134_2025_main_00152','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c134_2025_main_00153','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_134_2025',153,pages([22])).
contract_provenance('c134_2025_main_00153','doc_ocs_134_2025',paragraphs([153])).
contract_provenance_page('c134_2025_main_00153','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00154','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c134_2025_main_00154','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',154,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_134_2025',154,pages([22])).
contract_provenance('c134_2025_main_00154','doc_ocs_134_2025',paragraphs([154])).
contract_provenance_page('c134_2025_main_00154','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00155','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c134_2025_main_00155','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',155,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_134_2025',155,pages([22])).
contract_provenance('c134_2025_main_00155','doc_ocs_134_2025',paragraphs([155])).
contract_provenance_page('c134_2025_main_00155','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00156','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c134_2025_main_00156','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',156,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_134_2025',156,pages([22])).
contract_provenance('c134_2025_main_00156','doc_ocs_134_2025',paragraphs([156])).
contract_provenance_page('c134_2025_main_00156','doc_ocs_134_2025',pages([22])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c134_2025_main_00157','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_134_2025',157,pages([23])).
contract_provenance('c134_2025_main_00157','doc_ocs_134_2025',paragraphs([157])).
contract_provenance_page('c134_2025_main_00157','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c134_2025_main_00158','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_134_2025',158,pages([23])).
contract_provenance('c134_2025_main_00158','doc_ocs_134_2025',paragraphs([158])).
contract_provenance_page('c134_2025_main_00158','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c134_2025_main_00159','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_134_2025',159,pages([23])).
contract_provenance('c134_2025_main_00159','doc_ocs_134_2025',paragraphs([159])).
contract_provenance_page('c134_2025_main_00159','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c134_2025_main_00160','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_134_2025',160,pages([23])).
contract_provenance('c134_2025_main_00160','doc_ocs_134_2025',paragraphs([160])).
contract_provenance_page('c134_2025_main_00160','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c134_2025_main_00161','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2025',161,pages([23])).
contract_provenance('c134_2025_main_00161','doc_ocs_134_2025',paragraphs([161])).
contract_provenance_page('c134_2025_main_00161','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c134_2025_main_00162','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_134_2025',162,pages([23])).
contract_provenance('c134_2025_main_00162','doc_ocs_134_2025',paragraphs([162])).
contract_provenance_page('c134_2025_main_00162','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c134_2025_main_00163','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_134_2025',163,pages([23])).
contract_provenance('c134_2025_main_00163','doc_ocs_134_2025',paragraphs([163])).
contract_provenance_page('c134_2025_main_00163','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c134_2025_main_00164','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_134_2025',164,pages([23])).
contract_provenance('c134_2025_main_00164','doc_ocs_134_2025',paragraphs([164])).
contract_provenance_page('c134_2025_main_00164','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c134_2025_main_00165','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_134_2025',165,pages([23])).
contract_provenance('c134_2025_main_00165','doc_ocs_134_2025',paragraphs([165])).
contract_provenance_page('c134_2025_main_00165','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c134_2025_main_00166','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_134_2025',166,pages([23])).
contract_provenance('c134_2025_main_00166','doc_ocs_134_2025',paragraphs([166])).
contract_provenance_page('c134_2025_main_00166','doc_ocs_134_2025',pages([23])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c134_2025_main_00167','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_134_2025',167,pages([24])).
contract_provenance('c134_2025_main_00167','doc_ocs_134_2025',paragraphs([167])).
contract_provenance_page('c134_2025_main_00167','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c134_2025_main_00168','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_134_2025',168,pages([24])).
contract_provenance('c134_2025_main_00168','doc_ocs_134_2025',paragraphs([168])).
contract_provenance_page('c134_2025_main_00168','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c134_2025_main_00169','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_134_2025',169,pages([24])).
contract_provenance('c134_2025_main_00169','doc_ocs_134_2025',paragraphs([169])).
contract_provenance_page('c134_2025_main_00169','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c134_2025_main_00170','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_134_2025',170,pages([24])).
contract_provenance('c134_2025_main_00170','doc_ocs_134_2025',paragraphs([170])).
contract_provenance_page('c134_2025_main_00170','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c134_2025_main_00171','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_134_2025',171,pages([24])).
contract_provenance('c134_2025_main_00171','doc_ocs_134_2025',paragraphs([171])).
contract_provenance_page('c134_2025_main_00171','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00172','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c134_2025_main_00172','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',172,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_134_2025',172,pages([24])).
contract_provenance('c134_2025_main_00172','doc_ocs_134_2025',paragraphs([172])).
contract_provenance_page('c134_2025_main_00172','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00173','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c134_2025_main_00173','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',173,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_134_2025',173,pages([24])).
contract_provenance('c134_2025_main_00173','doc_ocs_134_2025',paragraphs([173])).
contract_provenance_page('c134_2025_main_00173','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00174','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c134_2025_main_00174','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',174,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_134_2025',174,pages([24])).
contract_provenance('c134_2025_main_00174','doc_ocs_134_2025',paragraphs([174])).
contract_provenance_page('c134_2025_main_00174','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00175','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c134_2025_main_00175','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',175,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_134_2025',175,pages([24])).
contract_provenance('c134_2025_main_00175','doc_ocs_134_2025',paragraphs([175])).
contract_provenance_page('c134_2025_main_00175','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00176','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c134_2025_main_00176','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',176,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_134_2025',176,pages([24])).
contract_provenance('c134_2025_main_00176','doc_ocs_134_2025',paragraphs([176])).
contract_provenance_page('c134_2025_main_00176','doc_ocs_134_2025',pages([24])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00177','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c134_2025_main_00177','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',177,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_134_2025',177,pages([25])).
contract_provenance('c134_2025_main_00177','doc_ocs_134_2025',paragraphs([177])).
contract_provenance_page('c134_2025_main_00177','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c134_2025_main_00178','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_134_2025',178,pages([25])).
contract_provenance('c134_2025_main_00178','doc_ocs_134_2025',paragraphs([178])).
contract_provenance_page('c134_2025_main_00178','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c134_2025_main_00179','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_134_2025',179,pages([25])).
contract_provenance('c134_2025_main_00179','doc_ocs_134_2025',paragraphs([179])).
contract_provenance_page('c134_2025_main_00179','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c134_2025_main_00180','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_134_2025',180,pages([25])).
contract_provenance('c134_2025_main_00180','doc_ocs_134_2025',paragraphs([180])).
contract_provenance_page('c134_2025_main_00180','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c134_2025_main_00181','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_134_2025',181,pages([25])).
contract_provenance('c134_2025_main_00181','doc_ocs_134_2025',paragraphs([181])).
contract_provenance_page('c134_2025_main_00181','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c134_2025_main_00182','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_134_2025',182,pages([25])).
contract_provenance('c134_2025_main_00182','doc_ocs_134_2025',paragraphs([182])).
contract_provenance_page('c134_2025_main_00182','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c134_2025_main_00183','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_134_2025',183,pages([25])).
contract_provenance('c134_2025_main_00183','doc_ocs_134_2025',paragraphs([183])).
contract_provenance_page('c134_2025_main_00183','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c134_2025_main_00184','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_134_2025',184,pages([25])).
contract_provenance('c134_2025_main_00184','doc_ocs_134_2025',paragraphs([184])).
contract_provenance_page('c134_2025_main_00184','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c134_2025_main_00185','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_134_2025',185,pages([25])).
contract_provenance('c134_2025_main_00185','doc_ocs_134_2025',paragraphs([185])).
contract_provenance_page('c134_2025_main_00185','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c134_2025_main_00186','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_134_2025',186,pages([25])).
contract_provenance('c134_2025_main_00186','doc_ocs_134_2025',paragraphs([186])).
contract_provenance_page('c134_2025_main_00186','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c134_2025_main_00187','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_134_2025',187,pages([25])).
contract_provenance('c134_2025_main_00187','doc_ocs_134_2025',paragraphs([187])).
contract_provenance_page('c134_2025_main_00187','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c134_2025_main_00188','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_134_2025',188,pages([25])).
contract_provenance('c134_2025_main_00188','doc_ocs_134_2025',paragraphs([188])).
contract_provenance_page('c134_2025_main_00188','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c134_2025_main_00189','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_134_2025',189,pages([25])).
contract_provenance('c134_2025_main_00189','doc_ocs_134_2025',paragraphs([189])).
contract_provenance_page('c134_2025_main_00189','doc_ocs_134_2025',pages([25])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c134_2025_main_00190','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_134_2025',190,pages([26])).
contract_provenance('c134_2025_main_00190','doc_ocs_134_2025',paragraphs([190])).
contract_provenance_page('c134_2025_main_00190','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c134_2025_main_00191','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_134_2025',191,pages([26])).
contract_provenance('c134_2025_main_00191','doc_ocs_134_2025',paragraphs([191])).
contract_provenance_page('c134_2025_main_00191','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c134_2025_main_00192','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_134_2025',192,pages([26])).
contract_provenance('c134_2025_main_00192','doc_ocs_134_2025',paragraphs([192])).
contract_provenance_page('c134_2025_main_00192','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00193','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c134_2025_main_00193','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',193,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_134_2025',193,pages([26])).
contract_provenance('c134_2025_main_00193','doc_ocs_134_2025',paragraphs([193])).
contract_provenance_page('c134_2025_main_00193','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00194','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c134_2025_main_00194','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',194,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_134_2025',194,pages([26])).
contract_provenance('c134_2025_main_00194','doc_ocs_134_2025',paragraphs([194])).
contract_provenance_page('c134_2025_main_00194','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c134_2025_main_00195','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',195,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_134_2025',195,pages([26])).
contract_provenance('c134_2025_main_00195','doc_ocs_134_2025',paragraphs([195])).
contract_provenance_page('c134_2025_main_00195','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00196','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c134_2025_main_00196','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',196,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_134_2025',196,pages([26])).
contract_provenance('c134_2025_main_00196','doc_ocs_134_2025',paragraphs([196])).
contract_provenance_page('c134_2025_main_00196','doc_ocs_134_2025',pages([26])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00197','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c134_2025_main_00197','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',197,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_134_2025',197,pages([27])).
contract_provenance('c134_2025_main_00197','doc_ocs_134_2025',paragraphs([197])).
contract_provenance_page('c134_2025_main_00197','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00198','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c134_2025_main_00198','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',198,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_134_2025',198,pages([27])).
contract_provenance('c134_2025_main_00198','doc_ocs_134_2025',paragraphs([198])).
contract_provenance_page('c134_2025_main_00198','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00199','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c134_2025_main_00199','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',199,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_134_2025',199,pages([27])).
contract_provenance('c134_2025_main_00199','doc_ocs_134_2025',paragraphs([199])).
contract_provenance_page('c134_2025_main_00199','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00200','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA.').
clause_of('c134_2025_main_00200','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',200,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA.').
contract_source_location('doc_ocs_134_2025',200,pages([27])).
contract_provenance('c134_2025_main_00200','doc_ocs_134_2025',paragraphs([200])).
contract_provenance_page('c134_2025_main_00200','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c134_2025_main_00201','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',201,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_134_2025',201,pages([27])).
contract_provenance('c134_2025_main_00201','doc_ocs_134_2025',paragraphs([201])).
contract_provenance_page('c134_2025_main_00201','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
clause_of('c134_2025_main_00202','contrato_ocs_134_2025').
contract_source_unit('doc_ocs_134_2025',202,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_134_2025',202,pages([27])).
contract_provenance('c134_2025_main_00202','doc_ocs_134_2025',paragraphs([202])).
contract_provenance_page('c134_2025_main_00202','doc_ocs_134_2025',pages([27])).
contract_clause('contrato_ocs_134_2025','c134_2025_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
clause_of('c134_2025_et_00001','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',1,'ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_134_2025',1,'pagina_28').
et_source_location('et_ocs_134_2025',1,pages([28])).
et_specification('et_ocs_134_2025',1,'san_switch_supply_installation_migration_and_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c134_2025_et_00001','et_ocs_134_2025',paragraphs([1])).
et_provenance_page('c134_2025_et_00001','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00001','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00002','ET 1','1. OBJETO').
clause_of('c134_2025_et_00002','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',2,'1. OBJETO').
et_source_item('et_ocs_134_2025',2,'1').
et_source_location('et_ocs_134_2025',2,pages([28])).
et_specification('et_ocs_134_2025',2,'san_switch_supply_installation_migration_and_support','documented_item','1. OBJETO').
et_provenance('c134_2025_et_00002','et_ocs_134_2025',paragraphs([2])).
et_provenance_page('c134_2025_et_00002','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00002','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00003','ET 1.1','1.1. Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, de acordo com as especificações constantes deste documento.').
clause_of('c134_2025_et_00003','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',3,'1.1. Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, de acordo com as especificações constantes deste documento.').
et_source_item('et_ocs_134_2025',3,'1.1').
et_source_location('et_ocs_134_2025',3,pages([28])).
et_specification('et_ocs_134_2025',3,'san_switch_supply_installation_migration_and_support','documented_item','1.1. Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, de acordo com as especificações constantes deste documento.').
et_provenance('c134_2025_et_00003','et_ocs_134_2025',paragraphs([3])).
et_provenance_page('c134_2025_et_00003','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00003','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00004','ET 1.2','1.2. O objeto será composto por um item, conforme detalhamento a seguir:').
clause_of('c134_2025_et_00004','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',4,'1.2. O objeto será composto por um item, conforme detalhamento a seguir:').
et_source_item('et_ocs_134_2025',4,'1.2').
et_source_location('et_ocs_134_2025',4,pages([28])).
et_specification('et_ocs_134_2025',4,'san_switch_supply_installation_migration_and_support','documented_item','1.2. O objeto será composto por um item, conforme detalhamento a seguir:').
et_provenance('c134_2025_et_00004','et_ocs_134_2025',paragraphs([4])).
et_provenance_page('c134_2025_et_00004','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00004','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00005','ET 1.2.1','1.2.1. Item I').
clause_of('c134_2025_et_00005','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',5,'1.2.1. Item I').
et_source_item('et_ocs_134_2025',5,'1.2.1').
et_source_location('et_ocs_134_2025',5,pages([28])).
et_specification('et_ocs_134_2025',5,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1. Item I').
et_provenance('c134_2025_et_00005','et_ocs_134_2025',paragraphs([5])).
et_provenance_page('c134_2025_et_00005','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00005','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00006','ET 1.2.1.1','1.2.1.1. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 192 portas de 32 Gbps cada.').
clause_of('c134_2025_et_00006','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',6,'1.2.1.1. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 192 portas de 32 Gbps cada.').
et_source_item('et_ocs_134_2025',6,'1.2.1.1').
et_source_location('et_ocs_134_2025',6,pages([28])).
et_specification('et_ocs_134_2025',6,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.1. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 192 portas de 32 Gbps cada.').
et_provenance('c134_2025_et_00006','et_ocs_134_2025',paragraphs([6])).
et_provenance_page('c134_2025_et_00006','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00006','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00007','ET 1.2.1.2','1.2.1.2. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 144 portas de 32 Gbps cada.').
clause_of('c134_2025_et_00007','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',7,'1.2.1.2. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 144 portas de 32 Gbps cada.').
et_source_item('et_ocs_134_2025',7,'1.2.1.2').
et_source_location('et_ocs_134_2025',7,pages([28])).
et_specification('et_ocs_134_2025',7,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.2. 02 (dois) comutadores SAN idênticos, do tipo “director”, com capacidade de 144 portas de 32 Gbps cada.').
et_provenance('c134_2025_et_00007','et_ocs_134_2025',paragraphs([7])).
et_provenance_page('c134_2025_et_00007','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00007','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00008','ET 1.2.1.3','1.2.1.3. Licenças de uso dos aplicativos (softwares) para gestão, controle e monitoração da solução dos comutadores SAN.').
clause_of('c134_2025_et_00008','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',8,'1.2.1.3. Licenças de uso dos aplicativos (softwares) para gestão, controle e monitoração da solução dos comutadores SAN.').
et_source_item('et_ocs_134_2025',8,'1.2.1.3').
et_source_location('et_ocs_134_2025',8,pages([28])).
et_specification('et_ocs_134_2025',8,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.3. Licenças de uso dos aplicativos (softwares) para gestão, controle e monitoração da solução dos comutadores SAN.').
et_provenance('c134_2025_et_00008','et_ocs_134_2025',paragraphs([8])).
et_provenance_page('c134_2025_et_00008','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00008','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00009','ET 1.2.1.4','1.2.1.4. Serviço de instalação da solução nos CPDs principal e secundário do BNDES.').
clause_of('c134_2025_et_00009','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',9,'1.2.1.4. Serviço de instalação da solução nos CPDs principal e secundário do BNDES.').
et_source_item('et_ocs_134_2025',9,'1.2.1.4').
et_source_location('et_ocs_134_2025',9,pages([28])).
et_specification('et_ocs_134_2025',9,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.4. Serviço de instalação da solução nos CPDs principal e secundário do BNDES.').
et_provenance('c134_2025_et_00009','et_ocs_134_2025',paragraphs([9])).
et_provenance_page('c134_2025_et_00009','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00009','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00010','ET 1.2.1.5','1.2.1.5. Serviço de treinamento nas tecnologias da solução.').
clause_of('c134_2025_et_00010','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',10,'1.2.1.5. Serviço de treinamento nas tecnologias da solução.').
et_source_item('et_ocs_134_2025',10,'1.2.1.5').
et_source_location('et_ocs_134_2025',10,pages([28])).
et_specification('et_ocs_134_2025',10,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.5. Serviço de treinamento nas tecnologias da solução.').
et_provenance('c134_2025_et_00010','et_ocs_134_2025',paragraphs([10])).
et_provenance_page('c134_2025_et_00010','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00010','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00011','ET 1.2.1.6','1.2.1.6. Serviços de migração para a nova solução fornecida.').
clause_of('c134_2025_et_00011','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',11,'1.2.1.6. Serviços de migração para a nova solução fornecida.').
et_source_item('et_ocs_134_2025',11,'1.2.1.6').
et_source_location('et_ocs_134_2025',11,pages([28])).
et_specification('et_ocs_134_2025',11,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.6. Serviços de migração para a nova solução fornecida.').
et_provenance('c134_2025_et_00011','et_ocs_134_2025',paragraphs([11])).
et_provenance_page('c134_2025_et_00011','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00011','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00012','ET 1.2.1.7','1.2.1.7. Serviço de suporte e assistência técnica por 60 meses para a solução fornecida.').
clause_of('c134_2025_et_00012','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',12,'1.2.1.7. Serviço de suporte e assistência técnica por 60 meses para a solução fornecida.').
et_source_item('et_ocs_134_2025',12,'1.2.1.7').
et_source_location('et_ocs_134_2025',12,pages([28])).
et_specification('et_ocs_134_2025',12,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.7. Serviço de suporte e assistência técnica por 60 meses para a solução fornecida.').
et_provenance('c134_2025_et_00012','et_ocs_134_2025',paragraphs([12])).
et_provenance_page('c134_2025_et_00012','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00012','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00013','ET 1.2.1.8','1.2.1.8. Serviço de manutenção evolutiva.').
clause_of('c134_2025_et_00013','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',13,'1.2.1.8. Serviço de manutenção evolutiva.').
et_source_item('et_ocs_134_2025',13,'1.2.1.8').
et_source_location('et_ocs_134_2025',13,pages([28])).
et_specification('et_ocs_134_2025',13,'san_switch_supply_installation_migration_and_support','documented_item','1.2.1.8. Serviço de manutenção evolutiva.').
et_provenance('c134_2025_et_00013','et_ocs_134_2025',paragraphs([13])).
et_provenance_page('c134_2025_et_00013','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00013','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00014','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c134_2025_et_00014','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',14,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_134_2025',14,'2').
et_source_location('et_ocs_134_2025',14,pages([28])).
et_specification('et_ocs_134_2025',14,'san_switch_supply_installation_migration_and_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c134_2025_et_00014','et_ocs_134_2025',paragraphs([14])).
et_provenance_page('c134_2025_et_00014','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00014','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00015','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
clause_of('c134_2025_et_00015','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',15,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_source_item('et_ocs_134_2025',15,'2.1').
et_source_location('et_ocs_134_2025',15,pages([28])).
et_specification('et_ocs_134_2025',15,'san_switch_supply_installation_migration_and_support','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter secundário do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_provenance('c134_2025_et_00015','et_ocs_134_2025',paragraphs([15])).
et_provenance_page('c134_2025_et_00015','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00015','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00016','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c134_2025_et_00016','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',16,'2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_134_2025',16,'2.2').
et_source_location('et_ocs_134_2025',16,pages([28])).
et_specification('et_ocs_134_2025',16,'san_switch_supply_installation_migration_and_support','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_provenance('c134_2025_et_00016','et_ocs_134_2025',paragraphs([16])).
et_provenance_page('c134_2025_et_00016','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00016','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00017','ET 2.2.1','2.2.1. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço durante a vigência do CONTRATO, devendo ser mantidas as obrigações da').
clause_of('c134_2025_et_00017','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',17,'2.2.1. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço durante a vigência do CONTRATO, devendo ser mantidas as obrigações da').
et_source_item('et_ocs_134_2025',17,'2.2.1').
et_source_location('et_ocs_134_2025',17,pages([28])).
et_specification('et_ocs_134_2025',17,'san_switch_supply_installation_migration_and_support','documented_item','2.2.1. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço durante a vigência do CONTRATO, devendo ser mantidas as obrigações da').
et_provenance('c134_2025_et_00017','et_ocs_134_2025',paragraphs([17])).
et_provenance_page('c134_2025_et_00017','et_ocs_134_2025',pages([28])).
et_clause_scope('c134_2025_et_00017','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00018','ET 2.2.1','CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. O novo endereço estará localizado dentro da região metropolitana do Rio de Janeiro.').
clause_of('c134_2025_et_00018','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',18,'CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. O novo endereço estará localizado dentro da região metropolitana do Rio de Janeiro.').
et_source_item('et_ocs_134_2025',18,'pagina_29').
et_source_location('et_ocs_134_2025',18,pages([29])).
et_specification('et_ocs_134_2025',18,'san_switch_supply_installation_migration_and_support','documented_item','CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. O novo endereço estará localizado dentro da região metropolitana do Rio de Janeiro.').
et_provenance('c134_2025_et_00018','et_ocs_134_2025',paragraphs([18])).
et_provenance_page('c134_2025_et_00018','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00018','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00019','ET 3','3. CONDIÇÕES GERAIS').
clause_of('c134_2025_et_00019','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',19,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_134_2025',19,'3').
et_source_location('et_ocs_134_2025',19,pages([29])).
et_specification('et_ocs_134_2025',19,'san_switch_supply_installation_migration_and_support','documented_item','3. CONDIÇÕES GERAIS').
et_provenance('c134_2025_et_00019','et_ocs_134_2025',paragraphs([19])).
et_provenance_page('c134_2025_et_00019','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00019','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00020','ET 3.1','3.1. Todo o material, equipamentos e softwares, deverão fazer parte da linha de produção do respectivo fabricante na data da sessão de abertura das propostas e no momento da entrega e não devem possuir data de fim de suporte anunciada. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
clause_of('c134_2025_et_00020','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',20,'3.1. Todo o material, equipamentos e softwares, deverão fazer parte da linha de produção do respectivo fabricante na data da sessão de abertura das propostas e no momento da entrega e não devem possuir data de fim de suporte anunciada. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
et_source_item('et_ocs_134_2025',20,'3.1').
et_source_location('et_ocs_134_2025',20,pages([29])).
et_specification('et_ocs_134_2025',20,'san_switch_supply_installation_migration_and_support','documented_item','3.1. Todo o material, equipamentos e softwares, deverão fazer parte da linha de produção do respectivo fabricante na data da sessão de abertura das propostas e no momento da entrega e não devem possuir data de fim de suporte anunciada. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
et_provenance('c134_2025_et_00020','et_ocs_134_2025',paragraphs([20])).
et_provenance_page('c134_2025_et_00020','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00020','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00021','ET 3.2','3.2. Todos os equipamentos fornecidos deverão ser novos e acondicionados em suas embalagens originais de fábrica, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês podendo ser impressos ou em mídia digital.').
clause_of('c134_2025_et_00021','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',21,'3.2. Todos os equipamentos fornecidos deverão ser novos e acondicionados em suas embalagens originais de fábrica, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês podendo ser impressos ou em mídia digital.').
et_source_item('et_ocs_134_2025',21,'3.2').
et_source_location('et_ocs_134_2025',21,pages([29])).
et_specification('et_ocs_134_2025',21,'san_switch_supply_installation_migration_and_support','documented_item','3.2. Todos os equipamentos fornecidos deverão ser novos e acondicionados em suas embalagens originais de fábrica, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês podendo ser impressos ou em mídia digital.').
et_provenance('c134_2025_et_00021','et_ocs_134_2025',paragraphs([21])).
et_provenance_page('c134_2025_et_00021','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00021','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00022','ET 3.3','3.3. Deverão ser fornecidos em conjunto com a solução ofertada, todos os acessórios, softwares, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas especificações.').
clause_of('c134_2025_et_00022','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',22,'3.3. Deverão ser fornecidos em conjunto com a solução ofertada, todos os acessórios, softwares, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas especificações.').
et_source_item('et_ocs_134_2025',22,'3.3').
et_source_location('et_ocs_134_2025',22,pages([29])).
et_specification('et_ocs_134_2025',22,'san_switch_supply_installation_migration_and_support','documented_item','3.3. Deverão ser fornecidos em conjunto com a solução ofertada, todos os acessórios, softwares, licenças de uso e opcionais necessários para atendimento às características definidas no escopo destas especificações.').
et_provenance('c134_2025_et_00022','et_ocs_134_2025',paragraphs([22])).
et_provenance_page('c134_2025_et_00022','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00022','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00023','ET 3.4','3.4. Todos os softwares integrantes da solução ofertada devem ser fornecidos na versão mais nova comercializada na data da abertura das propostas.').
clause_of('c134_2025_et_00023','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',23,'3.4. Todos os softwares integrantes da solução ofertada devem ser fornecidos na versão mais nova comercializada na data da abertura das propostas.').
et_source_item('et_ocs_134_2025',23,'3.4').
et_source_location('et_ocs_134_2025',23,pages([29])).
et_specification('et_ocs_134_2025',23,'san_switch_supply_installation_migration_and_support','documented_item','3.4. Todos os softwares integrantes da solução ofertada devem ser fornecidos na versão mais nova comercializada na data da abertura das propostas.').
et_provenance('c134_2025_et_00023','et_ocs_134_2025',paragraphs([23])).
et_provenance_page('c134_2025_et_00023','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00023','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00024','ET 3.5','3.5. As características técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalente ou superior, desde que compatíveis com os requisitos destas especificações.').
clause_of('c134_2025_et_00024','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',24,'3.5. As características técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalente ou superior, desde que compatíveis com os requisitos destas especificações.').
et_source_item('et_ocs_134_2025',24,'3.5').
et_source_location('et_ocs_134_2025',24,pages([29])).
et_specification('et_ocs_134_2025',24,'san_switch_supply_installation_migration_and_support','documented_item','3.5. As características técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalente ou superior, desde que compatíveis com os requisitos destas especificações.').
et_provenance('c134_2025_et_00024','et_ocs_134_2025',paragraphs([24])).
et_provenance_page('c134_2025_et_00024','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00024','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00025','ET 3.6','3.6. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c134_2025_et_00025','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',25,'3.6. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_134_2025',25,'3.6').
et_source_location('et_ocs_134_2025',25,pages([29])).
et_specification('et_ocs_134_2025',25,'san_switch_supply_installation_migration_and_support','documented_item','3.6. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_provenance('c134_2025_et_00025','et_ocs_134_2025',paragraphs([25])).
et_provenance_page('c134_2025_et_00025','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00025','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00026','ET 4','4. VISTORIA').
clause_of('c134_2025_et_00026','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',26,'4. VISTORIA').
et_source_item('et_ocs_134_2025',26,'4').
et_source_location('et_ocs_134_2025',26,pages([29])).
et_specification('et_ocs_134_2025',26,'san_switch_supply_installation_migration_and_support','documented_item','4. VISTORIA').
et_provenance('c134_2025_et_00026','et_ocs_134_2025',paragraphs([26])).
et_provenance_page('c134_2025_et_00026','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00026','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00027','ET 4.1','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c134_2025_et_00027','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',27,'4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_134_2025',27,'4.1').
et_source_location('et_ocs_134_2025',27,pages([29])).
et_specification('et_ocs_134_2025',27,'san_switch_supply_installation_migration_and_support','documented_item','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c134_2025_et_00027','et_ocs_134_2025',paragraphs([27])).
et_provenance_page('c134_2025_et_00027','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00027','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00028','ET 4.2','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c134_2025_et_00028','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',28,'4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_134_2025',28,'4.2').
et_source_location('et_ocs_134_2025',28,pages([29])).
et_specification('et_ocs_134_2025',28,'san_switch_supply_installation_migration_and_support','documented_item','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_provenance('c134_2025_et_00028','et_ocs_134_2025',paragraphs([28])).
et_provenance_page('c134_2025_et_00028','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00028','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00029','ET 4.3','4.3. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
clause_of('c134_2025_et_00029','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',29,'4.3. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_source_item('et_ocs_134_2025',29,'4.3').
et_source_location('et_ocs_134_2025',29,pages([29])).
et_specification('et_ocs_134_2025',29,'san_switch_supply_installation_migration_and_support','documented_item','4.3. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_provenance('c134_2025_et_00029','et_ocs_134_2025',paragraphs([29])).
et_provenance_page('c134_2025_et_00029','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00029','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00030','ET 4.4','4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
clause_of('c134_2025_et_00030','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',30,'4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
et_source_item('et_ocs_134_2025',30,'4.4').
et_source_location('et_ocs_134_2025',30,pages([29])).
et_specification('et_ocs_134_2025',30,'san_switch_supply_installation_migration_and_support','documented_item','4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
et_provenance('c134_2025_et_00030','et_ocs_134_2025',paragraphs([30])).
et_provenance_page('c134_2025_et_00030','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00030','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00031','ET 4.5','4.5. A vistoria poderá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
clause_of('c134_2025_et_00031','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',31,'4.5. A vistoria poderá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_source_item('et_ocs_134_2025',31,'4.5').
et_source_location('et_ocs_134_2025',31,pages([29])).
et_specification('et_ocs_134_2025',31,'san_switch_supply_installation_migration_and_support','documented_item','4.5. A vistoria poderá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_provenance('c134_2025_et_00031','et_ocs_134_2025',paragraphs([31])).
et_provenance_page('c134_2025_et_00031','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00031','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00032','ET 4.5.1','4.5.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalação.').
clause_of('c134_2025_et_00032','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',32,'4.5.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalação.').
et_source_item('et_ocs_134_2025',32,'4.5.1').
et_source_location('et_ocs_134_2025',32,pages([29])).
et_specification('et_ocs_134_2025',32,'san_switch_supply_installation_migration_and_support','documented_item','4.5.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalação.').
et_provenance('c134_2025_et_00032','et_ocs_134_2025',paragraphs([32])).
et_provenance_page('c134_2025_et_00032','et_ocs_134_2025',pages([29])).
et_clause_scope('c134_2025_et_00032','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00033','ET 4.5.2','4.5.2. A viabilidade e forma de uso da infraestrutura elétrica já existente no local designado do CPD para instalação dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifásicos, a tensão elétrica e as demais características técnicas necessárias para o pleno funcionamento da solução.').
clause_of('c134_2025_et_00033','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',33,'4.5.2. A viabilidade e forma de uso da infraestrutura elétrica já existente no local designado do CPD para instalação dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifásicos, a tensão elétrica e as demais características técnicas necessárias para o pleno funcionamento da solução.').
et_source_item('et_ocs_134_2025',33,'4.5.2').
et_source_location('et_ocs_134_2025',33,pages([30])).
et_specification('et_ocs_134_2025',33,'san_switch_supply_installation_migration_and_support','documented_item','4.5.2. A viabilidade e forma de uso da infraestrutura elétrica já existente no local designado do CPD para instalação dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifásicos, a tensão elétrica e as demais características técnicas necessárias para o pleno funcionamento da solução.').
et_provenance('c134_2025_et_00033','et_ocs_134_2025',paragraphs([33])).
et_provenance_page('c134_2025_et_00033','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00033','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00034','ET 4.5.3','4.5.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado já existente no local designado do CPD para instalação dos equipamentos, tal como: compatibilidade e existência da infraestrutura para conectar o(s) equipamento(s) e as demais características técnicas necessárias para o pleno funcionamento dos mesmos.').
clause_of('c134_2025_et_00034','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',34,'4.5.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado já existente no local designado do CPD para instalação dos equipamentos, tal como: compatibilidade e existência da infraestrutura para conectar o(s) equipamento(s) e as demais características técnicas necessárias para o pleno funcionamento dos mesmos.').
et_source_item('et_ocs_134_2025',34,'4.5.3').
et_source_location('et_ocs_134_2025',34,pages([30])).
et_specification('et_ocs_134_2025',34,'san_switch_supply_installation_migration_and_support','documented_item','4.5.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado já existente no local designado do CPD para instalação dos equipamentos, tal como: compatibilidade e existência da infraestrutura para conectar o(s) equipamento(s) e as demais características técnicas necessárias para o pleno funcionamento dos mesmos.').
et_provenance('c134_2025_et_00034','et_ocs_134_2025',paragraphs([34])).
et_provenance_page('c134_2025_et_00034','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00034','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00035','ET 4.5.4','4.5.4. A viabilidade e forma de posicionar as saídas de ventilação dos equipamentos de forma a respeitar o conceito de corredor quente e corredor frio do CPD.').
clause_of('c134_2025_et_00035','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',35,'4.5.4. A viabilidade e forma de posicionar as saídas de ventilação dos equipamentos de forma a respeitar o conceito de corredor quente e corredor frio do CPD.').
et_source_item('et_ocs_134_2025',35,'4.5.4').
et_source_location('et_ocs_134_2025',35,pages([30])).
et_specification('et_ocs_134_2025',35,'san_switch_supply_installation_migration_and_support','documented_item','4.5.4. A viabilidade e forma de posicionar as saídas de ventilação dos equipamentos de forma a respeitar o conceito de corredor quente e corredor frio do CPD.').
et_provenance('c134_2025_et_00035','et_ocs_134_2025',paragraphs([35])).
et_provenance_page('c134_2025_et_00035','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00035','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00036','ET 4.5.5','4.5.5. A viabilidade e forma de instalação dos equipamentos no espaço físico designado pelo BNDES no CPD.').
clause_of('c134_2025_et_00036','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',36,'4.5.5. A viabilidade e forma de instalação dos equipamentos no espaço físico designado pelo BNDES no CPD.').
et_source_item('et_ocs_134_2025',36,'4.5.5').
et_source_location('et_ocs_134_2025',36,pages([30])).
et_specification('et_ocs_134_2025',36,'san_switch_supply_installation_migration_and_support','documented_item','4.5.5. A viabilidade e forma de instalação dos equipamentos no espaço físico designado pelo BNDES no CPD.').
et_provenance('c134_2025_et_00036','et_ocs_134_2025',paragraphs([36])).
et_provenance_page('c134_2025_et_00036','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00036','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00037','ET 4.5.6','4.5.6. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
clause_of('c134_2025_et_00037','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',37,'4.5.6. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
et_source_item('et_ocs_134_2025',37,'4.5.6').
et_source_location('et_ocs_134_2025',37,pages([30])).
et_specification('et_ocs_134_2025',37,'san_switch_supply_installation_migration_and_support','documented_item','4.5.6. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
et_provenance('c134_2025_et_00037','et_ocs_134_2025',paragraphs([37])).
et_provenance_page('c134_2025_et_00037','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00037','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00038','ET 4.6','4.6. Nesta vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
clause_of('c134_2025_et_00038','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',38,'4.6. Nesta vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_source_item('et_ocs_134_2025',38,'4.6').
et_source_location('et_ocs_134_2025',38,pages([30])).
et_specification('et_ocs_134_2025',38,'san_switch_supply_installation_migration_and_support','documented_item','4.6. Nesta vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_provenance('c134_2025_et_00038','et_ocs_134_2025',paragraphs([38])).
et_provenance_page('c134_2025_et_00038','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00038','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00039','ET 4.7','4.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado;').
clause_of('c134_2025_et_00039','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',39,'4.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado;').
et_source_item('et_ocs_134_2025',39,'4.7').
et_source_location('et_ocs_134_2025',39,pages([30])).
et_specification('et_ocs_134_2025',39,'san_switch_supply_installation_migration_and_support','documented_item','4.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado;').
et_provenance('c134_2025_et_00039','et_ocs_134_2025',paragraphs([39])).
et_provenance_page('c134_2025_et_00039','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00039','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00040','ET 5','5. PROPOSTA DE PREÇOS').
clause_of('c134_2025_et_00040','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',40,'5. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_134_2025',40,'5').
et_source_location('et_ocs_134_2025',40,pages([30])).
et_specification('et_ocs_134_2025',40,'san_switch_supply_installation_migration_and_support','documented_item','5. PROPOSTA DE PREÇOS').
et_provenance('c134_2025_et_00040','et_ocs_134_2025',paragraphs([40])).
et_provenance_page('c134_2025_et_00040','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00040','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00041','ET 5.1','5.1. A LICITANTE deverá cotar em valores unitários e globais, o fornecimento, treinamento, instalação e demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
clause_of('c134_2025_et_00041','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',41,'5.1. A LICITANTE deverá cotar em valores unitários e globais, o fornecimento, treinamento, instalação e demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_134_2025',41,'5.1').
et_source_location('et_ocs_134_2025',41,pages([30])).
et_specification('et_ocs_134_2025',41,'san_switch_supply_installation_migration_and_support','documented_item','5.1. A LICITANTE deverá cotar em valores unitários e globais, o fornecimento, treinamento, instalação e demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, de acordo com as exigências do edital e seus anexos.').
et_provenance('c134_2025_et_00041','et_ocs_134_2025',paragraphs([41])).
et_provenance_page('c134_2025_et_00041','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00041','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00042','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c134_2025_et_00042','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',42,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_134_2025',42,'5.2').
et_source_location('et_ocs_134_2025',42,pages([30])).
et_specification('et_ocs_134_2025',42,'san_switch_supply_installation_migration_and_support','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c134_2025_et_00042','et_ocs_134_2025',paragraphs([42])).
et_provenance_page('c134_2025_et_00042','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00042','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00043','ET 5.2.1','5.2.1. Descrição do OBJETO.').
clause_of('c134_2025_et_00043','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',43,'5.2.1. Descrição do OBJETO.').
et_source_item('et_ocs_134_2025',43,'5.2.1').
et_source_location('et_ocs_134_2025',43,pages([30])).
et_specification('et_ocs_134_2025',43,'san_switch_supply_installation_migration_and_support','documented_item','5.2.1. Descrição do OBJETO.').
et_provenance('c134_2025_et_00043','et_ocs_134_2025',paragraphs([43])).
et_provenance_page('c134_2025_et_00043','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00043','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00044','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c134_2025_et_00044','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',44,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_134_2025',44,'5.2.2').
et_source_location('et_ocs_134_2025',44,pages([30])).
et_specification('et_ocs_134_2025',44,'san_switch_supply_installation_migration_and_support','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c134_2025_et_00044','et_ocs_134_2025',paragraphs([44])).
et_provenance_page('c134_2025_et_00044','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00044','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00045','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c134_2025_et_00045','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',45,'5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_134_2025',45,'5.2.3').
et_source_location('et_ocs_134_2025',45,pages([30])).
et_specification('et_ocs_134_2025',45,'san_switch_supply_installation_migration_and_support','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c134_2025_et_00045','et_ocs_134_2025',paragraphs([45])).
et_provenance_page('c134_2025_et_00045','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00045','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00046','ET 5.2.4','5.2.4. Data e assinatura do responsável.').
clause_of('c134_2025_et_00046','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',46,'5.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_134_2025',46,'5.2.4').
et_source_location('et_ocs_134_2025',46,pages([30])).
et_specification('et_ocs_134_2025',46,'san_switch_supply_installation_migration_and_support','documented_item','5.2.4. Data e assinatura do responsável.').
et_provenance('c134_2025_et_00046','et_ocs_134_2025',paragraphs([46])).
et_provenance_page('c134_2025_et_00046','et_ocs_134_2025',pages([30])).
et_clause_scope('c134_2025_et_00046','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00047','ET 5.2.5','5.2.5. Prazo de validade da proposta.').
clause_of('c134_2025_et_00047','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',47,'5.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_134_2025',47,'5.2.5').
et_source_location('et_ocs_134_2025',47,pages([31])).
et_specification('et_ocs_134_2025',47,'san_switch_supply_installation_migration_and_support','documented_item','5.2.5. Prazo de validade da proposta.').
et_provenance('c134_2025_et_00047','et_ocs_134_2025',paragraphs([47])).
et_provenance_page('c134_2025_et_00047','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00047','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00048','ET 5.2.6','5.2.6. Descrição das características dos equipamentos que serão utilizados.').
clause_of('c134_2025_et_00048','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',48,'5.2.6. Descrição das características dos equipamentos que serão utilizados.').
et_source_item('et_ocs_134_2025',48,'5.2.6').
et_source_location('et_ocs_134_2025',48,pages([31])).
et_specification('et_ocs_134_2025',48,'san_switch_supply_installation_migration_and_support','documented_item','5.2.6. Descrição das características dos equipamentos que serão utilizados.').
et_provenance('c134_2025_et_00048','et_ocs_134_2025',paragraphs([48])).
et_provenance_page('c134_2025_et_00048','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00048','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00049','ET 5.2.7','5.2.7. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
clause_of('c134_2025_et_00049','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',49,'5.2.7. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_134_2025',49,'5.2.7').
et_source_location('et_ocs_134_2025',49,pages([31])).
et_specification('et_ocs_134_2025',49,'san_switch_supply_installation_migration_and_support','documented_item','5.2.7. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_provenance('c134_2025_et_00049','et_ocs_134_2025',paragraphs([49])).
et_provenance_page('c134_2025_et_00049','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00049','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00050','ET 5.3','5.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c134_2025_et_00050','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',50,'5.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_134_2025',50,'5.3').
et_source_location('et_ocs_134_2025',50,pages([31])).
et_specification('et_ocs_134_2025',50,'san_switch_supply_installation_migration_and_support','documented_item','5.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c134_2025_et_00050','et_ocs_134_2025',paragraphs([50])).
et_provenance_page('c134_2025_et_00050','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00050','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00051','ET 5.4','5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c134_2025_et_00051','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',51,'5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_134_2025',51,'5.4').
et_source_location('et_ocs_134_2025',51,pages([31])).
et_specification('et_ocs_134_2025',51,'san_switch_supply_installation_migration_and_support','documented_item','5.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c134_2025_et_00051','et_ocs_134_2025',paragraphs([51])).
et_provenance_page('c134_2025_et_00051','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00051','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00052','ET 5.5','5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c134_2025_et_00052','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',52,'5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_134_2025',52,'5.5').
et_source_location('et_ocs_134_2025',52,pages([31])).
et_specification('et_ocs_134_2025',52,'san_switch_supply_installation_migration_and_support','documented_item','5.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c134_2025_et_00052','et_ocs_134_2025',paragraphs([52])).
et_provenance_page('c134_2025_et_00052','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00052','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00053','ET 5.6','5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c134_2025_et_00053','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',53,'5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_134_2025',53,'5.6').
et_source_location('et_ocs_134_2025',53,pages([31])).
et_specification('et_ocs_134_2025',53,'san_switch_supply_installation_migration_and_support','documented_item','5.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c134_2025_et_00053','et_ocs_134_2025',paragraphs([53])).
et_provenance_page('c134_2025_et_00053','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00053','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00054','ET 5.7','5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c134_2025_et_00054','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',54,'5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_134_2025',54,'5.7').
et_source_location('et_ocs_134_2025',54,pages([31])).
et_specification('et_ocs_134_2025',54,'san_switch_supply_installation_migration_and_support','documented_item','5.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c134_2025_et_00054','et_ocs_134_2025',paragraphs([54])).
et_provenance_page('c134_2025_et_00054','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00054','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00055','ET 5.8','5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição dos equipamentos, softwares e acessórios, em conjunto com o preço dos serviços, além do valor correspondente a 60 (sessenta) meses do serviço de assistência técnica e o máximo de horas previsto para o serviço de manutenção evolutiva, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c134_2025_et_00055','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',55,'5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição dos equipamentos, softwares e acessórios, em conjunto com o preço dos serviços, além do valor correspondente a 60 (sessenta) meses do serviço de assistência técnica e o máximo de horas previsto para o serviço de manutenção evolutiva, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_134_2025',55,'5.8').
et_source_location('et_ocs_134_2025',55,pages([31])).
et_specification('et_ocs_134_2025',55,'san_switch_supply_installation_migration_and_support','documented_item','5.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais de aquisição dos equipamentos, softwares e acessórios, em conjunto com o preço dos serviços, além do valor correspondente a 60 (sessenta) meses do serviço de assistência técnica e o máximo de horas previsto para o serviço de manutenção evolutiva, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c134_2025_et_00055','et_ocs_134_2025',paragraphs([55])).
et_provenance_page('c134_2025_et_00055','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00055','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00056','ET 5.9','5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
clause_of('c134_2025_et_00056','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',56,'5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_source_item('et_ocs_134_2025',56,'5.9').
et_source_location('et_ocs_134_2025',56,pages([31])).
et_specification('et_ocs_134_2025',56,'san_switch_supply_installation_migration_and_support','documented_item','5.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_provenance('c134_2025_et_00056','et_ocs_134_2025',paragraphs([56])).
et_provenance_page('c134_2025_et_00056','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00056','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00057','ET 6','6. REQUISITOS PARA HABILITAÇÃO').
clause_of('c134_2025_et_00057','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',57,'6. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_134_2025',57,'6').
et_source_location('et_ocs_134_2025',57,pages([31])).
et_specification('et_ocs_134_2025',57,'san_switch_supply_installation_migration_and_support','documented_item','6. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c134_2025_et_00057','et_ocs_134_2025',paragraphs([57])).
et_provenance_page('c134_2025_et_00057','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00057','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00058','ET 6.1','6.1. Deverão ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatória, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
clause_of('c134_2025_et_00058','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',58,'6.1. Deverão ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatória, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_source_item('et_ocs_134_2025',58,'6.1').
et_source_location('et_ocs_134_2025',58,pages([31])).
et_specification('et_ocs_134_2025',58,'san_switch_supply_installation_migration_and_support','documented_item','6.1. Deverão ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatória, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_provenance('c134_2025_et_00058','et_ocs_134_2025',paragraphs([58])).
et_provenance_page('c134_2025_et_00058','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00058','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00059','ET 6.2','6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação o fornecimento, instalação e prestação de serviços de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, de comutador(es) SAN .').
clause_of('c134_2025_et_00059','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',59,'6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação o fornecimento, instalação e prestação de serviços de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, de comutador(es) SAN .').
et_source_item('et_ocs_134_2025',59,'6.2').
et_source_location('et_ocs_134_2025',59,pages([31])).
et_specification('et_ocs_134_2025',59,'san_switch_supply_installation_migration_and_support','documented_item','6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação o fornecimento, instalação e prestação de serviços de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, de comutador(es) SAN .').
et_provenance('c134_2025_et_00059','et_ocs_134_2025',paragraphs([59])).
et_provenance_page('c134_2025_et_00059','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00059','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00060','ET 6.3','6.3. Não será aceito somatório de atestados para a comprovação da capacidade técnica.').
clause_of('c134_2025_et_00060','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',60,'6.3. Não será aceito somatório de atestados para a comprovação da capacidade técnica.').
et_source_item('et_ocs_134_2025',60,'6.3').
et_source_location('et_ocs_134_2025',60,pages([31])).
et_specification('et_ocs_134_2025',60,'san_switch_supply_installation_migration_and_support','documented_item','6.3. Não será aceito somatório de atestados para a comprovação da capacidade técnica.').
et_provenance('c134_2025_et_00060','et_ocs_134_2025',paragraphs([60])).
et_provenance_page('c134_2025_et_00060','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00060','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00061','ET 6.4','6.4. O(s) atestado(s) deverá(ao) conter as seguintes informações mínimas:').
clause_of('c134_2025_et_00061','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',61,'6.4. O(s) atestado(s) deverá(ao) conter as seguintes informações mínimas:').
et_source_item('et_ocs_134_2025',61,'6.4').
et_source_location('et_ocs_134_2025',61,pages([31])).
et_specification('et_ocs_134_2025',61,'san_switch_supply_installation_migration_and_support','documented_item','6.4. O(s) atestado(s) deverá(ao) conter as seguintes informações mínimas:').
et_provenance('c134_2025_et_00061','et_ocs_134_2025',paragraphs([61])).
et_provenance_page('c134_2025_et_00061','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00061','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00062','ET 6.4.1','6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
clause_of('c134_2025_et_00062','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',62,'6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_source_item('et_ocs_134_2025',62,'6.4.1').
et_source_location('et_ocs_134_2025',62,pages([31])).
et_specification('et_ocs_134_2025',62,'san_switch_supply_installation_migration_and_support','documented_item','6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_provenance('c134_2025_et_00062','et_ocs_134_2025',paragraphs([62])).
et_provenance_page('c134_2025_et_00062','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00062','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00063','ET 6.4.2','6.4.2. O período de execução do serviço;').
clause_of('c134_2025_et_00063','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',63,'6.4.2. O período de execução do serviço;').
et_source_item('et_ocs_134_2025',63,'6.4.2').
et_source_location('et_ocs_134_2025',63,pages([31])).
et_specification('et_ocs_134_2025',63,'san_switch_supply_installation_migration_and_support','documented_item','6.4.2. O período de execução do serviço;').
et_provenance('c134_2025_et_00063','et_ocs_134_2025',paragraphs([63])).
et_provenance_page('c134_2025_et_00063','et_ocs_134_2025',pages([31])).
et_clause_scope('c134_2025_et_00063','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00064','ET 6.4.3','6.4.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
clause_of('c134_2025_et_00064','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',64,'6.4.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
et_source_item('et_ocs_134_2025',64,'6.4.3').
et_source_location('et_ocs_134_2025',64,pages([32])).
et_specification('et_ocs_134_2025',64,'san_switch_supply_installation_migration_and_support','documented_item','6.4.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
et_provenance('c134_2025_et_00064','et_ocs_134_2025',paragraphs([64])).
et_provenance_page('c134_2025_et_00064','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00064','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00065','ET 6.4.4','6.4.4. Data da emissão do(s) atestado(s).').
clause_of('c134_2025_et_00065','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',65,'6.4.4. Data da emissão do(s) atestado(s).').
et_source_item('et_ocs_134_2025',65,'6.4.4').
et_source_location('et_ocs_134_2025',65,pages([32])).
et_specification('et_ocs_134_2025',65,'san_switch_supply_installation_migration_and_support','documented_item','6.4.4. Data da emissão do(s) atestado(s).').
et_provenance('c134_2025_et_00065','et_ocs_134_2025',paragraphs([65])).
et_provenance_page('c134_2025_et_00065','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00065','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00066','ET 6.5','6.5. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor estimado da contratação.').
clause_of('c134_2025_et_00066','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',66,'6.5. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor estimado da contratação.').
et_source_item('et_ocs_134_2025',66,'6.5').
et_source_location('et_ocs_134_2025',66,pages([32])).
et_specification('et_ocs_134_2025',66,'san_switch_supply_installation_migration_and_support','documented_item','6.5. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor estimado da contratação.').
et_provenance('c134_2025_et_00066','et_ocs_134_2025',paragraphs([66])).
et_provenance_page('c134_2025_et_00066','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00066','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00067','ET 7','7. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c134_2025_et_00067','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',67,'7. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_134_2025',67,'7').
et_source_location('et_ocs_134_2025',67,pages([32])).
et_specification('et_ocs_134_2025',67,'san_switch_supply_installation_migration_and_support','documented_item','7. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c134_2025_et_00067','et_ocs_134_2025',paragraphs([67])).
et_provenance_page('c134_2025_et_00067','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00067','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00068','ET 7.1','7.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c134_2025_et_00068','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',68,'7.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_134_2025',68,'7.1').
et_source_location('et_ocs_134_2025',68,pages([32])).
et_specification('et_ocs_134_2025',68,'san_switch_supply_installation_migration_and_support','documented_item','7.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c134_2025_et_00068','et_ocs_134_2025',paragraphs([68])).
et_provenance_page('c134_2025_et_00068','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00068','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00069','ET 7.1.1','7.1.1. Planilha de preços, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado;').
clause_of('c134_2025_et_00069','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',69,'7.1.1. Planilha de preços, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado;').
et_source_item('et_ocs_134_2025',69,'7.1.1').
et_source_location('et_ocs_134_2025',69,pages([32])).
et_specification('et_ocs_134_2025',69,'san_switch_supply_installation_migration_and_support','documented_item','7.1.1. Planilha de preços, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado;').
et_provenance('c134_2025_et_00069','et_ocs_134_2025',paragraphs([69])).
et_provenance_page('c134_2025_et_00069','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00069','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00070','ET 7.1.2','7.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 26 deste Anexo.').
clause_of('c134_2025_et_00070','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',70,'7.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 26 deste Anexo.').
et_source_item('et_ocs_134_2025',70,'7.1.2').
et_source_location('et_ocs_134_2025',70,pages([32])).
et_specification('et_ocs_134_2025',70,'san_switch_supply_installation_migration_and_support','documented_item','7.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no item 26 deste Anexo.').
et_provenance('c134_2025_et_00070','et_ocs_134_2025',paragraphs([70])).
et_provenance_page('c134_2025_et_00070','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00070','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00071','ET 7.1.2.1','7.1.2.1. A declaração deverá conter uma comprovação ponto a ponto, do atendimento aos requisitos e características técnicas exigidas neste documento, por meio de referência a documento oficial do fabricante, incluindo página e parágrafo onde pode ser encontrada a menção expressa ao atendimento da funcionalidade.').
clause_of('c134_2025_et_00071','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',71,'7.1.2.1. A declaração deverá conter uma comprovação ponto a ponto, do atendimento aos requisitos e características técnicas exigidas neste documento, por meio de referência a documento oficial do fabricante, incluindo página e parágrafo onde pode ser encontrada a menção expressa ao atendimento da funcionalidade.').
et_source_item('et_ocs_134_2025',71,'7.1.2.1').
et_source_location('et_ocs_134_2025',71,pages([32])).
et_specification('et_ocs_134_2025',71,'san_switch_supply_installation_migration_and_support','documented_item','7.1.2.1. A declaração deverá conter uma comprovação ponto a ponto, do atendimento aos requisitos e características técnicas exigidas neste documento, por meio de referência a documento oficial do fabricante, incluindo página e parágrafo onde pode ser encontrada a menção expressa ao atendimento da funcionalidade.').
et_provenance('c134_2025_et_00071','et_ocs_134_2025',paragraphs([71])).
et_provenance_page('c134_2025_et_00071','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00071','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00072','ET 7.1.3','7.1.3. Caso o licitante não seja o próprio fabricante da solução, declaração do próprio licitante de que a garantia e o serviço de assistência técnica serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todo o material e equipamentos fornecidos durante toda a vigência do serviço de assistência técnica, na qual deverá constar a rede de assistência técnica do fabricante no território nacional, nome do responsável pelo atendimento ao BNDES e dados de contato, e-mail e números de telefone para abertura de chamados técnicos, conforme modelo definido no item 27 destas especificações.').
clause_of('c134_2025_et_00072','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',72,'7.1.3. Caso o licitante não seja o próprio fabricante da solução, declaração do próprio licitante de que a garantia e o serviço de assistência técnica serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todo o material e equipamentos fornecidos durante toda a vigência do serviço de assistência técnica, na qual deverá constar a rede de assistência técnica do fabricante no território nacional, nome do responsável pelo atendimento ao BNDES e dados de contato, e-mail e números de telefone para abertura de chamados técnicos, conforme modelo definido no item 27 destas especificações.').
et_source_item('et_ocs_134_2025',72,'7.1.3').
et_source_location('et_ocs_134_2025',72,pages([32])).
et_specification('et_ocs_134_2025',72,'san_switch_supply_installation_migration_and_support','documented_item','7.1.3. Caso o licitante não seja o próprio fabricante da solução, declaração do próprio licitante de que a garantia e o serviço de assistência técnica serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todo o material e equipamentos fornecidos durante toda a vigência do serviço de assistência técnica, na qual deverá constar a rede de assistência técnica do fabricante no território nacional, nome do responsável pelo atendimento ao BNDES e dados de contato, e-mail e números de telefone para abertura de chamados técnicos, conforme modelo definido no item 27 destas especificações.').
et_provenance('c134_2025_et_00072','et_ocs_134_2025',paragraphs([72])).
et_provenance_page('c134_2025_et_00072','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00072','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00073','ET 7.1.4','7.1.4. Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação.').
clause_of('c134_2025_et_00073','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',73,'7.1.4. Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação.').
et_source_item('et_ocs_134_2025',73,'7.1.4').
et_source_location('et_ocs_134_2025',73,pages([32])).
et_specification('et_ocs_134_2025',73,'san_switch_supply_installation_migration_and_support','documented_item','7.1.4. Documento contendo, obrigatoriamente, a descrição detalhada com códigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitação.').
et_provenance('c134_2025_et_00073','et_ocs_134_2025',paragraphs([73])).
et_provenance_page('c134_2025_et_00073','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00073','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00074','ET 7.1.5','7.1.5. Documentação complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou à Comissão, tais como catálogos, manuais, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
clause_of('c134_2025_et_00074','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',74,'7.1.5. Documentação complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou à Comissão, tais como catálogos, manuais, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_source_item('et_ocs_134_2025',74,'7.1.5').
et_source_location('et_ocs_134_2025',74,pages([32])).
et_specification('et_ocs_134_2025',74,'san_switch_supply_installation_migration_and_support','documented_item','7.1.5. Documentação complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou à Comissão, tais como catálogos, manuais, página impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento às especificações.').
et_provenance('c134_2025_et_00074','et_ocs_134_2025',paragraphs([74])).
et_provenance_page('c134_2025_et_00074','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00074','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00075','ET 7.1.5.1','7.1.5.1. Caso não seja possível comprovar a adequação às especificações técnicas através dos documentos acima citados, será aceita a apresentação de “Declaração do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigência. Deverá ser enviado o documento comprobatório de que o signatário da declaração tem os poderes necessários para assiná-la.').
clause_of('c134_2025_et_00075','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',75,'7.1.5.1. Caso não seja possível comprovar a adequação às especificações técnicas através dos documentos acima citados, será aceita a apresentação de “Declaração do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigência. Deverá ser enviado o documento comprobatório de que o signatário da declaração tem os poderes necessários para assiná-la.').
et_source_item('et_ocs_134_2025',75,'7.1.5.1').
et_source_location('et_ocs_134_2025',75,pages([32])).
et_specification('et_ocs_134_2025',75,'san_switch_supply_installation_migration_and_support','documented_item','7.1.5.1. Caso não seja possível comprovar a adequação às especificações técnicas através dos documentos acima citados, será aceita a apresentação de “Declaração do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigência. Deverá ser enviado o documento comprobatório de que o signatário da declaração tem os poderes necessários para assiná-la.').
et_provenance('c134_2025_et_00075','et_ocs_134_2025',paragraphs([75])).
et_provenance_page('c134_2025_et_00075','et_ocs_134_2025',pages([32])).
et_clause_scope('c134_2025_et_00075','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00076','ET 7.1.5.2','7.1.5.2. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na “Declaração do Fabricante”, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada.').
clause_of('c134_2025_et_00076','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',76,'7.1.5.2. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na “Declaração do Fabricante”, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada.').
et_source_item('et_ocs_134_2025',76,'7.1.5.2').
et_source_location('et_ocs_134_2025',76,pages([33])).
et_specification('et_ocs_134_2025',76,'san_switch_supply_installation_migration_and_support','documented_item','7.1.5.2. Na hipótese de conflito entre a informação sobre atendimento a requisito técnico que consta na documentação complementar e a que consta na “Declaração do Fabricante”, prevalecerá, para fins de análise por parte do BNDES, o disposto na documentação complementar apresentada.').
et_provenance('c134_2025_et_00076','et_ocs_134_2025',paragraphs([76])).
et_provenance_page('c134_2025_et_00076','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00076','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00077','ET 7.2','7.2. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas para os equipamentos e softwares.').
clause_of('c134_2025_et_00077','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',77,'7.2. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas para os equipamentos e softwares.').
et_source_item('et_ocs_134_2025',77,'7.2').
et_source_location('et_ocs_134_2025',77,pages([33])).
et_specification('et_ocs_134_2025',77,'san_switch_supply_installation_migration_and_support','documented_item','7.2. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas para os equipamentos e softwares.').
et_provenance('c134_2025_et_00077','et_ocs_134_2025',paragraphs([77])).
et_provenance_page('c134_2025_et_00077','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00077','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00078','ET 8','8. ESPECIFICAÇÕES TÉCNICAS DOS COMUTADORES SAN').
clause_of('c134_2025_et_00078','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',78,'8. ESPECIFICAÇÕES TÉCNICAS DOS COMUTADORES SAN').
et_source_item('et_ocs_134_2025',78,'8').
et_source_location('et_ocs_134_2025',78,pages([33])).
et_specification('et_ocs_134_2025',78,'san_switch_supply_installation_migration_and_support','documented_item','8. ESPECIFICAÇÕES TÉCNICAS DOS COMUTADORES SAN').
et_provenance('c134_2025_et_00078','et_ocs_134_2025',paragraphs([78])).
et_provenance_page('c134_2025_et_00078','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00078','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00079','ET 8.1','8.1. A CONTRATADA deverá fornecer 04 (quatro) novos equipamentos comutadores de rede SAN de classe “Director”, de mesma marca e modelo, respeitando todos os requisitos especificados no item 8 e seus subitens de forma que a nova infraestrutura seja constituída destes 04 (quatro) novos equipamentos comutadores de rede SAN, com 02 (dois) comutadores em cada CPD, formando dois Dual Fabrics estendidos entre os dois CPDs.').
clause_of('c134_2025_et_00079','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',79,'8.1. A CONTRATADA deverá fornecer 04 (quatro) novos equipamentos comutadores de rede SAN de classe “Director”, de mesma marca e modelo, respeitando todos os requisitos especificados no item 8 e seus subitens de forma que a nova infraestrutura seja constituída destes 04 (quatro) novos equipamentos comutadores de rede SAN, com 02 (dois) comutadores em cada CPD, formando dois Dual Fabrics estendidos entre os dois CPDs.').
et_source_item('et_ocs_134_2025',79,'8.1').
et_source_location('et_ocs_134_2025',79,pages([33])).
et_specification('et_ocs_134_2025',79,'san_switch_supply_installation_migration_and_support','documented_item','8.1. A CONTRATADA deverá fornecer 04 (quatro) novos equipamentos comutadores de rede SAN de classe “Director”, de mesma marca e modelo, respeitando todos os requisitos especificados no item 8 e seus subitens de forma que a nova infraestrutura seja constituída destes 04 (quatro) novos equipamentos comutadores de rede SAN, com 02 (dois) comutadores em cada CPD, formando dois Dual Fabrics estendidos entre os dois CPDs.').
et_provenance('c134_2025_et_00079','et_ocs_134_2025',paragraphs([79])).
et_provenance_page('c134_2025_et_00079','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00079','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00080','ET 8.2','8.2. Na configuração final oferecida, cada um dos 04 (quatro) equipamentos comutadores que constituirão a infraestrutura da rede SAN do BNDES deverá atender aos seguintes requisitos:').
clause_of('c134_2025_et_00080','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',80,'8.2. Na configuração final oferecida, cada um dos 04 (quatro) equipamentos comutadores que constituirão a infraestrutura da rede SAN do BNDES deverá atender aos seguintes requisitos:').
et_source_item('et_ocs_134_2025',80,'8.2').
et_source_location('et_ocs_134_2025',80,pages([33])).
et_specification('et_ocs_134_2025',80,'san_switch_supply_installation_migration_and_support','documented_item','8.2. Na configuração final oferecida, cada um dos 04 (quatro) equipamentos comutadores que constituirão a infraestrutura da rede SAN do BNDES deverá atender aos seguintes requisitos:').
et_provenance('c134_2025_et_00080','et_ocs_134_2025',paragraphs([80])).
et_provenance_page('c134_2025_et_00080','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00080','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00081','ET 8.2.1','8.2.1. possuir todos os componentes do equipamento redundantes, impedindo que a falha de um único componente interrompa o funcionamento do equipamento como um todo;').
clause_of('c134_2025_et_00081','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',81,'8.2.1. possuir todos os componentes do equipamento redundantes, impedindo que a falha de um único componente interrompa o funcionamento do equipamento como um todo;').
et_source_item('et_ocs_134_2025',81,'8.2.1').
et_source_location('et_ocs_134_2025',81,pages([33])).
et_specification('et_ocs_134_2025',81,'san_switch_supply_installation_migration_and_support','documented_item','8.2.1. possuir todos os componentes do equipamento redundantes, impedindo que a falha de um único componente interrompa o funcionamento do equipamento como um todo;').
et_provenance('c134_2025_et_00081','et_ocs_134_2025',paragraphs([81])).
et_provenance_page('c134_2025_et_00081','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00081','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00082','ET 8.2.2','8.2.2. no CPD principal, cada chassi deverá possuir pelo menos, 192 (cento e noventa e duas) portas operando a 32 Gbps e distribuídas em 04 (quatro) cartões Fibre Channel (FC);').
clause_of('c134_2025_et_00082','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',82,'8.2.2. no CPD principal, cada chassi deverá possuir pelo menos, 192 (cento e noventa e duas) portas operando a 32 Gbps e distribuídas em 04 (quatro) cartões Fibre Channel (FC);').
et_source_item('et_ocs_134_2025',82,'8.2.2').
et_source_location('et_ocs_134_2025',82,pages([33])).
et_specification('et_ocs_134_2025',82,'san_switch_supply_installation_migration_and_support','documented_item','8.2.2. no CPD principal, cada chassi deverá possuir pelo menos, 192 (cento e noventa e duas) portas operando a 32 Gbps e distribuídas em 04 (quatro) cartões Fibre Channel (FC);').
et_provenance('c134_2025_et_00082','et_ocs_134_2025',paragraphs([82])).
et_provenance_page('c134_2025_et_00082','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00082','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00083','ET 8.2.3','8.2.3. no CPD alternativo, cada chassi deverá possuir pelo menos, 144 (cento e quarenta e quatro) portas operando a 32 Gbps e distribuídas em 03 (três) cartões Fibre Channel (FC);').
clause_of('c134_2025_et_00083','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',83,'8.2.3. no CPD alternativo, cada chassi deverá possuir pelo menos, 144 (cento e quarenta e quatro) portas operando a 32 Gbps e distribuídas em 03 (três) cartões Fibre Channel (FC);').
et_source_item('et_ocs_134_2025',83,'8.2.3').
et_source_location('et_ocs_134_2025',83,pages([33])).
et_specification('et_ocs_134_2025',83,'san_switch_supply_installation_migration_and_support','documented_item','8.2.3. no CPD alternativo, cada chassi deverá possuir pelo menos, 144 (cento e quarenta e quatro) portas operando a 32 Gbps e distribuídas em 03 (três) cartões Fibre Channel (FC);').
et_provenance('c134_2025_et_00083','et_ocs_134_2025',paragraphs([83])).
et_provenance_page('c134_2025_et_00083','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00083','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00084','ET 8.2.4','8.2.4. todas as portas do equipamento deverão acompanhar SFPs (small form-factor pluggable) ShortWave com velocidade de 32Gbps, devendo estas portas ser compatíveis com velocidades de 32 Gbps, 16Gbps e 8 Gbps sem necessidade de troca do SFP;').
clause_of('c134_2025_et_00084','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',84,'8.2.4. todas as portas do equipamento deverão acompanhar SFPs (small form-factor pluggable) ShortWave com velocidade de 32Gbps, devendo estas portas ser compatíveis com velocidades de 32 Gbps, 16Gbps e 8 Gbps sem necessidade de troca do SFP;').
et_source_item('et_ocs_134_2025',84,'8.2.4').
et_source_location('et_ocs_134_2025',84,pages([33])).
et_specification('et_ocs_134_2025',84,'san_switch_supply_installation_migration_and_support','documented_item','8.2.4. todas as portas do equipamento deverão acompanhar SFPs (small form-factor pluggable) ShortWave com velocidade de 32Gbps, devendo estas portas ser compatíveis com velocidades de 32 Gbps, 16Gbps e 8 Gbps sem necessidade de troca do SFP;').
et_provenance('c134_2025_et_00084','et_ocs_134_2025',paragraphs([84])).
et_provenance_page('c134_2025_et_00084','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00084','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00085','ET 8.2.5','8.2.5. todos os SFPs fornecidos devem suportar conectores do tipo LC;').
clause_of('c134_2025_et_00085','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',85,'8.2.5. todos os SFPs fornecidos devem suportar conectores do tipo LC;').
et_source_item('et_ocs_134_2025',85,'8.2.5').
et_source_location('et_ocs_134_2025',85,pages([33])).
et_specification('et_ocs_134_2025',85,'san_switch_supply_installation_migration_and_support','documented_item','8.2.5. todos os SFPs fornecidos devem suportar conectores do tipo LC;').
et_provenance('c134_2025_et_00085','et_ocs_134_2025',paragraphs([85])).
et_provenance_page('c134_2025_et_00085','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00085','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00086','ET 8.2.6','8.2.6. possuir capacidade de 1536 Gbps (mil quinhentos e trinta e seis) de banda full-duplex (1536 Gbps de entrada e 1536 Gbps de saída) por cartão de portas FC considerando a utilização de SFPs de 32 Gbps em todas as portas;').
clause_of('c134_2025_et_00086','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',86,'8.2.6. possuir capacidade de 1536 Gbps (mil quinhentos e trinta e seis) de banda full-duplex (1536 Gbps de entrada e 1536 Gbps de saída) por cartão de portas FC considerando a utilização de SFPs de 32 Gbps em todas as portas;').
et_source_item('et_ocs_134_2025',86,'8.2.6').
et_source_location('et_ocs_134_2025',86,pages([33])).
et_specification('et_ocs_134_2025',86,'san_switch_supply_installation_migration_and_support','documented_item','8.2.6. possuir capacidade de 1536 Gbps (mil quinhentos e trinta e seis) de banda full-duplex (1536 Gbps de entrada e 1536 Gbps de saída) por cartão de portas FC considerando a utilização de SFPs de 32 Gbps em todas as portas;').
et_provenance('c134_2025_et_00086','et_ocs_134_2025',paragraphs([86])).
et_provenance_page('c134_2025_et_00086','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00086','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00087','ET 8.2.7','8.2.7. cada chassi deverá ter pelo menos a capacidade de 6.144 Gbps (seis mil cento e quarenta e quatro) e suportar a comunicação em todas as portas de forma simultânea na velocidade máxima suportada (non-blocking) considerando a utilização de SFPs de 32 Gbps em todas as portas;').
clause_of('c134_2025_et_00087','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',87,'8.2.7. cada chassi deverá ter pelo menos a capacidade de 6.144 Gbps (seis mil cento e quarenta e quatro) e suportar a comunicação em todas as portas de forma simultânea na velocidade máxima suportada (non-blocking) considerando a utilização de SFPs de 32 Gbps em todas as portas;').
et_source_item('et_ocs_134_2025',87,'8.2.7').
et_source_location('et_ocs_134_2025',87,pages([33])).
et_specification('et_ocs_134_2025',87,'san_switch_supply_installation_migration_and_support','documented_item','8.2.7. cada chassi deverá ter pelo menos a capacidade de 6.144 Gbps (seis mil cento e quarenta e quatro) e suportar a comunicação em todas as portas de forma simultânea na velocidade máxima suportada (non-blocking) considerando a utilização de SFPs de 32 Gbps em todas as portas;').
et_provenance('c134_2025_et_00087','et_ocs_134_2025',paragraphs([87])).
et_provenance_page('c134_2025_et_00087','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00087','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00088','ET 8.2.8','8.2.8. possuir largura de banda (bandwidth) interna suficiente para a utilização de todas as portas do tipo fibre channel (FC), em sua velocidade máxima (32 Gbps), sem a utilização de oversubscription de quaisquer componentes internos, considerando-se inclusive o tráfego interno entre as portas do equipamento;').
clause_of('c134_2025_et_00088','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',88,'8.2.8. possuir largura de banda (bandwidth) interna suficiente para a utilização de todas as portas do tipo fibre channel (FC), em sua velocidade máxima (32 Gbps), sem a utilização de oversubscription de quaisquer componentes internos, considerando-se inclusive o tráfego interno entre as portas do equipamento;').
et_source_item('et_ocs_134_2025',88,'8.2.8').
et_source_location('et_ocs_134_2025',88,pages([33])).
et_specification('et_ocs_134_2025',88,'san_switch_supply_installation_migration_and_support','documented_item','8.2.8. possuir largura de banda (bandwidth) interna suficiente para a utilização de todas as portas do tipo fibre channel (FC), em sua velocidade máxima (32 Gbps), sem a utilização de oversubscription de quaisquer componentes internos, considerando-se inclusive o tráfego interno entre as portas do equipamento;').
et_provenance('c134_2025_et_00088','et_ocs_134_2025',paragraphs([88])).
et_provenance_page('c134_2025_et_00088','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00088','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00089','ET 8.2.9','8.2.9. suportar e fornecer no mínimo 8 (oito) Fabrics virtuais com serviços Fibre Channel independentes em cada um deles (FSPF, login manager, domain ID, zone manager), já habilitadas e disponíveis; 8.2.10.implementar classes de serviço: Class 2, Class 3 e Class F;').
clause_of('c134_2025_et_00089','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',89,'8.2.9. suportar e fornecer no mínimo 8 (oito) Fabrics virtuais com serviços Fibre Channel independentes em cada um deles (FSPF, login manager, domain ID, zone manager), já habilitadas e disponíveis; 8.2.10.implementar classes de serviço: Class 2, Class 3 e Class F;').
et_source_item('et_ocs_134_2025',89,'8.2.9').
et_source_location('et_ocs_134_2025',89,pages([33])).
et_specification('et_ocs_134_2025',89,'san_switch_supply_installation_migration_and_support','documented_item','8.2.9. suportar e fornecer no mínimo 8 (oito) Fabrics virtuais com serviços Fibre Channel independentes em cada um deles (FSPF, login manager, domain ID, zone manager), já habilitadas e disponíveis; 8.2.10.implementar classes de serviço: Class 2, Class 3 e Class F;').
et_provenance('c134_2025_et_00089','et_ocs_134_2025',paragraphs([89])).
et_provenance_page('c134_2025_et_00089','et_ocs_134_2025',pages([33])).
et_clause_scope('c134_2025_et_00089','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00090','ET 8.2.9','8.2.11.implementar configuração de portas: F_Port, E_Port, EX_Port e D_Port. com descoberta automática;').
clause_of('c134_2025_et_00090','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',90,'8.2.11.implementar configuração de portas: F_Port, E_Port, EX_Port e D_Port. com descoberta automática;').
et_source_item('et_ocs_134_2025',90,'pagina_34').
et_source_location('et_ocs_134_2025',90,pages([34])).
et_specification('et_ocs_134_2025',90,'san_switch_supply_installation_migration_and_support','documented_item','8.2.11.implementar configuração de portas: F_Port, E_Port, EX_Port e D_Port. com descoberta automática;').
et_provenance('c134_2025_et_00090','et_ocs_134_2025',paragraphs([90])).
et_provenance_page('c134_2025_et_00090','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00090','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00091','ET 8.2.9','8.2.12.suportar conexão de dispositivos que utilizam o protocolo FICON;').
clause_of('c134_2025_et_00091','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',91,'8.2.12.suportar conexão de dispositivos que utilizam o protocolo FICON;').
et_source_item('et_ocs_134_2025',91,'pagina_34').
et_source_location('et_ocs_134_2025',91,pages([34])).
et_specification('et_ocs_134_2025',91,'san_switch_supply_installation_migration_and_support','documented_item','8.2.12.suportar conexão de dispositivos que utilizam o protocolo FICON;').
et_provenance('c134_2025_et_00091','et_ocs_134_2025',paragraphs([91])).
et_provenance_page('c134_2025_et_00091','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00091','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00092','ET 8.2.9','8.2.13.suportar conexões com NPIV (N_port ID Virtualization) ativo;').
clause_of('c134_2025_et_00092','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',92,'8.2.13.suportar conexões com NPIV (N_port ID Virtualization) ativo;').
et_source_item('et_ocs_134_2025',92,'pagina_34').
et_source_location('et_ocs_134_2025',92,pages([34])).
et_specification('et_ocs_134_2025',92,'san_switch_supply_installation_migration_and_support','documented_item','8.2.13.suportar conexões com NPIV (N_port ID Virtualization) ativo;').
et_provenance('c134_2025_et_00092','et_ocs_134_2025',paragraphs([92])).
et_provenance_page('c134_2025_et_00092','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00092','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00093','ET 8.2.9','8.2.14.suportar conexões NVMe over Fibre Channel (FC-NVMe | NVMe/FC);').
clause_of('c134_2025_et_00093','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',93,'8.2.14.suportar conexões NVMe over Fibre Channel (FC-NVMe | NVMe/FC);').
et_source_item('et_ocs_134_2025',93,'pagina_34').
et_source_location('et_ocs_134_2025',93,pages([34])).
et_specification('et_ocs_134_2025',93,'san_switch_supply_installation_migration_and_support','documented_item','8.2.14.suportar conexões NVMe over Fibre Channel (FC-NVMe | NVMe/FC);').
et_provenance('c134_2025_et_00093','et_ocs_134_2025',paragraphs([93])).
et_provenance_page('c134_2025_et_00093','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00093','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00094','ET 8.2.9','8.2.15.suportar a interligação de comutadores SAN a longas distâncias (extended fabric) por meio da utilização de canais DWDM para a conectividade de equipamentos;').
clause_of('c134_2025_et_00094','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',94,'8.2.15.suportar a interligação de comutadores SAN a longas distâncias (extended fabric) por meio da utilização de canais DWDM para a conectividade de equipamentos;').
et_source_item('et_ocs_134_2025',94,'pagina_34').
et_source_location('et_ocs_134_2025',94,pages([34])).
et_specification('et_ocs_134_2025',94,'san_switch_supply_installation_migration_and_support','documented_item','8.2.15.suportar a interligação de comutadores SAN a longas distâncias (extended fabric) por meio da utilização de canais DWDM para a conectividade de equipamentos;').
et_provenance('c134_2025_et_00094','et_ocs_134_2025',paragraphs([94])).
et_provenance_page('c134_2025_et_00094','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00094','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00095','ET 8.2.15.1','8.2.15.1. possuir créditos de buffer (Buffer Credit) suficientes para o funcionamento na velocidade máxima de até 10 canais fibre channel com distância de 100 km considerando o tamanho médio de frames de 1500 bytes; 8.2.16.suportar implementação de cluster geográfico em ambientes metropolitanos composto por servidores conectados aos comutadores SAN; 8.2.17.permitir configuração de portas como D_Port para diagnóstico e validação dos componentes físicos ou tecnologia similar; 8.2.18.permitir agregar múltiplas conexões entre switches (ISL Trunking) com os switches existentes no ambiente; 8.2.19.implementar agregação de portas (“trunking”) com até 8 portas no mesmo grupo; 8.2.20.implementar balanceamento de carga entre trunkings; 8.2.21.implementar mecanismos de compactação e criptografia do tráfego entre ISLs; 8.2.22.implementar QoS (Qualidade de Serviço) possibilitando tratamento do tráfego originado e “rate limit”; 8.2.23.possuir mecanismo de correção no alinhamento de frames no envio de tráfego via ISL (FEC- Foward Error Correction); 8.2.24.implementar segmentação através de múltiplas zonas baseadas em WWN; 8.2.25.possuir porta Ethernet 100/1000 auto negociável com conector RJ-45 para gerenciamento, configuração e upgrade de firmware; 8.2.26.possuir porta USB para gerenciamento, configuração e upgrade de firmware; 8.2.27.possuir capacidade de upgrade não-disruptiva de firmware; 8.2.28.deve possuir altura máxima de 14U, ser compatível com rack padrão EIA 19” e vir acompanhado de trilhos e acessórios para instalação nesse tipo de rack; 8.2.29.possuir fontes internas de alimentação redundantes e hot swap para operação em 220V-240V. O equipamento deverá ser fornecido com todas as fontes necessárias para operação em sua carga máxima apresentando um consumo máximo de 3 KW por chassi, na configuração fornecida; 8.2.30.possuir sistema redundante de ventilação interna e “hot-swappable”, ou seja, com no mínimo 2 (dois) módulos separados para ventilação do equipamento. O esquema de').
clause_of('c134_2025_et_00095','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',95,'8.2.15.1. possuir créditos de buffer (Buffer Credit) suficientes para o funcionamento na velocidade máxima de até 10 canais fibre channel com distância de 100 km considerando o tamanho médio de frames de 1500 bytes; 8.2.16.suportar implementação de cluster geográfico em ambientes metropolitanos composto por servidores conectados aos comutadores SAN; 8.2.17.permitir configuração de portas como D_Port para diagnóstico e validação dos componentes físicos ou tecnologia similar; 8.2.18.permitir agregar múltiplas conexões entre switches (ISL Trunking) com os switches existentes no ambiente; 8.2.19.implementar agregação de portas (“trunking”) com até 8 portas no mesmo grupo; 8.2.20.implementar balanceamento de carga entre trunkings; 8.2.21.implementar mecanismos de compactação e criptografia do tráfego entre ISLs; 8.2.22.implementar QoS (Qualidade de Serviço) possibilitando tratamento do tráfego originado e “rate limit”; 8.2.23.possuir mecanismo de correção no alinhamento de frames no envio de tráfego via ISL (FEC- Foward Error Correction); 8.2.24.implementar segmentação através de múltiplas zonas baseadas em WWN; 8.2.25.possuir porta Ethernet 100/1000 auto negociável com conector RJ-45 para gerenciamento, configuração e upgrade de firmware; 8.2.26.possuir porta USB para gerenciamento, configuração e upgrade de firmware; 8.2.27.possuir capacidade de upgrade não-disruptiva de firmware; 8.2.28.deve possuir altura máxima de 14U, ser compatível com rack padrão EIA 19” e vir acompanhado de trilhos e acessórios para instalação nesse tipo de rack; 8.2.29.possuir fontes internas de alimentação redundantes e hot swap para operação em 220V-240V. O equipamento deverá ser fornecido com todas as fontes necessárias para operação em sua carga máxima apresentando um consumo máximo de 3 KW por chassi, na configuração fornecida; 8.2.30.possuir sistema redundante de ventilação interna e “hot-swappable”, ou seja, com no mínimo 2 (dois) módulos separados para ventilação do equipamento. O esquema de').
et_source_item('et_ocs_134_2025',95,'8.2.15.1').
et_source_location('et_ocs_134_2025',95,pages([34])).
et_specification('et_ocs_134_2025',95,'san_switch_supply_installation_migration_and_support','documented_item','8.2.15.1. possuir créditos de buffer (Buffer Credit) suficientes para o funcionamento na velocidade máxima de até 10 canais fibre channel com distância de 100 km considerando o tamanho médio de frames de 1500 bytes; 8.2.16.suportar implementação de cluster geográfico em ambientes metropolitanos composto por servidores conectados aos comutadores SAN; 8.2.17.permitir configuração de portas como D_Port para diagnóstico e validação dos componentes físicos ou tecnologia similar; 8.2.18.permitir agregar múltiplas conexões entre switches (ISL Trunking) com os switches existentes no ambiente; 8.2.19.implementar agregação de portas (“trunking”) com até 8 portas no mesmo grupo; 8.2.20.implementar balanceamento de carga entre trunkings; 8.2.21.implementar mecanismos de compactação e criptografia do tráfego entre ISLs; 8.2.22.implementar QoS (Qualidade de Serviço) possibilitando tratamento do tráfego originado e “rate limit”; 8.2.23.possuir mecanismo de correção no alinhamento de frames no envio de tráfego via ISL (FEC- Foward Error Correction); 8.2.24.implementar segmentação através de múltiplas zonas baseadas em WWN; 8.2.25.possuir porta Ethernet 100/1000 auto negociável com conector RJ-45 para gerenciamento, configuração e upgrade de firmware; 8.2.26.possuir porta USB para gerenciamento, configuração e upgrade de firmware; 8.2.27.possuir capacidade de upgrade não-disruptiva de firmware; 8.2.28.deve possuir altura máxima de 14U, ser compatível com rack padrão EIA 19” e vir acompanhado de trilhos e acessórios para instalação nesse tipo de rack; 8.2.29.possuir fontes internas de alimentação redundantes e hot swap para operação em 220V-240V. O equipamento deverá ser fornecido com todas as fontes necessárias para operação em sua carga máxima apresentando um consumo máximo de 3 KW por chassi, na configuração fornecida; 8.2.30.possuir sistema redundante de ventilação interna e “hot-swappable”, ou seja, com no mínimo 2 (dois) módulos separados para ventilação do equipamento. O esquema de').
et_provenance('c134_2025_et_00095','et_ocs_134_2025',paragraphs([95])).
et_provenance_page('c134_2025_et_00095','et_ocs_134_2025',pages([34])).
et_clause_scope('c134_2025_et_00095','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00096','ET 8.2.15.1','refrigeração deve receber o ar frio do lado do equipamento que possui as portas FC e liberar o ar quente do lado oposto, respeitando os corredores quentes e frios do CPD;').
clause_of('c134_2025_et_00096','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',96,'refrigeração deve receber o ar frio do lado do equipamento que possui as portas FC e liberar o ar quente do lado oposto, respeitando os corredores quentes e frios do CPD;').
et_source_item('et_ocs_134_2025',96,'pagina_35').
et_source_location('et_ocs_134_2025',96,pages([35])).
et_specification('et_ocs_134_2025',96,'san_switch_supply_installation_migration_and_support','documented_item','refrigeração deve receber o ar frio do lado do equipamento que possui as portas FC e liberar o ar quente do lado oposto, respeitando os corredores quentes e frios do CPD;').
et_provenance('c134_2025_et_00096','et_ocs_134_2025',paragraphs([96])).
et_provenance_page('c134_2025_et_00096','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00096','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00097','ET 8.2.15.1','8.2.31.possuir gerenciamento via SNMP v2c ou v3;').
clause_of('c134_2025_et_00097','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',97,'8.2.31.possuir gerenciamento via SNMP v2c ou v3;').
et_source_item('et_ocs_134_2025',97,'pagina_35').
et_source_location('et_ocs_134_2025',97,pages([35])).
et_specification('et_ocs_134_2025',97,'san_switch_supply_installation_migration_and_support','documented_item','8.2.31.possuir gerenciamento via SNMP v2c ou v3;').
et_provenance('c134_2025_et_00097','et_ocs_134_2025',paragraphs([97])).
et_provenance_page('c134_2025_et_00097','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00097','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00098','ET 8.2.15.1','8.2.32.implementar controle de acesso baseado em regras configuráveis (“Role-Based Access Control” – RBAC);').
clause_of('c134_2025_et_00098','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',98,'8.2.32.implementar controle de acesso baseado em regras configuráveis (“Role-Based Access Control” – RBAC);').
et_source_item('et_ocs_134_2025',98,'pagina_35').
et_source_location('et_ocs_134_2025',98,pages([35])).
et_specification('et_ocs_134_2025',98,'san_switch_supply_installation_migration_and_support','documented_item','8.2.32.implementar controle de acesso baseado em regras configuráveis (“Role-Based Access Control” – RBAC);').
et_provenance('c134_2025_et_00098','et_ocs_134_2025',paragraphs([98])).
et_provenance_page('c134_2025_et_00098','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00098','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00099','ET 8.2.15.1','8.2.33.implementar zoning baseado em hardware (Hardware-enforced zoning);').
clause_of('c134_2025_et_00099','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',99,'8.2.33.implementar zoning baseado em hardware (Hardware-enforced zoning);').
et_source_item('et_ocs_134_2025',99,'pagina_35').
et_source_location('et_ocs_134_2025',99,pages([35])).
et_specification('et_ocs_134_2025',99,'san_switch_supply_installation_migration_and_support','documented_item','8.2.33.implementar zoning baseado em hardware (Hardware-enforced zoning);').
et_provenance('c134_2025_et_00099','et_ocs_134_2025',paragraphs([99])).
et_provenance_page('c134_2025_et_00099','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00099','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00100','ET 8.2.15.1','8.2.34.implementar NTP (Network Time Protocol);').
clause_of('c134_2025_et_00100','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',100,'8.2.34.implementar NTP (Network Time Protocol);').
et_source_item('et_ocs_134_2025',100,'pagina_35').
et_source_location('et_ocs_134_2025',100,pages([35])).
et_specification('et_ocs_134_2025',100,'san_switch_supply_installation_migration_and_support','documented_item','8.2.34.implementar NTP (Network Time Protocol);').
et_provenance('c134_2025_et_00100','et_ocs_134_2025',paragraphs([100])).
et_provenance_page('c134_2025_et_00100','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00100','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00101','ET 8.2.15.1','8.2.35.possuir serviços de isolamento de tráfego, forçando um determinado caminho de acesso entre ISLs;').
clause_of('c134_2025_et_00101','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',101,'8.2.35.possuir serviços de isolamento de tráfego, forçando um determinado caminho de acesso entre ISLs;').
et_source_item('et_ocs_134_2025',101,'pagina_35').
et_source_location('et_ocs_134_2025',101,pages([35])).
et_specification('et_ocs_134_2025',101,'san_switch_supply_installation_migration_and_support','documented_item','8.2.35.possuir serviços de isolamento de tráfego, forçando um determinado caminho de acesso entre ISLs;').
et_provenance('c134_2025_et_00101','et_ocs_134_2025',paragraphs([101])).
et_provenance_page('c134_2025_et_00101','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00101','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00102','ET 8.2.15.1','8.2.36.possuir mecanismo de controle de Buffer Credit “Buffer credit Recovery”;').
clause_of('c134_2025_et_00102','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',102,'8.2.36.possuir mecanismo de controle de Buffer Credit “Buffer credit Recovery”;').
et_source_item('et_ocs_134_2025',102,'pagina_35').
et_source_location('et_ocs_134_2025',102,pages([35])).
et_specification('et_ocs_134_2025',102,'san_switch_supply_installation_migration_and_support','documented_item','8.2.36.possuir mecanismo de controle de Buffer Credit “Buffer credit Recovery”;').
et_provenance('c134_2025_et_00102','et_ocs_134_2025',paragraphs([102])).
et_provenance_page('c134_2025_et_00102','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00102','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00103','ET 8.2.15.1','8.2.37.possuir mecanismo de detecção de congestionamento entre dispositivos conectados ao fabric;').
clause_of('c134_2025_et_00103','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',103,'8.2.37.possuir mecanismo de detecção de congestionamento entre dispositivos conectados ao fabric;').
et_source_item('et_ocs_134_2025',103,'pagina_35').
et_source_location('et_ocs_134_2025',103,pages([35])).
et_specification('et_ocs_134_2025',103,'san_switch_supply_installation_migration_and_support','documented_item','8.2.37.possuir mecanismo de detecção de congestionamento entre dispositivos conectados ao fabric;').
et_provenance('c134_2025_et_00103','et_ocs_134_2025',paragraphs([103])).
et_provenance_page('c134_2025_et_00103','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00103','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00104','ET 8.2.15.1','8.2.38.ser compatível com os equipamentos de origem (initiators) e destino (targets) atualmente conectados na SAN de produção sem perda de nenhuma funcionalidade. No mínimo os equipamentos/configurações listados a seguir devem ser suportados:').
clause_of('c134_2025_et_00104','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',104,'8.2.38.ser compatível com os equipamentos de origem (initiators) e destino (targets) atualmente conectados na SAN de produção sem perda de nenhuma funcionalidade. No mínimo os equipamentos/configurações listados a seguir devem ser suportados:').
et_source_item('et_ocs_134_2025',104,'pagina_35').
et_source_location('et_ocs_134_2025',104,pages([35])).
et_specification('et_ocs_134_2025',104,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.ser compatível com os equipamentos de origem (initiators) e destino (targets) atualmente conectados na SAN de produção sem perda de nenhuma funcionalidade. No mínimo os equipamentos/configurações listados a seguir devem ser suportados:').
et_provenance('c134_2025_et_00104','et_ocs_134_2025',paragraphs([104])).
et_provenance_page('c134_2025_et_00104','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00104','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00105','ET 8.2.38.1','8.2.38.1. Servidores com as configurações detalhadas na tabela a seguir: Equipamento Modelo HBA Sistema Operacional Emulex LPe12000 8Gb ESXi 7.0, RedHat Servidor Huawei PCIe Fibre Channel Enterprise Linux 7.0 e RH2288H V3 Adapter Windows Server 2016 Emulex LPe12000 8Gb Servidor Huawei ESXi 7.0 e RedHat PCIe Fibre Channel RH5885H V3 Enterprise Linux 7.0 Adapter ISP2532-based 8Gb Fibre Servidor Dell Channel to PCI Express ESXi 7.0 PowerEdge R740 HBA').
clause_of('c134_2025_et_00105','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',105,'8.2.38.1. Servidores com as configurações detalhadas na tabela a seguir: Equipamento Modelo HBA Sistema Operacional Emulex LPe12000 8Gb ESXi 7.0, RedHat Servidor Huawei PCIe Fibre Channel Enterprise Linux 7.0 e RH2288H V3 Adapter Windows Server 2016 Emulex LPe12000 8Gb Servidor Huawei ESXi 7.0 e RedHat PCIe Fibre Channel RH5885H V3 Enterprise Linux 7.0 Adapter ISP2532-based 8Gb Fibre Servidor Dell Channel to PCI Express ESXi 7.0 PowerEdge R740 HBA').
et_source_item('et_ocs_134_2025',105,'8.2.38.1').
et_source_location('et_ocs_134_2025',105,pages([35])).
et_specification('et_ocs_134_2025',105,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.1. Servidores com as configurações detalhadas na tabela a seguir: Equipamento Modelo HBA Sistema Operacional Emulex LPe12000 8Gb ESXi 7.0, RedHat Servidor Huawei PCIe Fibre Channel Enterprise Linux 7.0 e RH2288H V3 Adapter Windows Server 2016 Emulex LPe12000 8Gb Servidor Huawei ESXi 7.0 e RedHat PCIe Fibre Channel RH5885H V3 Enterprise Linux 7.0 Adapter ISP2532-based 8Gb Fibre Servidor Dell Channel to PCI Express ESXi 7.0 PowerEdge R740 HBA').
et_provenance('c134_2025_et_00105','et_ocs_134_2025',paragraphs([105])).
et_provenance_page('c134_2025_et_00105','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00105','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00106','ET 8.2.38.2','8.2.38.2. Storage Huawei OceanStor Dorado 6000 V6;').
clause_of('c134_2025_et_00106','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',106,'8.2.38.2. Storage Huawei OceanStor Dorado 6000 V6;').
et_source_item('et_ocs_134_2025',106,'8.2.38.2').
et_source_location('et_ocs_134_2025',106,pages([35])).
et_specification('et_ocs_134_2025',106,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.2. Storage Huawei OceanStor Dorado 6000 V6;').
et_provenance('c134_2025_et_00106','et_ocs_134_2025',paragraphs([106])).
et_provenance_page('c134_2025_et_00106','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00106','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00107','ET 8.2.38.3','8.2.38.3. Storage Hitachi VSP 5200;').
clause_of('c134_2025_et_00107','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',107,'8.2.38.3. Storage Hitachi VSP 5200;').
et_source_item('et_ocs_134_2025',107,'8.2.38.3').
et_source_location('et_ocs_134_2025',107,pages([35])).
et_specification('et_ocs_134_2025',107,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.3. Storage Hitachi VSP 5200;').
et_provenance('c134_2025_et_00107','et_ocs_134_2025',paragraphs([107])).
et_provenance_page('c134_2025_et_00107','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00107','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00108','ET 8.2.38.4','8.2.38.4. Storage IBM FS5035;').
clause_of('c134_2025_et_00108','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',108,'8.2.38.4. Storage IBM FS5035;').
et_source_item('et_ocs_134_2025',108,'8.2.38.4').
et_source_location('et_ocs_134_2025',108,pages([35])).
et_specification('et_ocs_134_2025',108,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.4. Storage IBM FS5035;').
et_provenance('c134_2025_et_00108','et_ocs_134_2025',paragraphs([108])).
et_provenance_page('c134_2025_et_00108','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00108','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00109','ET 8.2.38.5','8.2.38.5. NAS EMC/DELL VNX 5600;').
clause_of('c134_2025_et_00109','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',109,'8.2.38.5. NAS EMC/DELL VNX 5600;').
et_source_item('et_ocs_134_2025',109,'8.2.38.5').
et_source_location('et_ocs_134_2025',109,pages([35])).
et_specification('et_ocs_134_2025',109,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.5. NAS EMC/DELL VNX 5600;').
et_provenance('c134_2025_et_00109','et_ocs_134_2025',paragraphs([109])).
et_provenance_page('c134_2025_et_00109','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00109','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00110','ET 8.2.38.6','8.2.38.6. Fitoteca IBM TS4500;').
clause_of('c134_2025_et_00110','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',110,'8.2.38.6. Fitoteca IBM TS4500;').
et_source_item('et_ocs_134_2025',110,'8.2.38.6').
et_source_location('et_ocs_134_2025',110,pages([35])).
et_specification('et_ocs_134_2025',110,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.6. Fitoteca IBM TS4500;').
et_provenance('c134_2025_et_00110','et_ocs_134_2025',paragraphs([110])).
et_provenance_page('c134_2025_et_00110','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00110','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00111','ET 8.2.38.7','8.2.38.7. DWDM Ciena 6500.').
clause_of('c134_2025_et_00111','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',111,'8.2.38.7. DWDM Ciena 6500.').
et_source_item('et_ocs_134_2025',111,'8.2.38.7').
et_source_location('et_ocs_134_2025',111,pages([35])).
et_specification('et_ocs_134_2025',111,'san_switch_supply_installation_migration_and_support','documented_item','8.2.38.7. DWDM Ciena 6500.').
et_provenance('c134_2025_et_00111','et_ocs_134_2025',paragraphs([111])).
et_provenance_page('c134_2025_et_00111','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00111','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00112','ET 8.3','8.3. O software de gerência da solução deve possuir as seguintes funcionalidades:').
clause_of('c134_2025_et_00112','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',112,'8.3. O software de gerência da solução deve possuir as seguintes funcionalidades:').
et_source_item('et_ocs_134_2025',112,'8.3').
et_source_location('et_ocs_134_2025',112,pages([35])).
et_specification('et_ocs_134_2025',112,'san_switch_supply_installation_migration_and_support','documented_item','8.3. O software de gerência da solução deve possuir as seguintes funcionalidades:').
et_provenance('c134_2025_et_00112','et_ocs_134_2025',paragraphs([112])).
et_provenance_page('c134_2025_et_00112','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00112','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00113','ET 8.3.1','8.3.1. permitir o gerenciamento de todos os comutadores SAN de forma centralizada em uma mesma interface;').
clause_of('c134_2025_et_00113','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',113,'8.3.1. permitir o gerenciamento de todos os comutadores SAN de forma centralizada em uma mesma interface;').
et_source_item('et_ocs_134_2025',113,'8.3.1').
et_source_location('et_ocs_134_2025',113,pages([35])).
et_specification('et_ocs_134_2025',113,'san_switch_supply_installation_migration_and_support','documented_item','8.3.1. permitir o gerenciamento de todos os comutadores SAN de forma centralizada em uma mesma interface;').
et_provenance('c134_2025_et_00113','et_ocs_134_2025',paragraphs([113])).
et_provenance_page('c134_2025_et_00113','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00113','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00114','ET 8.3.2','8.3.2. permitir o gerenciamento de zonings dos comutadores SAN;').
clause_of('c134_2025_et_00114','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',114,'8.3.2. permitir o gerenciamento de zonings dos comutadores SAN;').
et_source_item('et_ocs_134_2025',114,'8.3.2').
et_source_location('et_ocs_134_2025',114,pages([35])).
et_specification('et_ocs_134_2025',114,'san_switch_supply_installation_migration_and_support','documented_item','8.3.2. permitir o gerenciamento de zonings dos comutadores SAN;').
et_provenance('c134_2025_et_00114','et_ocs_134_2025',paragraphs([114])).
et_provenance_page('c134_2025_et_00114','et_ocs_134_2025',pages([35])).
et_clause_scope('c134_2025_et_00114','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00115','ET 8.3.3','8.3.3. fornecer uma visualização gráfica da topologia do ambiente com contadores de desempenho em tempo real, ou seja, as conexões da topologia deverão mudar de cor de acordo com o estado delas;').
clause_of('c134_2025_et_00115','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',115,'8.3.3. fornecer uma visualização gráfica da topologia do ambiente com contadores de desempenho em tempo real, ou seja, as conexões da topologia deverão mudar de cor de acordo com o estado delas;').
et_source_item('et_ocs_134_2025',115,'8.3.3').
et_source_location('et_ocs_134_2025',115,pages([36])).
et_specification('et_ocs_134_2025',115,'san_switch_supply_installation_migration_and_support','documented_item','8.3.3. fornecer uma visualização gráfica da topologia do ambiente com contadores de desempenho em tempo real, ou seja, as conexões da topologia deverão mudar de cor de acordo com o estado delas;').
et_provenance('c134_2025_et_00115','et_ocs_134_2025',paragraphs([115])).
et_provenance_page('c134_2025_et_00115','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00115','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00116','ET 8.3.4','8.3.4. possuir capacidade de gerar diagnósticos “online”;').
clause_of('c134_2025_et_00116','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',116,'8.3.4. possuir capacidade de gerar diagnósticos “online”;').
et_source_item('et_ocs_134_2025',116,'8.3.4').
et_source_location('et_ocs_134_2025',116,pages([36])).
et_specification('et_ocs_134_2025',116,'san_switch_supply_installation_migration_and_support','documented_item','8.3.4. possuir capacidade de gerar diagnósticos “online”;').
et_provenance('c134_2025_et_00116','et_ocs_134_2025',paragraphs([116])).
et_provenance_page('c134_2025_et_00116','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00116','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00117','ET 8.3.5','8.3.5. exibir condições de erro, tais como portas off-line e erros CRC (Cyclic Redundancy Check);').
clause_of('c134_2025_et_00117','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',117,'8.3.5. exibir condições de erro, tais como portas off-line e erros CRC (Cyclic Redundancy Check);').
et_source_item('et_ocs_134_2025',117,'8.3.5').
et_source_location('et_ocs_134_2025',117,pages([36])).
et_specification('et_ocs_134_2025',117,'san_switch_supply_installation_migration_and_support','documented_item','8.3.5. exibir condições de erro, tais como portas off-line e erros CRC (Cyclic Redundancy Check);').
et_provenance('c134_2025_et_00117','et_ocs_134_2025',paragraphs([117])).
et_provenance_page('c134_2025_et_00117','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00117','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00118','ET 8.3.6','8.3.6. possuir capacidade de atualizar o firmware dos comutadores SAN;').
clause_of('c134_2025_et_00118','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',118,'8.3.6. possuir capacidade de atualizar o firmware dos comutadores SAN;').
et_source_item('et_ocs_134_2025',118,'8.3.6').
et_source_location('et_ocs_134_2025',118,pages([36])).
et_specification('et_ocs_134_2025',118,'san_switch_supply_installation_migration_and_support','documented_item','8.3.6. possuir capacidade de atualizar o firmware dos comutadores SAN;').
et_provenance('c134_2025_et_00118','et_ocs_134_2025',paragraphs([118])).
et_provenance_page('c134_2025_et_00118','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00118','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00119','ET 8.3.7','8.3.7. permitir a monitoração de desempenho “fim a fim” dos componentes do fabric;').
clause_of('c134_2025_et_00119','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',119,'8.3.7. permitir a monitoração de desempenho “fim a fim” dos componentes do fabric;').
et_source_item('et_ocs_134_2025',119,'8.3.7').
et_source_location('et_ocs_134_2025',119,pages([36])).
et_specification('et_ocs_134_2025',119,'san_switch_supply_installation_migration_and_support','documented_item','8.3.7. permitir a monitoração de desempenho “fim a fim” dos componentes do fabric;').
et_provenance('c134_2025_et_00119','et_ocs_134_2025',paragraphs([119])).
et_provenance_page('c134_2025_et_00119','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00119','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00120','ET 8.3.8','8.3.8. possuir estatísticas de utilização e erros, por interface e por porta;').
clause_of('c134_2025_et_00120','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',120,'8.3.8. possuir estatísticas de utilização e erros, por interface e por porta;').
et_source_item('et_ocs_134_2025',120,'8.3.8').
et_source_location('et_ocs_134_2025',120,pages([36])).
et_specification('et_ocs_134_2025',120,'san_switch_supply_installation_migration_and_support','documented_item','8.3.8. possuir estatísticas de utilização e erros, por interface e por porta;').
et_provenance('c134_2025_et_00120','et_ocs_134_2025',paragraphs([120])).
et_provenance_page('c134_2025_et_00120','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00120','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00121','ET 8.3.9','8.3.9. possuir ferramenta de gerência nativa, acessível através de protocolo http ou ssh; 8.3.10.possuir recurso de monitoramento de uso e performance da SAN, Lâminas e Portas; 8.3.11.deve ser possível acessar o histórico dos dados de performance e eventos dos últimos 30 (trinta) dias; 8.3.12.possuir mecanismo de armazenar as configurações dos comutadores SAN e permitir restaurar versões anteriores; 8.3.13.possuir mecanismo de envios de alertas decorrentes de monitoração pró-ativa dos componentes físicos e lógicos do switch. O envio de alertas deverá ser feito através de email e syslog; 8.3.14.ser disponibilizado em formato de appliance virtual ou rodar em máquina virtual compatível com a plataforma de virtualização VMware ESXi 8.0 existente no BNDES;').
clause_of('c134_2025_et_00121','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',121,'8.3.9. possuir ferramenta de gerência nativa, acessível através de protocolo http ou ssh; 8.3.10.possuir recurso de monitoramento de uso e performance da SAN, Lâminas e Portas; 8.3.11.deve ser possível acessar o histórico dos dados de performance e eventos dos últimos 30 (trinta) dias; 8.3.12.possuir mecanismo de armazenar as configurações dos comutadores SAN e permitir restaurar versões anteriores; 8.3.13.possuir mecanismo de envios de alertas decorrentes de monitoração pró-ativa dos componentes físicos e lógicos do switch. O envio de alertas deverá ser feito através de email e syslog; 8.3.14.ser disponibilizado em formato de appliance virtual ou rodar em máquina virtual compatível com a plataforma de virtualização VMware ESXi 8.0 existente no BNDES;').
et_source_item('et_ocs_134_2025',121,'8.3.9').
et_source_location('et_ocs_134_2025',121,pages([36])).
et_specification('et_ocs_134_2025',121,'san_switch_supply_installation_migration_and_support','documented_item','8.3.9. possuir ferramenta de gerência nativa, acessível através de protocolo http ou ssh; 8.3.10.possuir recurso de monitoramento de uso e performance da SAN, Lâminas e Portas; 8.3.11.deve ser possível acessar o histórico dos dados de performance e eventos dos últimos 30 (trinta) dias; 8.3.12.possuir mecanismo de armazenar as configurações dos comutadores SAN e permitir restaurar versões anteriores; 8.3.13.possuir mecanismo de envios de alertas decorrentes de monitoração pró-ativa dos componentes físicos e lógicos do switch. O envio de alertas deverá ser feito através de email e syslog; 8.3.14.ser disponibilizado em formato de appliance virtual ou rodar em máquina virtual compatível com a plataforma de virtualização VMware ESXi 8.0 existente no BNDES;').
et_provenance('c134_2025_et_00121','et_ocs_134_2025',paragraphs([121])).
et_provenance_page('c134_2025_et_00121','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00121','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00122','ET 8.3.14.1','8.3.14.1. caso o software de gerência não seja fornecido em formato de appliance virtual, deve ser compatível com os sistemas operacionais em uso pelo BNDES:').
clause_of('c134_2025_et_00122','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',122,'8.3.14.1. caso o software de gerência não seja fornecido em formato de appliance virtual, deve ser compatível com os sistemas operacionais em uso pelo BNDES:').
et_source_item('et_ocs_134_2025',122,'8.3.14.1').
et_source_location('et_ocs_134_2025',122,pages([36])).
et_specification('et_ocs_134_2025',122,'san_switch_supply_installation_migration_and_support','documented_item','8.3.14.1. caso o software de gerência não seja fornecido em formato de appliance virtual, deve ser compatível com os sistemas operacionais em uso pelo BNDES:').
et_provenance('c134_2025_et_00122','et_ocs_134_2025',paragraphs([122])).
et_provenance_page('c134_2025_et_00122','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00122','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00123','ET 8.3.14.1.1','8.3.14.1.1. Red Hat Enterprise Linux 8 ou 9;').
clause_of('c134_2025_et_00123','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',123,'8.3.14.1.1. Red Hat Enterprise Linux 8 ou 9;').
et_source_item('et_ocs_134_2025',123,'8.3.14.1.1').
et_source_location('et_ocs_134_2025',123,pages([36])).
et_specification('et_ocs_134_2025',123,'san_switch_supply_installation_migration_and_support','documented_item','8.3.14.1.1. Red Hat Enterprise Linux 8 ou 9;').
et_provenance('c134_2025_et_00123','et_ocs_134_2025',paragraphs([123])).
et_provenance_page('c134_2025_et_00123','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00123','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00124','ET 8.3.14.1.2','8.3.14.1.2. Windows Server 2019.').
clause_of('c134_2025_et_00124','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',124,'8.3.14.1.2. Windows Server 2019.').
et_source_item('et_ocs_134_2025',124,'8.3.14.1.2').
et_source_location('et_ocs_134_2025',124,pages([36])).
et_specification('et_ocs_134_2025',124,'san_switch_supply_installation_migration_and_support','documented_item','8.3.14.1.2. Windows Server 2019.').
et_provenance('c134_2025_et_00124','et_ocs_134_2025',paragraphs([124])).
et_provenance_page('c134_2025_et_00124','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00124','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00125','ET 8.4','8.4. CARACTERÍSTICAS FÍSICAS E ELÉTRICAS').
clause_of('c134_2025_et_00125','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',125,'8.4. CARACTERÍSTICAS FÍSICAS E ELÉTRICAS').
et_source_item('et_ocs_134_2025',125,'8.4').
et_source_location('et_ocs_134_2025',125,pages([36])).
et_specification('et_ocs_134_2025',125,'san_switch_supply_installation_migration_and_support','documented_item','8.4. CARACTERÍSTICAS FÍSICAS E ELÉTRICAS').
et_provenance('c134_2025_et_00125','et_ocs_134_2025',paragraphs([125])).
et_provenance_page('c134_2025_et_00125','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00125','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00126','ET 8.4.1','8.4.1. Alimentação redundante: cada comutador SAN deverá operar utilizando duas linhas de fornecimento de energia elétrica de forma que a solução continue em operação em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentação do Datacenter irá fornecer no máximo 10 kW, com configuração de circuitos bifásicos (2 fases + neutro + terra) ou trifásicos (3 fases + neutro + terra), ambos com frequência de 60Hz e diferença de tensão de 220V entre fases.').
clause_of('c134_2025_et_00126','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',126,'8.4.1. Alimentação redundante: cada comutador SAN deverá operar utilizando duas linhas de fornecimento de energia elétrica de forma que a solução continue em operação em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentação do Datacenter irá fornecer no máximo 10 kW, com configuração de circuitos bifásicos (2 fases + neutro + terra) ou trifásicos (3 fases + neutro + terra), ambos com frequência de 60Hz e diferença de tensão de 220V entre fases.').
et_source_item('et_ocs_134_2025',126,'8.4.1').
et_source_location('et_ocs_134_2025',126,pages([36])).
et_specification('et_ocs_134_2025',126,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1. Alimentação redundante: cada comutador SAN deverá operar utilizando duas linhas de fornecimento de energia elétrica de forma que a solução continue em operação em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentação do Datacenter irá fornecer no máximo 10 kW, com configuração de circuitos bifásicos (2 fases + neutro + terra) ou trifásicos (3 fases + neutro + terra), ambos com frequência de 60Hz e diferença de tensão de 220V entre fases.').
et_provenance('c134_2025_et_00126','et_ocs_134_2025',paragraphs([126])).
et_provenance_page('c134_2025_et_00126','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00126','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00127','ET 8.4.1.1','8.4.1.1. O funcionamento da alimentação e fonte redundante, deve ser testada antes da solução entrar em produção.').
clause_of('c134_2025_et_00127','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',127,'8.4.1.1. O funcionamento da alimentação e fonte redundante, deve ser testada antes da solução entrar em produção.').
et_source_item('et_ocs_134_2025',127,'8.4.1.1').
et_source_location('et_ocs_134_2025',127,pages([36])).
et_specification('et_ocs_134_2025',127,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.1. O funcionamento da alimentação e fonte redundante, deve ser testada antes da solução entrar em produção.').
et_provenance('c134_2025_et_00127','et_ocs_134_2025',paragraphs([127])).
et_provenance_page('c134_2025_et_00127','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00127','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00128','ET 8.4.1.2','8.4.1.2. Consumo de energia: O consumo de cada comutador SAN não poderá ultrapassar 3 (três) kW.').
clause_of('c134_2025_et_00128','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',128,'8.4.1.2. Consumo de energia: O consumo de cada comutador SAN não poderá ultrapassar 3 (três) kW.').
et_source_item('et_ocs_134_2025',128,'8.4.1.2').
et_source_location('et_ocs_134_2025',128,pages([36])).
et_specification('et_ocs_134_2025',128,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.2. Consumo de energia: O consumo de cada comutador SAN não poderá ultrapassar 3 (três) kW.').
et_provenance('c134_2025_et_00128','et_ocs_134_2025',paragraphs([128])).
et_provenance_page('c134_2025_et_00128','et_ocs_134_2025',pages([36])).
et_clause_scope('c134_2025_et_00128','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00129','ET 8.4.1.3','8.4.1.3. Peso máximo: cada comutador SAN deverá atender as restrições de carga do piso elevado conforme abaixo: • Carga concentrada máxima de 500 kg. • Carga distribuída máxima de 1.400 kg/m2. • Carga rolante máxima de 300 kg (roda de 3”).').
clause_of('c134_2025_et_00129','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',129,'8.4.1.3. Peso máximo: cada comutador SAN deverá atender as restrições de carga do piso elevado conforme abaixo: • Carga concentrada máxima de 500 kg. • Carga distribuída máxima de 1.400 kg/m2. • Carga rolante máxima de 300 kg (roda de 3”).').
et_source_item('et_ocs_134_2025',129,'8.4.1.3').
et_source_location('et_ocs_134_2025',129,pages([37])).
et_specification('et_ocs_134_2025',129,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.3. Peso máximo: cada comutador SAN deverá atender as restrições de carga do piso elevado conforme abaixo: • Carga concentrada máxima de 500 kg. • Carga distribuída máxima de 1.400 kg/m2. • Carga rolante máxima de 300 kg (roda de 3”).').
et_provenance('c134_2025_et_00129','et_ocs_134_2025',paragraphs([129])).
et_provenance_page('c134_2025_et_00129','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00129','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00130','ET 8.4.1.4','8.4.1.4. Dimensões físicas e bastidores (racks): A CONTRATADA deverá instalar os comutadores SAN em racks já existentes nos datacenters do BNDES e, na capacidade máxima solicitada, não deverá ocupar mais do que 14 U.').
clause_of('c134_2025_et_00130','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',130,'8.4.1.4. Dimensões físicas e bastidores (racks): A CONTRATADA deverá instalar os comutadores SAN em racks já existentes nos datacenters do BNDES e, na capacidade máxima solicitada, não deverá ocupar mais do que 14 U.').
et_source_item('et_ocs_134_2025',130,'8.4.1.4').
et_source_location('et_ocs_134_2025',130,pages([37])).
et_specification('et_ocs_134_2025',130,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.4. Dimensões físicas e bastidores (racks): A CONTRATADA deverá instalar os comutadores SAN em racks já existentes nos datacenters do BNDES e, na capacidade máxima solicitada, não deverá ocupar mais do que 14 U.').
et_provenance('c134_2025_et_00130','et_ocs_134_2025',paragraphs([130])).
et_provenance_page('c134_2025_et_00130','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00130','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00131','ET 8.4.1.5','8.4.1.5. A CONTRATADA deverá observar que a solução e quaisquer componentes necessários à sua instalação (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensões limite são 2,0 m de altura e 0,9 m de largura e deverão ser observados todos os espaços disponíveis para sua movimentação até a localização definitiva dentro dos CPDs.').
clause_of('c134_2025_et_00131','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',131,'8.4.1.5. A CONTRATADA deverá observar que a solução e quaisquer componentes necessários à sua instalação (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensões limite são 2,0 m de altura e 0,9 m de largura e deverão ser observados todos os espaços disponíveis para sua movimentação até a localização definitiva dentro dos CPDs.').
et_source_item('et_ocs_134_2025',131,'8.4.1.5').
et_source_location('et_ocs_134_2025',131,pages([37])).
et_specification('et_ocs_134_2025',131,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.5. A CONTRATADA deverá observar que a solução e quaisquer componentes necessários à sua instalação (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensões limite são 2,0 m de altura e 0,9 m de largura e deverão ser observados todos os espaços disponíveis para sua movimentação até a localização definitiva dentro dos CPDs.').
et_provenance('c134_2025_et_00131','et_ocs_134_2025',paragraphs([131])).
et_provenance_page('c134_2025_et_00131','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00131','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00132','ET 8.4.1.6','8.4.1.6. Refrigeração a ar: deve ser totalmente refrigerado a ar e possuir exaustão do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustão for feita pelo topo dos racks, deverá ser fornecido e instalado pela CONTRATADA os rebatedores e acessórios necessários para preservar a segregação de corredores quentes e frios do CPD do BNDES.').
clause_of('c134_2025_et_00132','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',132,'8.4.1.6. Refrigeração a ar: deve ser totalmente refrigerado a ar e possuir exaustão do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustão for feita pelo topo dos racks, deverá ser fornecido e instalado pela CONTRATADA os rebatedores e acessórios necessários para preservar a segregação de corredores quentes e frios do CPD do BNDES.').
et_source_item('et_ocs_134_2025',132,'8.4.1.6').
et_source_location('et_ocs_134_2025',132,pages([37])).
et_specification('et_ocs_134_2025',132,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.6. Refrigeração a ar: deve ser totalmente refrigerado a ar e possuir exaustão do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustão for feita pelo topo dos racks, deverá ser fornecido e instalado pela CONTRATADA os rebatedores e acessórios necessários para preservar a segregação de corredores quentes e frios do CPD do BNDES.').
et_provenance('c134_2025_et_00132','et_ocs_134_2025',paragraphs([132])).
et_provenance_page('c134_2025_et_00132','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00132','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00133','ET 8.4.1.7','8.4.1.7. A solução deve ser capaz de operar entre 18°C e 32°C.').
clause_of('c134_2025_et_00133','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',133,'8.4.1.7. A solução deve ser capaz de operar entre 18°C e 32°C.').
et_source_item('et_ocs_134_2025',133,'8.4.1.7').
et_source_location('et_ocs_134_2025',133,pages([37])).
et_specification('et_ocs_134_2025',133,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.7. A solução deve ser capaz de operar entre 18°C e 32°C.').
et_provenance('c134_2025_et_00133','et_ocs_134_2025',paragraphs([133])).
et_provenance_page('c134_2025_et_00133','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00133','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00134','ET 8.4.1.8','8.4.1.8. As soluções deverão possuir ventiladores hot-pluggable, com redundância N+1, ou seja, deve haver um ventilador adicional para redundância, de forma que seja possível substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento').
clause_of('c134_2025_et_00134','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',134,'8.4.1.8. As soluções deverão possuir ventiladores hot-pluggable, com redundância N+1, ou seja, deve haver um ventilador adicional para redundância, de forma que seja possível substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento').
et_source_item('et_ocs_134_2025',134,'8.4.1.8').
et_source_location('et_ocs_134_2025',134,pages([37])).
et_specification('et_ocs_134_2025',134,'san_switch_supply_installation_migration_and_support','documented_item','8.4.1.8. As soluções deverão possuir ventiladores hot-pluggable, com redundância N+1, ou seja, deve haver um ventilador adicional para redundância, de forma que seja possível substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento').
et_provenance('c134_2025_et_00134','et_ocs_134_2025',paragraphs([134])).
et_provenance_page('c134_2025_et_00134','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00134','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00135','ET 9','9. PRAZOS E CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS DE TREINAMENTO, INSTALAÇÃO E MIGRAÇÃO').
clause_of('c134_2025_et_00135','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',135,'9. PRAZOS E CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS DE TREINAMENTO, INSTALAÇÃO E MIGRAÇÃO').
et_source_item('et_ocs_134_2025',135,'9').
et_source_location('et_ocs_134_2025',135,pages([37])).
et_specification('et_ocs_134_2025',135,'san_switch_supply_installation_migration_and_support','documented_item','9. PRAZOS E CONDIÇÕES DA ENTREGA DOS PRODUTOS E DA PRESTAÇÃO DOS SERVIÇOS DE TREINAMENTO, INSTALAÇÃO E MIGRAÇÃO').
et_provenance('c134_2025_et_00135','et_ocs_134_2025',paragraphs([135])).
et_provenance_page('c134_2025_et_00135','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00135','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00136','ET 9.1','9.1. O BNDES encaminhará à CONTRATADA uma solicitação formal de entrega para os dois CPDs autorizando a CONTRATADA a tomar as providências necessárias para a entrega dos materiais nas Unidades Funcionais do BNDES.').
clause_of('c134_2025_et_00136','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',136,'9.1. O BNDES encaminhará à CONTRATADA uma solicitação formal de entrega para os dois CPDs autorizando a CONTRATADA a tomar as providências necessárias para a entrega dos materiais nas Unidades Funcionais do BNDES.').
et_source_item('et_ocs_134_2025',136,'9.1').
et_source_location('et_ocs_134_2025',136,pages([37])).
et_specification('et_ocs_134_2025',136,'san_switch_supply_installation_migration_and_support','documented_item','9.1. O BNDES encaminhará à CONTRATADA uma solicitação formal de entrega para os dois CPDs autorizando a CONTRATADA a tomar as providências necessárias para a entrega dos materiais nas Unidades Funcionais do BNDES.').
et_provenance('c134_2025_et_00136','et_ocs_134_2025',paragraphs([136])).
et_provenance_page('c134_2025_et_00136','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00136','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00137','ET 9.2','9.2. A entrega em cada localidade deverá ser comunicada ao Gestor do Contrato com antecedência prévia de 24 (vinte e quatro) horas. Nesta comunicação, deverá ser enviada ao Gestor do Contrato a relação dos materiais a serem entregues, identificados pelos respectivos part-numbers e números de série, dimensões, peso e quantidade de volumes que serão entregues, bem como, cópia das notas fiscais de remessa que acompanharão as mercadorias durante o transporte.').
clause_of('c134_2025_et_00137','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',137,'9.2. A entrega em cada localidade deverá ser comunicada ao Gestor do Contrato com antecedência prévia de 24 (vinte e quatro) horas. Nesta comunicação, deverá ser enviada ao Gestor do Contrato a relação dos materiais a serem entregues, identificados pelos respectivos part-numbers e números de série, dimensões, peso e quantidade de volumes que serão entregues, bem como, cópia das notas fiscais de remessa que acompanharão as mercadorias durante o transporte.').
et_source_item('et_ocs_134_2025',137,'9.2').
et_source_location('et_ocs_134_2025',137,pages([37])).
et_specification('et_ocs_134_2025',137,'san_switch_supply_installation_migration_and_support','documented_item','9.2. A entrega em cada localidade deverá ser comunicada ao Gestor do Contrato com antecedência prévia de 24 (vinte e quatro) horas. Nesta comunicação, deverá ser enviada ao Gestor do Contrato a relação dos materiais a serem entregues, identificados pelos respectivos part-numbers e números de série, dimensões, peso e quantidade de volumes que serão entregues, bem como, cópia das notas fiscais de remessa que acompanharão as mercadorias durante o transporte.').
et_provenance('c134_2025_et_00137','et_ocs_134_2025',paragraphs([137])).
et_provenance_page('c134_2025_et_00137','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00137','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00138','ET 9.3','9.3. A entrega deverá ser realizada de segunda a sexta-feira, nos seguintes horários: das 10h30min às 12h30min e das 13h30min às 16h30min. Entregas fora destes dias e horários só poderão ser realizadas com a anuência do gestor do contrato.').
clause_of('c134_2025_et_00138','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',138,'9.3. A entrega deverá ser realizada de segunda a sexta-feira, nos seguintes horários: das 10h30min às 12h30min e das 13h30min às 16h30min. Entregas fora destes dias e horários só poderão ser realizadas com a anuência do gestor do contrato.').
et_source_item('et_ocs_134_2025',138,'9.3').
et_source_location('et_ocs_134_2025',138,pages([37])).
et_specification('et_ocs_134_2025',138,'san_switch_supply_installation_migration_and_support','documented_item','9.3. A entrega deverá ser realizada de segunda a sexta-feira, nos seguintes horários: das 10h30min às 12h30min e das 13h30min às 16h30min. Entregas fora destes dias e horários só poderão ser realizadas com a anuência do gestor do contrato.').
et_provenance('c134_2025_et_00138','et_ocs_134_2025',paragraphs([138])).
et_provenance_page('c134_2025_et_00138','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00138','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00139','ET 9.4','9.4. A CONTRATADA será responsável pela entrega das mercadorias nas áreas indicadas pelo BNDES em cada endereço, devendo prover a equipe, as ferramentas e os equipamentos necessários para realizar o transporte.').
clause_of('c134_2025_et_00139','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',139,'9.4. A CONTRATADA será responsável pela entrega das mercadorias nas áreas indicadas pelo BNDES em cada endereço, devendo prover a equipe, as ferramentas e os equipamentos necessários para realizar o transporte.').
et_source_item('et_ocs_134_2025',139,'9.4').
et_source_location('et_ocs_134_2025',139,pages([37])).
et_specification('et_ocs_134_2025',139,'san_switch_supply_installation_migration_and_support','documented_item','9.4. A CONTRATADA será responsável pela entrega das mercadorias nas áreas indicadas pelo BNDES em cada endereço, devendo prover a equipe, as ferramentas e os equipamentos necessários para realizar o transporte.').
et_provenance('c134_2025_et_00139','et_ocs_134_2025',paragraphs([139])).
et_provenance_page('c134_2025_et_00139','et_ocs_134_2025',pages([37])).
et_clause_scope('c134_2025_et_00139','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00140','ET 9.5','9.5. Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA não apresenta os recursos necessários para realizar o serviço de maneira adequada, a entrega poderá ser cancelada, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. A CONTRATADA deverá corrigir as falhas apontadas pelo BNDES e reagendar o serviço de entrega.').
clause_of('c134_2025_et_00140','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',140,'9.5. Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA não apresenta os recursos necessários para realizar o serviço de maneira adequada, a entrega poderá ser cancelada, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. A CONTRATADA deverá corrigir as falhas apontadas pelo BNDES e reagendar o serviço de entrega.').
et_source_item('et_ocs_134_2025',140,'9.5').
et_source_location('et_ocs_134_2025',140,pages([38])).
et_specification('et_ocs_134_2025',140,'san_switch_supply_installation_migration_and_support','documented_item','9.5. Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA não apresenta os recursos necessários para realizar o serviço de maneira adequada, a entrega poderá ser cancelada, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. A CONTRATADA deverá corrigir as falhas apontadas pelo BNDES e reagendar o serviço de entrega.').
et_provenance('c134_2025_et_00140','et_ocs_134_2025',paragraphs([140])).
et_provenance_page('c134_2025_et_00140','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00140','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00141','ET 9.6','9.6. A CONTRATADA deverá cumprir em até 30 (trinta) dias corridos, contados a partir da solicitação formal de entrega, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão dos “Termos de Recebimento Provisório”:').
clause_of('c134_2025_et_00141','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',141,'9.6. A CONTRATADA deverá cumprir em até 30 (trinta) dias corridos, contados a partir da solicitação formal de entrega, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão dos “Termos de Recebimento Provisório”:').
et_source_item('et_ocs_134_2025',141,'9.6').
et_source_location('et_ocs_134_2025',141,pages([38])).
et_specification('et_ocs_134_2025',141,'san_switch_supply_installation_migration_and_support','documented_item','9.6. A CONTRATADA deverá cumprir em até 30 (trinta) dias corridos, contados a partir da solicitação formal de entrega, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão dos “Termos de Recebimento Provisório”:').
et_provenance('c134_2025_et_00141','et_ocs_134_2025',paragraphs([141])).
et_provenance_page('c134_2025_et_00141','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00141','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00142','ET 9.6.1','9.6.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
clause_of('c134_2025_et_00142','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',142,'9.6.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_source_item('et_ocs_134_2025',142,'9.6.1').
et_source_location('et_ocs_134_2025',142,pages([38])).
et_specification('et_ocs_134_2025',142,'san_switch_supply_installation_migration_and_support','documented_item','9.6.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_provenance('c134_2025_et_00142','et_ocs_134_2025',paragraphs([142])).
et_provenance_page('c134_2025_et_00142','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00142','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00143','ET 9.6.2','9.6.2. Realizar a comprovação de vínculo jurídico de um profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega, treinamento e instalação, até a emissão do “Termo de Recebimento Definitivo”.').
clause_of('c134_2025_et_00143','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',143,'9.6.2. Realizar a comprovação de vínculo jurídico de um profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega, treinamento e instalação, até a emissão do “Termo de Recebimento Definitivo”.').
et_source_item('et_ocs_134_2025',143,'9.6.2').
et_source_location('et_ocs_134_2025',143,pages([38])).
et_specification('et_ocs_134_2025',143,'san_switch_supply_installation_migration_and_support','documented_item','9.6.2. Realizar a comprovação de vínculo jurídico de um profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega, treinamento e instalação, até a emissão do “Termo de Recebimento Definitivo”.').
et_provenance('c134_2025_et_00143','et_ocs_134_2025',paragraphs([143])).
et_provenance_page('c134_2025_et_00143','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00143','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00144','ET 9.6.3','9.6.3. Realizar a comprovação de vínculo jurídico de um profissional que será o Gerente Técnico, responsável pelo treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
clause_of('c134_2025_et_00144','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',144,'9.6.3. Realizar a comprovação de vínculo jurídico de um profissional que será o Gerente Técnico, responsável pelo treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
et_source_item('et_ocs_134_2025',144,'9.6.3').
et_source_location('et_ocs_134_2025',144,pages([38])).
et_specification('et_ocs_134_2025',144,'san_switch_supply_installation_migration_and_support','documented_item','9.6.3. Realizar a comprovação de vínculo jurídico de um profissional que será o Gerente Técnico, responsável pelo treinamento, instalação e suporte durante o período de testes, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
et_provenance('c134_2025_et_00144','et_ocs_134_2025',paragraphs([144])).
et_provenance_page('c134_2025_et_00144','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00144','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00145','ET 9.6.4','9.6.4. A CONTRATADA poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 9.6.2 e').
clause_of('c134_2025_et_00145','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',145,'9.6.4. A CONTRATADA poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 9.6.2 e').
et_source_item('et_ocs_134_2025',145,'9.6.4').
et_source_location('et_ocs_134_2025',145,pages([38])).
et_specification('et_ocs_134_2025',145,'san_switch_supply_installation_migration_and_support','documented_item','9.6.4. A CONTRATADA poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 9.6.2 e').
et_provenance('c134_2025_et_00145','et_ocs_134_2025',paragraphs([145])).
et_provenance_page('c134_2025_et_00145','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00145','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00146','ET 9.6.3','9.6.3 acima.').
clause_of('c134_2025_et_00146','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',146,'9.6.3 acima.').
et_source_item('et_ocs_134_2025',146,'9.6.3').
et_source_location('et_ocs_134_2025',146,pages([38])).
et_specification('et_ocs_134_2025',146,'san_switch_supply_installation_migration_and_support','documented_item','9.6.3 acima.').
et_provenance('c134_2025_et_00146','et_ocs_134_2025',paragraphs([146])).
et_provenance_page('c134_2025_et_00146','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00146','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00147','ET 9.6.5','9.6.5. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital;').
clause_of('c134_2025_et_00147','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',147,'9.6.5. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital;').
et_source_item('et_ocs_134_2025',147,'9.6.5').
et_source_location('et_ocs_134_2025',147,pages([38])).
et_specification('et_ocs_134_2025',147,'san_switch_supply_installation_migration_and_support','documented_item','9.6.5. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital;').
et_provenance('c134_2025_et_00147','et_ocs_134_2025',paragraphs([147])).
et_provenance_page('c134_2025_et_00147','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00147','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00148','ET 9.7','9.7. A CONTRATADA deverá cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitação formal de entrega da solução em cada localidade, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão do “Termo de Recebimento Provisório”:').
clause_of('c134_2025_et_00148','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',148,'9.7. A CONTRATADA deverá cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitação formal de entrega da solução em cada localidade, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão do “Termo de Recebimento Provisório”:').
et_source_item('et_ocs_134_2025',148,'9.7').
et_source_location('et_ocs_134_2025',148,pages([38])).
et_specification('et_ocs_134_2025',148,'san_switch_supply_installation_migration_and_support','documented_item','9.7. A CONTRATADA deverá cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitação formal de entrega da solução em cada localidade, emitida através de email ou carta pelo Gestor do Contrato, os seguintes requisitos, como condição para emissão do “Termo de Recebimento Provisório”:').
et_provenance('c134_2025_et_00148','et_ocs_134_2025',paragraphs([148])).
et_provenance_page('c134_2025_et_00148','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00148','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00149','ET 9.7.1','9.7.1. Realizar uma reunião de planejamento da entrega, com a equipe do BNDES, onde serão apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
clause_of('c134_2025_et_00149','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',149,'9.7.1. Realizar uma reunião de planejamento da entrega, com a equipe do BNDES, onde serão apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
et_source_item('et_ocs_134_2025',149,'9.7.1').
et_source_location('et_ocs_134_2025',149,pages([38])).
et_specification('et_ocs_134_2025',149,'san_switch_supply_installation_migration_and_support','documented_item','9.7.1. Realizar uma reunião de planejamento da entrega, com a equipe do BNDES, onde serão apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
et_provenance('c134_2025_et_00149','et_ocs_134_2025',paragraphs([149])).
et_provenance_page('c134_2025_et_00149','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00149','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00150','ET 9.7.2','9.7.2. Entregar todos os componentes da solução ofertada, relacionados com a solicitação de entrega emitida, conforme quantidades e localidades estabelecidas no item 2;').
clause_of('c134_2025_et_00150','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',150,'9.7.2. Entregar todos os componentes da solução ofertada, relacionados com a solicitação de entrega emitida, conforme quantidades e localidades estabelecidas no item 2;').
et_source_item('et_ocs_134_2025',150,'9.7.2').
et_source_location('et_ocs_134_2025',150,pages([38])).
et_specification('et_ocs_134_2025',150,'san_switch_supply_installation_migration_and_support','documented_item','9.7.2. Entregar todos os componentes da solução ofertada, relacionados com a solicitação de entrega emitida, conforme quantidades e localidades estabelecidas no item 2;').
et_provenance('c134_2025_et_00150','et_ocs_134_2025',paragraphs([150])).
et_provenance_page('c134_2025_et_00150','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00150','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00151','ET 9.7.3','9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentação da nota fiscal, para equipamentos fabricados em território nacional ou importados que tenham sido adquiridos diretamente pela representação do fabricante dos equipamentos estabelecida em território nacional. Para equipamentos fabricados no exterior que tenham sido importados').
clause_of('c134_2025_et_00151','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',151,'9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentação da nota fiscal, para equipamentos fabricados em território nacional ou importados que tenham sido adquiridos diretamente pela representação do fabricante dos equipamentos estabelecida em território nacional. Para equipamentos fabricados no exterior que tenham sido importados').
et_source_item('et_ocs_134_2025',151,'9.7.3').
et_source_location('et_ocs_134_2025',151,pages([38])).
et_specification('et_ocs_134_2025',151,'san_switch_supply_installation_migration_and_support','documented_item','9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentação da nota fiscal, para equipamentos fabricados em território nacional ou importados que tenham sido adquiridos diretamente pela representação do fabricante dos equipamentos estabelecida em território nacional. Para equipamentos fabricados no exterior que tenham sido importados').
et_provenance('c134_2025_et_00151','et_ocs_134_2025',paragraphs([151])).
et_provenance_page('c134_2025_et_00151','et_ocs_134_2025',pages([38])).
et_clause_scope('c134_2025_et_00151','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00152','ET 9.7.3','diretamente pela CONTRATADA ou que não tenham sido adquiridos junto à representação do fabricante dos equipamentos em território nacional, será obrigatório apresentar, também, a guia de importação emitida pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente (ICMS – importação) ou documento equivalente;').
clause_of('c134_2025_et_00152','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',152,'diretamente pela CONTRATADA ou que não tenham sido adquiridos junto à representação do fabricante dos equipamentos em território nacional, será obrigatório apresentar, também, a guia de importação emitida pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente (ICMS – importação) ou documento equivalente;').
et_source_item('et_ocs_134_2025',152,'pagina_39').
et_source_location('et_ocs_134_2025',152,pages([39])).
et_specification('et_ocs_134_2025',152,'san_switch_supply_installation_migration_and_support','documented_item','diretamente pela CONTRATADA ou que não tenham sido adquiridos junto à representação do fabricante dos equipamentos em território nacional, será obrigatório apresentar, também, a guia de importação emitida pela alfândega brasileira, juntamente com a comprovação da quitação do tributo estadual correspondente (ICMS – importação) ou documento equivalente;').
et_provenance('c134_2025_et_00152','et_ocs_134_2025',paragraphs([152])).
et_provenance_page('c134_2025_et_00152','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00152','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00153','ET 9.7.4','9.7.4. Entregar declaração do fabricante dos equipamentos ofertados que os mesmos serão suportados durante toda a vigência do contrato.').
clause_of('c134_2025_et_00153','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',153,'9.7.4. Entregar declaração do fabricante dos equipamentos ofertados que os mesmos serão suportados durante toda a vigência do contrato.').
et_source_item('et_ocs_134_2025',153,'9.7.4').
et_source_location('et_ocs_134_2025',153,pages([39])).
et_specification('et_ocs_134_2025',153,'san_switch_supply_installation_migration_and_support','documented_item','9.7.4. Entregar declaração do fabricante dos equipamentos ofertados que os mesmos serão suportados durante toda a vigência do contrato.').
et_provenance('c134_2025_et_00153','et_ocs_134_2025',paragraphs([153])).
et_provenance_page('c134_2025_et_00153','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00153','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00154','ET 9.7.5','9.7.5. Entregar documentação comprobatória da contratação da garantia e da assistência técnica junto ao fabricante da solução ofertada, pelo prazo previsto nestas Especificações Técnicas e conforme declaração prestada para atendimento ao item 7.1.3 destas Especificações;').
clause_of('c134_2025_et_00154','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',154,'9.7.5. Entregar documentação comprobatória da contratação da garantia e da assistência técnica junto ao fabricante da solução ofertada, pelo prazo previsto nestas Especificações Técnicas e conforme declaração prestada para atendimento ao item 7.1.3 destas Especificações;').
et_source_item('et_ocs_134_2025',154,'9.7.5').
et_source_location('et_ocs_134_2025',154,pages([39])).
et_specification('et_ocs_134_2025',154,'san_switch_supply_installation_migration_and_support','documented_item','9.7.5. Entregar documentação comprobatória da contratação da garantia e da assistência técnica junto ao fabricante da solução ofertada, pelo prazo previsto nestas Especificações Técnicas e conforme declaração prestada para atendimento ao item 7.1.3 destas Especificações;').
et_provenance('c134_2025_et_00154','et_ocs_134_2025',paragraphs([154])).
et_provenance_page('c134_2025_et_00154','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00154','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00155','ET 9.8','9.8. A CONTRATADA deverá concluir a prestação do Serviço de Treinamento, conforme previsto no item 11 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da solicitação formal de início do serviço, emitida através de email ou carta pelo Gestor do Contrato.').
clause_of('c134_2025_et_00155','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',155,'9.8. A CONTRATADA deverá concluir a prestação do Serviço de Treinamento, conforme previsto no item 11 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da solicitação formal de início do serviço, emitida através de email ou carta pelo Gestor do Contrato.').
et_source_item('et_ocs_134_2025',155,'9.8').
et_source_location('et_ocs_134_2025',155,pages([39])).
et_specification('et_ocs_134_2025',155,'san_switch_supply_installation_migration_and_support','documented_item','9.8. A CONTRATADA deverá concluir a prestação do Serviço de Treinamento, conforme previsto no item 11 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da solicitação formal de início do serviço, emitida através de email ou carta pelo Gestor do Contrato.').
et_provenance('c134_2025_et_00155','et_ocs_134_2025',paragraphs([155])).
et_provenance_page('c134_2025_et_00155','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00155','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00156','ET 9.9','9.9. A CONTRATADA deverá concluir a prestação do Serviço de Instalação da Solução, conforme previsto no item 12 destas especificações, em até 15 (quinze) dias corridos, contados a partir da data de emissão do “Termo de Recebimento Provisório” (ver item 10.1.1)').
clause_of('c134_2025_et_00156','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',156,'9.9. A CONTRATADA deverá concluir a prestação do Serviço de Instalação da Solução, conforme previsto no item 12 destas especificações, em até 15 (quinze) dias corridos, contados a partir da data de emissão do “Termo de Recebimento Provisório” (ver item 10.1.1)').
et_source_item('et_ocs_134_2025',156,'9.9').
et_source_location('et_ocs_134_2025',156,pages([39])).
et_specification('et_ocs_134_2025',156,'san_switch_supply_installation_migration_and_support','documented_item','9.9. A CONTRATADA deverá concluir a prestação do Serviço de Instalação da Solução, conforme previsto no item 12 destas especificações, em até 15 (quinze) dias corridos, contados a partir da data de emissão do “Termo de Recebimento Provisório” (ver item 10.1.1)').
et_provenance('c134_2025_et_00156','et_ocs_134_2025',paragraphs([156])).
et_provenance_page('c134_2025_et_00156','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00156','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00157','ET 9.10','9.10. A CONTRATADA deverá concluir a prestação do Serviço de Migração, conforme previsto no item 13 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da data de emissão do “Termo de Recebimento do Serviço de Instalação” (ver item 10.1.3)').
clause_of('c134_2025_et_00157','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',157,'9.10. A CONTRATADA deverá concluir a prestação do Serviço de Migração, conforme previsto no item 13 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da data de emissão do “Termo de Recebimento do Serviço de Instalação” (ver item 10.1.3)').
et_source_item('et_ocs_134_2025',157,'9.10').
et_source_location('et_ocs_134_2025',157,pages([39])).
et_specification('et_ocs_134_2025',157,'san_switch_supply_installation_migration_and_support','documented_item','9.10. A CONTRATADA deverá concluir a prestação do Serviço de Migração, conforme previsto no item 13 destas especificações, em até 60 (sessenta) dias corridos, contados a partir da data de emissão do “Termo de Recebimento do Serviço de Instalação” (ver item 10.1.3)').
et_provenance('c134_2025_et_00157','et_ocs_134_2025',paragraphs([157])).
et_provenance_page('c134_2025_et_00157','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00157','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00158','ET 9.11','9.11. A CONTRATADA deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com o treinamento, instalação e assistência técnica durante o período de testes, por outro profissional igualmente qualificado, por motivo de ausência de qualquer natureza. A substituição deverá ocorrer em no máximo 24 horas do início da ausência verificada;').
clause_of('c134_2025_et_00158','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',158,'9.11. A CONTRATADA deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com o treinamento, instalação e assistência técnica durante o período de testes, por outro profissional igualmente qualificado, por motivo de ausência de qualquer natureza. A substituição deverá ocorrer em no máximo 24 horas do início da ausência verificada;').
et_source_item('et_ocs_134_2025',158,'9.11').
et_source_location('et_ocs_134_2025',158,pages([39])).
et_specification('et_ocs_134_2025',158,'san_switch_supply_installation_migration_and_support','documented_item','9.11. A CONTRATADA deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com o treinamento, instalação e assistência técnica durante o período de testes, por outro profissional igualmente qualificado, por motivo de ausência de qualquer natureza. A substituição deverá ocorrer em no máximo 24 horas do início da ausência verificada;').
et_provenance('c134_2025_et_00158','et_ocs_134_2025',paragraphs([158])).
et_provenance_page('c134_2025_et_00158','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00158','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00159','ET 10','10. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
clause_of('c134_2025_et_00159','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',159,'10. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
et_source_item('et_ocs_134_2025',159,'10').
et_source_location('et_ocs_134_2025',159,pages([39])).
et_specification('et_ocs_134_2025',159,'san_switch_supply_installation_migration_and_support','documented_item','10. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
et_provenance('c134_2025_et_00159','et_ocs_134_2025',paragraphs([159])).
et_provenance_page('c134_2025_et_00159','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00159','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00160','ET 10.1','10.1. Serão observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e serviços contratados:').
clause_of('c134_2025_et_00160','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',160,'10.1. Serão observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e serviços contratados:').
et_source_item('et_ocs_134_2025',160,'10.1').
et_source_location('et_ocs_134_2025',160,pages([39])).
et_specification('et_ocs_134_2025',160,'san_switch_supply_installation_migration_and_support','documented_item','10.1. Serão observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e serviços contratados:').
et_provenance('c134_2025_et_00160','et_ocs_134_2025',paragraphs([160])).
et_provenance_page('c134_2025_et_00160','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00160','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00161','ET 10.1.1','10.1.1. Após a conclusão da etapa descrita no item 9.7, será emitido o “Termo de Recebimento Provisório”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços;').
clause_of('c134_2025_et_00161','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',161,'10.1.1. Após a conclusão da etapa descrita no item 9.7, será emitido o “Termo de Recebimento Provisório”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços;').
et_source_item('et_ocs_134_2025',161,'10.1.1').
et_source_location('et_ocs_134_2025',161,pages([39])).
et_specification('et_ocs_134_2025',161,'san_switch_supply_installation_migration_and_support','documented_item','10.1.1. Após a conclusão da etapa descrita no item 9.7, será emitido o “Termo de Recebimento Provisório”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços;').
et_provenance('c134_2025_et_00161','et_ocs_134_2025',paragraphs([161])).
et_provenance_page('c134_2025_et_00161','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00161','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00162','ET 10.1.2','10.1.2. Após a conclusão da etapa descrita no item 9.8, será emitido o “Termo de Recebimento do Treinamento”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços, e será pago o valor do Serviço de Treinamento (item 2 da Planilha de Formação de Preços);').
clause_of('c134_2025_et_00162','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',162,'10.1.2. Após a conclusão da etapa descrita no item 9.8, será emitido o “Termo de Recebimento do Treinamento”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços, e será pago o valor do Serviço de Treinamento (item 2 da Planilha de Formação de Preços);').
et_source_item('et_ocs_134_2025',162,'10.1.2').
et_source_location('et_ocs_134_2025',162,pages([39])).
et_specification('et_ocs_134_2025',162,'san_switch_supply_installation_migration_and_support','documented_item','10.1.2. Após a conclusão da etapa descrita no item 9.8, será emitido o “Termo de Recebimento do Treinamento”, em até 5 (cinco) dias úteis, pela Comissão de Recebimento de Materiais e Serviços, e será pago o valor do Serviço de Treinamento (item 2 da Planilha de Formação de Preços);').
et_provenance('c134_2025_et_00162','et_ocs_134_2025',paragraphs([162])).
et_provenance_page('c134_2025_et_00162','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00162','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00163','ET 10.1.3','10.1.3. Após a conclusão da etapa descrita no item 9.9, será emitido o “Termo de Recebimento da Instalação”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Instalação (item 3 da Planilha de Formação de Preços);').
clause_of('c134_2025_et_00163','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',163,'10.1.3. Após a conclusão da etapa descrita no item 9.9, será emitido o “Termo de Recebimento da Instalação”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Instalação (item 3 da Planilha de Formação de Preços);').
et_source_item('et_ocs_134_2025',163,'10.1.3').
et_source_location('et_ocs_134_2025',163,pages([39])).
et_specification('et_ocs_134_2025',163,'san_switch_supply_installation_migration_and_support','documented_item','10.1.3. Após a conclusão da etapa descrita no item 9.9, será emitido o “Termo de Recebimento da Instalação”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Instalação (item 3 da Planilha de Formação de Preços);').
et_provenance('c134_2025_et_00163','et_ocs_134_2025',paragraphs([163])).
et_provenance_page('c134_2025_et_00163','et_ocs_134_2025',pages([39])).
et_clause_scope('c134_2025_et_00163','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00164','ET 10.1.4','10.1.4. Após a conclusão da etapa descrita no item 9.10, será emitido o “Termo de Recebimento do Serviço de Migração”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Migração (item 4 da Planilha de Formação de Preços);').
clause_of('c134_2025_et_00164','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',164,'10.1.4. Após a conclusão da etapa descrita no item 9.10, será emitido o “Termo de Recebimento do Serviço de Migração”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Migração (item 4 da Planilha de Formação de Preços);').
et_source_item('et_ocs_134_2025',164,'10.1.4').
et_source_location('et_ocs_134_2025',164,pages([40])).
et_specification('et_ocs_134_2025',164,'san_switch_supply_installation_migration_and_support','documented_item','10.1.4. Após a conclusão da etapa descrita no item 9.10, será emitido o “Termo de Recebimento do Serviço de Migração”, em até 5 (cinco) dias úteis, e será pago o valor do Serviço de Migração (item 4 da Planilha de Formação de Preços);').
et_provenance('c134_2025_et_00164','et_ocs_134_2025',paragraphs([164])).
et_provenance_page('c134_2025_et_00164','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00164','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00165','ET 10.1.5','10.1.5. A partir da data de emissão do “Termo de Recebimento do Serviço de Migração”, a Comissão de Recebimento de Materiais e Serviços realizará os testes das funcionalidades implementadas com a configuração dos equipamentos, devendo os testes ser concluídos em até 30 (trinta) dias corridos.').
clause_of('c134_2025_et_00165','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',165,'10.1.5. A partir da data de emissão do “Termo de Recebimento do Serviço de Migração”, a Comissão de Recebimento de Materiais e Serviços realizará os testes das funcionalidades implementadas com a configuração dos equipamentos, devendo os testes ser concluídos em até 30 (trinta) dias corridos.').
et_source_item('et_ocs_134_2025',165,'10.1.5').
et_source_location('et_ocs_134_2025',165,pages([40])).
et_specification('et_ocs_134_2025',165,'san_switch_supply_installation_migration_and_support','documented_item','10.1.5. A partir da data de emissão do “Termo de Recebimento do Serviço de Migração”, a Comissão de Recebimento de Materiais e Serviços realizará os testes das funcionalidades implementadas com a configuração dos equipamentos, devendo os testes ser concluídos em até 30 (trinta) dias corridos.').
et_provenance('c134_2025_et_00165','et_ocs_134_2025',paragraphs([165])).
et_provenance_page('c134_2025_et_00165','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00165','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00166','ET 10.1.6','10.1.6. Uma vez aprovados os testes de funcionalidades pela Comissão de Recebimento de Materiais e Serviços, será emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e softwares da solução ofertada (item 1 da Planilha de Formação de Preços).').
clause_of('c134_2025_et_00166','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',166,'10.1.6. Uma vez aprovados os testes de funcionalidades pela Comissão de Recebimento de Materiais e Serviços, será emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e softwares da solução ofertada (item 1 da Planilha de Formação de Preços).').
et_source_item('et_ocs_134_2025',166,'10.1.6').
et_source_location('et_ocs_134_2025',166,pages([40])).
et_specification('et_ocs_134_2025',166,'san_switch_supply_installation_migration_and_support','documented_item','10.1.6. Uma vez aprovados os testes de funcionalidades pela Comissão de Recebimento de Materiais e Serviços, será emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e softwares da solução ofertada (item 1 da Planilha de Formação de Preços).').
et_provenance('c134_2025_et_00166','et_ocs_134_2025',paragraphs([166])).
et_provenance_page('c134_2025_et_00166','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00166','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00167','ET 10.1.7','10.1.7. A CONTRATADA deverá solucionar, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento de Materiais e Serviços, referentes ao funcionamento e às funcionalidades implementadas com a configuração dos equipamentos, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c134_2025_et_00167','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',167,'10.1.7. A CONTRATADA deverá solucionar, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento de Materiais e Serviços, referentes ao funcionamento e às funcionalidades implementadas com a configuração dos equipamentos, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_134_2025',167,'10.1.7').
et_source_location('et_ocs_134_2025',167,pages([40])).
et_specification('et_ocs_134_2025',167,'san_switch_supply_installation_migration_and_support','documented_item','10.1.7. A CONTRATADA deverá solucionar, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento de Materiais e Serviços, referentes ao funcionamento e às funcionalidades implementadas com a configuração dos equipamentos, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c134_2025_et_00167','et_ocs_134_2025',paragraphs([167])).
et_provenance_page('c134_2025_et_00167','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00167','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00168','ET 10.2','10.2. Serão observados os seguintes procedimentos relativos ao Serviço de Assistência Técnica (item 6 da Planilha de Formação de Preços):').
clause_of('c134_2025_et_00168','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',168,'10.2. Serão observados os seguintes procedimentos relativos ao Serviço de Assistência Técnica (item 6 da Planilha de Formação de Preços):').
et_source_item('et_ocs_134_2025',168,'10.2').
et_source_location('et_ocs_134_2025',168,pages([40])).
et_specification('et_ocs_134_2025',168,'san_switch_supply_installation_migration_and_support','documented_item','10.2. Serão observados os seguintes procedimentos relativos ao Serviço de Assistência Técnica (item 6 da Planilha de Formação de Preços):').
et_provenance('c134_2025_et_00168','et_ocs_134_2025',paragraphs([168])).
et_provenance_page('c134_2025_et_00168','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00168','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00169','ET 10.2.1','10.2.1. O início da prestação do serviço de assistência técnica, a ser prestado pela CONTRATADA, para cada um dos CPDs do BNDES, de acordo com as características e prazos descritos no item 15, e, consequentemente, a contagem da vigência contratual e do prazo para fins de pagamento, coincidirá com a data de emissão do respectivo ”Termo de Recebimento da Instalação” (item 10.1.3)').
clause_of('c134_2025_et_00169','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',169,'10.2.1. O início da prestação do serviço de assistência técnica, a ser prestado pela CONTRATADA, para cada um dos CPDs do BNDES, de acordo com as características e prazos descritos no item 15, e, consequentemente, a contagem da vigência contratual e do prazo para fins de pagamento, coincidirá com a data de emissão do respectivo ”Termo de Recebimento da Instalação” (item 10.1.3)').
et_source_item('et_ocs_134_2025',169,'10.2.1').
et_source_location('et_ocs_134_2025',169,pages([40])).
et_specification('et_ocs_134_2025',169,'san_switch_supply_installation_migration_and_support','documented_item','10.2.1. O início da prestação do serviço de assistência técnica, a ser prestado pela CONTRATADA, para cada um dos CPDs do BNDES, de acordo com as características e prazos descritos no item 15, e, consequentemente, a contagem da vigência contratual e do prazo para fins de pagamento, coincidirá com a data de emissão do respectivo ”Termo de Recebimento da Instalação” (item 10.1.3)').
et_provenance('c134_2025_et_00169','et_ocs_134_2025',paragraphs([169])).
et_provenance_page('c134_2025_et_00169','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00169','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00170','ET 10.2.2','10.2.2. O prazo da prestação do serviço de assistência técnica será de 60 (sessenta) meses, contados a partir da emissão do “Termo de Recebimento da Instalação”;').
clause_of('c134_2025_et_00170','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',170,'10.2.2. O prazo da prestação do serviço de assistência técnica será de 60 (sessenta) meses, contados a partir da emissão do “Termo de Recebimento da Instalação”;').
et_source_item('et_ocs_134_2025',170,'10.2.2').
et_source_location('et_ocs_134_2025',170,pages([40])).
et_specification('et_ocs_134_2025',170,'san_switch_supply_installation_migration_and_support','documented_item','10.2.2. O prazo da prestação do serviço de assistência técnica será de 60 (sessenta) meses, contados a partir da emissão do “Termo de Recebimento da Instalação”;').
et_provenance('c134_2025_et_00170','et_ocs_134_2025',paragraphs([170])).
et_provenance_page('c134_2025_et_00170','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00170','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00171','ET 10.2.3','10.2.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
clause_of('c134_2025_et_00171','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',171,'10.2.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
et_source_item('et_ocs_134_2025',171,'10.2.3').
et_source_location('et_ocs_134_2025',171,pages([40])).
et_specification('et_ocs_134_2025',171,'san_switch_supply_installation_migration_and_support','documented_item','10.2.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
et_provenance('c134_2025_et_00171','et_ocs_134_2025',paragraphs([171])).
et_provenance_page('c134_2025_et_00171','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00171','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00172','ET 10.2.4','10.2.4. O valor correspondente ao serviço de assistência técnica será pago, após ateste do gestor do contrato, mensalmente em até 10 dias úteis após a apresentação da nota fiscal / fatura dos serviços;').
clause_of('c134_2025_et_00172','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',172,'10.2.4. O valor correspondente ao serviço de assistência técnica será pago, após ateste do gestor do contrato, mensalmente em até 10 dias úteis após a apresentação da nota fiscal / fatura dos serviços;').
et_source_item('et_ocs_134_2025',172,'10.2.4').
et_source_location('et_ocs_134_2025',172,pages([40])).
et_specification('et_ocs_134_2025',172,'san_switch_supply_installation_migration_and_support','documented_item','10.2.4. O valor correspondente ao serviço de assistência técnica será pago, após ateste do gestor do contrato, mensalmente em até 10 dias úteis após a apresentação da nota fiscal / fatura dos serviços;').
et_provenance('c134_2025_et_00172','et_ocs_134_2025',paragraphs([172])).
et_provenance_page('c134_2025_et_00172','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00172','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00173','ET 10.2.5','10.2.5. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c134_2025_et_00173','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',173,'10.2.5. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
et_source_item('et_ocs_134_2025',173,'10.2.5').
et_source_location('et_ocs_134_2025',173,pages([40])).
et_specification('et_ocs_134_2025',173,'san_switch_supply_installation_migration_and_support','documented_item','10.2.5. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
et_provenance('c134_2025_et_00173','et_ocs_134_2025',paragraphs([173])).
et_provenance_page('c134_2025_et_00173','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00173','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00174','ET 10.2.6','10.2.6. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c134_2025_et_00174','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',174,'10.2.6. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_134_2025',174,'10.2.6').
et_source_location('et_ocs_134_2025',174,pages([40])).
et_specification('et_ocs_134_2025',174,'san_switch_supply_installation_migration_and_support','documented_item','10.2.6. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c134_2025_et_00174','et_ocs_134_2025',paragraphs([174])).
et_provenance_page('c134_2025_et_00174','et_ocs_134_2025',pages([40])).
et_clause_scope('c134_2025_et_00174','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00175','ET 10.3','10.3. As atividades de manutenção evolutiva deverão estar subordinadas a solicitações de abertura e relatórios de fechamento destes tipos de serviço, considerando sempre uma solicitação prévia formal do BNDES e posterior aceite das atividades realizadas. Tais procedimentos serão acordados no início da utilização do serviço, conforme detalhado no item 14.').
clause_of('c134_2025_et_00175','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',175,'10.3. As atividades de manutenção evolutiva deverão estar subordinadas a solicitações de abertura e relatórios de fechamento destes tipos de serviço, considerando sempre uma solicitação prévia formal do BNDES e posterior aceite das atividades realizadas. Tais procedimentos serão acordados no início da utilização do serviço, conforme detalhado no item 14.').
et_source_item('et_ocs_134_2025',175,'10.3').
et_source_location('et_ocs_134_2025',175,pages([41])).
et_specification('et_ocs_134_2025',175,'san_switch_supply_installation_migration_and_support','documented_item','10.3. As atividades de manutenção evolutiva deverão estar subordinadas a solicitações de abertura e relatórios de fechamento destes tipos de serviço, considerando sempre uma solicitação prévia formal do BNDES e posterior aceite das atividades realizadas. Tais procedimentos serão acordados no início da utilização do serviço, conforme detalhado no item 14.').
et_provenance('c134_2025_et_00175','et_ocs_134_2025',paragraphs([175])).
et_provenance_page('c134_2025_et_00175','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00175','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00176','ET 10.3.1','10.3.1. O consumo de horas em quantidade superior à quantidade aprovada pelo BNDES ficará sob inteira responsabilidade da CONTRATADA, não gerando ônus algum para o BNDES.').
clause_of('c134_2025_et_00176','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',176,'10.3.1. O consumo de horas em quantidade superior à quantidade aprovada pelo BNDES ficará sob inteira responsabilidade da CONTRATADA, não gerando ônus algum para o BNDES.').
et_source_item('et_ocs_134_2025',176,'10.3.1').
et_source_location('et_ocs_134_2025',176,pages([41])).
et_specification('et_ocs_134_2025',176,'san_switch_supply_installation_migration_and_support','documented_item','10.3.1. O consumo de horas em quantidade superior à quantidade aprovada pelo BNDES ficará sob inteira responsabilidade da CONTRATADA, não gerando ônus algum para o BNDES.').
et_provenance('c134_2025_et_00176','et_ocs_134_2025',paragraphs([176])).
et_provenance_page('c134_2025_et_00176','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00176','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00177','ET 10.3.2','10.3.2. O BNDES pagará, no máximo, pela quantidade de horas orçadas na Ordem de Serviço. Caso seja utilizada uma quantidade de horas menor do que a aprovada, o BNDES pagará somente pela quantidade de horas efetivamente trabalhadas.').
clause_of('c134_2025_et_00177','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',177,'10.3.2. O BNDES pagará, no máximo, pela quantidade de horas orçadas na Ordem de Serviço. Caso seja utilizada uma quantidade de horas menor do que a aprovada, o BNDES pagará somente pela quantidade de horas efetivamente trabalhadas.').
et_source_item('et_ocs_134_2025',177,'10.3.2').
et_source_location('et_ocs_134_2025',177,pages([41])).
et_specification('et_ocs_134_2025',177,'san_switch_supply_installation_migration_and_support','documented_item','10.3.2. O BNDES pagará, no máximo, pela quantidade de horas orçadas na Ordem de Serviço. Caso seja utilizada uma quantidade de horas menor do que a aprovada, o BNDES pagará somente pela quantidade de horas efetivamente trabalhadas.').
et_provenance('c134_2025_et_00177','et_ocs_134_2025',paragraphs([177])).
et_provenance_page('c134_2025_et_00177','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00177','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00178','ET 11','11. SERVIÇO DE TREINAMENTO').
clause_of('c134_2025_et_00178','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',178,'11. SERVIÇO DE TREINAMENTO').
et_source_item('et_ocs_134_2025',178,'11').
et_source_location('et_ocs_134_2025',178,pages([41])).
et_specification('et_ocs_134_2025',178,'san_switch_supply_installation_migration_and_support','documented_item','11. SERVIÇO DE TREINAMENTO').
et_provenance('c134_2025_et_00178','et_ocs_134_2025',paragraphs([178])).
et_provenance_page('c134_2025_et_00178','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00178','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00179','ET 11.1','11.1. A CONTRATADA deverá prestar treinamento para duas turmas de profissionais do BNDES, não concomitantes em horário. Uma turma utilizará o período da manhã, das 09:00 às 13:00, e outra o período da tarde, das 15:00 às 19:00. Cada turma poderá ter até 8 participantes.').
clause_of('c134_2025_et_00179','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',179,'11.1. A CONTRATADA deverá prestar treinamento para duas turmas de profissionais do BNDES, não concomitantes em horário. Uma turma utilizará o período da manhã, das 09:00 às 13:00, e outra o período da tarde, das 15:00 às 19:00. Cada turma poderá ter até 8 participantes.').
et_source_item('et_ocs_134_2025',179,'11.1').
et_source_location('et_ocs_134_2025',179,pages([41])).
et_specification('et_ocs_134_2025',179,'san_switch_supply_installation_migration_and_support','documented_item','11.1. A CONTRATADA deverá prestar treinamento para duas turmas de profissionais do BNDES, não concomitantes em horário. Uma turma utilizará o período da manhã, das 09:00 às 13:00, e outra o período da tarde, das 15:00 às 19:00. Cada turma poderá ter até 8 participantes.').
et_provenance('c134_2025_et_00179','et_ocs_134_2025',paragraphs([179])).
et_provenance_page('c134_2025_et_00179','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00179','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00180','ET 11.2','11.2. A carga horária mínima do treinamento é de 20 (vinte) horas para cada turma, devendo ser realizado nas dependências do BNDES no Rio de Janeiro ou de forma on-line através de ferramenta de videoconferência, conforme acordo com o BNDES.').
clause_of('c134_2025_et_00180','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',180,'11.2. A carga horária mínima do treinamento é de 20 (vinte) horas para cada turma, devendo ser realizado nas dependências do BNDES no Rio de Janeiro ou de forma on-line através de ferramenta de videoconferência, conforme acordo com o BNDES.').
et_source_item('et_ocs_134_2025',180,'11.2').
et_source_location('et_ocs_134_2025',180,pages([41])).
et_specification('et_ocs_134_2025',180,'san_switch_supply_installation_migration_and_support','documented_item','11.2. A carga horária mínima do treinamento é de 20 (vinte) horas para cada turma, devendo ser realizado nas dependências do BNDES no Rio de Janeiro ou de forma on-line através de ferramenta de videoconferência, conforme acordo com o BNDES.').
et_provenance('c134_2025_et_00180','et_ocs_134_2025',paragraphs([180])).
et_provenance_page('c134_2025_et_00180','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00180','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00181','ET 11.3','11.3. O treinamento deve ser realizado em datas acordadas com o BNDES e dentro do prazo estabelecido no item 9.8.').
clause_of('c134_2025_et_00181','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',181,'11.3. O treinamento deve ser realizado em datas acordadas com o BNDES e dentro do prazo estabelecido no item 9.8.').
et_source_item('et_ocs_134_2025',181,'11.3').
et_source_location('et_ocs_134_2025',181,pages([41])).
et_specification('et_ocs_134_2025',181,'san_switch_supply_installation_migration_and_support','documented_item','11.3. O treinamento deve ser realizado em datas acordadas com o BNDES e dentro do prazo estabelecido no item 9.8.').
et_provenance('c134_2025_et_00181','et_ocs_134_2025',paragraphs([181])).
et_provenance_page('c134_2025_et_00181','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00181','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00182','ET 11.4','11.4. O conteúdo programático do treinamento deverá abordar os procedimentos referentes à instalação, configuração e operação da solução de comutadores SAN, incluindo os softwares de gerenciamento da solução, e deverá ser discutido com a equipe técnica do BNDES e aprovado pelo Gestor do Contrato antes do início do treinamento.').
clause_of('c134_2025_et_00182','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',182,'11.4. O conteúdo programático do treinamento deverá abordar os procedimentos referentes à instalação, configuração e operação da solução de comutadores SAN, incluindo os softwares de gerenciamento da solução, e deverá ser discutido com a equipe técnica do BNDES e aprovado pelo Gestor do Contrato antes do início do treinamento.').
et_source_item('et_ocs_134_2025',182,'11.4').
et_source_location('et_ocs_134_2025',182,pages([41])).
et_specification('et_ocs_134_2025',182,'san_switch_supply_installation_migration_and_support','documented_item','11.4. O conteúdo programático do treinamento deverá abordar os procedimentos referentes à instalação, configuração e operação da solução de comutadores SAN, incluindo os softwares de gerenciamento da solução, e deverá ser discutido com a equipe técnica do BNDES e aprovado pelo Gestor do Contrato antes do início do treinamento.').
et_provenance('c134_2025_et_00182','et_ocs_134_2025',paragraphs([182])).
et_provenance_page('c134_2025_et_00182','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00182','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00183','ET 11.5','11.5. A CONTRATADA deverá fornecer material didático impresso ou em formato eletrônico oficial do fabricante ou aprovado pelo Gestor do Contrato, em português ou inglês, cobrindo o conteúdo aprovado, e que será utilizado pelos alunos em sala de aula.').
clause_of('c134_2025_et_00183','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',183,'11.5. A CONTRATADA deverá fornecer material didático impresso ou em formato eletrônico oficial do fabricante ou aprovado pelo Gestor do Contrato, em português ou inglês, cobrindo o conteúdo aprovado, e que será utilizado pelos alunos em sala de aula.').
et_source_item('et_ocs_134_2025',183,'11.5').
et_source_location('et_ocs_134_2025',183,pages([41])).
et_specification('et_ocs_134_2025',183,'san_switch_supply_installation_migration_and_support','documented_item','11.5. A CONTRATADA deverá fornecer material didático impresso ou em formato eletrônico oficial do fabricante ou aprovado pelo Gestor do Contrato, em português ou inglês, cobrindo o conteúdo aprovado, e que será utilizado pelos alunos em sala de aula.').
et_provenance('c134_2025_et_00183','et_ocs_134_2025',paragraphs([183])).
et_provenance_page('c134_2025_et_00183','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00183','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00184','ET 11.6','11.6. Esse treinamento deverá ser ministrado por instrutor(es) devidamente preparados(s), com comprovação documental de que possui(em) treinamento oficial do fabricante para prestar(em) serviços de treinamento da solução ofertada.').
clause_of('c134_2025_et_00184','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',184,'11.6. Esse treinamento deverá ser ministrado por instrutor(es) devidamente preparados(s), com comprovação documental de que possui(em) treinamento oficial do fabricante para prestar(em) serviços de treinamento da solução ofertada.').
et_source_item('et_ocs_134_2025',184,'11.6').
et_source_location('et_ocs_134_2025',184,pages([41])).
et_specification('et_ocs_134_2025',184,'san_switch_supply_installation_migration_and_support','documented_item','11.6. Esse treinamento deverá ser ministrado por instrutor(es) devidamente preparados(s), com comprovação documental de que possui(em) treinamento oficial do fabricante para prestar(em) serviços de treinamento da solução ofertada.').
et_provenance('c134_2025_et_00184','et_ocs_134_2025',paragraphs([184])).
et_provenance_page('c134_2025_et_00184','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00184','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00185','ET 11.7','11.7. A CONTRATADA deverá submeter ao BNDES, em até 15 dias, contados a partir da solicitação formal do BNDES, os seguintes itens:').
clause_of('c134_2025_et_00185','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',185,'11.7. A CONTRATADA deverá submeter ao BNDES, em até 15 dias, contados a partir da solicitação formal do BNDES, os seguintes itens:').
et_source_item('et_ocs_134_2025',185,'11.7').
et_source_location('et_ocs_134_2025',185,pages([41])).
et_specification('et_ocs_134_2025',185,'san_switch_supply_installation_migration_and_support','documented_item','11.7. A CONTRATADA deverá submeter ao BNDES, em até 15 dias, contados a partir da solicitação formal do BNDES, os seguintes itens:').
et_provenance('c134_2025_et_00185','et_ocs_134_2025',paragraphs([185])).
et_provenance_page('c134_2025_et_00185','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00185','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00186','ET 11.7.1','11.7.1. A ementa e o material didático do treinamento para análise e aprovação do BNDES;').
clause_of('c134_2025_et_00186','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',186,'11.7.1. A ementa e o material didático do treinamento para análise e aprovação do BNDES;').
et_source_item('et_ocs_134_2025',186,'11.7.1').
et_source_location('et_ocs_134_2025',186,pages([41])).
et_specification('et_ocs_134_2025',186,'san_switch_supply_installation_migration_and_support','documented_item','11.7.1. A ementa e o material didático do treinamento para análise e aprovação do BNDES;').
et_provenance('c134_2025_et_00186','et_ocs_134_2025',paragraphs([186])).
et_provenance_page('c134_2025_et_00186','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00186','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00187','ET 11.7.2','11.7.2. Relação dos profissionais que irão ministrar o treinamento, com a comprovação documental aludida no item 11.6;').
clause_of('c134_2025_et_00187','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',187,'11.7.2. Relação dos profissionais que irão ministrar o treinamento, com a comprovação documental aludida no item 11.6;').
et_source_item('et_ocs_134_2025',187,'11.7.2').
et_source_location('et_ocs_134_2025',187,pages([41])).
et_specification('et_ocs_134_2025',187,'san_switch_supply_installation_migration_and_support','documented_item','11.7.2. Relação dos profissionais que irão ministrar o treinamento, com a comprovação documental aludida no item 11.6;').
et_provenance('c134_2025_et_00187','et_ocs_134_2025',paragraphs([187])).
et_provenance_page('c134_2025_et_00187','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00187','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00188','ET 11.8','11.8. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, a CONTRATADA deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos,').
clause_of('c134_2025_et_00188','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',188,'11.8. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, a CONTRATADA deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos,').
et_source_item('et_ocs_134_2025',188,'11.8').
et_source_location('et_ocs_134_2025',188,pages([41])).
et_specification('et_ocs_134_2025',188,'san_switch_supply_installation_migration_and_support','documented_item','11.8. Caso o conteúdo programático, material didático ou instrutores do treinamento não sejam aprovados, a CONTRATADA deverá providenciar os ajustes e correções solicitadas pelo BNDES, sem que isto venha a justificar qualquer dilação nos prazos,').
et_provenance('c134_2025_et_00188','et_ocs_134_2025',paragraphs([188])).
et_provenance_page('c134_2025_et_00188','et_ocs_134_2025',pages([41])).
et_clause_scope('c134_2025_et_00188','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00189','ET 11.8','aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c134_2025_et_00189','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',189,'aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_134_2025',189,'pagina_42').
et_source_location('et_ocs_134_2025',189,pages([42])).
et_specification('et_ocs_134_2025',189,'san_switch_supply_installation_migration_and_support','documented_item','aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c134_2025_et_00189','et_ocs_134_2025',paragraphs([189])).
et_provenance_page('c134_2025_et_00189','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00189','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00190','ET 11.9','11.9. O BNDES poderá solicitar a seu critério que o treinamento seja realizado de forma on- line ou presencial. Caso seja realizado presencialmente, deve ocorrer nas dependências do BNDES e será fornecido o espaço físico com projetor, microcomputadores e infraestrutura de rede e cabeamento para a execução dos treinamentos, que necessariamente deverão ser ministrados em suas dependências, situadas na cidade do Rio de Janeiro. Quaisquer outros recursos necessários à realização dos treinamentos deverão ser disponibilizados pela CONTRATADA, sem ônus adicional ao BNDES.').
clause_of('c134_2025_et_00190','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',190,'11.9. O BNDES poderá solicitar a seu critério que o treinamento seja realizado de forma on- line ou presencial. Caso seja realizado presencialmente, deve ocorrer nas dependências do BNDES e será fornecido o espaço físico com projetor, microcomputadores e infraestrutura de rede e cabeamento para a execução dos treinamentos, que necessariamente deverão ser ministrados em suas dependências, situadas na cidade do Rio de Janeiro. Quaisquer outros recursos necessários à realização dos treinamentos deverão ser disponibilizados pela CONTRATADA, sem ônus adicional ao BNDES.').
et_source_item('et_ocs_134_2025',190,'11.9').
et_source_location('et_ocs_134_2025',190,pages([42])).
et_specification('et_ocs_134_2025',190,'san_switch_supply_installation_migration_and_support','documented_item','11.9. O BNDES poderá solicitar a seu critério que o treinamento seja realizado de forma on- line ou presencial. Caso seja realizado presencialmente, deve ocorrer nas dependências do BNDES e será fornecido o espaço físico com projetor, microcomputadores e infraestrutura de rede e cabeamento para a execução dos treinamentos, que necessariamente deverão ser ministrados em suas dependências, situadas na cidade do Rio de Janeiro. Quaisquer outros recursos necessários à realização dos treinamentos deverão ser disponibilizados pela CONTRATADA, sem ônus adicional ao BNDES.').
et_provenance('c134_2025_et_00190','et_ocs_134_2025',paragraphs([190])).
et_provenance_page('c134_2025_et_00190','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00190','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00191','ET 11.10','11.10. O BNDES disponibilizará os recursos mencionados no subitem 11.9 à CONTRATADA até 2 (dois) dias úteis antes da data agendada para início do treinamento, de modo que seja possível, nesse prazo, preparar adequadamente o ambiente previamente à realização das aulas.').
clause_of('c134_2025_et_00191','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',191,'11.10. O BNDES disponibilizará os recursos mencionados no subitem 11.9 à CONTRATADA até 2 (dois) dias úteis antes da data agendada para início do treinamento, de modo que seja possível, nesse prazo, preparar adequadamente o ambiente previamente à realização das aulas.').
et_source_item('et_ocs_134_2025',191,'11.10').
et_source_location('et_ocs_134_2025',191,pages([42])).
et_specification('et_ocs_134_2025',191,'san_switch_supply_installation_migration_and_support','documented_item','11.10. O BNDES disponibilizará os recursos mencionados no subitem 11.9 à CONTRATADA até 2 (dois) dias úteis antes da data agendada para início do treinamento, de modo que seja possível, nesse prazo, preparar adequadamente o ambiente previamente à realização das aulas.').
et_provenance('c134_2025_et_00191','et_ocs_134_2025',paragraphs([191])).
et_provenance_page('c134_2025_et_00191','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00191','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00192','ET 11.11','11.11. O treinamento deverá, minimamente, contemplar os seguintes tópicos:').
clause_of('c134_2025_et_00192','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',192,'11.11. O treinamento deverá, minimamente, contemplar os seguintes tópicos:').
et_source_item('et_ocs_134_2025',192,'11.11').
et_source_location('et_ocs_134_2025',192,pages([42])).
et_specification('et_ocs_134_2025',192,'san_switch_supply_installation_migration_and_support','documented_item','11.11. O treinamento deverá, minimamente, contemplar os seguintes tópicos:').
et_provenance('c134_2025_et_00192','et_ocs_134_2025',paragraphs([192])).
et_provenance_page('c134_2025_et_00192','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00192','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00193','ET 11.11.1','11.11.1. Configuração básica dos comutadores SAN;').
clause_of('c134_2025_et_00193','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',193,'11.11.1. Configuração básica dos comutadores SAN;').
et_source_item('et_ocs_134_2025',193,'11.11.1').
et_source_location('et_ocs_134_2025',193,pages([42])).
et_specification('et_ocs_134_2025',193,'san_switch_supply_installation_migration_and_support','documented_item','11.11.1. Configuração básica dos comutadores SAN;').
et_provenance('c134_2025_et_00193','et_ocs_134_2025',paragraphs([193])).
et_provenance_page('c134_2025_et_00193','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00193','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00194','ET 11.11.2','11.11.2. Criação, alteração e gestão de zoning;').
clause_of('c134_2025_et_00194','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',194,'11.11.2. Criação, alteração e gestão de zoning;').
et_source_item('et_ocs_134_2025',194,'11.11.2').
et_source_location('et_ocs_134_2025',194,pages([42])).
et_specification('et_ocs_134_2025',194,'san_switch_supply_installation_migration_and_support','documented_item','11.11.2. Criação, alteração e gestão de zoning;').
et_provenance('c134_2025_et_00194','et_ocs_134_2025',paragraphs([194])).
et_provenance_page('c134_2025_et_00194','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00194','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00195','ET 11.11.3','11.11.3. Monitoração de desempenho e disponibilidade;').
clause_of('c134_2025_et_00195','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',195,'11.11.3. Monitoração de desempenho e disponibilidade;').
et_source_item('et_ocs_134_2025',195,'11.11.3').
et_source_location('et_ocs_134_2025',195,pages([42])).
et_specification('et_ocs_134_2025',195,'san_switch_supply_installation_migration_and_support','documented_item','11.11.3. Monitoração de desempenho e disponibilidade;').
et_provenance('c134_2025_et_00195','et_ocs_134_2025',paragraphs([195])).
et_provenance_page('c134_2025_et_00195','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00195','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00196','ET 11.11.4','11.11.4. Demais funcionalidades dos equipamentos.').
clause_of('c134_2025_et_00196','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',196,'11.11.4. Demais funcionalidades dos equipamentos.').
et_source_item('et_ocs_134_2025',196,'11.11.4').
et_source_location('et_ocs_134_2025',196,pages([42])).
et_specification('et_ocs_134_2025',196,'san_switch_supply_installation_migration_and_support','documented_item','11.11.4. Demais funcionalidades dos equipamentos.').
et_provenance('c134_2025_et_00196','et_ocs_134_2025',paragraphs([196])).
et_provenance_page('c134_2025_et_00196','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00196','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00197','ET 11.12','11.12. O treinamento deve incluir atividades práticas em simuladores ou equipamentos semelhantes às soluções adquiridas com o objetivo de facilitar o entendimento dos conceitos teóricos.').
clause_of('c134_2025_et_00197','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',197,'11.12. O treinamento deve incluir atividades práticas em simuladores ou equipamentos semelhantes às soluções adquiridas com o objetivo de facilitar o entendimento dos conceitos teóricos.').
et_source_item('et_ocs_134_2025',197,'11.12').
et_source_location('et_ocs_134_2025',197,pages([42])).
et_specification('et_ocs_134_2025',197,'san_switch_supply_installation_migration_and_support','documented_item','11.12. O treinamento deve incluir atividades práticas em simuladores ou equipamentos semelhantes às soluções adquiridas com o objetivo de facilitar o entendimento dos conceitos teóricos.').
et_provenance('c134_2025_et_00197','et_ocs_134_2025',paragraphs([197])).
et_provenance_page('c134_2025_et_00197','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00197','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00198','ET 11.13','11.13. A CONTRATADA não deverá considerar a solução fornecida como parte dos recursos disponíveis para o treinamento.').
clause_of('c134_2025_et_00198','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',198,'11.13. A CONTRATADA não deverá considerar a solução fornecida como parte dos recursos disponíveis para o treinamento.').
et_source_item('et_ocs_134_2025',198,'11.13').
et_source_location('et_ocs_134_2025',198,pages([42])).
et_specification('et_ocs_134_2025',198,'san_switch_supply_installation_migration_and_support','documented_item','11.13. A CONTRATADA não deverá considerar a solução fornecida como parte dos recursos disponíveis para o treinamento.').
et_provenance('c134_2025_et_00198','et_ocs_134_2025',paragraphs([198])).
et_provenance_page('c134_2025_et_00198','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00198','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00199','ET 11.14','11.14. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
clause_of('c134_2025_et_00199','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',199,'11.14. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_source_item('et_ocs_134_2025',199,'11.14').
et_source_location('et_ocs_134_2025',199,pages([42])).
et_specification('et_ocs_134_2025',199,'san_switch_supply_installation_migration_and_support','documented_item','11.14. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_provenance('c134_2025_et_00199','et_ocs_134_2025',paragraphs([199])).
et_provenance_page('c134_2025_et_00199','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00199','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00200','ET 12','12. SERVIÇO DE INSTALAÇÃO').
clause_of('c134_2025_et_00200','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',200,'12. SERVIÇO DE INSTALAÇÃO').
et_source_item('et_ocs_134_2025',200,'12').
et_source_location('et_ocs_134_2025',200,pages([42])).
et_specification('et_ocs_134_2025',200,'san_switch_supply_installation_migration_and_support','documented_item','12. SERVIÇO DE INSTALAÇÃO').
et_provenance('c134_2025_et_00200','et_ocs_134_2025',paragraphs([200])).
et_provenance_page('c134_2025_et_00200','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00200','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00201','ET 12.1','12.1. A instalação constitui-se na execução de todas as atividades necessárias à colocação dos equipamentos em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; englobam esta operação, entre outras atividades: a desembalagem dos equipamentos; a movimentação e fixação dos mesmos nos locais adequados; a ativação e configuração lógica dos mesmos; as conexões de rede solicitadas, atualizações de softwares recomendadas e os testes operacionais;').
clause_of('c134_2025_et_00201','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',201,'12.1. A instalação constitui-se na execução de todas as atividades necessárias à colocação dos equipamentos em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; englobam esta operação, entre outras atividades: a desembalagem dos equipamentos; a movimentação e fixação dos mesmos nos locais adequados; a ativação e configuração lógica dos mesmos; as conexões de rede solicitadas, atualizações de softwares recomendadas e os testes operacionais;').
et_source_item('et_ocs_134_2025',201,'12.1').
et_source_location('et_ocs_134_2025',201,pages([42])).
et_specification('et_ocs_134_2025',201,'san_switch_supply_installation_migration_and_support','documented_item','12.1. A instalação constitui-se na execução de todas as atividades necessárias à colocação dos equipamentos em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; englobam esta operação, entre outras atividades: a desembalagem dos equipamentos; a movimentação e fixação dos mesmos nos locais adequados; a ativação e configuração lógica dos mesmos; as conexões de rede solicitadas, atualizações de softwares recomendadas e os testes operacionais;').
et_provenance('c134_2025_et_00201','et_ocs_134_2025',paragraphs([201])).
et_provenance_page('c134_2025_et_00201','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00201','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00202','ET 12.2','12.2. A CONTRATADA deve providenciar o transporte das soluções e de quaisquer componentes necessários à sua instalação, tal como bastidores, até as localidades dos CPDs do BNDES, que poderão ser avaliados através de vistoria;').
clause_of('c134_2025_et_00202','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',202,'12.2. A CONTRATADA deve providenciar o transporte das soluções e de quaisquer componentes necessários à sua instalação, tal como bastidores, até as localidades dos CPDs do BNDES, que poderão ser avaliados através de vistoria;').
et_source_item('et_ocs_134_2025',202,'12.2').
et_source_location('et_ocs_134_2025',202,pages([42])).
et_specification('et_ocs_134_2025',202,'san_switch_supply_installation_migration_and_support','documented_item','12.2. A CONTRATADA deve providenciar o transporte das soluções e de quaisquer componentes necessários à sua instalação, tal como bastidores, até as localidades dos CPDs do BNDES, que poderão ser avaliados através de vistoria;').
et_provenance('c134_2025_et_00202','et_ocs_134_2025',paragraphs([202])).
et_provenance_page('c134_2025_et_00202','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00202','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00203','ET 12.3','12.3. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações dos comutadores SAN que serão implantadas durante a execução dos').
clause_of('c134_2025_et_00203','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',203,'12.3. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações dos comutadores SAN que serão implantadas durante a execução dos').
et_source_item('et_ocs_134_2025',203,'12.3').
et_source_location('et_ocs_134_2025',203,pages([42])).
et_specification('et_ocs_134_2025',203,'san_switch_supply_installation_migration_and_support','documented_item','12.3. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalação, contendo as etapas, modelos, arquiteturas, funcionalidades e configurações dos comutadores SAN que serão implantadas durante a execução dos').
et_provenance('c134_2025_et_00203','et_ocs_134_2025',paragraphs([203])).
et_provenance_page('c134_2025_et_00203','et_ocs_134_2025',pages([42])).
et_clause_scope('c134_2025_et_00203','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00204','ET 12.3','serviços de instalação e configuração. Esse documento deverá considerar os requisitos técnicos especificados nas seções anteriores, bem como deverá conter, no mínimo:').
clause_of('c134_2025_et_00204','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',204,'serviços de instalação e configuração. Esse documento deverá considerar os requisitos técnicos especificados nas seções anteriores, bem como deverá conter, no mínimo:').
et_source_item('et_ocs_134_2025',204,'pagina_43').
et_source_location('et_ocs_134_2025',204,pages([43])).
et_specification('et_ocs_134_2025',204,'san_switch_supply_installation_migration_and_support','documented_item','serviços de instalação e configuração. Esse documento deverá considerar os requisitos técnicos especificados nas seções anteriores, bem como deverá conter, no mínimo:').
et_provenance('c134_2025_et_00204','et_ocs_134_2025',paragraphs([204])).
et_provenance_page('c134_2025_et_00204','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00204','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00205','ET 12.3.1','12.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligações das soluções de armazenamento de dados, servidores e DWDM com os comutadores da rede SAN;').
clause_of('c134_2025_et_00205','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',205,'12.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligações das soluções de armazenamento de dados, servidores e DWDM com os comutadores da rede SAN;').
et_source_item('et_ocs_134_2025',205,'12.3.1').
et_source_location('et_ocs_134_2025',205,pages([43])).
et_specification('et_ocs_134_2025',205,'san_switch_supply_installation_migration_and_support','documented_item','12.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligações das soluções de armazenamento de dados, servidores e DWDM com os comutadores da rede SAN;').
et_provenance('c134_2025_et_00205','et_ocs_134_2025',paragraphs([205])).
et_provenance_page('c134_2025_et_00205','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00205','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00206','ET 12.3.2','12.3.2. Descrição da configuração recomendada da interligação entre datacenters;').
clause_of('c134_2025_et_00206','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',206,'12.3.2. Descrição da configuração recomendada da interligação entre datacenters;').
et_source_item('et_ocs_134_2025',206,'12.3.2').
et_source_location('et_ocs_134_2025',206,pages([43])).
et_specification('et_ocs_134_2025',206,'san_switch_supply_installation_migration_and_support','documented_item','12.3.2. Descrição da configuração recomendada da interligação entre datacenters;').
et_provenance('c134_2025_et_00206','et_ocs_134_2025',paragraphs([206])).
et_provenance_page('c134_2025_et_00206','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00206','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00207','ET 12.3.3','12.3.3. Descrição da configuração recomendada de zoneamento (zoning);').
clause_of('c134_2025_et_00207','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',207,'12.3.3. Descrição da configuração recomendada de zoneamento (zoning);').
et_source_item('et_ocs_134_2025',207,'12.3.3').
et_source_location('et_ocs_134_2025',207,pages([43])).
et_specification('et_ocs_134_2025',207,'san_switch_supply_installation_migration_and_support','documented_item','12.3.3. Descrição da configuração recomendada de zoneamento (zoning);').
et_provenance('c134_2025_et_00207','et_ocs_134_2025',paragraphs([207])).
et_provenance_page('c134_2025_et_00207','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00207','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00208','ET 12.3.4','12.3.4. Descrição da configuração recomendada dos comutadores SAN;').
clause_of('c134_2025_et_00208','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',208,'12.3.4. Descrição da configuração recomendada dos comutadores SAN;').
et_source_item('et_ocs_134_2025',208,'12.3.4').
et_source_location('et_ocs_134_2025',208,pages([43])).
et_specification('et_ocs_134_2025',208,'san_switch_supply_installation_migration_and_support','documented_item','12.3.4. Descrição da configuração recomendada dos comutadores SAN;').
et_provenance('c134_2025_et_00208','et_ocs_134_2025',paragraphs([208])).
et_provenance_page('c134_2025_et_00208','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00208','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00209','ET 12.3.5','12.3.5. Lista de todos os equipamentos, componentes, peças, acessórios, softwares e demais itens fornecidos com: quantidade, identificação (part-number) e descrição.').
clause_of('c134_2025_et_00209','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',209,'12.3.5. Lista de todos os equipamentos, componentes, peças, acessórios, softwares e demais itens fornecidos com: quantidade, identificação (part-number) e descrição.').
et_source_item('et_ocs_134_2025',209,'12.3.5').
et_source_location('et_ocs_134_2025',209,pages([43])).
et_specification('et_ocs_134_2025',209,'san_switch_supply_installation_migration_and_support','documented_item','12.3.5. Lista de todos os equipamentos, componentes, peças, acessórios, softwares e demais itens fornecidos com: quantidade, identificação (part-number) e descrição.').
et_provenance('c134_2025_et_00209','et_ocs_134_2025',paragraphs([209])).
et_provenance_page('c134_2025_et_00209','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00209','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00210','ET 12.4','12.4. A instalação deverá ser dividida em duas etapas principais quais sejam:').
clause_of('c134_2025_et_00210','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',210,'12.4. A instalação deverá ser dividida em duas etapas principais quais sejam:').
et_source_item('et_ocs_134_2025',210,'12.4').
et_source_location('et_ocs_134_2025',210,pages([43])).
et_specification('et_ocs_134_2025',210,'san_switch_supply_installation_migration_and_support','documented_item','12.4. A instalação deverá ser dividida em duas etapas principais quais sejam:').
et_provenance('c134_2025_et_00210','et_ocs_134_2025',paragraphs([210])).
et_provenance_page('c134_2025_et_00210','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00210','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00211','ET 12.4.1','12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES;').
clause_of('c134_2025_et_00211','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',211,'12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES;').
et_source_item('et_ocs_134_2025',211,'12.4.1').
et_source_location('et_ocs_134_2025',211,pages([43])).
et_specification('et_ocs_134_2025',211,'san_switch_supply_installation_migration_and_support','documented_item','12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES;').
et_provenance('c134_2025_et_00211','et_ocs_134_2025',paragraphs([211])).
et_provenance_page('c134_2025_et_00211','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00211','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00212','ET 12.4.2','12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES;').
clause_of('c134_2025_et_00212','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',212,'12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES;').
et_source_item('et_ocs_134_2025',212,'12.4.2').
et_source_location('et_ocs_134_2025',212,pages([43])).
et_specification('et_ocs_134_2025',212,'san_switch_supply_installation_migration_and_support','documented_item','12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES;').
et_provenance('c134_2025_et_00212','et_ocs_134_2025',paragraphs([212])).
et_provenance_page('c134_2025_et_00212','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00212','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00213','ET 12.5','12.5. A instalação deverá contemplar a movimentação dos componentes físicos da solução (equipamentos), desde os locais de armazenamento até os locais definitivos dentro das instalações dos CPDs do BNDES. A CONTRATADA deverá providenciar a proteção adequada para o piso elevado em toda a extensão do deslocamento.').
clause_of('c134_2025_et_00213','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',213,'12.5. A instalação deverá contemplar a movimentação dos componentes físicos da solução (equipamentos), desde os locais de armazenamento até os locais definitivos dentro das instalações dos CPDs do BNDES. A CONTRATADA deverá providenciar a proteção adequada para o piso elevado em toda a extensão do deslocamento.').
et_source_item('et_ocs_134_2025',213,'12.5').
et_source_location('et_ocs_134_2025',213,pages([43])).
et_specification('et_ocs_134_2025',213,'san_switch_supply_installation_migration_and_support','documented_item','12.5. A instalação deverá contemplar a movimentação dos componentes físicos da solução (equipamentos), desde os locais de armazenamento até os locais definitivos dentro das instalações dos CPDs do BNDES. A CONTRATADA deverá providenciar a proteção adequada para o piso elevado em toda a extensão do deslocamento.').
et_provenance('c134_2025_et_00213','et_ocs_134_2025',paragraphs([213])).
et_provenance_page('c134_2025_et_00213','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00213','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00214','ET 12.6','12.6. A instalação deverá contemplar a verificação da infraestrutura elétrica e lógica existentes nos locais de instalação;').
clause_of('c134_2025_et_00214','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',214,'12.6. A instalação deverá contemplar a verificação da infraestrutura elétrica e lógica existentes nos locais de instalação;').
et_source_item('et_ocs_134_2025',214,'12.6').
et_source_location('et_ocs_134_2025',214,pages([43])).
et_specification('et_ocs_134_2025',214,'san_switch_supply_installation_migration_and_support','documented_item','12.6. A instalação deverá contemplar a verificação da infraestrutura elétrica e lógica existentes nos locais de instalação;').
et_provenance('c134_2025_et_00214','et_ocs_134_2025',paragraphs([214])).
et_provenance_page('c134_2025_et_00214','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00214','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00215','ET 12.7','12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA;').
clause_of('c134_2025_et_00215','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',215,'12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA;').
et_source_item('et_ocs_134_2025',215,'12.7').
et_source_location('et_ocs_134_2025',215,pages([43])).
et_specification('et_ocs_134_2025',215,'san_switch_supply_installation_migration_and_support','documented_item','12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA;').
et_provenance('c134_2025_et_00215','et_ocs_134_2025',paragraphs([215])).
et_provenance_page('c134_2025_et_00215','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00215','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00216','ET 12.8','12.8. Todo o processo de instalação deverá ser acompanhado pelos técnicos do BNDES e a CONTRATADA deverá, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados;').
clause_of('c134_2025_et_00216','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',216,'12.8. Todo o processo de instalação deverá ser acompanhado pelos técnicos do BNDES e a CONTRATADA deverá, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados;').
et_source_item('et_ocs_134_2025',216,'12.8').
et_source_location('et_ocs_134_2025',216,pages([43])).
et_specification('et_ocs_134_2025',216,'san_switch_supply_installation_migration_and_support','documented_item','12.8. Todo o processo de instalação deverá ser acompanhado pelos técnicos do BNDES e a CONTRATADA deverá, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados;').
et_provenance('c134_2025_et_00216','et_ocs_134_2025',paragraphs([216])).
et_provenance_page('c134_2025_et_00216','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00216','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00217','ET 12.9','12.9. Deverá contemplar todo o hardware da solução. Todos os cabos de rede, fibras óticas, organizadores de cabos necessários além do que previsto nesta especificação como responsabilidade do BNDES deverão ser fornecidos pela CONTRATADA;').
clause_of('c134_2025_et_00217','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',217,'12.9. Deverá contemplar todo o hardware da solução. Todos os cabos de rede, fibras óticas, organizadores de cabos necessários além do que previsto nesta especificação como responsabilidade do BNDES deverão ser fornecidos pela CONTRATADA;').
et_source_item('et_ocs_134_2025',217,'12.9').
et_source_location('et_ocs_134_2025',217,pages([43])).
et_specification('et_ocs_134_2025',217,'san_switch_supply_installation_migration_and_support','documented_item','12.9. Deverá contemplar todo o hardware da solução. Todos os cabos de rede, fibras óticas, organizadores de cabos necessários além do que previsto nesta especificação como responsabilidade do BNDES deverão ser fornecidos pela CONTRATADA;').
et_provenance('c134_2025_et_00217','et_ocs_134_2025',paragraphs([217])).
et_provenance_page('c134_2025_et_00217','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00217','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00218','ET 12.10','12.10. A instalação dos equipamentos e componentes de cada solução deverá levar em consideração o ambiente e instalações existentes (espaço físico, sistema de refrigeração e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessórios) deverão proporcionar condições ideais de funcionamento no que diz respeito à disposição física, evitando problemas de refrigeração e de acesso físico aos equipamentos;').
clause_of('c134_2025_et_00218','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',218,'12.10. A instalação dos equipamentos e componentes de cada solução deverá levar em consideração o ambiente e instalações existentes (espaço físico, sistema de refrigeração e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessórios) deverão proporcionar condições ideais de funcionamento no que diz respeito à disposição física, evitando problemas de refrigeração e de acesso físico aos equipamentos;').
et_source_item('et_ocs_134_2025',218,'12.10').
et_source_location('et_ocs_134_2025',218,pages([43])).
et_specification('et_ocs_134_2025',218,'san_switch_supply_installation_migration_and_support','documented_item','12.10. A instalação dos equipamentos e componentes de cada solução deverá levar em consideração o ambiente e instalações existentes (espaço físico, sistema de refrigeração e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessórios) deverão proporcionar condições ideais de funcionamento no que diz respeito à disposição física, evitando problemas de refrigeração e de acesso físico aos equipamentos;').
et_provenance('c134_2025_et_00218','et_ocs_134_2025',paragraphs([218])).
et_provenance_page('c134_2025_et_00218','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00218','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00219','ET 12.11','12.11. As instalações de cabeamento de dados deverão atender às normas TIA/EIA 568 e 569 aplicáveis. Todo o cabeamento deverá ser certificado com emissão dos respectivos relatórios comprobatórios;').
clause_of('c134_2025_et_00219','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',219,'12.11. As instalações de cabeamento de dados deverão atender às normas TIA/EIA 568 e 569 aplicáveis. Todo o cabeamento deverá ser certificado com emissão dos respectivos relatórios comprobatórios;').
et_source_item('et_ocs_134_2025',219,'12.11').
et_source_location('et_ocs_134_2025',219,pages([43])).
et_specification('et_ocs_134_2025',219,'san_switch_supply_installation_migration_and_support','documented_item','12.11. As instalações de cabeamento de dados deverão atender às normas TIA/EIA 568 e 569 aplicáveis. Todo o cabeamento deverá ser certificado com emissão dos respectivos relatórios comprobatórios;').
et_provenance('c134_2025_et_00219','et_ocs_134_2025',paragraphs([219])).
et_provenance_page('c134_2025_et_00219','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00219','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00220','ET 12.12','12.12. As instalações elétricas deverão atender às normas NBR aplicáveis. Os equipamentos deverão ser compatíveis com os padrões de tomadas elétricas já instaladas nos datacenters do BNDES. Eventuais adaptações em plugues ou cabos existentes nos').
clause_of('c134_2025_et_00220','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',220,'12.12. As instalações elétricas deverão atender às normas NBR aplicáveis. Os equipamentos deverão ser compatíveis com os padrões de tomadas elétricas já instaladas nos datacenters do BNDES. Eventuais adaptações em plugues ou cabos existentes nos').
et_source_item('et_ocs_134_2025',220,'12.12').
et_source_location('et_ocs_134_2025',220,pages([43])).
et_specification('et_ocs_134_2025',220,'san_switch_supply_installation_migration_and_support','documented_item','12.12. As instalações elétricas deverão atender às normas NBR aplicáveis. Os equipamentos deverão ser compatíveis com os padrões de tomadas elétricas já instaladas nos datacenters do BNDES. Eventuais adaptações em plugues ou cabos existentes nos').
et_provenance('c134_2025_et_00220','et_ocs_134_2025',paragraphs([220])).
et_provenance_page('c134_2025_et_00220','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_et_00220','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00221','ET 12.12','locais de instalação serão de responsabilidade da CONTRATADA, sem ônus para o BNDES.').
clause_of('c134_2025_et_00221','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',221,'locais de instalação serão de responsabilidade da CONTRATADA, sem ônus para o BNDES.').
et_source_item('et_ocs_134_2025',221,'pagina_44').
et_source_location('et_ocs_134_2025',221,pages([44])).
et_specification('et_ocs_134_2025',221,'san_switch_supply_installation_migration_and_support','documented_item','locais de instalação serão de responsabilidade da CONTRATADA, sem ônus para o BNDES.').
et_provenance('c134_2025_et_00221','et_ocs_134_2025',paragraphs([221])).
et_provenance_page('c134_2025_et_00221','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00221','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00222','ET 12.13','12.13. A CONTRATADA deverá fornecer conjuntos de plugues móveis positivo (macho) e plugues móveis negativo (fêmea tipo acoplamento), ambos com grau de proteção IP- 67, no Datacenter Principal e no Datacenter Alternativo.').
clause_of('c134_2025_et_00222','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',222,'12.13. A CONTRATADA deverá fornecer conjuntos de plugues móveis positivo (macho) e plugues móveis negativo (fêmea tipo acoplamento), ambos com grau de proteção IP- 67, no Datacenter Principal e no Datacenter Alternativo.').
et_source_item('et_ocs_134_2025',222,'12.13').
et_source_location('et_ocs_134_2025',222,pages([44])).
et_specification('et_ocs_134_2025',222,'san_switch_supply_installation_migration_and_support','documented_item','12.13. A CONTRATADA deverá fornecer conjuntos de plugues móveis positivo (macho) e plugues móveis negativo (fêmea tipo acoplamento), ambos com grau de proteção IP- 67, no Datacenter Principal e no Datacenter Alternativo.').
et_provenance('c134_2025_et_00222','et_ocs_134_2025',paragraphs([222])).
et_provenance_page('c134_2025_et_00222','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00222','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00223','ET 12.14','12.14. Todas as partes metálicas deverão ser corretamente aterradas;').
clause_of('c134_2025_et_00223','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',223,'12.14. Todas as partes metálicas deverão ser corretamente aterradas;').
et_source_item('et_ocs_134_2025',223,'12.14').
et_source_location('et_ocs_134_2025',223,pages([44])).
et_specification('et_ocs_134_2025',223,'san_switch_supply_installation_migration_and_support','documented_item','12.14. Todas as partes metálicas deverão ser corretamente aterradas;').
et_provenance('c134_2025_et_00223','et_ocs_134_2025',paragraphs([223])).
et_provenance_page('c134_2025_et_00223','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00223','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00224','ET 12.15','12.15. Após a instalação dos equipamentos, alimentação elétrica e conexões com a rede de dados, não poderá haver cabos sem proteção mecânica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade dos equipamentos instalados;').
clause_of('c134_2025_et_00224','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',224,'12.15. Após a instalação dos equipamentos, alimentação elétrica e conexões com a rede de dados, não poderá haver cabos sem proteção mecânica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade dos equipamentos instalados;').
et_source_item('et_ocs_134_2025',224,'12.15').
et_source_location('et_ocs_134_2025',224,pages([44])).
et_specification('et_ocs_134_2025',224,'san_switch_supply_installation_migration_and_support','documented_item','12.15. Após a instalação dos equipamentos, alimentação elétrica e conexões com a rede de dados, não poderá haver cabos sem proteção mecânica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade dos equipamentos instalados;').
et_provenance('c134_2025_et_00224','et_ocs_134_2025',paragraphs([224])).
et_provenance_page('c134_2025_et_00224','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00224','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00225','ET 12.16','12.16. Cabos de dados e de energia não poderão passar juntos, devendo existir uma distância ou separação física entre eles;').
clause_of('c134_2025_et_00225','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',225,'12.16. Cabos de dados e de energia não poderão passar juntos, devendo existir uma distância ou separação física entre eles;').
et_source_item('et_ocs_134_2025',225,'12.16').
et_source_location('et_ocs_134_2025',225,pages([44])).
et_specification('et_ocs_134_2025',225,'san_switch_supply_installation_migration_and_support','documented_item','12.16. Cabos de dados e de energia não poderão passar juntos, devendo existir uma distância ou separação física entre eles;').
et_provenance('c134_2025_et_00225','et_ocs_134_2025',paragraphs([225])).
et_provenance_page('c134_2025_et_00225','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00225','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00226','ET 12.17','12.17. Cabos ou outros dispositivos não deverão ser instalados de maneira a obstruir a ventilação de ar refrigerado e exaustão de ar quente dos equipamentos;').
clause_of('c134_2025_et_00226','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',226,'12.17. Cabos ou outros dispositivos não deverão ser instalados de maneira a obstruir a ventilação de ar refrigerado e exaustão de ar quente dos equipamentos;').
et_source_item('et_ocs_134_2025',226,'12.17').
et_source_location('et_ocs_134_2025',226,pages([44])).
et_specification('et_ocs_134_2025',226,'san_switch_supply_installation_migration_and_support','documented_item','12.17. Cabos ou outros dispositivos não deverão ser instalados de maneira a obstruir a ventilação de ar refrigerado e exaustão de ar quente dos equipamentos;').
et_provenance('c134_2025_et_00226','et_ocs_134_2025',paragraphs([226])).
et_provenance_page('c134_2025_et_00226','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00226','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00227','ET 12.18','12.18. O conjunto físico deverá apresentar uma correta disposição de seus componentes, segurança física e estabilidade estrutural, devendo permitir um fácil acesso a todos os equipamentos e dispositivos instalados;').
clause_of('c134_2025_et_00227','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',227,'12.18. O conjunto físico deverá apresentar uma correta disposição de seus componentes, segurança física e estabilidade estrutural, devendo permitir um fácil acesso a todos os equipamentos e dispositivos instalados;').
et_source_item('et_ocs_134_2025',227,'12.18').
et_source_location('et_ocs_134_2025',227,pages([44])).
et_specification('et_ocs_134_2025',227,'san_switch_supply_installation_migration_and_support','documented_item','12.18. O conjunto físico deverá apresentar uma correta disposição de seus componentes, segurança física e estabilidade estrutural, devendo permitir um fácil acesso a todos os equipamentos e dispositivos instalados;').
et_provenance('c134_2025_et_00227','et_ocs_134_2025',paragraphs([227])).
et_provenance_page('c134_2025_et_00227','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00227','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00228','ET 12.19','12.19. Todos os softwares de gerência da solução deverão ser instalados nos seus respectivos recursos de hardware e configurados para ativação de suas licenças e funcionalidades.').
clause_of('c134_2025_et_00228','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',228,'12.19. Todos os softwares de gerência da solução deverão ser instalados nos seus respectivos recursos de hardware e configurados para ativação de suas licenças e funcionalidades.').
et_source_item('et_ocs_134_2025',228,'12.19').
et_source_location('et_ocs_134_2025',228,pages([44])).
et_specification('et_ocs_134_2025',228,'san_switch_supply_installation_migration_and_support','documented_item','12.19. Todos os softwares de gerência da solução deverão ser instalados nos seus respectivos recursos de hardware e configurados para ativação de suas licenças e funcionalidades.').
et_provenance('c134_2025_et_00228','et_ocs_134_2025',paragraphs([228])).
et_provenance_page('c134_2025_et_00228','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00228','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00229','ET 12.20','12.20. A CONTRATADA deverá realizar todas as configurações lógicas planejadas para a solução de forma a implantar a solução com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
clause_of('c134_2025_et_00229','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',229,'12.20. A CONTRATADA deverá realizar todas as configurações lógicas planejadas para a solução de forma a implantar a solução com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
et_source_item('et_ocs_134_2025',229,'12.20').
et_source_location('et_ocs_134_2025',229,pages([44])).
et_specification('et_ocs_134_2025',229,'san_switch_supply_installation_migration_and_support','documented_item','12.20. A CONTRATADA deverá realizar todas as configurações lógicas planejadas para a solução de forma a implantar a solução com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
et_provenance('c134_2025_et_00229','et_ocs_134_2025',paragraphs([229])).
et_provenance_page('c134_2025_et_00229','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00229','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00230','ET 12.21','12.21. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das soluções e de quaisquer componentes necessários à sua instalação (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
clause_of('c134_2025_et_00230','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',230,'12.21. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das soluções e de quaisquer componentes necessários à sua instalação (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
et_source_item('et_ocs_134_2025',230,'12.21').
et_source_location('et_ocs_134_2025',230,pages([44])).
et_specification('et_ocs_134_2025',230,'san_switch_supply_installation_migration_and_support','documented_item','12.21. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das soluções e de quaisquer componentes necessários à sua instalação (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
et_provenance('c134_2025_et_00230','et_ocs_134_2025',paragraphs([230])).
et_provenance_page('c134_2025_et_00230','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00230','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00231','ET 13','13. SERVIÇO DE MIGRAÇÃO').
clause_of('c134_2025_et_00231','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',231,'13. SERVIÇO DE MIGRAÇÃO').
et_source_item('et_ocs_134_2025',231,'13').
et_source_location('et_ocs_134_2025',231,pages([44])).
et_specification('et_ocs_134_2025',231,'san_switch_supply_installation_migration_and_support','documented_item','13. SERVIÇO DE MIGRAÇÃO').
et_provenance('c134_2025_et_00231','et_ocs_134_2025',paragraphs([231])).
et_provenance_page('c134_2025_et_00231','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00231','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00232','ET 13.1','13.1. A CONTRATADA deverá executar o Serviço de Migração das configurações dos comutadores SAN atualmente em utilização no BNDES para a nova solução de comutadores SAN. Os equipamentos ligados nos comutadores SAN deverão também serem desconectados dos comutadores SAN em uso atualmente e serem conectados aos novos comutadores SAN.').
clause_of('c134_2025_et_00232','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',232,'13.1. A CONTRATADA deverá executar o Serviço de Migração das configurações dos comutadores SAN atualmente em utilização no BNDES para a nova solução de comutadores SAN. Os equipamentos ligados nos comutadores SAN deverão também serem desconectados dos comutadores SAN em uso atualmente e serem conectados aos novos comutadores SAN.').
et_source_item('et_ocs_134_2025',232,'13.1').
et_source_location('et_ocs_134_2025',232,pages([44])).
et_specification('et_ocs_134_2025',232,'san_switch_supply_installation_migration_and_support','documented_item','13.1. A CONTRATADA deverá executar o Serviço de Migração das configurações dos comutadores SAN atualmente em utilização no BNDES para a nova solução de comutadores SAN. Os equipamentos ligados nos comutadores SAN deverão também serem desconectados dos comutadores SAN em uso atualmente e serem conectados aos novos comutadores SAN.').
et_provenance('c134_2025_et_00232','et_ocs_134_2025',paragraphs([232])).
et_provenance_page('c134_2025_et_00232','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00232','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00233','ET 13.2','13.2. A CONTRATADA deverá realizar reuniões de planejamento junto com a equipe técnica do BNDES em que apresentará sua proposta de método para migração. Esta proposta deverá ser ajustada e aprovada pela equipe do BNDES, definindo-se um cronograma para a implantação das migrações.').
clause_of('c134_2025_et_00233','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',233,'13.2. A CONTRATADA deverá realizar reuniões de planejamento junto com a equipe técnica do BNDES em que apresentará sua proposta de método para migração. Esta proposta deverá ser ajustada e aprovada pela equipe do BNDES, definindo-se um cronograma para a implantação das migrações.').
et_source_item('et_ocs_134_2025',233,'13.2').
et_source_location('et_ocs_134_2025',233,pages([44])).
et_specification('et_ocs_134_2025',233,'san_switch_supply_installation_migration_and_support','documented_item','13.2. A CONTRATADA deverá realizar reuniões de planejamento junto com a equipe técnica do BNDES em que apresentará sua proposta de método para migração. Esta proposta deverá ser ajustada e aprovada pela equipe do BNDES, definindo-se um cronograma para a implantação das migrações.').
et_provenance('c134_2025_et_00233','et_ocs_134_2025',paragraphs([233])).
et_provenance_page('c134_2025_et_00233','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00233','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00234','ET 13.3','13.3. O processo de migração deverá ser realizado sob constante supervisão e acompanhamento de profissionais do BNDES e poderá ocorrer em finais de semana, feriados ou em dias úteis, fora do horário compreendido entre 9:00 e 20:00, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
clause_of('c134_2025_et_00234','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',234,'13.3. O processo de migração deverá ser realizado sob constante supervisão e acompanhamento de profissionais do BNDES e poderá ocorrer em finais de semana, feriados ou em dias úteis, fora do horário compreendido entre 9:00 e 20:00, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
et_source_item('et_ocs_134_2025',234,'13.3').
et_source_location('et_ocs_134_2025',234,pages([44])).
et_specification('et_ocs_134_2025',234,'san_switch_supply_installation_migration_and_support','documented_item','13.3. O processo de migração deverá ser realizado sob constante supervisão e acompanhamento de profissionais do BNDES e poderá ocorrer em finais de semana, feriados ou em dias úteis, fora do horário compreendido entre 9:00 e 20:00, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
et_provenance('c134_2025_et_00234','et_ocs_134_2025',paragraphs([234])).
et_provenance_page('c134_2025_et_00234','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_et_00234','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00235','ET 13.4','13.4. A critério do BNDES, a migração deverá ser realizada gradualmente (em fases), observadas as condições dispostas no item anterior, com aprovação do cronograma de migração pelo BNDES e pela CONTRATADA, sem prejuízo do prazo de término.').
clause_of('c134_2025_et_00235','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',235,'13.4. A critério do BNDES, a migração deverá ser realizada gradualmente (em fases), observadas as condições dispostas no item anterior, com aprovação do cronograma de migração pelo BNDES e pela CONTRATADA, sem prejuízo do prazo de término.').
et_source_item('et_ocs_134_2025',235,'13.4').
et_source_location('et_ocs_134_2025',235,pages([45])).
et_specification('et_ocs_134_2025',235,'san_switch_supply_installation_migration_and_support','documented_item','13.4. A critério do BNDES, a migração deverá ser realizada gradualmente (em fases), observadas as condições dispostas no item anterior, com aprovação do cronograma de migração pelo BNDES e pela CONTRATADA, sem prejuízo do prazo de término.').
et_provenance('c134_2025_et_00235','et_ocs_134_2025',paragraphs([235])).
et_provenance_page('c134_2025_et_00235','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00235','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00236','ET 13.4.1','13.4.1. A Migração deverá ser iniciada, executada e supervisionada a partir das dependências do BNDES ou através de uma plataforma de acesso remoto de acordo com a anuência do BNDES.').
clause_of('c134_2025_et_00236','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',236,'13.4.1. A Migração deverá ser iniciada, executada e supervisionada a partir das dependências do BNDES ou através de uma plataforma de acesso remoto de acordo com a anuência do BNDES.').
et_source_item('et_ocs_134_2025',236,'13.4.1').
et_source_location('et_ocs_134_2025',236,pages([45])).
et_specification('et_ocs_134_2025',236,'san_switch_supply_installation_migration_and_support','documented_item','13.4.1. A Migração deverá ser iniciada, executada e supervisionada a partir das dependências do BNDES ou através de uma plataforma de acesso remoto de acordo com a anuência do BNDES.').
et_provenance('c134_2025_et_00236','et_ocs_134_2025',paragraphs([236])).
et_provenance_page('c134_2025_et_00236','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00236','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00237','ET 13.5','13.5. Durante a Migração, a CONTRATADA deverá realizar as seguintes atividades:').
clause_of('c134_2025_et_00237','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',237,'13.5. Durante a Migração, a CONTRATADA deverá realizar as seguintes atividades:').
et_source_item('et_ocs_134_2025',237,'13.5').
et_source_location('et_ocs_134_2025',237,pages([45])).
et_specification('et_ocs_134_2025',237,'san_switch_supply_installation_migration_and_support','documented_item','13.5. Durante a Migração, a CONTRATADA deverá realizar as seguintes atividades:').
et_provenance('c134_2025_et_00237','et_ocs_134_2025',paragraphs([237])).
et_provenance_page('c134_2025_et_00237','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00237','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00238','ET 13.5.1','13.5.1. Migração das configurações de alias, zones e zoneset ativos nos comutadores SAN atuais;').
clause_of('c134_2025_et_00238','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',238,'13.5.1. Migração das configurações de alias, zones e zoneset ativos nos comutadores SAN atuais;').
et_source_item('et_ocs_134_2025',238,'13.5.1').
et_source_location('et_ocs_134_2025',238,pages([45])).
et_specification('et_ocs_134_2025',238,'san_switch_supply_installation_migration_and_support','documented_item','13.5.1. Migração das configurações de alias, zones e zoneset ativos nos comutadores SAN atuais;').
et_provenance('c134_2025_et_00238','et_ocs_134_2025',paragraphs([238])).
et_provenance_page('c134_2025_et_00238','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00238','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00239','ET 13.5.2','13.5.2. Configuração das portas utilizadas da interconexão entre os datacenters através do DWDM;').
clause_of('c134_2025_et_00239','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',239,'13.5.2. Configuração das portas utilizadas da interconexão entre os datacenters através do DWDM;').
et_source_item('et_ocs_134_2025',239,'13.5.2').
et_source_location('et_ocs_134_2025',239,pages([45])).
et_specification('et_ocs_134_2025',239,'san_switch_supply_installation_migration_and_support','documented_item','13.5.2. Configuração das portas utilizadas da interconexão entre os datacenters através do DWDM;').
et_provenance('c134_2025_et_00239','et_ocs_134_2025',paragraphs([239])).
et_provenance_page('c134_2025_et_00239','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00239','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00240','ET 13.5.3','13.5.3. De acordo com a estratégia escolhida pelo BNDES para a migração poderá ser necessário realocar os novos comutadores SAN dos locais onde tenham sido instalados inicialmente para outra posição em outro rack dentro do mesmo datacenter;').
clause_of('c134_2025_et_00240','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',240,'13.5.3. De acordo com a estratégia escolhida pelo BNDES para a migração poderá ser necessário realocar os novos comutadores SAN dos locais onde tenham sido instalados inicialmente para outra posição em outro rack dentro do mesmo datacenter;').
et_source_item('et_ocs_134_2025',240,'13.5.3').
et_source_location('et_ocs_134_2025',240,pages([45])).
et_specification('et_ocs_134_2025',240,'san_switch_supply_installation_migration_and_support','documented_item','13.5.3. De acordo com a estratégia escolhida pelo BNDES para a migração poderá ser necessário realocar os novos comutadores SAN dos locais onde tenham sido instalados inicialmente para outra posição em outro rack dentro do mesmo datacenter;').
et_provenance('c134_2025_et_00240','et_ocs_134_2025',paragraphs([240])).
et_provenance_page('c134_2025_et_00240','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00240','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00241','ET 13.5.4','13.5.4. Desconexão dos equipamentos ligados nos comutadores SAN em uso atualmente e conexão aos novos comutadores SAN;').
clause_of('c134_2025_et_00241','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',241,'13.5.4. Desconexão dos equipamentos ligados nos comutadores SAN em uso atualmente e conexão aos novos comutadores SAN;').
et_source_item('et_ocs_134_2025',241,'13.5.4').
et_source_location('et_ocs_134_2025',241,pages([45])).
et_specification('et_ocs_134_2025',241,'san_switch_supply_installation_migration_and_support','documented_item','13.5.4. Desconexão dos equipamentos ligados nos comutadores SAN em uso atualmente e conexão aos novos comutadores SAN;').
et_provenance('c134_2025_et_00241','et_ocs_134_2025',paragraphs([241])).
et_provenance_page('c134_2025_et_00241','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00241','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00242','ET 13.5.5','13.5.5. O processo de migração deve ser realizado de forma a minimizar o tempo de indisponibilidade dos servidores e usuários;').
clause_of('c134_2025_et_00242','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',242,'13.5.5. O processo de migração deve ser realizado de forma a minimizar o tempo de indisponibilidade dos servidores e usuários;').
et_source_item('et_ocs_134_2025',242,'13.5.5').
et_source_location('et_ocs_134_2025',242,pages([45])).
et_specification('et_ocs_134_2025',242,'san_switch_supply_installation_migration_and_support','documented_item','13.5.5. O processo de migração deve ser realizado de forma a minimizar o tempo de indisponibilidade dos servidores e usuários;').
et_provenance('c134_2025_et_00242','et_ocs_134_2025',paragraphs([242])).
et_provenance_page('c134_2025_et_00242','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00242','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00243','ET 13.5.6','13.5.6. A verificação da correta conexão e comunicação entre os equipamentos migrados.').
clause_of('c134_2025_et_00243','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',243,'13.5.6. A verificação da correta conexão e comunicação entre os equipamentos migrados.').
et_source_item('et_ocs_134_2025',243,'13.5.6').
et_source_location('et_ocs_134_2025',243,pages([45])).
et_specification('et_ocs_134_2025',243,'san_switch_supply_installation_migration_and_support','documented_item','13.5.6. A verificação da correta conexão e comunicação entre os equipamentos migrados.').
et_provenance('c134_2025_et_00243','et_ocs_134_2025',paragraphs([243])).
et_provenance_page('c134_2025_et_00243','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00243','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00244','ET 13.6','13.6. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
clause_of('c134_2025_et_00244','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',244,'13.6. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_source_item('et_ocs_134_2025',244,'13.6').
et_source_location('et_ocs_134_2025',244,pages([45])).
et_specification('et_ocs_134_2025',244,'san_switch_supply_installation_migration_and_support','documented_item','13.6. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_provenance('c134_2025_et_00244','et_ocs_134_2025',paragraphs([244])).
et_provenance_page('c134_2025_et_00244','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00244','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00245','ET 14','14. SERVIÇO DE MANUTENÇÃO EVOLUTIVA').
clause_of('c134_2025_et_00245','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',245,'14. SERVIÇO DE MANUTENÇÃO EVOLUTIVA').
et_source_item('et_ocs_134_2025',245,'14').
et_source_location('et_ocs_134_2025',245,pages([45])).
et_specification('et_ocs_134_2025',245,'san_switch_supply_installation_migration_and_support','documented_item','14. SERVIÇO DE MANUTENÇÃO EVOLUTIVA').
et_provenance('c134_2025_et_00245','et_ocs_134_2025',paragraphs([245])).
et_provenance_page('c134_2025_et_00245','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00245','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00246','ET 14.1','14.1. A CONTRATADA deverá, conforme estimativa feita pelo BNDES, fornecer até 56 (cinquenta e seis) homens-hora a serem utilizados em atividades de Manutenção Evolutiva da solução de comutadores SAN.').
clause_of('c134_2025_et_00246','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',246,'14.1. A CONTRATADA deverá, conforme estimativa feita pelo BNDES, fornecer até 56 (cinquenta e seis) homens-hora a serem utilizados em atividades de Manutenção Evolutiva da solução de comutadores SAN.').
et_source_item('et_ocs_134_2025',246,'14.1').
et_source_location('et_ocs_134_2025',246,pages([45])).
et_specification('et_ocs_134_2025',246,'san_switch_supply_installation_migration_and_support','documented_item','14.1. A CONTRATADA deverá, conforme estimativa feita pelo BNDES, fornecer até 56 (cinquenta e seis) homens-hora a serem utilizados em atividades de Manutenção Evolutiva da solução de comutadores SAN.').
et_provenance('c134_2025_et_00246','et_ocs_134_2025',paragraphs([246])).
et_provenance_page('c134_2025_et_00246','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00246','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00247','ET 14.2','14.2. O quantitativo de homens-hora previstos para esse serviço não poderá ser utilizado pela CONTRATADA para prestação dos demais serviços previstos nestas Especificações Técnicas.').
clause_of('c134_2025_et_00247','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',247,'14.2. O quantitativo de homens-hora previstos para esse serviço não poderá ser utilizado pela CONTRATADA para prestação dos demais serviços previstos nestas Especificações Técnicas.').
et_source_item('et_ocs_134_2025',247,'14.2').
et_source_location('et_ocs_134_2025',247,pages([45])).
et_specification('et_ocs_134_2025',247,'san_switch_supply_installation_migration_and_support','documented_item','14.2. O quantitativo de homens-hora previstos para esse serviço não poderá ser utilizado pela CONTRATADA para prestação dos demais serviços previstos nestas Especificações Técnicas.').
et_provenance('c134_2025_et_00247','et_ocs_134_2025',paragraphs([247])).
et_provenance_page('c134_2025_et_00247','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00247','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00248','ET 14.3','14.3. A estimativa de homens-hora definida para esse serviço não representa qualquer obrigação de uso, parcial ou total, por parte do BNDES, ao longo do prazo de vigência do CONTRATO.').
clause_of('c134_2025_et_00248','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',248,'14.3. A estimativa de homens-hora definida para esse serviço não representa qualquer obrigação de uso, parcial ou total, por parte do BNDES, ao longo do prazo de vigência do CONTRATO.').
et_source_item('et_ocs_134_2025',248,'14.3').
et_source_location('et_ocs_134_2025',248,pages([45])).
et_specification('et_ocs_134_2025',248,'san_switch_supply_installation_migration_and_support','documented_item','14.3. A estimativa de homens-hora definida para esse serviço não representa qualquer obrigação de uso, parcial ou total, por parte do BNDES, ao longo do prazo de vigência do CONTRATO.').
et_provenance('c134_2025_et_00248','et_ocs_134_2025',paragraphs([248])).
et_provenance_page('c134_2025_et_00248','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00248','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00249','ET 14.4','14.4. A Manutenção Evolutiva deverá ocorrer, predominantemente, em dias úteis, no horário compreendido entre 10:00 e 18:00.').
clause_of('c134_2025_et_00249','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',249,'14.4. A Manutenção Evolutiva deverá ocorrer, predominantemente, em dias úteis, no horário compreendido entre 10:00 e 18:00.').
et_source_item('et_ocs_134_2025',249,'14.4').
et_source_location('et_ocs_134_2025',249,pages([45])).
et_specification('et_ocs_134_2025',249,'san_switch_supply_installation_migration_and_support','documented_item','14.4. A Manutenção Evolutiva deverá ocorrer, predominantemente, em dias úteis, no horário compreendido entre 10:00 e 18:00.').
et_provenance('c134_2025_et_00249','et_ocs_134_2025',paragraphs([249])).
et_provenance_page('c134_2025_et_00249','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00249','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00250','ET 14.4.1','14.4.1. O BNDES se reserva ao direito de solicitar a execução de atividades de Manutenção Evolutiva em outro horário, incluindo horário noturno, finais de semana e feriados, por razões técnicas.').
clause_of('c134_2025_et_00250','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',250,'14.4.1. O BNDES se reserva ao direito de solicitar a execução de atividades de Manutenção Evolutiva em outro horário, incluindo horário noturno, finais de semana e feriados, por razões técnicas.').
et_source_item('et_ocs_134_2025',250,'14.4.1').
et_source_location('et_ocs_134_2025',250,pages([45])).
et_specification('et_ocs_134_2025',250,'san_switch_supply_installation_migration_and_support','documented_item','14.4.1. O BNDES se reserva ao direito de solicitar a execução de atividades de Manutenção Evolutiva em outro horário, incluindo horário noturno, finais de semana e feriados, por razões técnicas.').
et_provenance('c134_2025_et_00250','et_ocs_134_2025',paragraphs([250])).
et_provenance_page('c134_2025_et_00250','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_et_00250','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00251','ET 14.5','14.5. As seguintes atividades integram o escopo da Manutenção Evolutiva:').
clause_of('c134_2025_et_00251','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',251,'14.5. As seguintes atividades integram o escopo da Manutenção Evolutiva:').
et_source_item('et_ocs_134_2025',251,'14.5').
et_source_location('et_ocs_134_2025',251,pages([46])).
et_specification('et_ocs_134_2025',251,'san_switch_supply_installation_migration_and_support','documented_item','14.5. As seguintes atividades integram o escopo da Manutenção Evolutiva:').
et_provenance('c134_2025_et_00251','et_ocs_134_2025',paragraphs([251])).
et_provenance_page('c134_2025_et_00251','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00251','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00252','ET 14.5.1','14.5.1. Prestar orientação e consultoria quanto ao uso, configuração, monitoração e administração da solução de comutadores SAN (hardware e software), com vistas a otimizar a produtividade dos profissionais do BNDES responsáveis pela gestão do ambiente de Tecnologia da Informação.').
clause_of('c134_2025_et_00252','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',252,'14.5.1. Prestar orientação e consultoria quanto ao uso, configuração, monitoração e administração da solução de comutadores SAN (hardware e software), com vistas a otimizar a produtividade dos profissionais do BNDES responsáveis pela gestão do ambiente de Tecnologia da Informação.').
et_source_item('et_ocs_134_2025',252,'14.5.1').
et_source_location('et_ocs_134_2025',252,pages([46])).
et_specification('et_ocs_134_2025',252,'san_switch_supply_installation_migration_and_support','documented_item','14.5.1. Prestar orientação e consultoria quanto ao uso, configuração, monitoração e administração da solução de comutadores SAN (hardware e software), com vistas a otimizar a produtividade dos profissionais do BNDES responsáveis pela gestão do ambiente de Tecnologia da Informação.').
et_provenance('c134_2025_et_00252','et_ocs_134_2025',paragraphs([252])).
et_provenance_page('c134_2025_et_00252','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00252','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00253','ET 14.5.2','14.5.2. Realizar análises de desempenho com a geração de relatórios e recomendações para implementação de ajustes nas configurações dos comutadores SAN.').
clause_of('c134_2025_et_00253','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',253,'14.5.2. Realizar análises de desempenho com a geração de relatórios e recomendações para implementação de ajustes nas configurações dos comutadores SAN.').
et_source_item('et_ocs_134_2025',253,'14.5.2').
et_source_location('et_ocs_134_2025',253,pages([46])).
et_specification('et_ocs_134_2025',253,'san_switch_supply_installation_migration_and_support','documented_item','14.5.2. Realizar análises de desempenho com a geração de relatórios e recomendações para implementação de ajustes nas configurações dos comutadores SAN.').
et_provenance('c134_2025_et_00253','et_ocs_134_2025',paragraphs([253])).
et_provenance_page('c134_2025_et_00253','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00253','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00254','ET 14.5.3','14.5.3. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários na configuração dos comutadores SAN para implantar melhorias na alocação de recursos do hardware com vistas a aprimorar o desempenho da solução.').
clause_of('c134_2025_et_00254','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',254,'14.5.3. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários na configuração dos comutadores SAN para implantar melhorias na alocação de recursos do hardware com vistas a aprimorar o desempenho da solução.').
et_source_item('et_ocs_134_2025',254,'14.5.3').
et_source_location('et_ocs_134_2025',254,pages([46])).
et_specification('et_ocs_134_2025',254,'san_switch_supply_installation_migration_and_support','documented_item','14.5.3. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários na configuração dos comutadores SAN para implantar melhorias na alocação de recursos do hardware com vistas a aprimorar o desempenho da solução.').
et_provenance('c134_2025_et_00254','et_ocs_134_2025',paragraphs([254])).
et_provenance_page('c134_2025_et_00254','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00254','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00255','ET 14.5.4','14.5.4. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários à integração dos comutadores SAN com os demais ativos de hardware e software utilizados no ambiente de Tecnologia da Informação do BNDES.').
clause_of('c134_2025_et_00255','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',255,'14.5.4. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários à integração dos comutadores SAN com os demais ativos de hardware e software utilizados no ambiente de Tecnologia da Informação do BNDES.').
et_source_item('et_ocs_134_2025',255,'14.5.4').
et_source_location('et_ocs_134_2025',255,pages([46])).
et_specification('et_ocs_134_2025',255,'san_switch_supply_installation_migration_and_support','documented_item','14.5.4. Prestar orientação e atuar, junto com a equipe do BNDES, na realização de ajustes necessários à integração dos comutadores SAN com os demais ativos de hardware e software utilizados no ambiente de Tecnologia da Informação do BNDES.').
et_provenance('c134_2025_et_00255','et_ocs_134_2025',paragraphs([255])).
et_provenance_page('c134_2025_et_00255','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00255','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00256','ET 14.5.5','14.5.5. Acompanhar presencialmente manutenções preventivas e testes de redundância no CPD que afetem o ambiente dos equipamentos;').
clause_of('c134_2025_et_00256','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',256,'14.5.5. Acompanhar presencialmente manutenções preventivas e testes de redundância no CPD que afetem o ambiente dos equipamentos;').
et_source_item('et_ocs_134_2025',256,'14.5.5').
et_source_location('et_ocs_134_2025',256,pages([46])).
et_specification('et_ocs_134_2025',256,'san_switch_supply_installation_migration_and_support','documented_item','14.5.5. Acompanhar presencialmente manutenções preventivas e testes de redundância no CPD que afetem o ambiente dos equipamentos;').
et_provenance('c134_2025_et_00256','et_ocs_134_2025',paragraphs([256])).
et_provenance_page('c134_2025_et_00256','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00256','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00257','ET 14.5.6','14.5.6. Verificar as condições e integridade dos equipamentos com emissão de lista de verificação e resultados obtidos;').
clause_of('c134_2025_et_00257','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',257,'14.5.6. Verificar as condições e integridade dos equipamentos com emissão de lista de verificação e resultados obtidos;').
et_source_item('et_ocs_134_2025',257,'14.5.6').
et_source_location('et_ocs_134_2025',257,pages([46])).
et_specification('et_ocs_134_2025',257,'san_switch_supply_installation_migration_and_support','documented_item','14.5.6. Verificar as condições e integridade dos equipamentos com emissão de lista de verificação e resultados obtidos;').
et_provenance('c134_2025_et_00257','et_ocs_134_2025',paragraphs([257])).
et_provenance_page('c134_2025_et_00257','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00257','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00258','ET 14.5.7','14.5.7. Montagem e desmontagem de todos os componentes dos comutadores de rede SAN de modo que possam ser transportados e posteriormente restaurados.').
clause_of('c134_2025_et_00258','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',258,'14.5.7. Montagem e desmontagem de todos os componentes dos comutadores de rede SAN de modo que possam ser transportados e posteriormente restaurados.').
et_source_item('et_ocs_134_2025',258,'14.5.7').
et_source_location('et_ocs_134_2025',258,pages([46])).
et_specification('et_ocs_134_2025',258,'san_switch_supply_installation_migration_and_support','documented_item','14.5.7. Montagem e desmontagem de todos os componentes dos comutadores de rede SAN de modo que possam ser transportados e posteriormente restaurados.').
et_provenance('c134_2025_et_00258','et_ocs_134_2025',paragraphs([258])).
et_provenance_page('c134_2025_et_00258','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00258','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00259','ET 14.6','14.6. Para todo e qualquer encaminhamento de demanda relacionada ao uso de banco de horas, o BNDES adotará o uso de ordens de serviço (OS).').
clause_of('c134_2025_et_00259','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',259,'14.6. Para todo e qualquer encaminhamento de demanda relacionada ao uso de banco de horas, o BNDES adotará o uso de ordens de serviço (OS).').
et_source_item('et_ocs_134_2025',259,'14.6').
et_source_location('et_ocs_134_2025',259,pages([46])).
et_specification('et_ocs_134_2025',259,'san_switch_supply_installation_migration_and_support','documented_item','14.6. Para todo e qualquer encaminhamento de demanda relacionada ao uso de banco de horas, o BNDES adotará o uso de ordens de serviço (OS).').
et_provenance('c134_2025_et_00259','et_ocs_134_2025',paragraphs([259])).
et_provenance_page('c134_2025_et_00259','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00259','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00260','ET 14.6.1','14.6.1. Os serviços serão solicitados pelo BNDES, por escrito, através de uma OS. Este documento detalhará a solicitação de manutenção, bem como procedimentos de acompanhamento e de recebimento dos serviços de Manutenção Evolutiva.').
clause_of('c134_2025_et_00260','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',260,'14.6.1. Os serviços serão solicitados pelo BNDES, por escrito, através de uma OS. Este documento detalhará a solicitação de manutenção, bem como procedimentos de acompanhamento e de recebimento dos serviços de Manutenção Evolutiva.').
et_source_item('et_ocs_134_2025',260,'14.6.1').
et_source_location('et_ocs_134_2025',260,pages([46])).
et_specification('et_ocs_134_2025',260,'san_switch_supply_installation_migration_and_support','documented_item','14.6.1. Os serviços serão solicitados pelo BNDES, por escrito, através de uma OS. Este documento detalhará a solicitação de manutenção, bem como procedimentos de acompanhamento e de recebimento dos serviços de Manutenção Evolutiva.').
et_provenance('c134_2025_et_00260','et_ocs_134_2025',paragraphs([260])).
et_provenance_page('c134_2025_et_00260','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00260','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00261','ET 14.6.2','14.6.2. Após o recebimento da solicitação através do OS, a CONTRATADA deverá complementar a OS, incluindo, pelo menos, a descrição dos recursos envolvidos, com a devida documentação comprobatória para os perfis necessários, o escopo dos serviços, o quantitativo de horas necessárias e o correspondente cronograma de execução. A OS complementada deverá ser entregue ao BNDES, em até cinco dias úteis.').
clause_of('c134_2025_et_00261','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',261,'14.6.2. Após o recebimento da solicitação através do OS, a CONTRATADA deverá complementar a OS, incluindo, pelo menos, a descrição dos recursos envolvidos, com a devida documentação comprobatória para os perfis necessários, o escopo dos serviços, o quantitativo de horas necessárias e o correspondente cronograma de execução. A OS complementada deverá ser entregue ao BNDES, em até cinco dias úteis.').
et_source_item('et_ocs_134_2025',261,'14.6.2').
et_source_location('et_ocs_134_2025',261,pages([46])).
et_specification('et_ocs_134_2025',261,'san_switch_supply_installation_migration_and_support','documented_item','14.6.2. Após o recebimento da solicitação através do OS, a CONTRATADA deverá complementar a OS, incluindo, pelo menos, a descrição dos recursos envolvidos, com a devida documentação comprobatória para os perfis necessários, o escopo dos serviços, o quantitativo de horas necessárias e o correspondente cronograma de execução. A OS complementada deverá ser entregue ao BNDES, em até cinco dias úteis.').
et_provenance('c134_2025_et_00261','et_ocs_134_2025',paragraphs([261])).
et_provenance_page('c134_2025_et_00261','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00261','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00262','ET 14.6.3','14.6.3. O BNDES avaliará a OS complementada pela CONTRATADA e os documentos de comprovação de perfil mínimo dos profissionais que executarão os serviços.').
clause_of('c134_2025_et_00262','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',262,'14.6.3. O BNDES avaliará a OS complementada pela CONTRATADA e os documentos de comprovação de perfil mínimo dos profissionais que executarão os serviços.').
et_source_item('et_ocs_134_2025',262,'14.6.3').
et_source_location('et_ocs_134_2025',262,pages([46])).
et_specification('et_ocs_134_2025',262,'san_switch_supply_installation_migration_and_support','documented_item','14.6.3. O BNDES avaliará a OS complementada pela CONTRATADA e os documentos de comprovação de perfil mínimo dos profissionais que executarão os serviços.').
et_provenance('c134_2025_et_00262','et_ocs_134_2025',paragraphs([262])).
et_provenance_page('c134_2025_et_00262','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00262','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00263','ET 14.6.4','14.6.4. Uma vez aprovada a OS pelo BNDES, a Equipe Técnica da CONTRATADA deverá iniciar a sua execução na data prevista no cronograma de execução contido na OS.').
clause_of('c134_2025_et_00263','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',263,'14.6.4. Uma vez aprovada a OS pelo BNDES, a Equipe Técnica da CONTRATADA deverá iniciar a sua execução na data prevista no cronograma de execução contido na OS.').
et_source_item('et_ocs_134_2025',263,'14.6.4').
et_source_location('et_ocs_134_2025',263,pages([46])).
et_specification('et_ocs_134_2025',263,'san_switch_supply_installation_migration_and_support','documented_item','14.6.4. Uma vez aprovada a OS pelo BNDES, a Equipe Técnica da CONTRATADA deverá iniciar a sua execução na data prevista no cronograma de execução contido na OS.').
et_provenance('c134_2025_et_00263','et_ocs_134_2025',paragraphs([263])).
et_provenance_page('c134_2025_et_00263','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00263','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00264','ET 14.7','14.7. O BNDES poderá demandar à CONTRATADA o serviço de Manutenção Evolutiva a partir da data de emissão do Termo de Recebimento Definitivo da Solução adquirida.').
clause_of('c134_2025_et_00264','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',264,'14.7. O BNDES poderá demandar à CONTRATADA o serviço de Manutenção Evolutiva a partir da data de emissão do Termo de Recebimento Definitivo da Solução adquirida.').
et_source_item('et_ocs_134_2025',264,'14.7').
et_source_location('et_ocs_134_2025',264,pages([46])).
et_specification('et_ocs_134_2025',264,'san_switch_supply_installation_migration_and_support','documented_item','14.7. O BNDES poderá demandar à CONTRATADA o serviço de Manutenção Evolutiva a partir da data de emissão do Termo de Recebimento Definitivo da Solução adquirida.').
et_provenance('c134_2025_et_00264','et_ocs_134_2025',paragraphs([264])).
et_provenance_page('c134_2025_et_00264','et_ocs_134_2025',pages([46])).
et_clause_scope('c134_2025_et_00264','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00265','ET 14.8','14.8. O serviço de Manutenção Evolutiva poderá ser demandado à CONTRATADA pelo BNDES até 1 (um) mês de antecedência da data de término do CONTRATO.').
clause_of('c134_2025_et_00265','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',265,'14.8. O serviço de Manutenção Evolutiva poderá ser demandado à CONTRATADA pelo BNDES até 1 (um) mês de antecedência da data de término do CONTRATO.').
et_source_item('et_ocs_134_2025',265,'14.8').
et_source_location('et_ocs_134_2025',265,pages([47])).
et_specification('et_ocs_134_2025',265,'san_switch_supply_installation_migration_and_support','documented_item','14.8. O serviço de Manutenção Evolutiva poderá ser demandado à CONTRATADA pelo BNDES até 1 (um) mês de antecedência da data de término do CONTRATO.').
et_provenance('c134_2025_et_00265','et_ocs_134_2025',paragraphs([265])).
et_provenance_page('c134_2025_et_00265','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00265','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00266','ET 14.9','14.9. A CONTRATADA deverá designar um profissional responsável pelo recebimento e pelo acompanhamento das solicitações de manutenção evolutiva do BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pela execução do serviço. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos ao serviço de manutenção evolutiva. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c134_2025_et_00266','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',266,'14.9. A CONTRATADA deverá designar um profissional responsável pelo recebimento e pelo acompanhamento das solicitações de manutenção evolutiva do BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pela execução do serviço. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos ao serviço de manutenção evolutiva. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_source_item('et_ocs_134_2025',266,'14.9').
et_source_location('et_ocs_134_2025',266,pages([47])).
et_specification('et_ocs_134_2025',266,'san_switch_supply_installation_migration_and_support','documented_item','14.9. A CONTRATADA deverá designar um profissional responsável pelo recebimento e pelo acompanhamento das solicitações de manutenção evolutiva do BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pela execução do serviço. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos ao serviço de manutenção evolutiva. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_provenance('c134_2025_et_00266','et_ocs_134_2025',paragraphs([266])).
et_provenance_page('c134_2025_et_00266','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00266','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00267','ET 14.10','14.10. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
clause_of('c134_2025_et_00267','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',267,'14.10. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_source_item('et_ocs_134_2025',267,'14.10').
et_source_location('et_ocs_134_2025',267,pages([47])).
et_specification('et_ocs_134_2025',267,'san_switch_supply_installation_migration_and_support','documented_item','14.10. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_provenance('c134_2025_et_00267','et_ocs_134_2025',paragraphs([267])).
et_provenance_page('c134_2025_et_00267','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00267','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00268','ET 15','15. SERVIÇO DE ASSISTÊNCIA TÉCNICA').
clause_of('c134_2025_et_00268','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',268,'15. SERVIÇO DE ASSISTÊNCIA TÉCNICA').
et_source_item('et_ocs_134_2025',268,'15').
et_source_location('et_ocs_134_2025',268,pages([47])).
et_specification('et_ocs_134_2025',268,'san_switch_supply_installation_migration_and_support','documented_item','15. SERVIÇO DE ASSISTÊNCIA TÉCNICA').
et_provenance('c134_2025_et_00268','et_ocs_134_2025',paragraphs([268])).
et_provenance_page('c134_2025_et_00268','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00268','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00269','ET 15.1','15.1. A prestação do serviço de assistência técnica abrangerá todos os componentes, de software e de hardware, fornecidos como parte da solução de comutadores SAN.').
clause_of('c134_2025_et_00269','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',269,'15.1. A prestação do serviço de assistência técnica abrangerá todos os componentes, de software e de hardware, fornecidos como parte da solução de comutadores SAN.').
et_source_item('et_ocs_134_2025',269,'15.1').
et_source_location('et_ocs_134_2025',269,pages([47])).
et_specification('et_ocs_134_2025',269,'san_switch_supply_installation_migration_and_support','documented_item','15.1. A prestação do serviço de assistência técnica abrangerá todos os componentes, de software e de hardware, fornecidos como parte da solução de comutadores SAN.').
et_provenance('c134_2025_et_00269','et_ocs_134_2025',paragraphs([269])).
et_provenance_page('c134_2025_et_00269','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00269','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00270','ET 15.2','15.2. São obrigações do serviço de assistência técnica:').
clause_of('c134_2025_et_00270','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',270,'15.2. São obrigações do serviço de assistência técnica:').
et_source_item('et_ocs_134_2025',270,'15.2').
et_source_location('et_ocs_134_2025',270,pages([47])).
et_specification('et_ocs_134_2025',270,'san_switch_supply_installation_migration_and_support','documented_item','15.2. São obrigações do serviço de assistência técnica:').
et_provenance('c134_2025_et_00270','et_ocs_134_2025',paragraphs([270])).
et_provenance_page('c134_2025_et_00270','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00270','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00271','ET 15.2.1','15.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitações em qualquer componente da solução de comutadores SAN;').
clause_of('c134_2025_et_00271','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',271,'15.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitações em qualquer componente da solução de comutadores SAN;').
et_source_item('et_ocs_134_2025',271,'15.2.1').
et_source_location('et_ocs_134_2025',271,pages([47])).
et_specification('et_ocs_134_2025',271,'san_switch_supply_installation_migration_and_support','documented_item','15.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitações em qualquer componente da solução de comutadores SAN;').
et_provenance('c134_2025_et_00271','et_ocs_134_2025',paragraphs([271])).
et_provenance_page('c134_2025_et_00271','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00271','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00272','ET 15.2.2','15.2.2. Disponibilizar e instalar todas as atualizações, correções (patches) e novas versões de todos os firmwares que integrem a solução de comutadores SAN ou outros softwares que somente possam ser instalados pelo fabricante;').
clause_of('c134_2025_et_00272','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',272,'15.2.2. Disponibilizar e instalar todas as atualizações, correções (patches) e novas versões de todos os firmwares que integrem a solução de comutadores SAN ou outros softwares que somente possam ser instalados pelo fabricante;').
et_source_item('et_ocs_134_2025',272,'15.2.2').
et_source_location('et_ocs_134_2025',272,pages([47])).
et_specification('et_ocs_134_2025',272,'san_switch_supply_installation_migration_and_support','documented_item','15.2.2. Disponibilizar e instalar todas as atualizações, correções (patches) e novas versões de todos os firmwares que integrem a solução de comutadores SAN ou outros softwares que somente possam ser instalados pelo fabricante;').
et_provenance('c134_2025_et_00272','et_ocs_134_2025',paragraphs([272])).
et_provenance_page('c134_2025_et_00272','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00272','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00273','ET 15.2.3','15.2.3. Disponibilizar todas as atualizações, correções (patches) e novas versões de todos os softwares que integrem a solução de comutadores SAN e que não são abrangidos pelo item 15.2.2;').
clause_of('c134_2025_et_00273','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',273,'15.2.3. Disponibilizar todas as atualizações, correções (patches) e novas versões de todos os softwares que integrem a solução de comutadores SAN e que não são abrangidos pelo item 15.2.2;').
et_source_item('et_ocs_134_2025',273,'15.2.3').
et_source_location('et_ocs_134_2025',273,pages([47])).
et_specification('et_ocs_134_2025',273,'san_switch_supply_installation_migration_and_support','documented_item','15.2.3. Disponibilizar todas as atualizações, correções (patches) e novas versões de todos os softwares que integrem a solução de comutadores SAN e que não são abrangidos pelo item 15.2.2;').
et_provenance('c134_2025_et_00273','et_ocs_134_2025',paragraphs([273])).
et_provenance_page('c134_2025_et_00273','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00273','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00274','ET 15.2.4','15.2.4. Instalar os softwares abrangidos no item 15.2.3 caso o BNDES não consiga realizar tal instalação;').
clause_of('c134_2025_et_00274','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',274,'15.2.4. Instalar os softwares abrangidos no item 15.2.3 caso o BNDES não consiga realizar tal instalação;').
et_source_item('et_ocs_134_2025',274,'15.2.4').
et_source_location('et_ocs_134_2025',274,pages([47])).
et_specification('et_ocs_134_2025',274,'san_switch_supply_installation_migration_and_support','documented_item','15.2.4. Instalar os softwares abrangidos no item 15.2.3 caso o BNDES não consiga realizar tal instalação;').
et_provenance('c134_2025_et_00274','et_ocs_134_2025',paragraphs([274])).
et_provenance_page('c134_2025_et_00274','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00274','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00275','ET 15.2.5','15.2.5. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos;').
clause_of('c134_2025_et_00275','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',275,'15.2.5. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos;').
et_source_item('et_ocs_134_2025',275,'15.2.5').
et_source_location('et_ocs_134_2025',275,pages([47])).
et_specification('et_ocs_134_2025',275,'san_switch_supply_installation_migration_and_support','documented_item','15.2.5. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos;').
et_provenance('c134_2025_et_00275','et_ocs_134_2025',paragraphs([275])).
et_provenance_page('c134_2025_et_00275','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00275','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00276','ET 15.2.6','15.2.6. Resolver quaisquer problemas na solução de comutadores SAN que limitem ou impeçam o seu funcionamento;').
clause_of('c134_2025_et_00276','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',276,'15.2.6. Resolver quaisquer problemas na solução de comutadores SAN que limitem ou impeçam o seu funcionamento;').
et_source_item('et_ocs_134_2025',276,'15.2.6').
et_source_location('et_ocs_134_2025',276,pages([47])).
et_specification('et_ocs_134_2025',276,'san_switch_supply_installation_migration_and_support','documented_item','15.2.6. Resolver quaisquer problemas na solução de comutadores SAN que limitem ou impeçam o seu funcionamento;').
et_provenance('c134_2025_et_00276','et_ocs_134_2025',paragraphs([276])).
et_provenance_page('c134_2025_et_00276','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00276','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00277','ET 15.2.7','15.2.7. Instalar, atualizar e substituir peças, componentes e softwares da solução quando da constatação de falhas ou defeitos nestes itens;').
clause_of('c134_2025_et_00277','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',277,'15.2.7. Instalar, atualizar e substituir peças, componentes e softwares da solução quando da constatação de falhas ou defeitos nestes itens;').
et_source_item('et_ocs_134_2025',277,'15.2.7').
et_source_location('et_ocs_134_2025',277,pages([47])).
et_specification('et_ocs_134_2025',277,'san_switch_supply_installation_migration_and_support','documented_item','15.2.7. Instalar, atualizar e substituir peças, componentes e softwares da solução quando da constatação de falhas ou defeitos nestes itens;').
et_provenance('c134_2025_et_00277','et_ocs_134_2025',paragraphs([277])).
et_provenance_page('c134_2025_et_00277','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00277','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00278','ET 15.2.8','15.2.8. Gerar, disponibilizar, atualizar e instalar modificações em arquivos de configuração ou microcódigos dos equipamentos, quando necessário para implantação de modificações planejadas na solução de comutadores SAN;').
clause_of('c134_2025_et_00278','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',278,'15.2.8. Gerar, disponibilizar, atualizar e instalar modificações em arquivos de configuração ou microcódigos dos equipamentos, quando necessário para implantação de modificações planejadas na solução de comutadores SAN;').
et_source_item('et_ocs_134_2025',278,'15.2.8').
et_source_location('et_ocs_134_2025',278,pages([47])).
et_specification('et_ocs_134_2025',278,'san_switch_supply_installation_migration_and_support','documented_item','15.2.8. Gerar, disponibilizar, atualizar e instalar modificações em arquivos de configuração ou microcódigos dos equipamentos, quando necessário para implantação de modificações planejadas na solução de comutadores SAN;').
et_provenance('c134_2025_et_00278','et_ocs_134_2025',paragraphs([278])).
et_provenance_page('c134_2025_et_00278','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00278','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00279','ET 15.2.9','15.2.9. Solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
clause_of('c134_2025_et_00279','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',279,'15.2.9. Solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_source_item('et_ocs_134_2025',279,'15.2.9').
et_source_location('et_ocs_134_2025',279,pages([47])).
et_specification('et_ocs_134_2025',279,'san_switch_supply_installation_migration_and_support','documented_item','15.2.9. Solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_provenance('c134_2025_et_00279','et_ocs_134_2025',paragraphs([279])).
et_provenance_page('c134_2025_et_00279','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00279','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00280','ET 15.2.10','15.2.10. Caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA deverá utilizar elementos de reposição novos').
clause_of('c134_2025_et_00280','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',280,'15.2.10. Caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA deverá utilizar elementos de reposição novos').
et_source_item('et_ocs_134_2025',280,'15.2.10').
et_source_location('et_ocs_134_2025',280,pages([47])).
et_specification('et_ocs_134_2025',280,'san_switch_supply_installation_migration_and_support','documented_item','15.2.10. Caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA deverá utilizar elementos de reposição novos').
et_provenance('c134_2025_et_00280','et_ocs_134_2025',paragraphs([280])).
et_provenance_page('c134_2025_et_00280','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_et_00280','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00281','ET 15.2.10','e originais, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
clause_of('c134_2025_et_00281','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',281,'e originais, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_source_item('et_ocs_134_2025',281,'pagina_48').
et_source_location('et_ocs_134_2025',281,pages([48])).
et_specification('et_ocs_134_2025',281,'san_switch_supply_installation_migration_and_support','documented_item','e originais, com características iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_provenance('c134_2025_et_00281','et_ocs_134_2025',paragraphs([281])).
et_provenance_page('c134_2025_et_00281','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00281','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00282','ET 15.3','15.3. O BNDES deverá ser comunicado de cada lançamento de patch de correção dos produtos. As correções lançadas deverão estar disponíveis para download, via Internet, no prazo máximo de 10 dias úteis, a contar da data do lançamento do patch.').
clause_of('c134_2025_et_00282','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',282,'15.3. O BNDES deverá ser comunicado de cada lançamento de patch de correção dos produtos. As correções lançadas deverão estar disponíveis para download, via Internet, no prazo máximo de 10 dias úteis, a contar da data do lançamento do patch.').
et_source_item('et_ocs_134_2025',282,'15.3').
et_source_location('et_ocs_134_2025',282,pages([48])).
et_specification('et_ocs_134_2025',282,'san_switch_supply_installation_migration_and_support','documented_item','15.3. O BNDES deverá ser comunicado de cada lançamento de patch de correção dos produtos. As correções lançadas deverão estar disponíveis para download, via Internet, no prazo máximo de 10 dias úteis, a contar da data do lançamento do patch.').
et_provenance('c134_2025_et_00282','et_ocs_134_2025',paragraphs([282])).
et_provenance_page('c134_2025_et_00282','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00282','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00283','ET 15.3.1','15.3.1. O BNDES deverá ter como opção, executar ou não as atualizações de softwares disponibilizadas.').
clause_of('c134_2025_et_00283','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',283,'15.3.1. O BNDES deverá ter como opção, executar ou não as atualizações de softwares disponibilizadas.').
et_source_item('et_ocs_134_2025',283,'15.3.1').
et_source_location('et_ocs_134_2025',283,pages([48])).
et_specification('et_ocs_134_2025',283,'san_switch_supply_installation_migration_and_support','documented_item','15.3.1. O BNDES deverá ter como opção, executar ou não as atualizações de softwares disponibilizadas.').
et_provenance('c134_2025_et_00283','et_ocs_134_2025',paragraphs([283])).
et_provenance_page('c134_2025_et_00283','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00283','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00284','ET 15.4','15.4. A cada lançamento de nova versão ou release, a CONTRATADA entregará ao BNDES, num prazo máximo de 30 (trinta) dias corridos, um conjunto de mídias ou proverá endereço para download via Internet, contendo a nova versão ou release do produto atualizado, sem ônus adicional para o BNDES.').
clause_of('c134_2025_et_00284','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',284,'15.4. A cada lançamento de nova versão ou release, a CONTRATADA entregará ao BNDES, num prazo máximo de 30 (trinta) dias corridos, um conjunto de mídias ou proverá endereço para download via Internet, contendo a nova versão ou release do produto atualizado, sem ônus adicional para o BNDES.').
et_source_item('et_ocs_134_2025',284,'15.4').
et_source_location('et_ocs_134_2025',284,pages([48])).
et_specification('et_ocs_134_2025',284,'san_switch_supply_installation_migration_and_support','documented_item','15.4. A cada lançamento de nova versão ou release, a CONTRATADA entregará ao BNDES, num prazo máximo de 30 (trinta) dias corridos, um conjunto de mídias ou proverá endereço para download via Internet, contendo a nova versão ou release do produto atualizado, sem ônus adicional para o BNDES.').
et_provenance('c134_2025_et_00284','et_ocs_134_2025',paragraphs([284])).
et_provenance_page('c134_2025_et_00284','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00284','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00285','ET 15.4.1','15.4.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) versão(ões) de um ou mais dos softwares componentes da solução de comutadores SAN.').
clause_of('c134_2025_et_00285','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',285,'15.4.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) versão(ões) de um ou mais dos softwares componentes da solução de comutadores SAN.').
et_source_item('et_ocs_134_2025',285,'15.4.1').
et_source_location('et_ocs_134_2025',285,pages([48])).
et_specification('et_ocs_134_2025',285,'san_switch_supply_installation_migration_and_support','documented_item','15.4.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada(s) versão(ões) de um ou mais dos softwares componentes da solução de comutadores SAN.').
et_provenance('c134_2025_et_00285','et_ocs_134_2025',paragraphs([285])).
et_provenance_page('c134_2025_et_00285','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00285','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00286','ET 15.5','15.5. As mídias entregues, caso estejam defeituosas, deverão ser substituídas em até 10 dias úteis a partir da comunicação do BNDES à CONTRATADA.').
clause_of('c134_2025_et_00286','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',286,'15.5. As mídias entregues, caso estejam defeituosas, deverão ser substituídas em até 10 dias úteis a partir da comunicação do BNDES à CONTRATADA.').
et_source_item('et_ocs_134_2025',286,'15.5').
et_source_location('et_ocs_134_2025',286,pages([48])).
et_specification('et_ocs_134_2025',286,'san_switch_supply_installation_migration_and_support','documented_item','15.5. As mídias entregues, caso estejam defeituosas, deverão ser substituídas em até 10 dias úteis a partir da comunicação do BNDES à CONTRATADA.').
et_provenance('c134_2025_et_00286','et_ocs_134_2025',paragraphs([286])).
et_provenance_page('c134_2025_et_00286','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00286','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00287','ET 15.6','15.6. O BNDES terá o direito de uso, suporte e atualização dos softwares durante o prazo contratual da assistência técnica.').
clause_of('c134_2025_et_00287','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',287,'15.6. O BNDES terá o direito de uso, suporte e atualização dos softwares durante o prazo contratual da assistência técnica.').
et_source_item('et_ocs_134_2025',287,'15.6').
et_source_location('et_ocs_134_2025',287,pages([48])).
et_specification('et_ocs_134_2025',287,'san_switch_supply_installation_migration_and_support','documented_item','15.6. O BNDES terá o direito de uso, suporte e atualização dos softwares durante o prazo contratual da assistência técnica.').
et_provenance('c134_2025_et_00287','et_ocs_134_2025',paragraphs([287])).
et_provenance_page('c134_2025_et_00287','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00287','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00288','ET 15.7','15.7. O serviço de assistência técnica deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
clause_of('c134_2025_et_00288','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',288,'15.7. O serviço de assistência técnica deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_134_2025',288,'15.7').
et_source_location('et_ocs_134_2025',288,pages([48])).
et_specification('et_ocs_134_2025',288,'san_switch_supply_installation_migration_and_support','documented_item','15.7. O serviço de assistência técnica deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_provenance('c134_2025_et_00288','et_ocs_134_2025',paragraphs([288])).
et_provenance_page('c134_2025_et_00288','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00288','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00289','ET 15.8','15.8. O serviço de assistência técnica deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 16, a qualquer hora do dia.').
clause_of('c134_2025_et_00289','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',289,'15.8. O serviço de assistência técnica deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 16, a qualquer hora do dia.').
et_source_item('et_ocs_134_2025',289,'15.8').
et_source_location('et_ocs_134_2025',289,pages([48])).
et_specification('et_ocs_134_2025',289,'san_switch_supply_installation_migration_and_support','documented_item','15.8. O serviço de assistência técnica deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 16, a qualquer hora do dia.').
et_provenance('c134_2025_et_00289','et_ocs_134_2025',paragraphs([289])).
et_provenance_page('c134_2025_et_00289','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00289','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00290','ET 15.9','15.9. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores SAN, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
clause_of('c134_2025_et_00290','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',290,'15.9. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores SAN, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_source_item('et_ocs_134_2025',290,'15.9').
et_source_location('et_ocs_134_2025',290,pages([48])).
et_specification('et_ocs_134_2025',290,'san_switch_supply_installation_migration_and_support','documented_item','15.9. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores SAN, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_provenance('c134_2025_et_00290','et_ocs_134_2025',paragraphs([290])).
et_provenance_page('c134_2025_et_00290','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00290','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00291','ET 15.9.1','15.9.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
clause_of('c134_2025_et_00291','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',291,'15.9.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_source_item('et_ocs_134_2025',291,'15.9.1').
et_source_location('et_ocs_134_2025',291,pages([48])).
et_specification('et_ocs_134_2025',291,'san_switch_supply_installation_migration_and_support','documented_item','15.9.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_provenance('c134_2025_et_00291','et_ocs_134_2025',paragraphs([291])).
et_provenance_page('c134_2025_et_00291','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00291','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00292','ET 15.9.2','15.9.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade').
clause_of('c134_2025_et_00292','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',292,'15.9.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade').
et_source_item('et_ocs_134_2025',292,'15.9.2').
et_source_location('et_ocs_134_2025',292,pages([48])).
et_specification('et_ocs_134_2025',292,'san_switch_supply_installation_migration_and_support','documented_item','15.9.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade').
et_provenance('c134_2025_et_00292','et_ocs_134_2025',paragraphs([292])).
et_provenance_page('c134_2025_et_00292','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00292','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00293','ET 15.9.3','15.9.3. O procedimento de desligamento lógico e físico antes da movimentação e posterior ligamento após a movimentação deverá ser realizado pela CONTRATADA.').
clause_of('c134_2025_et_00293','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',293,'15.9.3. O procedimento de desligamento lógico e físico antes da movimentação e posterior ligamento após a movimentação deverá ser realizado pela CONTRATADA.').
et_source_item('et_ocs_134_2025',293,'15.9.3').
et_source_location('et_ocs_134_2025',293,pages([48])).
et_specification('et_ocs_134_2025',293,'san_switch_supply_installation_migration_and_support','documented_item','15.9.3. O procedimento de desligamento lógico e físico antes da movimentação e posterior ligamento após a movimentação deverá ser realizado pela CONTRATADA.').
et_provenance('c134_2025_et_00293','et_ocs_134_2025',paragraphs([293])).
et_provenance_page('c134_2025_et_00293','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00293','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00294','ET 15.9.4','15.9.4. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
clause_of('c134_2025_et_00294','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',294,'15.9.4. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_item('et_ocs_134_2025',294,'15.9.4').
et_source_location('et_ocs_134_2025',294,pages([48])).
et_specification('et_ocs_134_2025',294,'san_switch_supply_installation_migration_and_support','documented_item','15.9.4. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_provenance('c134_2025_et_00294','et_ocs_134_2025',paragraphs([294])).
et_provenance_page('c134_2025_et_00294','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_et_00294','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00295','ET 15.10','15.10. Mediante solicitação do BNDES, ao final do contrato, a CONTRATADA deverá realizar a remoção definitiva dos dados e configurações dos comutadores SAN de forma a permitir que eles sejam desativados sem pôr em risco a confidencialidade dos dados, de acordo com os procedimentos recomendados do fabricante da solução, incluindo a geração de relatório que comprove a execução do procedimento que será submetido à avaliação da equipe técnica do BNDES.').
clause_of('c134_2025_et_00295','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',295,'15.10. Mediante solicitação do BNDES, ao final do contrato, a CONTRATADA deverá realizar a remoção definitiva dos dados e configurações dos comutadores SAN de forma a permitir que eles sejam desativados sem pôr em risco a confidencialidade dos dados, de acordo com os procedimentos recomendados do fabricante da solução, incluindo a geração de relatório que comprove a execução do procedimento que será submetido à avaliação da equipe técnica do BNDES.').
et_source_item('et_ocs_134_2025',295,'15.10').
et_source_location('et_ocs_134_2025',295,pages([49])).
et_specification('et_ocs_134_2025',295,'san_switch_supply_installation_migration_and_support','documented_item','15.10. Mediante solicitação do BNDES, ao final do contrato, a CONTRATADA deverá realizar a remoção definitiva dos dados e configurações dos comutadores SAN de forma a permitir que eles sejam desativados sem pôr em risco a confidencialidade dos dados, de acordo com os procedimentos recomendados do fabricante da solução, incluindo a geração de relatório que comprove a execução do procedimento que será submetido à avaliação da equipe técnica do BNDES.').
et_provenance('c134_2025_et_00295','et_ocs_134_2025',paragraphs([295])).
et_provenance_page('c134_2025_et_00295','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00295','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00296','ET 15.11','15.11. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de assistência técnica.').
clause_of('c134_2025_et_00296','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',296,'15.11. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de assistência técnica.').
et_source_item('et_ocs_134_2025',296,'15.11').
et_source_location('et_ocs_134_2025',296,pages([49])).
et_specification('et_ocs_134_2025',296,'san_switch_supply_installation_migration_and_support','documented_item','15.11. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de assistência técnica.').
et_provenance('c134_2025_et_00296','et_ocs_134_2025',paragraphs([296])).
et_provenance_page('c134_2025_et_00296','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00296','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00297','ET 15.12','15.12. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
clause_of('c134_2025_et_00297','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',297,'15.12. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_source_item('et_ocs_134_2025',297,'15.12').
et_source_location('et_ocs_134_2025',297,pages([49])).
et_specification('et_ocs_134_2025',297,'san_switch_supply_installation_migration_and_support','documented_item','15.12. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_provenance('c134_2025_et_00297','et_ocs_134_2025',paragraphs([297])).
et_provenance_page('c134_2025_et_00297','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00297','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00298','ET 15.12.1','15.12.1. Data e hora em que ocorreu o problema;').
clause_of('c134_2025_et_00298','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',298,'15.12.1. Data e hora em que ocorreu o problema;').
et_source_item('et_ocs_134_2025',298,'15.12.1').
et_source_location('et_ocs_134_2025',298,pages([49])).
et_specification('et_ocs_134_2025',298,'san_switch_supply_installation_migration_and_support','documented_item','15.12.1. Data e hora em que ocorreu o problema;').
et_provenance('c134_2025_et_00298','et_ocs_134_2025',paragraphs([298])).
et_provenance_page('c134_2025_et_00298','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00298','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00299','ET 15.12.2','15.12.2. Data e hora da abertura do chamado;').
clause_of('c134_2025_et_00299','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',299,'15.12.2. Data e hora da abertura do chamado;').
et_source_item('et_ocs_134_2025',299,'15.12.2').
et_source_location('et_ocs_134_2025',299,pages([49])).
et_specification('et_ocs_134_2025',299,'san_switch_supply_installation_migration_and_support','documented_item','15.12.2. Data e hora da abertura do chamado;').
et_provenance('c134_2025_et_00299','et_ocs_134_2025',paragraphs([299])).
et_provenance_page('c134_2025_et_00299','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00299','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00300','ET 15.12.3','15.12.3. Classificação da gravidade do problema;').
clause_of('c134_2025_et_00300','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',300,'15.12.3. Classificação da gravidade do problema;').
et_source_item('et_ocs_134_2025',300,'15.12.3').
et_source_location('et_ocs_134_2025',300,pages([49])).
et_specification('et_ocs_134_2025',300,'san_switch_supply_installation_migration_and_support','documented_item','15.12.3. Classificação da gravidade do problema;').
et_provenance('c134_2025_et_00300','et_ocs_134_2025',paragraphs([300])).
et_provenance_page('c134_2025_et_00300','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00300','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00301','ET 15.12.4','15.12.4. Descrição do problema;').
clause_of('c134_2025_et_00301','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',301,'15.12.4. Descrição do problema;').
et_source_item('et_ocs_134_2025',301,'15.12.4').
et_source_location('et_ocs_134_2025',301,pages([49])).
et_specification('et_ocs_134_2025',301,'san_switch_supply_installation_migration_and_support','documented_item','15.12.4. Descrição do problema;').
et_provenance('c134_2025_et_00301','et_ocs_134_2025',paragraphs([301])).
et_provenance_page('c134_2025_et_00301','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00301','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00302','ET 15.12.5','15.12.5. Componentes afetados (quantidade e descrição);').
clause_of('c134_2025_et_00302','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',302,'15.12.5. Componentes afetados (quantidade e descrição);').
et_source_item('et_ocs_134_2025',302,'15.12.5').
et_source_location('et_ocs_134_2025',302,pages([49])).
et_specification('et_ocs_134_2025',302,'san_switch_supply_installation_migration_and_support','documented_item','15.12.5. Componentes afetados (quantidade e descrição);').
et_provenance('c134_2025_et_00302','et_ocs_134_2025',paragraphs([302])).
et_provenance_page('c134_2025_et_00302','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00302','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00303','ET 15.12.6','15.12.6. Componentes trocados, se houver (quantidade e descrição);').
clause_of('c134_2025_et_00303','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',303,'15.12.6. Componentes trocados, se houver (quantidade e descrição);').
et_source_item('et_ocs_134_2025',303,'15.12.6').
et_source_location('et_ocs_134_2025',303,pages([49])).
et_specification('et_ocs_134_2025',303,'san_switch_supply_installation_migration_and_support','documented_item','15.12.6. Componentes trocados, se houver (quantidade e descrição);').
et_provenance('c134_2025_et_00303','et_ocs_134_2025',paragraphs([303])).
et_provenance_page('c134_2025_et_00303','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00303','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00304','ET 15.12.7','15.12.7. Data e hora da resolução do problema (fechamento do chamado);').
clause_of('c134_2025_et_00304','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',304,'15.12.7. Data e hora da resolução do problema (fechamento do chamado);').
et_source_item('et_ocs_134_2025',304,'15.12.7').
et_source_location('et_ocs_134_2025',304,pages([49])).
et_specification('et_ocs_134_2025',304,'san_switch_supply_installation_migration_and_support','documented_item','15.12.7. Data e hora da resolução do problema (fechamento do chamado);').
et_provenance('c134_2025_et_00304','et_ocs_134_2025',paragraphs([304])).
et_provenance_page('c134_2025_et_00304','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00304','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00305','ET 15.13','15.13. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
clause_of('c134_2025_et_00305','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',305,'15.13. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_source_item('et_ocs_134_2025',305,'15.13').
et_source_location('et_ocs_134_2025',305,pages([49])).
et_specification('et_ocs_134_2025',305,'san_switch_supply_installation_migration_and_support','documented_item','15.13. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_provenance('c134_2025_et_00305','et_ocs_134_2025',paragraphs([305])).
et_provenance_page('c134_2025_et_00305','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00305','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00306','ET 15.14','15.14. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
clause_of('c134_2025_et_00306','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',306,'15.14. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_source_item('et_ocs_134_2025',306,'15.14').
et_source_location('et_ocs_134_2025',306,pages([49])).
et_specification('et_ocs_134_2025',306,'san_switch_supply_installation_migration_and_support','documented_item','15.14. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_provenance('c134_2025_et_00306','et_ocs_134_2025',paragraphs([306])).
et_provenance_page('c134_2025_et_00306','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00306','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00307','ET 15.15','15.15. O serviço de Assistência técnica também será utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
clause_of('c134_2025_et_00307','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',307,'15.15. O serviço de Assistência técnica também será utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_134_2025',307,'15.15').
et_source_location('et_ocs_134_2025',307,pages([49])).
et_specification('et_ocs_134_2025',307,'san_switch_supply_installation_migration_and_support','documented_item','15.15. O serviço de Assistência técnica também será utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
et_provenance('c134_2025_et_00307','et_ocs_134_2025',paragraphs([307])).
et_provenance_page('c134_2025_et_00307','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00307','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00308','ET 15.16','15.16. Deverá ser disponibilizada a funcionalidade de acionamento automático de assistência técnica (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos comutadores SAN. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
clause_of('c134_2025_et_00308','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',308,'15.16. Deverá ser disponibilizada a funcionalidade de acionamento automático de assistência técnica (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos comutadores SAN. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_source_item('et_ocs_134_2025',308,'15.16').
et_source_location('et_ocs_134_2025',308,pages([49])).
et_specification('et_ocs_134_2025',308,'san_switch_supply_installation_migration_and_support','documented_item','15.16. Deverá ser disponibilizada a funcionalidade de acionamento automático de assistência técnica (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos comutadores SAN. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_provenance('c134_2025_et_00308','et_ocs_134_2025',paragraphs([308])).
et_provenance_page('c134_2025_et_00308','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00308','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00309','ET 15.17','15.17. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resolução que garanta os níveis de serviço detalhados no item 16.').
clause_of('c134_2025_et_00309','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',309,'15.17. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resolução que garanta os níveis de serviço detalhados no item 16.').
et_source_item('et_ocs_134_2025',309,'15.17').
et_source_location('et_ocs_134_2025',309,pages([49])).
et_specification('et_ocs_134_2025',309,'san_switch_supply_installation_migration_and_support','documented_item','15.17. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resolução que garanta os níveis de serviço detalhados no item 16.').
et_provenance('c134_2025_et_00309','et_ocs_134_2025',paragraphs([309])).
et_provenance_page('c134_2025_et_00309','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00309','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00310','ET 15.18','15.18. A CONTRATADA será responsável pela atualização do software de gerenciamento e call home, durante o prazo de vigência do contrato.').
clause_of('c134_2025_et_00310','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',310,'15.18. A CONTRATADA será responsável pela atualização do software de gerenciamento e call home, durante o prazo de vigência do contrato.').
et_source_item('et_ocs_134_2025',310,'15.18').
et_source_location('et_ocs_134_2025',310,pages([49])).
et_specification('et_ocs_134_2025',310,'san_switch_supply_installation_migration_and_support','documented_item','15.18. A CONTRATADA será responsável pela atualização do software de gerenciamento e call home, durante o prazo de vigência do contrato.').
et_provenance('c134_2025_et_00310','et_ocs_134_2025',paragraphs([310])).
et_provenance_page('c134_2025_et_00310','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00310','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00311','ET 15.19','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento:').
clause_of('c134_2025_et_00311','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',311,'15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento:').
et_source_item('et_ocs_134_2025',311,'15.19').
et_source_location('et_ocs_134_2025',311,pages([49])).
et_specification('et_ocs_134_2025',311,'san_switch_supply_installation_migration_and_support','documented_item','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento:').
et_provenance('c134_2025_et_00311','et_ocs_134_2025',paragraphs([311])).
et_provenance_page('c134_2025_et_00311','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_et_00311','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00312','ET 15.19.1','15.19.1. operacionalização da atualização do Sistema Operacional (aplicação de “patches”) e dos demais softwares instalados.').
clause_of('c134_2025_et_00312','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',312,'15.19.1. operacionalização da atualização do Sistema Operacional (aplicação de “patches”) e dos demais softwares instalados.').
et_source_item('et_ocs_134_2025',312,'15.19.1').
et_source_location('et_ocs_134_2025',312,pages([50])).
et_specification('et_ocs_134_2025',312,'san_switch_supply_installation_migration_and_support','documented_item','15.19.1. operacionalização da atualização do Sistema Operacional (aplicação de “patches”) e dos demais softwares instalados.').
et_provenance('c134_2025_et_00312','et_ocs_134_2025',paragraphs([312])).
et_provenance_page('c134_2025_et_00312','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00312','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00313','ET 15.19.2','15.19.2. verificação e remoção de serviços do Sistema Operacional desnecessários para o call home;').
clause_of('c134_2025_et_00313','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',313,'15.19.2. verificação e remoção de serviços do Sistema Operacional desnecessários para o call home;').
et_source_item('et_ocs_134_2025',313,'15.19.2').
et_source_location('et_ocs_134_2025',313,pages([50])).
et_specification('et_ocs_134_2025',313,'san_switch_supply_installation_migration_and_support','documented_item','15.19.2. verificação e remoção de serviços do Sistema Operacional desnecessários para o call home;').
et_provenance('c134_2025_et_00313','et_ocs_134_2025',paragraphs([313])).
et_provenance_page('c134_2025_et_00313','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00313','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00314','ET 15.19.3','15.19.3. verificação e remoção de usuários do Sistema Operacional desnecessários para o call home;').
clause_of('c134_2025_et_00314','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',314,'15.19.3. verificação e remoção de usuários do Sistema Operacional desnecessários para o call home;').
et_source_item('et_ocs_134_2025',314,'15.19.3').
et_source_location('et_ocs_134_2025',314,pages([50])).
et_specification('et_ocs_134_2025',314,'san_switch_supply_installation_migration_and_support','documented_item','15.19.3. verificação e remoção de usuários do Sistema Operacional desnecessários para o call home;').
et_provenance('c134_2025_et_00314','et_ocs_134_2025',paragraphs([314])).
et_provenance_page('c134_2025_et_00314','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00314','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00315','ET 15.19.4','15.19.4. configuração, sob supervisão do BNDES, de todos os recursos de segurança oferecidos pelo software de call home para auxílio na proteção da confidencialidade, integridade e disponibilidade do serviço;').
clause_of('c134_2025_et_00315','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',315,'15.19.4. configuração, sob supervisão do BNDES, de todos os recursos de segurança oferecidos pelo software de call home para auxílio na proteção da confidencialidade, integridade e disponibilidade do serviço;').
et_source_item('et_ocs_134_2025',315,'15.19.4').
et_source_location('et_ocs_134_2025',315,pages([50])).
et_specification('et_ocs_134_2025',315,'san_switch_supply_installation_migration_and_support','documented_item','15.19.4. configuração, sob supervisão do BNDES, de todos os recursos de segurança oferecidos pelo software de call home para auxílio na proteção da confidencialidade, integridade e disponibilidade do serviço;').
et_provenance('c134_2025_et_00315','et_ocs_134_2025',paragraphs([315])).
et_provenance_page('c134_2025_et_00315','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00315','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00316','ET 15.19.5','15.19.5. adequação dos itens de software e hardware às demais normas de administração e segurança de sistemas de informação do BNDES.').
clause_of('c134_2025_et_00316','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',316,'15.19.5. adequação dos itens de software e hardware às demais normas de administração e segurança de sistemas de informação do BNDES.').
et_source_item('et_ocs_134_2025',316,'15.19.5').
et_source_location('et_ocs_134_2025',316,pages([50])).
et_specification('et_ocs_134_2025',316,'san_switch_supply_installation_migration_and_support','documented_item','15.19.5. adequação dos itens de software e hardware às demais normas de administração e segurança de sistemas de informação do BNDES.').
et_provenance('c134_2025_et_00316','et_ocs_134_2025',paragraphs([316])).
et_provenance_page('c134_2025_et_00316','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00316','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00317','ET 15.20','15.20. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
clause_of('c134_2025_et_00317','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',317,'15.20. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
et_source_item('et_ocs_134_2025',317,'15.20').
et_source_location('et_ocs_134_2025',317,pages([50])).
et_specification('et_ocs_134_2025',317,'san_switch_supply_installation_migration_and_support','documented_item','15.20. O BNDES deverá ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solução de call home durante toda a vigência do contrato. A descrição destes erros e seus possíveis impactos devem ser divulgados para o BNDES.').
et_provenance('c134_2025_et_00317','et_ocs_134_2025',paragraphs([317])).
et_provenance_page('c134_2025_et_00317','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00317','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00318','ET 15.21','15.21. A CONTRATADA deverá informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
clause_of('c134_2025_et_00318','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',318,'15.21. A CONTRATADA deverá informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
et_source_item('et_ocs_134_2025',318,'15.21').
et_source_location('et_ocs_134_2025',318,pages([50])).
et_specification('et_ocs_134_2025',318,'san_switch_supply_installation_migration_and_support','documented_item','15.21. A CONTRATADA deverá informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
et_provenance('c134_2025_et_00318','et_ocs_134_2025',paragraphs([318])).
et_provenance_page('c134_2025_et_00318','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00318','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00319','ET 15.22','15.22. O BNDES poderá, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuração e uso indevido do mesmo. A CONTRATADA deverá corrigir as falhas indicadas.').
clause_of('c134_2025_et_00319','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',319,'15.22. O BNDES poderá, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuração e uso indevido do mesmo. A CONTRATADA deverá corrigir as falhas indicadas.').
et_source_item('et_ocs_134_2025',319,'15.22').
et_source_location('et_ocs_134_2025',319,pages([50])).
et_specification('et_ocs_134_2025',319,'san_switch_supply_installation_migration_and_support','documented_item','15.22. O BNDES poderá, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuração e uso indevido do mesmo. A CONTRATADA deverá corrigir as falhas indicadas.').
et_provenance('c134_2025_et_00319','et_ocs_134_2025',paragraphs([319])).
et_provenance_page('c134_2025_et_00319','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00319','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00320','ET 15.22.1','15.22.1. Caso o BNDES verifique a ocorrência de falhas, este abrirá um chamado de suporte técnico de severidade média para a CONTRATADA solucionar o(s) problema(s) indicado(s).').
clause_of('c134_2025_et_00320','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',320,'15.22.1. Caso o BNDES verifique a ocorrência de falhas, este abrirá um chamado de suporte técnico de severidade média para a CONTRATADA solucionar o(s) problema(s) indicado(s).').
et_source_item('et_ocs_134_2025',320,'15.22.1').
et_source_location('et_ocs_134_2025',320,pages([50])).
et_specification('et_ocs_134_2025',320,'san_switch_supply_installation_migration_and_support','documented_item','15.22.1. Caso o BNDES verifique a ocorrência de falhas, este abrirá um chamado de suporte técnico de severidade média para a CONTRATADA solucionar o(s) problema(s) indicado(s).').
et_provenance('c134_2025_et_00320','et_ocs_134_2025',paragraphs([320])).
et_provenance_page('c134_2025_et_00320','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00320','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00321','ET 15.23','15.23. O BNDES poderá solicitar, com antecedência mínima de cinco dias úteis, uma quantidade ilimitada de visitas durante a vigência do contrato para resolução de problemas que impossibilitem o completo funcionamento do sistema de call home.').
clause_of('c134_2025_et_00321','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',321,'15.23. O BNDES poderá solicitar, com antecedência mínima de cinco dias úteis, uma quantidade ilimitada de visitas durante a vigência do contrato para resolução de problemas que impossibilitem o completo funcionamento do sistema de call home.').
et_source_item('et_ocs_134_2025',321,'15.23').
et_source_location('et_ocs_134_2025',321,pages([50])).
et_specification('et_ocs_134_2025',321,'san_switch_supply_installation_migration_and_support','documented_item','15.23. O BNDES poderá solicitar, com antecedência mínima de cinco dias úteis, uma quantidade ilimitada de visitas durante a vigência do contrato para resolução de problemas que impossibilitem o completo funcionamento do sistema de call home.').
et_provenance('c134_2025_et_00321','et_ocs_134_2025',paragraphs([321])).
et_provenance_page('c134_2025_et_00321','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00321','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00322','ET 15.24','15.24. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
clause_of('c134_2025_et_00322','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',322,'15.24. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_source_item('et_ocs_134_2025',322,'15.24').
et_source_location('et_ocs_134_2025',322,pages([50])).
et_specification('et_ocs_134_2025',322,'san_switch_supply_installation_migration_and_support','documented_item','15.24. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_provenance('c134_2025_et_00322','et_ocs_134_2025',paragraphs([322])).
et_provenance_page('c134_2025_et_00322','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00322','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00323','ET 15.25','15.25. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
clause_of('c134_2025_et_00323','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',323,'15.25. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
et_source_item('et_ocs_134_2025',323,'15.25').
et_source_location('et_ocs_134_2025',323,pages([50])).
et_specification('et_ocs_134_2025',323,'san_switch_supply_installation_migration_and_support','documented_item','15.25. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
et_provenance('c134_2025_et_00323','et_ocs_134_2025',paragraphs([323])).
et_provenance_page('c134_2025_et_00323','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00323','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00324','ET 15.26','15.26. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante a Tabela disposta no item 16.').
clause_of('c134_2025_et_00324','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',324,'15.26. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante a Tabela disposta no item 16.').
et_source_item('et_ocs_134_2025',324,'15.26').
et_source_location('et_ocs_134_2025',324,pages([50])).
et_specification('et_ocs_134_2025',324,'san_switch_supply_installation_migration_and_support','documented_item','15.26. Os chamados técnicos deverão atender aos Níveis Mínimos de Serviço, consoante a Tabela disposta no item 16.').
et_provenance('c134_2025_et_00324','et_ocs_134_2025',paragraphs([324])).
et_provenance_page('c134_2025_et_00324','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00324','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00325','ET 15.27','15.27. A funcionalidade de acionamento automático da assistência técnica deverá ser prestada durante a vigência do contrato. Este serviço deverá ser prestado em regime de 24 horas por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c134_2025_et_00325','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',325,'15.27. A funcionalidade de acionamento automático da assistência técnica deverá ser prestada durante a vigência do contrato. Este serviço deverá ser prestado em regime de 24 horas por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_134_2025',325,'15.27').
et_source_location('et_ocs_134_2025',325,pages([50])).
et_specification('et_ocs_134_2025',325,'san_switch_supply_installation_migration_and_support','documented_item','15.27. A funcionalidade de acionamento automático da assistência técnica deverá ser prestada durante a vigência do contrato. Este serviço deverá ser prestado em regime de 24 horas por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c134_2025_et_00325','et_ocs_134_2025',paragraphs([325])).
et_provenance_page('c134_2025_et_00325','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00325','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00326','ET 16','16. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c134_2025_et_00326','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',326,'16. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_134_2025',326,'16').
et_source_location('et_ocs_134_2025',326,pages([50])).
et_specification('et_ocs_134_2025',326,'san_switch_supply_installation_migration_and_support','documented_item','16. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_provenance('c134_2025_et_00326','et_ocs_134_2025',paragraphs([326])).
et_provenance_page('c134_2025_et_00326','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00326','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00327','ET 16.1','16.1. Na hipótese do não atendimento das metas estabelecidas no Item 9 por fase ou demanda de execução realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
clause_of('c134_2025_et_00327','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',327,'16.1. Na hipótese do não atendimento das metas estabelecidas no Item 9 por fase ou demanda de execução realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_source_item('et_ocs_134_2025',327,'16.1').
et_source_location('et_ocs_134_2025',327,pages([50])).
et_specification('et_ocs_134_2025',327,'san_switch_supply_installation_migration_and_support','documented_item','16.1. Na hipótese do não atendimento das metas estabelecidas no Item 9 por fase ou demanda de execução realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_provenance('c134_2025_et_00327','et_ocs_134_2025',paragraphs([327])).
et_provenance_page('c134_2025_et_00327','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_et_00327','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00328','ET 16.1','Período de Ajuste no pagamento do fornecimento descumprimento dos equipamentos e softwares, subitem 9.7 De 1(um) até 30 Redução de 0,1% (um décimo por cento) (trinta) dias corridos do pagamento referente ao valor total do de atraso fornecimento por dia corrido de atraso. Superior a 30 (trinta) Redução de 3% (três por cento) do dias corridos de atraso pagamento referente ao valor total do fornecimento, relativamente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 17.1.2.').
clause_of('c134_2025_et_00328','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',328,'Período de Ajuste no pagamento do fornecimento descumprimento dos equipamentos e softwares, subitem 9.7 De 1(um) até 30 Redução de 0,1% (um décimo por cento) (trinta) dias corridos do pagamento referente ao valor total do de atraso fornecimento por dia corrido de atraso. Superior a 30 (trinta) Redução de 3% (três por cento) do dias corridos de atraso pagamento referente ao valor total do fornecimento, relativamente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_source_item('et_ocs_134_2025',328,'pagina_51').
et_source_location('et_ocs_134_2025',328,pages([51])).
et_specification('et_ocs_134_2025',328,'san_switch_supply_installation_migration_and_support','documented_item','Período de Ajuste no pagamento do fornecimento descumprimento dos equipamentos e softwares, subitem 9.7 De 1(um) até 30 Redução de 0,1% (um décimo por cento) (trinta) dias corridos do pagamento referente ao valor total do de atraso fornecimento por dia corrido de atraso. Superior a 30 (trinta) Redução de 3% (três por cento) do dias corridos de atraso pagamento referente ao valor total do fornecimento, relativamente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_provenance('c134_2025_et_00328','et_ocs_134_2025',paragraphs([328])).
et_provenance_page('c134_2025_et_00328','et_ocs_134_2025',pages([51])).
et_clause_scope('c134_2025_et_00328','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00329','ET 16.1','Período de Ajuste no pagamento do serviço de descumprimento treinamento, subitem 9.8 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso do treinamento por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor do treinamento, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
clause_of('c134_2025_et_00329','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',329,'Período de Ajuste no pagamento do serviço de descumprimento treinamento, subitem 9.8 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso do treinamento por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor do treinamento, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_source_item('et_ocs_134_2025',329,'pagina_51').
et_source_location('et_ocs_134_2025',329,pages([51])).
et_specification('et_ocs_134_2025',329,'san_switch_supply_installation_migration_and_support','documented_item','Período de Ajuste no pagamento do serviço de descumprimento treinamento, subitem 9.8 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso do treinamento por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor do treinamento, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_provenance('c134_2025_et_00329','et_ocs_134_2025',paragraphs([329])).
et_provenance_page('c134_2025_et_00329','et_ocs_134_2025',pages([51])).
et_clause_scope('c134_2025_et_00329','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00330','ET 16.1','Período de Ajuste no pagamento do serviço de descumprimento instalação, subitem 9.9 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da instalação por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da instalação, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
clause_of('c134_2025_et_00330','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',330,'Período de Ajuste no pagamento do serviço de descumprimento instalação, subitem 9.9 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da instalação por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da instalação, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_source_item('et_ocs_134_2025',330,'pagina_51').
et_source_location('et_ocs_134_2025',330,pages([51])).
et_specification('et_ocs_134_2025',330,'san_switch_supply_installation_migration_and_support','documented_item','Período de Ajuste no pagamento do serviço de descumprimento instalação, subitem 9.9 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da instalação por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da instalação, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no item 17.1.2.').
et_provenance('c134_2025_et_00330','et_ocs_134_2025',paragraphs([330])).
et_provenance_page('c134_2025_et_00330','et_ocs_134_2025',pages([51])).
et_clause_scope('c134_2025_et_00330','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00331','ET 16.1','Período de Ajuste no pagamento do serviço de descumprimento migração, subitem 9.10 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da migração por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da migração, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de').
clause_of('c134_2025_et_00331','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',331,'Período de Ajuste no pagamento do serviço de descumprimento migração, subitem 9.10 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da migração por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da migração, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de').
et_source_item('et_ocs_134_2025',331,'pagina_51').
et_source_location('et_ocs_134_2025',331,pages([51])).
et_specification('et_ocs_134_2025',331,'san_switch_supply_installation_migration_and_support','documented_item','Período de Ajuste no pagamento do serviço de descumprimento migração, subitem 9.10 De 1(um) até 30 Redução de 0,5% (cinco décimos por (trinta) dias corridos cento) do pagamento referente ao valor de atraso total da migração por dia corrido de atraso. Superior a 30 (trinta) Redução de 15% (quinze por cento) do dias corridos de atraso pagamento referente ao valor total da migração, relativamente aos 30 primeiros dias corridos de atraso, e sujeição de').
et_provenance('c134_2025_et_00331','et_ocs_134_2025',paragraphs([331])).
et_provenance_page('c134_2025_et_00331','et_ocs_134_2025',pages([51])).
et_clause_scope('c134_2025_et_00331','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00332','ET 16.1','aplicação das penalidades previstas no item 17.1.2.').
clause_of('c134_2025_et_00332','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',332,'aplicação das penalidades previstas no item 17.1.2.').
et_source_item('et_ocs_134_2025',332,'pagina_52').
et_source_location('et_ocs_134_2025',332,pages([52])).
et_specification('et_ocs_134_2025',332,'san_switch_supply_installation_migration_and_support','documented_item','aplicação das penalidades previstas no item 17.1.2.').
et_provenance('c134_2025_et_00332','et_ocs_134_2025',paragraphs([332])).
et_provenance_page('c134_2025_et_00332','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00332','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00333','ET 16.2','16.2. Os ajustes estabelecidos no item 16.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
clause_of('c134_2025_et_00333','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',333,'16.2. Os ajustes estabelecidos no item 16.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_134_2025',333,'16.2').
et_source_location('et_ocs_134_2025',333,pages([52])).
et_specification('et_ocs_134_2025',333,'san_switch_supply_installation_migration_and_support','documented_item','16.2. Os ajustes estabelecidos no item 16.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
et_provenance('c134_2025_et_00333','et_ocs_134_2025',paragraphs([333])).
et_provenance_page('c134_2025_et_00333','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00333','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00334','ET 16.3','16.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da respectiva fase não seja ultrapassado e a alteração não prejudique as atividades do BNDES. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação, por exemplo.').
clause_of('c134_2025_et_00334','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',334,'16.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da respectiva fase não seja ultrapassado e a alteração não prejudique as atividades do BNDES. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação, por exemplo.').
et_source_item('et_ocs_134_2025',334,'16.3').
et_source_location('et_ocs_134_2025',334,pages([52])).
et_specification('et_ocs_134_2025',334,'san_switch_supply_installation_migration_and_support','documented_item','16.3. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da respectiva fase não seja ultrapassado e a alteração não prejudique as atividades do BNDES. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação, por exemplo.').
et_provenance('c134_2025_et_00334','et_ocs_134_2025',paragraphs([334])).
et_provenance_page('c134_2025_et_00334','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00334','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00335','ET 16.4','16.4. Os Níveis de Serviço para o serviço de suporte técnico, item 15, e demais demandas, apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
clause_of('c134_2025_et_00335','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',335,'16.4. Os Níveis de Serviço para o serviço de suporte técnico, item 15, e demais demandas, apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_source_item('et_ocs_134_2025',335,'16.4').
et_source_location('et_ocs_134_2025',335,pages([52])).
et_specification('et_ocs_134_2025',335,'san_switch_supply_installation_migration_and_support','documented_item','16.4. Os Níveis de Serviço para o serviço de suporte técnico, item 15, e demais demandas, apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_provenance('c134_2025_et_00335','et_ocs_134_2025',paragraphs([335])).
et_provenance_page('c134_2025_et_00335','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00335','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00336','ET 16.5','16.5. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas na solução que resultem em indisponibilidade CRÍTICA dos serviços no ambiente de produção. Chamados referentes a falhas na solução que resultem em degradação ou ALTA risco eminente dos serviços no ambiente de produção. Chamados referentes a falhas na solução que não resultem em indisponibilidade ou degradação dos serviços no ambiente de produção, mas MÉDIA que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de ajustes ou novas configurações na solução não relacionados à indisponibilidade ou BAIXA degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
clause_of('c134_2025_et_00336','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',336,'16.5. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas na solução que resultem em indisponibilidade CRÍTICA dos serviços no ambiente de produção. Chamados referentes a falhas na solução que resultem em degradação ou ALTA risco eminente dos serviços no ambiente de produção. Chamados referentes a falhas na solução que não resultem em indisponibilidade ou degradação dos serviços no ambiente de produção, mas MÉDIA que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de ajustes ou novas configurações na solução não relacionados à indisponibilidade ou BAIXA degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_source_item('et_ocs_134_2025',336,'16.5').
et_source_location('et_ocs_134_2025',336,pages([52])).
et_specification('et_ocs_134_2025',336,'san_switch_supply_installation_migration_and_support','documented_item','16.5. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas na solução que resultem em indisponibilidade CRÍTICA dos serviços no ambiente de produção. Chamados referentes a falhas na solução que resultem em degradação ou ALTA risco eminente dos serviços no ambiente de produção. Chamados referentes a falhas na solução que não resultem em indisponibilidade ou degradação dos serviços no ambiente de produção, mas MÉDIA que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de ajustes ou novas configurações na solução não relacionados à indisponibilidade ou BAIXA degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_provenance('c134_2025_et_00336','et_ocs_134_2025',paragraphs([336])).
et_provenance_page('c134_2025_et_00336','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00336','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00337','ET 16.6','16.6. A cada uma das faixas de prioridade elencadas no item 16.5 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado CRÍTICA Até 4 (quatro) horas corridas da abertura do chamado ALTA Até 12 (doze) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
clause_of('c134_2025_et_00337','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',337,'16.6. A cada uma das faixas de prioridade elencadas no item 16.5 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado CRÍTICA Até 4 (quatro) horas corridas da abertura do chamado ALTA Até 12 (doze) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_source_item('et_ocs_134_2025',337,'16.6').
et_source_location('et_ocs_134_2025',337,pages([52])).
et_specification('et_ocs_134_2025',337,'san_switch_supply_installation_migration_and_support','documented_item','16.6. A cada uma das faixas de prioridade elencadas no item 16.5 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado CRÍTICA Até 4 (quatro) horas corridas da abertura do chamado ALTA Até 12 (doze) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_provenance('c134_2025_et_00337','et_ocs_134_2025',paragraphs([337])).
et_provenance_page('c134_2025_et_00337','et_ocs_134_2025',pages([52])).
et_clause_scope('c134_2025_et_00337','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00338','ET 16.7','16.7. A coluna “Tempo de Atendimento/Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
clause_of('c134_2025_et_00338','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',338,'16.7. A coluna “Tempo de Atendimento/Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_item('et_ocs_134_2025',338,'16.7').
et_source_location('et_ocs_134_2025',338,pages([53])).
et_specification('et_ocs_134_2025',338,'san_switch_supply_installation_migration_and_support','documented_item','16.7. A coluna “Tempo de Atendimento/Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_provenance('c134_2025_et_00338','et_ocs_134_2025',paragraphs([338])).
et_provenance_page('c134_2025_et_00338','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00338','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00339','ET 16.8','16.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 16.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c134_2025_et_00339','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',339,'16.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 16.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_134_2025',339,'16.8').
et_source_location('et_ocs_134_2025',339,pages([53])).
et_specification('et_ocs_134_2025',339,'san_switch_supply_installation_migration_and_support','documented_item','16.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 16.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_provenance('c134_2025_et_00339','et_ocs_134_2025',paragraphs([339])).
et_provenance_page('c134_2025_et_00339','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00339','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00340','ET 16.9','16.9. Os chamados de prioridade MÉDIA e BAIXA, baseados em dias corridos, consideram que o prazo terá sua contagem iniciada no dia seguinte ao da abertura do chamado.').
clause_of('c134_2025_et_00340','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',340,'16.9. Os chamados de prioridade MÉDIA e BAIXA, baseados em dias corridos, consideram que o prazo terá sua contagem iniciada no dia seguinte ao da abertura do chamado.').
et_source_item('et_ocs_134_2025',340,'16.9').
et_source_location('et_ocs_134_2025',340,pages([53])).
et_specification('et_ocs_134_2025',340,'san_switch_supply_installation_migration_and_support','documented_item','16.9. Os chamados de prioridade MÉDIA e BAIXA, baseados em dias corridos, consideram que o prazo terá sua contagem iniciada no dia seguinte ao da abertura do chamado.').
et_provenance('c134_2025_et_00340','et_ocs_134_2025',paragraphs([340])).
et_provenance_page('c134_2025_et_00340','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00340','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00341','ET 16.10','16.10. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c134_2025_et_00341','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',341,'16.10. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_134_2025',341,'16.10').
et_source_location('et_ocs_134_2025',341,pages([53])).
et_specification('et_ocs_134_2025',341,'san_switch_supply_installation_migration_and_support','documented_item','16.10. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c134_2025_et_00341','et_ocs_134_2025',paragraphs([341])).
et_provenance_page('c134_2025_et_00341','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00341','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00342','ET 16.11','16.11. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c134_2025_et_00342','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',342,'16.11. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_134_2025',342,'16.11').
et_source_location('et_ocs_134_2025',342,pages([53])).
et_specification('et_ocs_134_2025',342,'san_switch_supply_installation_migration_and_support','documented_item','16.11. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c134_2025_et_00342','et_ocs_134_2025',paragraphs([342])).
et_provenance_page('c134_2025_et_00342','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00342','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00343','ET 16.12','16.12. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c134_2025_et_00343','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',343,'16.12. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_134_2025',343,'16.12').
et_source_location('et_ocs_134_2025',343,pages([53])).
et_specification('et_ocs_134_2025',343,'san_switch_supply_installation_migration_and_support','documented_item','16.12. O Gestor do Contrato também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c134_2025_et_00343','et_ocs_134_2025',paragraphs([343])).
et_provenance_page('c134_2025_et_00343','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00343','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00344','ET 16.13','16.13. Na hipótese do não atendimento das metas estabelecidas no Item 16.6 para o serviço de suporte e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
clause_of('c134_2025_et_00344','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',344,'16.13. Na hipótese do não atendimento das metas estabelecidas no Item 16.6 para o serviço de suporte e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_source_item('et_ocs_134_2025',344,'16.13').
et_source_location('et_ocs_134_2025',344,pages([53])).
et_specification('et_ocs_134_2025',344,'san_switch_supply_installation_migration_and_support','documented_item','16.13. Na hipótese do não atendimento das metas estabelecidas no Item 16.6 para o serviço de suporte e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_provenance('c134_2025_et_00344','et_ocs_134_2025',paragraphs([344])).
et_provenance_page('c134_2025_et_00344','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00344','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00345','ET 16.13.1','16.13.1. Serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte descumprimento por técnico por chamado com nível de serviço não chamado atendido Redução de 7,5% (sete vírgula cinco por cento) do Até 4 (quatro) horas pagamento referente ao valor mensal do serviço corridas de atraso por hora corrida de atraso ou fração proporcional. CRÍTICA e Redução de 30% (trinta por cento) do pagamento ALTA Superior a 4 (quatro) referente ao valor mensal do serviço, devido às 4 horas corridas de primeiras horas corridas de atraso, e sujeição de atraso aplicação das penalidades previstas no subitem').
clause_of('c134_2025_et_00345','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',345,'16.13.1. Serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte descumprimento por técnico por chamado com nível de serviço não chamado atendido Redução de 7,5% (sete vírgula cinco por cento) do Até 4 (quatro) horas pagamento referente ao valor mensal do serviço corridas de atraso por hora corrida de atraso ou fração proporcional. CRÍTICA e Redução de 30% (trinta por cento) do pagamento ALTA Superior a 4 (quatro) referente ao valor mensal do serviço, devido às 4 horas corridas de primeiras horas corridas de atraso, e sujeição de atraso aplicação das penalidades previstas no subitem').
et_source_item('et_ocs_134_2025',345,'16.13.1').
et_source_location('et_ocs_134_2025',345,pages([53])).
et_specification('et_ocs_134_2025',345,'san_switch_supply_installation_migration_and_support','documented_item','16.13.1. Serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte descumprimento por técnico por chamado com nível de serviço não chamado atendido Redução de 7,5% (sete vírgula cinco por cento) do Até 4 (quatro) horas pagamento referente ao valor mensal do serviço corridas de atraso por hora corrida de atraso ou fração proporcional. CRÍTICA e Redução de 30% (trinta por cento) do pagamento ALTA Superior a 4 (quatro) referente ao valor mensal do serviço, devido às 4 horas corridas de primeiras horas corridas de atraso, e sujeição de atraso aplicação das penalidades previstas no subitem').
et_provenance('c134_2025_et_00345','et_ocs_134_2025',paragraphs([345])).
et_provenance_page('c134_2025_et_00345','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00345','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00346','ET 17.1.2','17.1.2. Até 60 (sessenta) Redução de 0,5% (cinco décimos percentuais) do horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 60 referente ao valor mensal do serviço, devido às 60 (sessenta) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2. Até 300 (trezentas) Redução de 0,1% (um décimo percentual) do BAIXA horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional.').
clause_of('c134_2025_et_00346','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',346,'17.1.2. Até 60 (sessenta) Redução de 0,5% (cinco décimos percentuais) do horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 60 referente ao valor mensal do serviço, devido às 60 (sessenta) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2. Até 300 (trezentas) Redução de 0,1% (um décimo percentual) do BAIXA horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional.').
et_source_item('et_ocs_134_2025',346,'17.1.2').
et_source_location('et_ocs_134_2025',346,pages([53])).
et_specification('et_ocs_134_2025',346,'san_switch_supply_installation_migration_and_support','documented_item','17.1.2. Até 60 (sessenta) Redução de 0,5% (cinco décimos percentuais) do horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 60 referente ao valor mensal do serviço, devido às 60 (sessenta) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2. Até 300 (trezentas) Redução de 0,1% (um décimo percentual) do BAIXA horas corridas de pagamento referente ao valor mensal do serviço atraso por hora corrida de atraso ou fração proporcional.').
et_provenance('c134_2025_et_00346','et_ocs_134_2025',paragraphs([346])).
et_provenance_page('c134_2025_et_00346','et_ocs_134_2025',pages([53])).
et_clause_scope('c134_2025_et_00346','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00347','ET 17.1.2','Redução de 30% (trinta por cento) do pagamento Superior a 300 referente ao valor mensal do serviço, devido às 300 (trezentas) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2.').
clause_of('c134_2025_et_00347','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',347,'Redução de 30% (trinta por cento) do pagamento Superior a 300 referente ao valor mensal do serviço, devido às 300 (trezentas) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2.').
et_source_item('et_ocs_134_2025',347,'pagina_54').
et_source_location('et_ocs_134_2025',347,pages([54])).
et_specification('et_ocs_134_2025',347,'san_switch_supply_installation_migration_and_support','documented_item','Redução de 30% (trinta por cento) do pagamento Superior a 300 referente ao valor mensal do serviço, devido às 300 (trezentas) horas horas corridas de atraso, e sujeição de aplicação corridas de atraso das penalidades previstas no subitem 17.1.2.').
et_provenance('c134_2025_et_00347','et_ocs_134_2025',paragraphs([347])).
et_provenance_page('c134_2025_et_00347','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00347','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00348','ET 16.13.2','16.13.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar, dentre outras penalidades, na aplicação da multa prevista no item 17.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c134_2025_et_00348','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',348,'16.13.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar, dentre outras penalidades, na aplicação da multa prevista no item 17.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_134_2025',348,'16.13.2').
et_source_location('et_ocs_134_2025',348,pages([54])).
et_specification('et_ocs_134_2025',348,'san_switch_supply_installation_migration_and_support','documented_item','16.13.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar, dentre outras penalidades, na aplicação da multa prevista no item 17.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c134_2025_et_00348','et_ocs_134_2025',paragraphs([348])).
et_provenance_page('c134_2025_et_00348','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00348','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00349','ET 16.13.2.1','16.13.2.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c134_2025_et_00349','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',349,'16.13.2.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_134_2025',349,'16.13.2.1').
et_source_location('et_ocs_134_2025',349,pages([54])).
et_specification('et_ocs_134_2025',349,'san_switch_supply_installation_migration_and_support','documented_item','16.13.2.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c134_2025_et_00349','et_ocs_134_2025',paragraphs([349])).
et_provenance_page('c134_2025_et_00349','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00349','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00350','ET 16.13.2.2','16.13.2.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
clause_of('c134_2025_et_00350','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',350,'16.13.2.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_item('et_ocs_134_2025',350,'16.13.2.2').
et_source_location('et_ocs_134_2025',350,pages([54])).
et_specification('et_ocs_134_2025',350,'san_switch_supply_installation_migration_and_support','documented_item','16.13.2.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_provenance('c134_2025_et_00350','et_ocs_134_2025',paragraphs([350])).
et_provenance_page('c134_2025_et_00350','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00350','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00351','ET 16.13.3','16.13.3. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c134_2025_et_00351','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',351,'16.13.3. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_134_2025',351,'16.13.3').
et_source_location('et_ocs_134_2025',351,pages([54])).
et_specification('et_ocs_134_2025',351,'san_switch_supply_installation_migration_and_support','documented_item','16.13.3. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c134_2025_et_00351','et_ocs_134_2025',paragraphs([351])).
et_provenance_page('c134_2025_et_00351','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00351','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00352','ET 17','17. PENALIDADES').
clause_of('c134_2025_et_00352','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',352,'17. PENALIDADES').
et_source_item('et_ocs_134_2025',352,'17').
et_source_location('et_ocs_134_2025',352,pages([54])).
et_specification('et_ocs_134_2025',352,'san_switch_supply_installation_migration_and_support','documented_item','17. PENALIDADES').
et_provenance('c134_2025_et_00352','et_ocs_134_2025',paragraphs([352])).
et_provenance_page('c134_2025_et_00352','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00352','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00353','ET 17.1','17.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c134_2025_et_00353','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',353,'17.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_134_2025',353,'17.1').
et_source_location('et_ocs_134_2025',353,pages([54])).
et_specification('et_ocs_134_2025',353,'san_switch_supply_installation_migration_and_support','documented_item','17.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c134_2025_et_00353','et_ocs_134_2025',paragraphs([353])).
et_provenance_page('c134_2025_et_00353','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00353','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00354','ET 17.1.1','17.1.1. Advertência;').
clause_of('c134_2025_et_00354','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',354,'17.1.1. Advertência;').
et_source_item('et_ocs_134_2025',354,'17.1.1').
et_source_location('et_ocs_134_2025',354,pages([54])).
et_specification('et_ocs_134_2025',354,'san_switch_supply_installation_migration_and_support','documented_item','17.1.1. Advertência;').
et_provenance('c134_2025_et_00354','et_ocs_134_2025',paragraphs([354])).
et_provenance_page('c134_2025_et_00354','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00354','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00355','ET 17.1.2','17.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c134_2025_et_00355','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',355,'17.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_134_2025',355,'17.1.2').
et_source_location('et_ocs_134_2025',355,pages([54])).
et_specification('et_ocs_134_2025',355,'san_switch_supply_installation_migration_and_support','documented_item','17.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_provenance('c134_2025_et_00355','et_ocs_134_2025',paragraphs([355])).
et_provenance_page('c134_2025_et_00355','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00355','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00356','ET 17.1.3','17.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c134_2025_et_00356','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',356,'17.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_134_2025',356,'17.1.3').
et_source_location('et_ocs_134_2025',356,pages([54])).
et_specification('et_ocs_134_2025',356,'san_switch_supply_installation_migration_and_support','documented_item','17.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c134_2025_et_00356','et_ocs_134_2025',paragraphs([356])).
et_provenance_page('c134_2025_et_00356','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00356','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00357','ET 17.1.4','17.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c134_2025_et_00357','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',357,'17.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_134_2025',357,'17.1.4').
et_source_location('et_ocs_134_2025',357,pages([54])).
et_specification('et_ocs_134_2025',357,'san_switch_supply_installation_migration_and_support','documented_item','17.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c134_2025_et_00357','et_ocs_134_2025',paragraphs([357])).
et_provenance_page('c134_2025_et_00357','et_ocs_134_2025',pages([54])).
et_clause_scope('c134_2025_et_00357','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00358','ET 17.2','17.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c134_2025_et_00358','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',358,'17.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_134_2025',358,'17.2').
et_source_location('et_ocs_134_2025',358,pages([55])).
et_specification('et_ocs_134_2025',358,'san_switch_supply_installation_migration_and_support','documented_item','17.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c134_2025_et_00358','et_ocs_134_2025',paragraphs([358])).
et_provenance_page('c134_2025_et_00358','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00358','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00359','ET 17.3','17.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c134_2025_et_00359','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',359,'17.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_134_2025',359,'17.3').
et_source_location('et_ocs_134_2025',359,pages([55])).
et_specification('et_ocs_134_2025',359,'san_switch_supply_installation_migration_and_support','documented_item','17.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c134_2025_et_00359','et_ocs_134_2025',paragraphs([359])).
et_provenance_page('c134_2025_et_00359','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00359','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00360','ET 17.4','17.4. O somatório de todas as penalidades aplicadas em razão do item 17.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c134_2025_et_00360','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',360,'17.4. O somatório de todas as penalidades aplicadas em razão do item 17.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_134_2025',360,'17.4').
et_source_location('et_ocs_134_2025',360,pages([55])).
et_specification('et_ocs_134_2025',360,'san_switch_supply_installation_migration_and_support','documented_item','17.4. O somatório de todas as penalidades aplicadas em razão do item 17.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c134_2025_et_00360','et_ocs_134_2025',paragraphs([360])).
et_provenance_page('c134_2025_et_00360','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00360','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00361','ET 17.5','17.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c134_2025_et_00361','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',361,'17.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_134_2025',361,'17.5').
et_source_location('et_ocs_134_2025',361,pages([55])).
et_specification('et_ocs_134_2025',361,'san_switch_supply_installation_migration_and_support','documented_item','17.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c134_2025_et_00361','et_ocs_134_2025',paragraphs([361])).
et_provenance_page('c134_2025_et_00361','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00361','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00362','ET 18','18. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c134_2025_et_00362','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',362,'18. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_134_2025',362,'18').
et_source_location('et_ocs_134_2025',362,pages([55])).
et_specification('et_ocs_134_2025',362,'san_switch_supply_installation_migration_and_support','documented_item','18. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c134_2025_et_00362','et_ocs_134_2025',paragraphs([362])).
et_provenance_page('c134_2025_et_00362','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00362','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00363','ET 18.1','18.1. O Contrato a ser celebrado com a vencedora do certame deverá ter a vigência a seguir:').
clause_of('c134_2025_et_00363','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',363,'18.1. O Contrato a ser celebrado com a vencedora do certame deverá ter a vigência a seguir:').
et_source_item('et_ocs_134_2025',363,'18.1').
et_source_location('et_ocs_134_2025',363,pages([55])).
et_specification('et_ocs_134_2025',363,'san_switch_supply_installation_migration_and_support','documented_item','18.1. O Contrato a ser celebrado com a vencedora do certame deverá ter a vigência a seguir:').
et_provenance('c134_2025_et_00363','et_ocs_134_2025',paragraphs([363])).
et_provenance_page('c134_2025_et_00363','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00363','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00364','ET 18.1.1','18.1.1. Até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega dos equipamentos, treinamento, instalação e migração, conforme prazos estabelecidos no item 9, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos;').
clause_of('c134_2025_et_00364','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',364,'18.1.1. Até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega dos equipamentos, treinamento, instalação e migração, conforme prazos estabelecidos no item 9, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos;').
et_source_item('et_ocs_134_2025',364,'18.1.1').
et_source_location('et_ocs_134_2025',364,pages([55])).
et_specification('et_ocs_134_2025',364,'san_switch_supply_installation_migration_and_support','documented_item','18.1.1. Até 6 (seis) meses, contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à entrega dos equipamentos, treinamento, instalação e migração, conforme prazos estabelecidos no item 9, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo dos equipamentos;').
et_provenance('c134_2025_et_00364','et_ocs_134_2025',paragraphs([364])).
et_provenance_page('c134_2025_et_00364','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00364','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00365','ET 18.1.2','18.1.2. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN.').
clause_of('c134_2025_et_00365','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',365,'18.1.2. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN.').
et_source_item('et_ocs_134_2025',365,'18.1.2').
et_source_location('et_ocs_134_2025',365,pages([55])).
et_specification('et_ocs_134_2025',365,'san_switch_supply_installation_migration_and_support','documented_item','18.1.2. 60 (sessenta) meses, contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução de comutadores SAN.').
et_provenance('c134_2025_et_00365','et_ocs_134_2025',paragraphs([365])).
et_provenance_page('c134_2025_et_00365','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00365','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00366','ET 19','19. SUBCONTRATAÇÃO E CONSÓRCIO').
clause_of('c134_2025_et_00366','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',366,'19. SUBCONTRATAÇÃO E CONSÓRCIO').
et_source_item('et_ocs_134_2025',366,'19').
et_source_location('et_ocs_134_2025',366,pages([55])).
et_specification('et_ocs_134_2025',366,'san_switch_supply_installation_migration_and_support','documented_item','19. SUBCONTRATAÇÃO E CONSÓRCIO').
et_provenance('c134_2025_et_00366','et_ocs_134_2025',paragraphs([366])).
et_provenance_page('c134_2025_et_00366','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00366','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00367','ET 19.1','19.1. A CONTRATADA poderá, atendidas as exigências previstas nos itens abaixo, promover a subcontratação do serviço de migração e treinamento, sendo mantida toda a responsabilidade pela prestação dos serviços com a CONTRATADA. Cabe à CONTRATADA assumir todos os riscos inerentes a referida subcontratação, não podendo, em hipótese alguma, repassar para a prestadora de serviço subcontratada a responsabilidade pela execução destes serviços. 19.1.1.Em caso de subcontratação do serviço mencionado, o LICITANTE deverá especificá- lo e informar o nome da empresa por ele responsável. O valor total da subcontratação, nos termos do item anterior, deverá ser limitado a 10% (dez por cento) do valor global do Contrato. 19.1.2.Caso tal opção ocorra durante a execução contratual, a CONTRATADA deverá apresentar o Termo de Confidencialidade, conforme modelo anexados ao Edital, previamente à efetivação da subcontratação, para aprovação do BNDES.').
clause_of('c134_2025_et_00367','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',367,'19.1. A CONTRATADA poderá, atendidas as exigências previstas nos itens abaixo, promover a subcontratação do serviço de migração e treinamento, sendo mantida toda a responsabilidade pela prestação dos serviços com a CONTRATADA. Cabe à CONTRATADA assumir todos os riscos inerentes a referida subcontratação, não podendo, em hipótese alguma, repassar para a prestadora de serviço subcontratada a responsabilidade pela execução destes serviços. 19.1.1.Em caso de subcontratação do serviço mencionado, o LICITANTE deverá especificá- lo e informar o nome da empresa por ele responsável. O valor total da subcontratação, nos termos do item anterior, deverá ser limitado a 10% (dez por cento) do valor global do Contrato. 19.1.2.Caso tal opção ocorra durante a execução contratual, a CONTRATADA deverá apresentar o Termo de Confidencialidade, conforme modelo anexados ao Edital, previamente à efetivação da subcontratação, para aprovação do BNDES.').
et_source_item('et_ocs_134_2025',367,'19.1').
et_source_location('et_ocs_134_2025',367,pages([55])).
et_specification('et_ocs_134_2025',367,'san_switch_supply_installation_migration_and_support','documented_item','19.1. A CONTRATADA poderá, atendidas as exigências previstas nos itens abaixo, promover a subcontratação do serviço de migração e treinamento, sendo mantida toda a responsabilidade pela prestação dos serviços com a CONTRATADA. Cabe à CONTRATADA assumir todos os riscos inerentes a referida subcontratação, não podendo, em hipótese alguma, repassar para a prestadora de serviço subcontratada a responsabilidade pela execução destes serviços. 19.1.1.Em caso de subcontratação do serviço mencionado, o LICITANTE deverá especificá- lo e informar o nome da empresa por ele responsável. O valor total da subcontratação, nos termos do item anterior, deverá ser limitado a 10% (dez por cento) do valor global do Contrato. 19.1.2.Caso tal opção ocorra durante a execução contratual, a CONTRATADA deverá apresentar o Termo de Confidencialidade, conforme modelo anexados ao Edital, previamente à efetivação da subcontratação, para aprovação do BNDES.').
et_provenance('c134_2025_et_00367','et_ocs_134_2025',paragraphs([367])).
et_provenance_page('c134_2025_et_00367','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00367','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00368','ET 19.2','19.2. Não será aceita a subcontratação dos serviços se a(s) sociedade(s) a ser(em) subcontratada(s) estiver(em) suspensa(s) ou impedida(s) de contratar e licitar com o BNDES; e/ou se estiver(em) impedida(s), por qualquer motivo, de receber recursos públicos.').
clause_of('c134_2025_et_00368','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',368,'19.2. Não será aceita a subcontratação dos serviços se a(s) sociedade(s) a ser(em) subcontratada(s) estiver(em) suspensa(s) ou impedida(s) de contratar e licitar com o BNDES; e/ou se estiver(em) impedida(s), por qualquer motivo, de receber recursos públicos.').
et_source_item('et_ocs_134_2025',368,'19.2').
et_source_location('et_ocs_134_2025',368,pages([55])).
et_specification('et_ocs_134_2025',368,'san_switch_supply_installation_migration_and_support','documented_item','19.2. Não será aceita a subcontratação dos serviços se a(s) sociedade(s) a ser(em) subcontratada(s) estiver(em) suspensa(s) ou impedida(s) de contratar e licitar com o BNDES; e/ou se estiver(em) impedida(s), por qualquer motivo, de receber recursos públicos.').
et_provenance('c134_2025_et_00368','et_ocs_134_2025',paragraphs([368])).
et_provenance_page('c134_2025_et_00368','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00368','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00369','ET 19.3','19.3. Adicionalmente, será admitida a participação de sociedades em consórcio, por aumentar a competitividade do certame e não representar qualquer prejuízo à contratação. Nesse caso, será exigida de todas as consorciadas a assinatura do Termo de Confidencialidade pelo respectivo representante legal, conforme modelos anexados ao Edital.').
clause_of('c134_2025_et_00369','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',369,'19.3. Adicionalmente, será admitida a participação de sociedades em consórcio, por aumentar a competitividade do certame e não representar qualquer prejuízo à contratação. Nesse caso, será exigida de todas as consorciadas a assinatura do Termo de Confidencialidade pelo respectivo representante legal, conforme modelos anexados ao Edital.').
et_source_item('et_ocs_134_2025',369,'19.3').
et_source_location('et_ocs_134_2025',369,pages([55])).
et_specification('et_ocs_134_2025',369,'san_switch_supply_installation_migration_and_support','documented_item','19.3. Adicionalmente, será admitida a participação de sociedades em consórcio, por aumentar a competitividade do certame e não representar qualquer prejuízo à contratação. Nesse caso, será exigida de todas as consorciadas a assinatura do Termo de Confidencialidade pelo respectivo representante legal, conforme modelos anexados ao Edital.').
et_provenance('c134_2025_et_00369','et_ocs_134_2025',paragraphs([369])).
et_provenance_page('c134_2025_et_00369','et_ocs_134_2025',pages([55])).
et_clause_scope('c134_2025_et_00369','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00370','ET 20','20. REAJUSTE').
clause_of('c134_2025_et_00370','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',370,'20. REAJUSTE').
et_source_item('et_ocs_134_2025',370,'20').
et_source_location('et_ocs_134_2025',370,pages([56])).
et_specification('et_ocs_134_2025',370,'san_switch_supply_installation_migration_and_support','documented_item','20. REAJUSTE').
et_provenance('c134_2025_et_00370','et_ocs_134_2025',paragraphs([370])).
et_provenance_page('c134_2025_et_00370','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00370','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00371','ET 20.1','20.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c134_2025_et_00371','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',371,'20.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_134_2025',371,'20.1').
et_source_location('et_ocs_134_2025',371,pages([56])).
et_specification('et_ocs_134_2025',371,'san_switch_supply_installation_migration_and_support','documented_item','20.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_provenance('c134_2025_et_00371','et_ocs_134_2025',paragraphs([371])).
et_provenance_page('c134_2025_et_00371','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00371','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00372','ET 20.2','20.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
clause_of('c134_2025_et_00372','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',372,'20.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_source_item('et_ocs_134_2025',372,'20.2').
et_source_location('et_ocs_134_2025',372,pages([56])).
et_specification('et_ocs_134_2025',372,'san_switch_supply_installation_migration_and_support','documented_item','20.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_provenance('c134_2025_et_00372','et_ocs_134_2025',paragraphs([372])).
et_provenance_page('c134_2025_et_00372','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00372','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00373','ET 21','21. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c134_2025_et_00373','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',373,'21. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_134_2025',373,'21').
et_source_location('et_ocs_134_2025',373,pages([56])).
et_specification('et_ocs_134_2025',373,'san_switch_supply_installation_migration_and_support','documented_item','21. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c134_2025_et_00373','et_ocs_134_2025',paragraphs([373])).
et_provenance_page('c134_2025_et_00373','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00373','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00374','ET 21.1','21.1. O valor global máximo estimado para a contratação é de até R$ 5.932.823,36 (cinco milhões, novecentos e trinta e dois mil, oitocentos e vinte e três reais e trinta e seis centavos).').
clause_of('c134_2025_et_00374','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',374,'21.1. O valor global máximo estimado para a contratação é de até R$ 5.932.823,36 (cinco milhões, novecentos e trinta e dois mil, oitocentos e vinte e três reais e trinta e seis centavos).').
et_source_item('et_ocs_134_2025',374,'21.1').
et_source_location('et_ocs_134_2025',374,pages([56])).
et_specification('et_ocs_134_2025',374,'san_switch_supply_installation_migration_and_support','documented_item','21.1. O valor global máximo estimado para a contratação é de até R$ 5.932.823,36 (cinco milhões, novecentos e trinta e dois mil, oitocentos e vinte e três reais e trinta e seis centavos).').
et_provenance('c134_2025_et_00374','et_ocs_134_2025',paragraphs([374])).
et_provenance_page('c134_2025_et_00374','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00374','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00375','ET 21.2','21.2. Cabe ressaltar que o valor global estimado constitui o máximo aceitável pelo BNDES no procedimento licitatório, devendo ser respeitados os valores unitários máximos, conforme tabela a seguir: VALOR UNITÁRIO QUANTIDADE TOTAL COMUTADOR 192 R$ PORTAS 1.385.779,22 2 R$ 2.771.558,43 COMUTADOR 144 R$ PORTAS 1.132.172,56 2 R$ 2.264.345,12 SUPORTE TÉCNICO 60 R$ MESES 13.117,02 60 MESES R$ 787.020,93 R$ INSTALAÇÃO 23.750,00 1 R$ 23.750,00 R$ MIGRAÇÃO 22.250,00 1 R$ 22.250,00 TREINAMENTO /HORA R$ 992,28 40 HORAS R$ 39.691,20 MANUTENÇÃO EVOLUTIVA R$ 432,28 56 H/H R$ 24.207,68 TOTAL R$ 5.932.823,36').
clause_of('c134_2025_et_00375','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',375,'21.2. Cabe ressaltar que o valor global estimado constitui o máximo aceitável pelo BNDES no procedimento licitatório, devendo ser respeitados os valores unitários máximos, conforme tabela a seguir: VALOR UNITÁRIO QUANTIDADE TOTAL COMUTADOR 192 R$ PORTAS 1.385.779,22 2 R$ 2.771.558,43 COMUTADOR 144 R$ PORTAS 1.132.172,56 2 R$ 2.264.345,12 SUPORTE TÉCNICO 60 R$ MESES 13.117,02 60 MESES R$ 787.020,93 R$ INSTALAÇÃO 23.750,00 1 R$ 23.750,00 R$ MIGRAÇÃO 22.250,00 1 R$ 22.250,00 TREINAMENTO /HORA R$ 992,28 40 HORAS R$ 39.691,20 MANUTENÇÃO EVOLUTIVA R$ 432,28 56 H/H R$ 24.207,68 TOTAL R$ 5.932.823,36').
et_source_item('et_ocs_134_2025',375,'21.2').
et_source_location('et_ocs_134_2025',375,pages([56])).
et_specification('et_ocs_134_2025',375,'san_switch_supply_installation_migration_and_support','documented_item','21.2. Cabe ressaltar que o valor global estimado constitui o máximo aceitável pelo BNDES no procedimento licitatório, devendo ser respeitados os valores unitários máximos, conforme tabela a seguir: VALOR UNITÁRIO QUANTIDADE TOTAL COMUTADOR 192 R$ PORTAS 1.385.779,22 2 R$ 2.771.558,43 COMUTADOR 144 R$ PORTAS 1.132.172,56 2 R$ 2.264.345,12 SUPORTE TÉCNICO 60 R$ MESES 13.117,02 60 MESES R$ 787.020,93 R$ INSTALAÇÃO 23.750,00 1 R$ 23.750,00 R$ MIGRAÇÃO 22.250,00 1 R$ 22.250,00 TREINAMENTO /HORA R$ 992,28 40 HORAS R$ 39.691,20 MANUTENÇÃO EVOLUTIVA R$ 432,28 56 H/H R$ 24.207,68 TOTAL R$ 5.932.823,36').
et_provenance('c134_2025_et_00375','et_ocs_134_2025',paragraphs([375])).
et_provenance_page('c134_2025_et_00375','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00375','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00376','ET 22','22. GARANTIA CONTRATUAL').
clause_of('c134_2025_et_00376','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',376,'22. GARANTIA CONTRATUAL').
et_source_item('et_ocs_134_2025',376,'22').
et_source_location('et_ocs_134_2025',376,pages([56])).
et_specification('et_ocs_134_2025',376,'san_switch_supply_installation_migration_and_support','documented_item','22. GARANTIA CONTRATUAL').
et_provenance('c134_2025_et_00376','et_ocs_134_2025',paragraphs([376])).
et_provenance_page('c134_2025_et_00376','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00376','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00377','ET 22.1','22.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c134_2025_et_00377','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',377,'22.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_134_2025',377,'22.1').
et_source_location('et_ocs_134_2025',377,pages([56])).
et_specification('et_ocs_134_2025',377,'san_switch_supply_installation_migration_and_support','documented_item','22.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_provenance('c134_2025_et_00377','et_ocs_134_2025',paragraphs([377])).
et_provenance_page('c134_2025_et_00377','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00377','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00378','ET 23','23. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Constituem obrigações especiais da CONTRATADA:').
clause_of('c134_2025_et_00378','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',378,'23. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Constituem obrigações especiais da CONTRATADA:').
et_source_item('et_ocs_134_2025',378,'23').
et_source_location('et_ocs_134_2025',378,pages([56])).
et_specification('et_ocs_134_2025',378,'san_switch_supply_installation_migration_and_support','documented_item','23. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Constituem obrigações especiais da CONTRATADA:').
et_provenance('c134_2025_et_00378','et_ocs_134_2025',paragraphs([378])).
et_provenance_page('c134_2025_et_00378','et_ocs_134_2025',pages([56])).
et_clause_scope('c134_2025_et_00378','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00379','ET 23.1','23.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c134_2025_et_00379','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',379,'23.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_134_2025',379,'23.1').
et_source_location('et_ocs_134_2025',379,pages([57])).
et_specification('et_ocs_134_2025',379,'san_switch_supply_installation_migration_and_support','documented_item','23.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c134_2025_et_00379','et_ocs_134_2025',paragraphs([379])).
et_provenance_page('c134_2025_et_00379','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00379','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00380','ET 23.2','23.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c134_2025_et_00380','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',380,'23.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_134_2025',380,'23.2').
et_source_location('et_ocs_134_2025',380,pages([57])).
et_specification('et_ocs_134_2025',380,'san_switch_supply_installation_migration_and_support','documented_item','23.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c134_2025_et_00380','et_ocs_134_2025',paragraphs([380])).
et_provenance_page('c134_2025_et_00380','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00380','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00381','ET 23.3','23.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c134_2025_et_00381','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',381,'23.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_134_2025',381,'23.3').
et_source_location('et_ocs_134_2025',381,pages([57])).
et_specification('et_ocs_134_2025',381,'san_switch_supply_installation_migration_and_support','documented_item','23.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c134_2025_et_00381','et_ocs_134_2025',paragraphs([381])).
et_provenance_page('c134_2025_et_00381','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00381','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00382','ET 23.4','23.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c134_2025_et_00382','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',382,'23.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_134_2025',382,'23.4').
et_source_location('et_ocs_134_2025',382,pages([57])).
et_specification('et_ocs_134_2025',382,'san_switch_supply_installation_migration_and_support','documented_item','23.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c134_2025_et_00382','et_ocs_134_2025',paragraphs([382])).
et_provenance_page('c134_2025_et_00382','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00382','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00383','ET 23.5','23.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c134_2025_et_00383','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',383,'23.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_134_2025',383,'23.5').
et_source_location('et_ocs_134_2025',383,pages([57])).
et_specification('et_ocs_134_2025',383,'san_switch_supply_installation_migration_and_support','documented_item','23.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c134_2025_et_00383','et_ocs_134_2025',paragraphs([383])).
et_provenance_page('c134_2025_et_00383','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00383','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00384','ET 23.6','23.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c134_2025_et_00384','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',384,'23.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_134_2025',384,'23.6').
et_source_location('et_ocs_134_2025',384,pages([57])).
et_specification('et_ocs_134_2025',384,'san_switch_supply_installation_migration_and_support','documented_item','23.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c134_2025_et_00384','et_ocs_134_2025',paragraphs([384])).
et_provenance_page('c134_2025_et_00384','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00384','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00385','ET 23.7','23.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c134_2025_et_00385','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',385,'23.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_134_2025',385,'23.7').
et_source_location('et_ocs_134_2025',385,pages([57])).
et_specification('et_ocs_134_2025',385,'san_switch_supply_installation_migration_and_support','documented_item','23.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c134_2025_et_00385','et_ocs_134_2025',paragraphs([385])).
et_provenance_page('c134_2025_et_00385','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00385','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00386','ET 23.8','23.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c134_2025_et_00386','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',386,'23.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_134_2025',386,'23.8').
et_source_location('et_ocs_134_2025',386,pages([57])).
et_specification('et_ocs_134_2025',386,'san_switch_supply_installation_migration_and_support','documented_item','23.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c134_2025_et_00386','et_ocs_134_2025',paragraphs([386])).
et_provenance_page('c134_2025_et_00386','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00386','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00387','ET 23.9','23.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c134_2025_et_00387','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',387,'23.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_134_2025',387,'23.9').
et_source_location('et_ocs_134_2025',387,pages([57])).
et_specification('et_ocs_134_2025',387,'san_switch_supply_installation_migration_and_support','documented_item','23.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_provenance('c134_2025_et_00387','et_ocs_134_2025',paragraphs([387])).
et_provenance_page('c134_2025_et_00387','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00387','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00388','ET 24','24. MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na Risco Atinente ao por culpa da cobertura execução Tempo da Contratada. dos serviços contratual. Execução contratuais previstos e aplicação de penalidades.').
clause_of('c134_2025_et_00388','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',388,'24. MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na Risco Atinente ao por culpa da cobertura execução Tempo da Contratada. dos serviços contratual. Execução contratuais previstos e aplicação de penalidades.').
et_source_item('et_ocs_134_2025',388,'24').
et_source_location('et_ocs_134_2025',388,pages([57])).
et_specification('et_ocs_134_2025',388,'san_switch_supply_installation_migration_and_support','documented_item','24. MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na Risco Atinente ao por culpa da cobertura execução Tempo da Contratada. dos serviços contratual. Execução contratuais previstos e aplicação de penalidades.').
et_provenance('c134_2025_et_00388','et_ocs_134_2025',paragraphs([388])).
et_provenance_page('c134_2025_et_00388','et_ocs_134_2025',pages([57])).
et_clause_scope('c134_2025_et_00388','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00389','ET 24','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da Risco da atividade Atividade empresarial, bem Empresarial como por erro da Contratada na avaliação da hipótese de incidência tributária.').
clause_of('c134_2025_et_00389','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',389,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da Risco da atividade Atividade empresarial, bem Empresarial como por erro da Contratada na avaliação da hipótese de incidência tributária.').
et_source_item('et_ocs_134_2025',389,'pagina_58').
et_source_location('et_ocs_134_2025',389,pages([58])).
et_specification('et_ocs_134_2025',389,'san_switch_supply_installation_migration_and_support','documented_item','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da Risco da atividade Atividade empresarial, bem Empresarial como por erro da Contratada na avaliação da hipótese de incidência tributária.').
et_provenance('c134_2025_et_00389','et_ocs_134_2025',paragraphs([389])).
et_provenance_page('c134_2025_et_00389','et_ocs_134_2025',pages([58])).
et_clause_scope('c134_2025_et_00389','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00390','ET 24','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se acima do do serviço. índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.').
clause_of('c134_2025_et_00390','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',390,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se acima do do serviço. índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.').
et_source_item('et_ocs_134_2025',390,'pagina_59').
et_source_location('et_ocs_134_2025',390,pages([59])).
et_specification('et_ocs_134_2025',390,'san_switch_supply_installation_migration_and_support','documented_item','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se acima do do serviço. índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.').
et_provenance('c134_2025_et_00390','et_ocs_134_2025',paragraphs([390])).
et_provenance_page('c134_2025_et_00390','et_ocs_134_2025',pages([59])).
et_clause_scope('c134_2025_et_00390','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00391','ET 24','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal').
clause_of('c134_2025_et_00391','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',391,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal').
et_source_item('et_ocs_134_2025',391,'pagina_60').
et_source_location('et_ocs_134_2025',391,pages([60])).
et_specification('et_ocs_134_2025',391,'san_switch_supply_installation_migration_and_support','documented_item','Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal').
et_provenance('c134_2025_et_00391','et_ocs_134_2025',paragraphs([391])).
et_provenance_page('c134_2025_et_00391','et_ocs_134_2025',pages([60])).
et_clause_scope('c134_2025_et_00391','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00392','ET 25','25. MODELO DE ATESTADO DE CAPACIDADE TÉCNICA ATESTADO DE CAPACIDADE TÉCNICA _____, sociedade inscrita no CNPJ sob o nº ___, e situada à _____, por seu representante, ATESTA, para fins de comprovação junto ao Banco Econômico de Desenvolvimento Econômico e Social – BNDES, que a sociedade _____, inscrita no CNPJ sob o nº ___, [executou / executa / forneceu] _____ para esta atestante, de forma satisfatória, não havendo em nossos registros nenhum fato que desabone a conduta da sociedade e sua responsabilidade em relação aos compromissos assumidos. Dados do Contrato: Contrato nº _______________________ Local de execução do objeto contratado: ______________________________ Data de início de execução do objeto: ___/___/___ Data de término da execução do objeto: ___/___/___ (real ou prevista) Descrição do Objeto Contratado: ___________________________________________________________________________ ___________________________________________________________________________ _______________________________________________________________ Dados de contato do Representante do Atestante: Nome: ____________________________________ Cargo/Função: ______________________________ Telefone: _______________________ E-mail: __________________________________ Local e data: ______________________________ assinatura do representante do Atestante Obs.: A descrição do objeto deverá conter dados suficientes à aferição, pelo BNDES, de sua similaridade com o objeto ora licitado, nos termos do Edital. Obs.: Este atestado deve ser emitido em papel timbrado da sociedade atestante.').
clause_of('c134_2025_et_00392','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',392,'25. MODELO DE ATESTADO DE CAPACIDADE TÉCNICA ATESTADO DE CAPACIDADE TÉCNICA _____, sociedade inscrita no CNPJ sob o nº ___, e situada à _____, por seu representante, ATESTA, para fins de comprovação junto ao Banco Econômico de Desenvolvimento Econômico e Social – BNDES, que a sociedade _____, inscrita no CNPJ sob o nº ___, [executou / executa / forneceu] _____ para esta atestante, de forma satisfatória, não havendo em nossos registros nenhum fato que desabone a conduta da sociedade e sua responsabilidade em relação aos compromissos assumidos. Dados do Contrato: Contrato nº _______________________ Local de execução do objeto contratado: ______________________________ Data de início de execução do objeto: ___/___/___ Data de término da execução do objeto: ___/___/___ (real ou prevista) Descrição do Objeto Contratado: ___________________________________________________________________________ ___________________________________________________________________________ _______________________________________________________________ Dados de contato do Representante do Atestante: Nome: ____________________________________ Cargo/Função: ______________________________ Telefone: _______________________ E-mail: __________________________________ Local e data: ______________________________ assinatura do representante do Atestante Obs.: A descrição do objeto deverá conter dados suficientes à aferição, pelo BNDES, de sua similaridade com o objeto ora licitado, nos termos do Edital. Obs.: Este atestado deve ser emitido em papel timbrado da sociedade atestante.').
et_source_item('et_ocs_134_2025',392,'25').
et_source_location('et_ocs_134_2025',392,pages([61])).
et_specification('et_ocs_134_2025',392,'san_switch_supply_installation_migration_and_support','documented_item','25. MODELO DE ATESTADO DE CAPACIDADE TÉCNICA ATESTADO DE CAPACIDADE TÉCNICA _____, sociedade inscrita no CNPJ sob o nº ___, e situada à _____, por seu representante, ATESTA, para fins de comprovação junto ao Banco Econômico de Desenvolvimento Econômico e Social – BNDES, que a sociedade _____, inscrita no CNPJ sob o nº ___, [executou / executa / forneceu] _____ para esta atestante, de forma satisfatória, não havendo em nossos registros nenhum fato que desabone a conduta da sociedade e sua responsabilidade em relação aos compromissos assumidos. Dados do Contrato: Contrato nº _______________________ Local de execução do objeto contratado: ______________________________ Data de início de execução do objeto: ___/___/___ Data de término da execução do objeto: ___/___/___ (real ou prevista) Descrição do Objeto Contratado: ___________________________________________________________________________ ___________________________________________________________________________ _______________________________________________________________ Dados de contato do Representante do Atestante: Nome: ____________________________________ Cargo/Função: ______________________________ Telefone: _______________________ E-mail: __________________________________ Local e data: ______________________________ assinatura do representante do Atestante Obs.: A descrição do objeto deverá conter dados suficientes à aferição, pelo BNDES, de sua similaridade com o objeto ora licitado, nos termos do Edital. Obs.: Este atestado deve ser emitido em papel timbrado da sociedade atestante.').
et_provenance('c134_2025_et_00392','et_ocs_134_2025',paragraphs([392])).
et_provenance_page('c134_2025_et_00392','et_ocs_134_2025',pages([61])).
et_clause_scope('c134_2025_et_00392','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00393','ET 26','26. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto (Exemplo de formato e conteúdo de tabela. Conteúdo completo da tabela está disponibilizado em formato Excel em conjunto com o edital) Código do Referência na item das Descrição documentação Observações especificações oficial (...) Proposta').
clause_of('c134_2025_et_00393','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',393,'26. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto (Exemplo de formato e conteúdo de tabela. Conteúdo completo da tabela está disponibilizado em formato Excel em conjunto com o edital) Código do Referência na item das Descrição documentação Observações especificações oficial (...) Proposta').
et_source_item('et_ocs_134_2025',393,'26').
et_source_location('et_ocs_134_2025',393,pages([62])).
et_specification('et_ocs_134_2025',393,'san_switch_supply_installation_migration_and_support','documented_item','26. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto (Exemplo de formato e conteúdo de tabela. Conteúdo completo da tabela está disponibilizado em formato Excel em conjunto com o edital) Código do Referência na item das Descrição documentação Observações especificações oficial (...) Proposta').
et_provenance('c134_2025_et_00393','et_ocs_134_2025',paragraphs([393])).
et_provenance_page('c134_2025_et_00393','et_ocs_134_2025',pages([62])).
et_clause_scope('c134_2025_et_00393','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00394','ET 8.1','8.1 Comercial, página yy (...) Instalation').
clause_of('c134_2025_et_00394','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',394,'8.1 Comercial, página yy (...) Instalation').
et_source_item('et_ocs_134_2025',394,'8.1').
et_source_location('et_ocs_134_2025',394,pages([62])).
et_specification('et_ocs_134_2025',394,'san_switch_supply_installation_migration_and_support','documented_item','8.1 Comercial, página yy (...) Instalation').
et_provenance('c134_2025_et_00394','et_ocs_134_2025',paragraphs([394])).
et_provenance_page('c134_2025_et_00394','et_ocs_134_2025',pages([62])).
et_clause_scope('c134_2025_et_00394','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00395','ET 8.2','8.2 Guide pág.xx, parágrafo yy').
clause_of('c134_2025_et_00395','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',395,'8.2 Guide pág.xx, parágrafo yy').
et_source_item('et_ocs_134_2025',395,'8.2').
et_source_location('et_ocs_134_2025',395,pages([62])).
et_specification('et_ocs_134_2025',395,'san_switch_supply_installation_migration_and_support','documented_item','8.2 Guide pág.xx, parágrafo yy').
et_provenance('c134_2025_et_00395','et_ocs_134_2025',paragraphs([395])).
et_provenance_page('c134_2025_et_00395','et_ocs_134_2025',pages([62])).
et_clause_scope('c134_2025_et_00395','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00396','ET 8.2.1','8.2.1 (...) Datasheet pág.xx, parágrafo yy ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
clause_of('c134_2025_et_00396','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',396,'8.2.1 (...) Datasheet pág.xx, parágrafo yy ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
et_source_item('et_ocs_134_2025',396,'8.2.1').
et_source_location('et_ocs_134_2025',396,pages([62])).
et_specification('et_ocs_134_2025',396,'san_switch_supply_installation_migration_and_support','documented_item','8.2.1 (...) Datasheet pág.xx, parágrafo yy ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
et_provenance('c134_2025_et_00396','et_ocs_134_2025',paragraphs([396])).
et_provenance_page('c134_2025_et_00396','et_ocs_134_2025',pages([62])).
et_clause_scope('c134_2025_et_00396','general').
contract_clause('contrato_ocs_134_2025','c134_2025_et_00397','ET 27','27. MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que esta contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia e assistência técnica, nas condições definidas no item 15 do ANEXO I ao edital, a serem prestados através da rede de assistência técnica autorizada pelo fabricante em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. ____________ (relação de assistências técnicas) ______________ Os chamados deverão ser abertos através dos telefones: ___(relação de telefones) ___ Ou através dos e-mails: ____ (relação de e-mails) ____ ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
clause_of('c134_2025_et_00397','contrato_ocs_134_2025').
et_source_paragraph('et_ocs_134_2025',397,'27. MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que esta contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia e assistência técnica, nas condições definidas no item 15 do ANEXO I ao edital, a serem prestados através da rede de assistência técnica autorizada pelo fabricante em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. ____________ (relação de assistências técnicas) ______________ Os chamados deverão ser abertos através dos telefones: ___(relação de telefones) ___ Ou através dos e-mails: ____ (relação de e-mails) ____ ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
et_source_item('et_ocs_134_2025',397,'27').
et_source_location('et_ocs_134_2025',397,pages([63])).
et_specification('et_ocs_134_2025',397,'san_switch_supply_installation_migration_and_support','documented_item','27. MODELO DE DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA DECLARAÇÃO DE ATENDIMENTO À GARANTIA E ASSISTÊNCIA TÉCNICA Referência: (número da Licitação) Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que esta contratará, junto ao fabricante dos equipamentos a serem fornecidos, a garantia e assistência técnica, nas condições definidas no item 15 do ANEXO I ao edital, a serem prestados através da rede de assistência técnica autorizada pelo fabricante em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. ____________ (relação de assistências técnicas) ______________ Os chamados deverão ser abertos através dos telefones: ___(relação de telefones) ___ Ou através dos e-mails: ____ (relação de e-mails) ____ ____________ (nome e assinatura) ______________ Nome completo, telefone, e-mail e fax').
et_provenance('c134_2025_et_00397','et_ocs_134_2025',paragraphs([397])).
et_provenance_page('c134_2025_et_00397','et_ocs_134_2025',pages([63])).
et_clause_scope('c134_2025_et_00397','general').
et_document('et_ocs_134_2025','Contrato_OCS_134_2025.pdf','9b7389401da429773173edbb346a736fbbfbcf7954a6291839cdbadaa0a45e91').
et_document_for_contract('et_ocs_134_2025','contrato_ocs_134_2025').
et_document_pdf_pages('et_ocs_134_2025',[28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63]).
et_document_link('et_ocs_134_2025','contrato_ocs_134_2025','c134_2025_main_00004').
annex_document_status('contrato_ocs_134_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_134_2025',2,'page_64',[64],'@) BNDES Classificacao: Documento Ostensivo (Lei n’ 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 64').
annex_source_unit('doc_ocs_134_2025',2,'page_65',[65],'PREGÃO ELETRÔNICO Nº 002/2025 BNDES LICITANTE: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0002-40 Endereço: Rua do Passeio, 38 Torre 2 - 15º Andar - Sala 1560 Centro Rio de Janeiro RJ 20021-290 Telefone: +55 (21) / (21) E-MAIL: @q13.tech REPRESENTANTE LEGAL: Alberto Pittigliani Junior NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Engenheiro Eletrônico FUNÇÃO NA SOCIEDADE: Sócio, Diretor e Administrador RG: CPF: REPRESENTANTE LEGAL: Marcelo Antônio Vassalo NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Contador FUNÇÃO NA SOCIEDADE: Sócio e Administrador RG: CPF: REPRESENTANTE LEGAL: Elinton Cunha Lazzuri NACIONALIDADE: Brasileiro ESTADO CIVIL: PROFISSÃO: Matemático FUNÇÃO NA SOCIEDADE: Sócio e Administrador RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): Matriz RAZÃO SOCIAL: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0001-60 Endereço: Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 Cidade Monções São Paulo SP 04571-936 Filial RAZÃO SOCIAL: QUANTUM13 Soluções em Tecnologia Ltda CNPJ: 30.161.238/0002-40 Endereço: Rua do Passeio, 38 Torre 2 - 15º Andar - Sala 1560 Centro Rio de Janeiro RJ 20021-290 DESCRIÇÃO DO OBJETO OFERTADO: Aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme as especificações do edital e seus anexos.').
annex_source_unit('doc_ocs_134_2025',2,'page_66',[66],'()13 O Licitante QUANTUM13 Solugdes em Tecnologia Ltda declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigées de execucao do objeto, propondo sua execugdo pelo valor global de R$ 5.926.890,00 (Cinco milhdes novecentos e vinte e seis mil oitocentos e noventa reais), observados os valores unitarios cotados na tabela a seguir: 1. Fornecimento dos equipamentos, acessérios e softwares de acordo com as especificagoes técnicas do objeto. |\\Valbr dos componentes de hardware da solu¢éo no CPD Principel (A1) [Valor dos Componentes de hardware da solugéo no CPD Secundario (AT'') |Valor des componentes de software da solugdo no CPD Principal (A2) Valor des Componentes Ge Software 6a solugao no CPD Secundaio (A2’) Valor Total do fornecimento para o CPD Principal (A= Ai + A2) 2.768.786,88 [Valor Total do fornecimento para ¢ CPD Secundério (A’ = At’ + AZ’) 2.262.080,76 |2. Treinamento para ate 16 pessoas, dividicas em duas turmas, com carga horaria minima de 20 horas para cada turma, de acordo com as especificacoes do item 11. Valor do Servico de Treinamento por turma (B1) [Valor Total do Treinamento (8 = B1°2) 3. Instalagao dos equipamentos e softwares ofertados, de acordo com as Valor do Servico de Instalagéio da Scluco em cada CPD (C1) [Valor Total do servico de i (C=C1"2) [&. Servigo de migracio, de acordo com as especificagoes do item 13. Valor Total do servico de mgracaéo (D) 5. Servigo de manutengio evolutiva, de acordo com as especificagdes do item 14. Valor maximo do servico de manutencdo evolutiva (E) 6. Servico de ‘durante 60 de ‘com as especificacbes do Valor mensal do servico de assisténcia técnice para o CPD Principal (F1) Valor mensal do servico de assisténcia técnice para o CPD Secundério (FT) [Valor Total do servico de assisténcia tecnica para o CPD Principal (F = F1 x 60) [Valor Total do servico de assisténcia técnica para o CPD Secundario (F’ = F1" x 60) 393.116,40 Valor Global da Proposta (A+ A’+B+C+O0+E+F+F’) 5.926.890,00 Valor Global da Proposta por extenso ‘Cinco milhées novecentos e vinte e seis mil oitocentos e noventa reais 1.854 056.24 151475182 91473064 141 328.94 Fired ra aed 1982575 39.651,50 Hog i i 11.863.43 23.726,86 [3] Ja| fale 2229775 24.183,45 15 Hi 6551.94 655194 393.116,40 Blalaiala Declara ainda, conforme disposto no Anexo | da Instrucao Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em aten¢ao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante QUANTUM13 Solugdes em Tecnologia Ltda informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 27 de marco de 2025. Digitally signed by ALBERTO PITTIGLIANI JUNIOR| Date: 2025.03.27 16:23:44 -03''00'' Alberto Pittigliani Junior @q13.tech crn! +55 21 +55 21 Rie de Jancire - RJ Sie Paulo - SP Brasilia - OF Serra - ES Curitiba - PR Rua do Passeio. 38 Av. das Naz6es Unidas, SCNQD 4.8L Rua Francisco Souza dos Av. Candido de Abreu, Torre 2 - 18* andar 12495 - 15* angar NUMBER 100 Santos, 03 - Sala 276 776 - 8* angar Centro Brooklin Novo 12° andar Jardim Limoeiro Centro Civico CEP 20021-290 CEP 04578-000 CEP 70714-020 CEP 29164-153 ‘CEP 80530-0900').
annex_document_status('contrato_ocs_134_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_134_2025',3,'page_67',[67],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na por culpa da cobertura execução Contratada. dos serviços contratual. contratuais previstos e aplicação de penalidades. Fatos Possibilidade Planejamento Contratada retardadores ou de período empresarial. impeditivos da sem execução do cobertura Contrato próprios dos serviços do risco ordinário contratuais da atividade previstos e empresarial ou da orientação execução. técnica. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades Risco Atinente ao por culpa do cobertura necessárias a Tempo da BNDES. dos serviços regular Execução contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina 67').
annex_source_unit('doc_ocs_134_2025',3,'page_68',[68],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se Risco da acima do Atividade do serviço. índice de Empresarial reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de proteção do custo do cambial produto e/ou (hedge). do serviço. Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de 68').
annex_source_unit('doc_ocs_134_2025',3,'page_69',[69],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou customizações do software. e planejamento correção fornecida nos na termos dos implementação Risco Técnico de melhorias do serviços de e/ou software. suporte, em Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação Risco Tributário ou com valores a e Fiscal (não maior que o este devidos, tributário). necessário, ou da quantia ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. 69').
annex_source_unit('doc_ocs_134_2025',3,'page_70',[70],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços Risco objeto do Tributário e contrato. Fiscal 70').
annex_document_status('contrato_ocs_134_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_134_2025',4,'page_71',[71],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS QUANTUM13 SOLUCOES EM TECNOLOGIA LTDA., filial com sede na Rua do Passeio, 38 – Torre 2 - 15º Andar - Sala 1560 – Centro, Rio de Janeiro – RJ – 20021- 290, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0002-40, juntamente com a respectiva matriz, com sede na Rua Avenida Luiz Carlos Berrini nº1376 Andar 15 Sala 1512 – Cidade Monções – São Paulo – SP– 04571-936, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 30.161.238/0001-60, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 71').
annex_source_unit('doc_ocs_134_2025',4,'page_72',[72],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 72').
annex_source_unit('doc_ocs_134_2025',4,'page_73',[73],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS 134/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados 73').
annex_source_unit('doc_ocs_134_2025',4,'page_74',[74],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS 134/2025. DE ACORDO, RESPONSÁVEL 74').
annex_document_status('contrato_ocs_134_2025',5,'template_only').
annex_source_unit('doc_ocs_134_2025',5,'page_75',[75],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MODELO DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 75').
annex_source_unit('doc_ocs_134_2025',5,'page_76',[76],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 76').
annex_source_unit('doc_ocs_134_2025',5,'page_77',[77],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 134/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 77').
annex_source_unit('doc_ocs_134_2025',5,'page_78',[78],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 134/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 78').
annex_document_status('contrato_ocs_134_2025',6,'template_only').
annex_source_unit('doc_ocs_134_2025',6,'page_79',[79],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI – MODELO DE TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA. para a prestação de parcela(s) dos serviços do Contrato OCS nº 134/2025 (SRM 4400006402) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 79').
annex_source_unit('doc_ocs_134_2025',6,'page_80',[80],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 134/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 134/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 134/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 80').
annex_source_unit('doc_ocs_134_2025',6,'page_81',[81],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 134/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade QUANTUM13 SOLUÇÕES EM TECNOLOGIA LTDA. e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 81').
document_unit_parent('c134_2025_norm_0001','c134_2025_main_00004').
contract_provenance('c134_2025_norm_0001','doc_ocs_134_2025',paragraphs([4])).
contract_provenance_page('c134_2025_norm_0001','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c134_2025_norm_0001','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0001','duty_to_act','c134_2025_provider','perform_contracted_service','none','general').
contract_action_target('c134_2025_norm_0001','perform_contracted_service','san_switch_supply_installation_migration_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c134_2025_lm_0001','duty_to_act').
instance_of('c134_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0001','c134_2025_norm_0001').
legal_moment_bearer('c134_2025_lm_0001','c134_2025_provider').
legal_moment_action('c134_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c134_2025_lm_0001','none').
legal_moment_part_of_agreement('c134_2025_lm_0001','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0001','duty_to_act','c134_2025_provider','perform_contracted_service').
document_unit_parent('c134_2025_norm_0002','c134_2025_main_00134').
contract_provenance('c134_2025_norm_0002','doc_ocs_134_2025',paragraphs([134])).
contract_provenance_page('c134_2025_norm_0002','doc_ocs_134_2025',pages([20])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c134_2025_norm_0002','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0002','right_to_action','c134_2025_customer','audit_contract_execution','none','general').
contract_action_target('c134_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c134_2025_lm_0002','right_to_action').
instance_of('c134_2025_lm_0002','sc_entitlement').
legal_moment_source('c134_2025_lm_0002','c134_2025_norm_0002').
legal_moment_bearer('c134_2025_lm_0002','c134_2025_customer').
legal_moment_action('c134_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c134_2025_lm_0002','none').
legal_moment_part_of_agreement('c134_2025_lm_0002','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0002','right_to_action','c134_2025_customer','audit_contract_execution').
document_unit_parent('c134_2025_norm_0003','c134_2025_main_00121').
contract_provenance('c134_2025_norm_0003','doc_ocs_134_2025',paragraphs([121])).
contract_provenance_page('c134_2025_norm_0003','doc_ocs_134_2025',pages([16])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c134_2025_norm_0003','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0003','duty_to_act','c134_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c134_2025_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c134_2025_lm_0003','duty_to_act').
instance_of('c134_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0003','c134_2025_norm_0003').
legal_moment_bearer('c134_2025_lm_0003','c134_2025_provider').
legal_moment_action('c134_2025_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c134_2025_lm_0003','none').
legal_moment_part_of_agreement('c134_2025_lm_0003','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0003','duty_to_act','c134_2025_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c134_2025_norm_0004','c134_2025_main_00100').
contract_provenance('c134_2025_norm_0004','doc_ocs_134_2025',paragraphs([100])).
contract_provenance_page('c134_2025_norm_0004','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c134_2025_norm_0004','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0004','duty_to_act','c134_2025_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c134_2025_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c134_2025_lm_0004','duty_to_act').
instance_of('c134_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0004','c134_2025_norm_0004').
legal_moment_bearer('c134_2025_lm_0004','c134_2025_provider').
legal_moment_action('c134_2025_lm_0004','return_customer_resources').
legal_moment_condition('c134_2025_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c134_2025_lm_0004','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0005','c134_2025_main_00100').
contract_provenance('c134_2025_norm_0005','doc_ocs_134_2025',paragraphs([100])).
contract_provenance_page('c134_2025_norm_0005','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c134_2025_norm_0005','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0005','duty_to_act','c134_2025_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c134_2025_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c134_2025_lm_0005','duty_to_act').
instance_of('c134_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0005','c134_2025_norm_0005').
legal_moment_bearer('c134_2025_lm_0005','c134_2025_provider').
legal_moment_action('c134_2025_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c134_2025_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c134_2025_lm_0005','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0006','c134_2025_main_00100').
contract_provenance('c134_2025_norm_0006','doc_ocs_134_2025',paragraphs([100])).
contract_provenance_page('c134_2025_norm_0006','doc_ocs_134_2025',pages([13])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c134_2025_norm_0006','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0006','duty_to_act','c134_2025_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c134_2025_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c134_2025_lm_0006','duty_to_act').
instance_of('c134_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0006','c134_2025_norm_0006').
legal_moment_bearer('c134_2025_lm_0006','c134_2025_provider').
legal_moment_action('c134_2025_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c134_2025_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c134_2025_lm_0006','contrato_ocs_134_2025').
annex_source_unit('doc_ocs_134_2025',4,'clausula_primeira',[71],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_134_2025',4,'clausula_primeira','c134_2025_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c134_2025_norm_0007','doc_ocs_134_2025',4,'clausula_primeira',[71]).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS 134/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c134_2025_norm_0007','contrato_ocs_134_2025').
annex_legal_relation('c134_2025_norm_0007','duty_to_act','c134_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c134_2025_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c134_2025_lm_0007','duty_to_act').
instance_of('c134_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0007','c134_2025_norm_0007').
legal_moment_bearer('c134_2025_lm_0007','c134_2025_provider').
legal_moment_action('c134_2025_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c134_2025_lm_0007','none').
legal_moment_part_of_agreement('c134_2025_lm_0007','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0007','duty_to_act','c134_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c134_2025_norm_0008','c134_2025_main_00004').
contract_provenance('c134_2025_norm_0008','doc_ocs_134_2025',paragraphs([4])).
contract_provenance_page('c134_2025_norm_0008','doc_ocs_134_2025',pages([2])).
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0008','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de comutadores para rede SAN (Storage Area Network), licenças de software para gerenciamento da solução e a prestação de serviços correlatos, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 002/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c134_2025_norm_0008','contrato_ocs_134_2025').
contract_legal_relation('c134_2025_norm_0008','duty_to_act','c134_2025_provider','supply_it_equipment','none','general').
contract_action_target('c134_2025_norm_0008','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c134_2025_lm_0008','duty_to_act').
instance_of('c134_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0008','c134_2025_norm_0008').
legal_moment_bearer('c134_2025_lm_0008','c134_2025_provider').
legal_moment_action('c134_2025_lm_0008','supply_it_equipment').
legal_moment_condition('c134_2025_lm_0008','none').
legal_moment_part_of_agreement('c134_2025_lm_0008','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0008','duty_to_act','c134_2025_provider','supply_it_equipment').
document_unit_parent('c134_2025_norm_0009','c134_2025_et_00211').
document_unit_parent('c134_2025_norm_0009','c134_2025_et_00212').
document_unit_parent('c134_2025_norm_0009','c134_2025_et_00215').
et_provenance('c134_2025_norm_0009','et_ocs_134_2025',paragraphs([211,212,215])).
et_provenance_page('c134_2025_norm_0009','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_norm_0009','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0009','ET 12.4.1 / ET 12.4.2 / ET 12.7','12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES; 12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES; 12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA;').
clause_of('c134_2025_norm_0009','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0009','duty_to_act','c134_2025_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c134_2025_norm_0009','install_it_equipment_in_customer_datacenters','customer_datacenters').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
instance_of('c134_2025_lm_0009','duty_to_act').
instance_of('c134_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0009','c134_2025_norm_0009').
legal_moment_bearer('c134_2025_lm_0009','c134_2025_provider').
legal_moment_action('c134_2025_lm_0009','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c134_2025_lm_0009','none').
legal_moment_part_of_agreement('c134_2025_lm_0009','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0009','duty_to_act','c134_2025_provider','install_it_equipment_in_customer_datacenters').
document_unit_parent('c134_2025_norm_0010','c134_2025_et_00211').
document_unit_parent('c134_2025_norm_0010','c134_2025_et_00212').
document_unit_parent('c134_2025_norm_0010','c134_2025_et_00215').
et_provenance('c134_2025_norm_0010','et_ocs_134_2025',paragraphs([211,212,215])).
et_provenance_page('c134_2025_norm_0010','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_norm_0010','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0010','ET 12.4.1 / ET 12.4.2 / ET 12.7','12.4.1. Etapa 1 - instalação de todos os equipamentos e componentes da solução no CPD principal do BNDES; 12.4.2. Etapa 2 – instalação de todos os equipamentos e componentes da solução no CPD secundário do BNDES; 12.7. A instalação deverá ser realizada por pessoal técnico especializado da CONTRATADA;').
clause_of('c134_2025_norm_0010','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0010','duty_to_act','c134_2025_provider','allocate_staff_with_it_asset_access_at_bank','none','general').
et_action_target('c134_2025_norm_0010','allocate_staff_with_it_asset_access_at_bank','customer_it_assets').
action_type('allocate_staff_with_it_asset_access_at_bank').
action_label('allocate_staff_with_it_asset_access_at_bank','allocate staff with it asset access at bank').
instance_of('c134_2025_lm_0010','duty_to_act').
instance_of('c134_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0010','c134_2025_norm_0010').
legal_moment_bearer('c134_2025_lm_0010','c134_2025_provider').
legal_moment_action('c134_2025_lm_0010','allocate_staff_with_it_asset_access_at_bank').
legal_moment_condition('c134_2025_lm_0010','none').
legal_moment_part_of_agreement('c134_2025_lm_0010','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0010','duty_to_act','c134_2025_provider','allocate_staff_with_it_asset_access_at_bank').
document_unit_parent('c134_2025_norm_0011','c134_2025_et_00213').
et_provenance('c134_2025_norm_0011','et_ocs_134_2025',paragraphs([213])).
et_provenance_page('c134_2025_norm_0011','et_ocs_134_2025',pages([43])).
et_clause_scope('c134_2025_norm_0011','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0011','ET 12.5','12.5. A instalação deverá contemplar a movimentação dos componentes físicos da solução (equipamentos), desde os locais de armazenamento até os locais definitivos dentro das instalações dos CPDs do BNDES. A CONTRATADA deverá providenciar a proteção adequada para o piso elevado em toda a extensão do deslocamento.').
clause_of('c134_2025_norm_0011','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0011','duty_to_act','c134_2025_provider','move_equipment_to_installation_locations','none','general').
et_action_target('c134_2025_norm_0011','move_equipment_to_installation_locations','customer_san_switches').
action_type('move_equipment_to_installation_locations').
action_label('move_equipment_to_installation_locations','move equipment to installation locations').
instance_of('c134_2025_lm_0011','duty_to_act').
instance_of('c134_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0011','c134_2025_norm_0011').
legal_moment_bearer('c134_2025_lm_0011','c134_2025_provider').
legal_moment_action('c134_2025_lm_0011','move_equipment_to_installation_locations').
legal_moment_condition('c134_2025_lm_0011','none').
legal_moment_part_of_agreement('c134_2025_lm_0011','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0011','duty_to_act','c134_2025_provider','move_equipment_to_installation_locations').
document_unit_parent('c134_2025_norm_0012','c134_2025_et_00232').
et_provenance('c134_2025_norm_0012','et_ocs_134_2025',paragraphs([232])).
et_provenance_page('c134_2025_norm_0012','et_ocs_134_2025',pages([44])).
et_clause_scope('c134_2025_norm_0012','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0012','ET 13.1','13.1. A CONTRATADA deverá executar o Serviço de Migração das configurações dos comutadores SAN atualmente em utilização no BNDES para a nova solução de comutadores SAN. Os equipamentos ligados nos comutadores SAN deverão também serem desconectados dos comutadores SAN em uso atualmente e serem conectados aos novos comutadores SAN.').
clause_of('c134_2025_norm_0012','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0012','duty_to_act','c134_2025_provider','migrate_san_switch_configurations','none','general').
et_action_target('c134_2025_norm_0012','migrate_san_switch_configurations','customer_san_switches').
action_type('migrate_san_switch_configurations').
action_label('migrate_san_switch_configurations','migrate san switch configurations').
instance_of('c134_2025_lm_0012','duty_to_act').
instance_of('c134_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0012','c134_2025_norm_0012').
legal_moment_bearer('c134_2025_lm_0012','c134_2025_provider').
legal_moment_action('c134_2025_lm_0012','migrate_san_switch_configurations').
legal_moment_condition('c134_2025_lm_0012','none').
legal_moment_part_of_agreement('c134_2025_lm_0012','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0012','duty_to_act','c134_2025_provider','migrate_san_switch_configurations').
document_unit_parent('c134_2025_norm_0013','c134_2025_et_00238').
et_provenance('c134_2025_norm_0013','et_ocs_134_2025',paragraphs([238])).
et_provenance_page('c134_2025_norm_0013','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_norm_0013','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0013','ET 13.5.1','13.5.1. Migração das configurações de alias, zones e zoneset ativos nos comutadores SAN atuais;').
clause_of('c134_2025_norm_0013','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0013','duty_to_act','c134_2025_provider','migrate_san_zoning_configurations','none','general').
et_action_target('c134_2025_norm_0013','migrate_san_zoning_configurations','customer_san_switches').
action_type('migrate_san_zoning_configurations').
action_label('migrate_san_zoning_configurations','migrate san zoning configurations').
instance_of('c134_2025_lm_0013','duty_to_act').
instance_of('c134_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0013','c134_2025_norm_0013').
legal_moment_bearer('c134_2025_lm_0013','c134_2025_provider').
legal_moment_action('c134_2025_lm_0013','migrate_san_zoning_configurations').
legal_moment_condition('c134_2025_lm_0013','none').
legal_moment_part_of_agreement('c134_2025_lm_0013','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0013','duty_to_act','c134_2025_provider','migrate_san_zoning_configurations').
document_unit_parent('c134_2025_norm_0014','c134_2025_et_00239').
et_provenance('c134_2025_norm_0014','et_ocs_134_2025',paragraphs([239])).
et_provenance_page('c134_2025_norm_0014','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_norm_0014','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0014','ET 13.5.2','13.5.2. Configuração das portas utilizadas da interconexão entre os datacenters através do DWDM;').
clause_of('c134_2025_norm_0014','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0014','duty_to_act','c134_2025_provider','configure_interdatacenter_network_ports','none','general').
et_action_target('c134_2025_norm_0014','configure_interdatacenter_network_ports','customer_san_network').
action_type('configure_interdatacenter_network_ports').
action_label('configure_interdatacenter_network_ports','configure interdatacenter network ports').
instance_of('c134_2025_lm_0014','duty_to_act').
instance_of('c134_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0014','c134_2025_norm_0014').
legal_moment_bearer('c134_2025_lm_0014','c134_2025_provider').
legal_moment_action('c134_2025_lm_0014','configure_interdatacenter_network_ports').
legal_moment_condition('c134_2025_lm_0014','none').
legal_moment_part_of_agreement('c134_2025_lm_0014','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0014','duty_to_act','c134_2025_provider','configure_interdatacenter_network_ports').
document_unit_parent('c134_2025_norm_0015','c134_2025_et_00241').
et_provenance('c134_2025_norm_0015','et_ocs_134_2025',paragraphs([241])).
et_provenance_page('c134_2025_norm_0015','et_ocs_134_2025',pages([45])).
et_clause_scope('c134_2025_norm_0015','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0015','ET 13.5.4','13.5.4. Desconexão dos equipamentos ligados nos comutadores SAN em uso atualmente e conexão aos novos comutadores SAN;').
clause_of('c134_2025_norm_0015','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0015','duty_to_act','c134_2025_provider','reconnect_existing_equipment_to_new_san_switches','none','general').
et_action_target('c134_2025_norm_0015','reconnect_existing_equipment_to_new_san_switches','customer_san_switches').
action_type('reconnect_existing_equipment_to_new_san_switches').
action_label('reconnect_existing_equipment_to_new_san_switches','reconnect existing equipment to new san switches').
instance_of('c134_2025_lm_0015','duty_to_act').
instance_of('c134_2025_lm_0015','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0015','c134_2025_norm_0015').
legal_moment_bearer('c134_2025_lm_0015','c134_2025_provider').
legal_moment_action('c134_2025_lm_0015','reconnect_existing_equipment_to_new_san_switches').
legal_moment_condition('c134_2025_lm_0015','none').
legal_moment_part_of_agreement('c134_2025_lm_0015','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0015','duty_to_act','c134_2025_provider','reconnect_existing_equipment_to_new_san_switches').
document_unit_parent('c134_2025_norm_0016','c134_2025_et_00269').
et_provenance('c134_2025_norm_0016','et_ocs_134_2025',paragraphs([269])).
et_provenance_page('c134_2025_norm_0016','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_norm_0016','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0016','ET 15.1','15.1. A prestação do serviço de assistência técnica abrangerá todos os componentes, de software e de hardware, fornecidos como parte da solução de comutadores SAN.').
clause_of('c134_2025_norm_0016','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0016','duty_to_act','c134_2025_provider','provide_technical_assistance','none','general').
et_action_target('c134_2025_norm_0016','provide_technical_assistance','customer_it_equipment').
action_type('provide_technical_assistance').
action_label('provide_technical_assistance','provide technical assistance').
instance_of('c134_2025_lm_0016','duty_to_act').
instance_of('c134_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0016','c134_2025_norm_0016').
legal_moment_bearer('c134_2025_lm_0016','c134_2025_provider').
legal_moment_action('c134_2025_lm_0016','provide_technical_assistance').
legal_moment_condition('c134_2025_lm_0016','none').
legal_moment_part_of_agreement('c134_2025_lm_0016','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0016','duty_to_act','c134_2025_provider','provide_technical_assistance').
document_unit_parent('c134_2025_norm_0017','c134_2025_et_00272').
et_provenance('c134_2025_norm_0017','et_ocs_134_2025',paragraphs([272])).
et_provenance_page('c134_2025_norm_0017','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_norm_0017','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0017','ET 15.2.2','15.2.2. Disponibilizar e instalar todas as atualizações, correções (patches) e novas versões de todos os firmwares que integrem a solução de comutadores SAN ou outros softwares que somente possam ser instalados pelo fabricante;').
clause_of('c134_2025_norm_0017','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0017','duty_to_act','c134_2025_provider','provide_and_install_firmware_updates','none','general').
et_action_target('c134_2025_norm_0017','provide_and_install_firmware_updates','customer_san_firmware').
action_type('provide_and_install_firmware_updates').
action_label('provide_and_install_firmware_updates','provide and install firmware updates').
instance_of('c134_2025_lm_0017','duty_to_act').
instance_of('c134_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0017','c134_2025_norm_0017').
legal_moment_bearer('c134_2025_lm_0017','c134_2025_provider').
legal_moment_action('c134_2025_lm_0017','provide_and_install_firmware_updates').
legal_moment_condition('c134_2025_lm_0017','none').
legal_moment_part_of_agreement('c134_2025_lm_0017','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0017','duty_to_act','c134_2025_provider','provide_and_install_firmware_updates').
document_unit_parent('c134_2025_norm_0018','c134_2025_et_00273').
et_provenance('c134_2025_norm_0018','et_ocs_134_2025',paragraphs([273])).
et_provenance_page('c134_2025_norm_0018','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_norm_0018','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0018','ET 15.2.3','15.2.3. Disponibilizar todas as atualizações, correções (patches) e novas versões de todos os softwares que integrem a solução de comutadores SAN e que não são abrangidos pelo item 15.2.2;').
clause_of('c134_2025_norm_0018','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0018','duty_to_act','c134_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c134_2025_norm_0018','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c134_2025_lm_0018','duty_to_act').
instance_of('c134_2025_lm_0018','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0018','c134_2025_norm_0018').
legal_moment_bearer('c134_2025_lm_0018','c134_2025_provider').
legal_moment_action('c134_2025_lm_0018','provide_software_updates_and_support').
legal_moment_condition('c134_2025_lm_0018','none').
legal_moment_part_of_agreement('c134_2025_lm_0018','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0018','duty_to_act','c134_2025_provider','provide_software_updates_and_support').
document_unit_parent('c134_2025_norm_0019','c134_2025_et_00274').
et_provenance('c134_2025_norm_0019','et_ocs_134_2025',paragraphs([274])).
et_provenance_page('c134_2025_norm_0019','et_ocs_134_2025',pages([47])).
et_clause_scope('c134_2025_norm_0019','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0019','ET 15.2.4','15.2.4. Instalar os softwares abrangidos no item 15.2.3 caso o BNDES não consiga realizar tal instalação;').
clause_of('c134_2025_norm_0019','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0019','duty_to_act','c134_2025_provider','install_san_software','if_bndes_cannot_install','general').
et_action_target('c134_2025_norm_0019','install_san_software','customer_san_software').
action_type('install_san_software').
action_label('install_san_software','install san software').
instance_of('c134_2025_lm_0019','duty_to_act').
instance_of('c134_2025_lm_0019','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0019','c134_2025_norm_0019').
legal_moment_bearer('c134_2025_lm_0019','c134_2025_provider').
legal_moment_action('c134_2025_lm_0019','install_san_software').
legal_moment_condition('c134_2025_lm_0019','if_bndes_cannot_install').
legal_moment_part_of_agreement('c134_2025_lm_0019','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0020','c134_2025_et_00289').
et_provenance('c134_2025_norm_0020','et_ocs_134_2025',paragraphs([289])).
et_provenance_page('c134_2025_norm_0020','et_ocs_134_2025',pages([48])).
et_clause_scope('c134_2025_norm_0020','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0020','ET 15.8','15.8. O serviço de assistência técnica deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do máximo prazo estipulado no nível mínimo de serviço na seção 16, a qualquer hora do dia.').
clause_of('c134_2025_norm_0020','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0020','duty_to_act','c134_2025_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c134_2025_norm_0020','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c134_2025_lm_0020','duty_to_act').
instance_of('c134_2025_lm_0020','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0020','c134_2025_norm_0020').
legal_moment_bearer('c134_2025_lm_0020','c134_2025_provider').
legal_moment_action('c134_2025_lm_0020','make_technician_available_for_on_site_support').
legal_moment_condition('c134_2025_lm_0020','none').
legal_moment_part_of_agreement('c134_2025_lm_0020','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0020','duty_to_act','c134_2025_provider','make_technician_available_for_on_site_support').
document_unit_parent('c134_2025_norm_0021','c134_2025_et_00295').
et_provenance('c134_2025_norm_0021','et_ocs_134_2025',paragraphs([295])).
et_provenance_page('c134_2025_norm_0021','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_norm_0021','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0021','ET 15.10','15.10. Mediante solicitação do BNDES, ao final do contrato, a CONTRATADA deverá realizar a remoção definitiva dos dados e configurações dos comutadores SAN de forma a permitir que eles sejam desativados sem pôr em risco a confidencialidade dos dados, de acordo com os procedimentos recomendados do fabricante da solução, incluindo a geração de relatório que comprove a execução do procedimento que será submetido à avaliação da equipe técnica do BNDES.').
clause_of('c134_2025_norm_0021','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0021','duty_to_act','c134_2025_provider','permanently_erase_san_switch_data_and_configurations_and_provide_report','at_contract_end_and_bndes_request','general').
et_action_target('c134_2025_norm_0021','permanently_erase_san_switch_data_and_configurations_and_provide_report','customer_san_switch_data_and_configurations').
action_type('permanently_erase_san_switch_data_and_configurations_and_provide_report').
action_label('permanently_erase_san_switch_data_and_configurations_and_provide_report','permanently erase san switch data and configurations and provide report').
instance_of('c134_2025_lm_0021','duty_to_act').
instance_of('c134_2025_lm_0021','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0021','c134_2025_norm_0021').
legal_moment_bearer('c134_2025_lm_0021','c134_2025_provider').
legal_moment_action('c134_2025_lm_0021','permanently_erase_san_switch_data_and_configurations_and_provide_report').
legal_moment_condition('c134_2025_lm_0021','at_contract_end_and_bndes_request').
legal_moment_part_of_agreement('c134_2025_lm_0021','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0022','c134_2025_et_00310').
et_provenance('c134_2025_norm_0022','et_ocs_134_2025',paragraphs([310])).
et_provenance_page('c134_2025_norm_0022','et_ocs_134_2025',pages([49])).
et_clause_scope('c134_2025_norm_0022','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0022','ET 15.18','15.18. A CONTRATADA será responsável pela atualização do software de gerenciamento e call home, durante o prazo de vigência do contrato.').
clause_of('c134_2025_norm_0022','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0022','duty_to_act','c134_2025_provider','update_management_and_call_home_software','none','general').
et_action_target('c134_2025_norm_0022','update_management_and_call_home_software','management_and_call_home_software').
action_type('update_management_and_call_home_software').
action_label('update_management_and_call_home_software','update management and call home software').
instance_of('c134_2025_lm_0022','duty_to_act').
instance_of('c134_2025_lm_0022','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0022','c134_2025_norm_0022').
legal_moment_bearer('c134_2025_lm_0022','c134_2025_provider').
legal_moment_action('c134_2025_lm_0022','update_management_and_call_home_software').
legal_moment_condition('c134_2025_lm_0022','none').
legal_moment_part_of_agreement('c134_2025_lm_0022','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0022','duty_to_act','c134_2025_provider','update_management_and_call_home_software').
document_unit_parent('c134_2025_norm_0023','c134_2025_et_00311').
document_unit_parent('c134_2025_norm_0023','c134_2025_et_00312').
et_provenance('c134_2025_norm_0023','et_ocs_134_2025',paragraphs([311,312])).
et_provenance_page('c134_2025_norm_0023','et_ocs_134_2025',pages([49,50])).
et_clause_scope('c134_2025_norm_0023','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0023','ET 15.19 / ET 15.19.1','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento: 15.19.1. operacionalização da atualização do Sistema Operacional (aplicação de “patches”) e dos demais softwares instalados.').
clause_of('c134_2025_norm_0023','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0023','duty_to_act','c134_2025_provider','apply_operating_system_patches_on_management_servers','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c134_2025_norm_0023','apply_operating_system_patches_on_management_servers','customer_management_servers').
action_type('apply_operating_system_patches_on_management_servers').
action_label('apply_operating_system_patches_on_management_servers','apply operating system patches on management servers').
instance_of('c134_2025_lm_0023','duty_to_act').
instance_of('c134_2025_lm_0023','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0023','c134_2025_norm_0023').
legal_moment_bearer('c134_2025_lm_0023','c134_2025_provider').
legal_moment_action('c134_2025_lm_0023','apply_operating_system_patches_on_management_servers').
legal_moment_condition('c134_2025_lm_0023','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c134_2025_lm_0023','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0024','c134_2025_et_00311').
document_unit_parent('c134_2025_norm_0024','c134_2025_et_00313').
et_provenance('c134_2025_norm_0024','et_ocs_134_2025',paragraphs([311,313])).
et_provenance_page('c134_2025_norm_0024','et_ocs_134_2025',pages([49,50])).
et_clause_scope('c134_2025_norm_0024','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0024','ET 15.19 / ET 15.19.2','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento: 15.19.2. verificação e remoção de serviços do Sistema Operacional desnecessários para o call home;').
clause_of('c134_2025_norm_0024','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0024','duty_to_act','c134_2025_provider','check_and_remove_unneeded_operating_system_services','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c134_2025_norm_0024','check_and_remove_unneeded_operating_system_services','customer_management_servers').
action_type('check_and_remove_unneeded_operating_system_services').
action_label('check_and_remove_unneeded_operating_system_services','check and remove unneeded operating system services').
instance_of('c134_2025_lm_0024','duty_to_act').
instance_of('c134_2025_lm_0024','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0024','c134_2025_norm_0024').
legal_moment_bearer('c134_2025_lm_0024','c134_2025_provider').
legal_moment_action('c134_2025_lm_0024','check_and_remove_unneeded_operating_system_services').
legal_moment_condition('c134_2025_lm_0024','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c134_2025_lm_0024','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0025','c134_2025_et_00311').
document_unit_parent('c134_2025_norm_0025','c134_2025_et_00314').
et_provenance('c134_2025_norm_0025','et_ocs_134_2025',paragraphs([311,314])).
et_provenance_page('c134_2025_norm_0025','et_ocs_134_2025',pages([49,50])).
et_clause_scope('c134_2025_norm_0025','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0025','ET 15.19 / ET 15.19.3','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento: 15.19.3. verificação e remoção de usuários do Sistema Operacional desnecessários para o call home;').
clause_of('c134_2025_norm_0025','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0025','duty_to_act','c134_2025_provider','check_and_remove_unneeded_operating_system_users','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c134_2025_norm_0025','check_and_remove_unneeded_operating_system_users','customer_management_servers').
action_type('check_and_remove_unneeded_operating_system_users').
action_label('check_and_remove_unneeded_operating_system_users','check and remove unneeded operating system users').
instance_of('c134_2025_lm_0025','duty_to_act').
instance_of('c134_2025_lm_0025','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0025','c134_2025_norm_0025').
legal_moment_bearer('c134_2025_lm_0025','c134_2025_provider').
legal_moment_action('c134_2025_lm_0025','check_and_remove_unneeded_operating_system_users').
legal_moment_condition('c134_2025_lm_0025','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c134_2025_lm_0025','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0026','c134_2025_et_00311').
document_unit_parent('c134_2025_norm_0026','c134_2025_et_00315').
et_provenance('c134_2025_norm_0026','et_ocs_134_2025',paragraphs([311,315])).
et_provenance_page('c134_2025_norm_0026','et_ocs_134_2025',pages([49,50])).
et_clause_scope('c134_2025_norm_0026','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0026','ET 15.19 / ET 15.19.4','15.19. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedência mínima de cinco dias úteis, as seguintes ações nos servidores em que são executados os softwares de gerenciamento: 15.19.4. configuração, sob supervisão do BNDES, de todos os recursos de segurança oferecidos pelo software de call home para auxílio na proteção da confidencialidade, integridade e disponibilidade do serviço;').
clause_of('c134_2025_norm_0026','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0026','duty_to_act','c134_2025_provider','configure_call_home_security_resources','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c134_2025_norm_0026','configure_call_home_security_resources','customer_management_servers').
action_type('configure_call_home_security_resources').
action_label('configure_call_home_security_resources','configure call home security resources').
instance_of('c134_2025_lm_0026','duty_to_act').
instance_of('c134_2025_lm_0026','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0026','c134_2025_norm_0026').
legal_moment_bearer('c134_2025_lm_0026','c134_2025_provider').
legal_moment_action('c134_2025_lm_0026','configure_call_home_security_resources').
legal_moment_condition('c134_2025_lm_0026','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c134_2025_lm_0026','contrato_ocs_134_2025').
document_unit_parent('c134_2025_norm_0027','c134_2025_et_00319').
et_provenance('c134_2025_norm_0027','et_ocs_134_2025',paragraphs([319])).
et_provenance_page('c134_2025_norm_0027','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_norm_0027','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0027','ET 15.22','15.22. O BNDES poderá, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuração e uso indevido do mesmo. A CONTRATADA deverá corrigir as falhas indicadas.').
clause_of('c134_2025_norm_0027','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0027','right_to_action','c134_2025_customer','audit_service_provider','none','general').
et_action_target('c134_2025_norm_0027','audit_service_provider','management_computer_and_call_home_system').
action_type('audit_service_provider').
action_label('audit_service_provider','audit service provider').
instance_of('c134_2025_lm_0027','right_to_action').
instance_of('c134_2025_lm_0027','sc_entitlement').
legal_moment_source('c134_2025_lm_0027','c134_2025_norm_0027').
legal_moment_bearer('c134_2025_lm_0027','c134_2025_customer').
legal_moment_action('c134_2025_lm_0027','audit_service_provider').
legal_moment_condition('c134_2025_lm_0027','none').
legal_moment_part_of_agreement('c134_2025_lm_0027','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0027','right_to_action','c134_2025_customer','audit_service_provider').
document_unit_parent('c134_2025_norm_0028','c134_2025_et_00323').
et_provenance('c134_2025_norm_0028','et_ocs_134_2025',paragraphs([323])).
et_provenance_page('c134_2025_norm_0028','et_ocs_134_2025',pages([50])).
et_clause_scope('c134_2025_norm_0028','general').
contract_clause('contrato_ocs_134_2025','c134_2025_norm_0028','ET 15.25','15.25. A CONTRATADA deverá fornecer ao BNDES um mecanismo de monitoração remoto do funcionamento do sistema de call home.').
clause_of('c134_2025_norm_0028','contrato_ocs_134_2025').
et_legal_relation('c134_2025_norm_0028','duty_to_act','c134_2025_provider','provide_remote_monitoring_mechanism','none','general').
et_action_target('c134_2025_norm_0028','provide_remote_monitoring_mechanism','call_home_system').
action_type('provide_remote_monitoring_mechanism').
action_label('provide_remote_monitoring_mechanism','provide remote monitoring mechanism').
instance_of('c134_2025_lm_0028','duty_to_act').
instance_of('c134_2025_lm_0028','hsp_burden_or_lack').
legal_moment_source('c134_2025_lm_0028','c134_2025_norm_0028').
legal_moment_bearer('c134_2025_lm_0028','c134_2025_provider').
legal_moment_action('c134_2025_lm_0028','provide_remote_monitoring_mechanism').
legal_moment_condition('c134_2025_lm_0028','none').
legal_moment_part_of_agreement('c134_2025_lm_0028','contrato_ocs_134_2025').
legal_relation_instance('c134_2025_norm_0028','duty_to_act','c134_2025_provider','provide_remote_monitoring_mechanism').
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Possibilidade de período sem cobertura dos serviços contratuais previstos e aplicação de penalidades.','Diligência da empresa contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_134_2025_001','doc_ocs_134_2025',67,107).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Possibilidade de período sem cobertura dos serviços contratuais previstos e orientação técnica.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_134_2025_002','doc_ocs_134_2025',67,108).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Possibilidade de Período sem cobertura dos serviços contratuais previstos.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES.').
contract_risk_allocation_source('risk_134_2025_003','doc_ocs_134_2025',67,109).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('risk_134_2025_004','doc_ocs_134_2025',68,108).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_005','Risco da Atividade Empresarial','Variação da inflação.','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste anual.','BNDES, até o índice de reajuste; Contratada, se acima do índice de reajuste.').
contract_risk_allocation_source('risk_134_2025_005','doc_ocs_134_2025',68,109).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_006','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('risk_134_2025_006','doc_ocs_134_2025',68,113).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_007','Risco da Atividade Empresarial','Elevação de custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada.').
contract_risk_allocation_source('risk_134_2025_007','doc_ocs_134_2025',69,108).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_008','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação do software.','Mapeamento de customizações e planejamento na implementação de melhorias do software.','BNDES.').
contract_risk_allocation_source('risk_134_2025_008','doc_ocs_134_2025',69,109).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_009','Risco Tributário e Fiscal (não tributário)','Responsabilizaçã o do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_134_2025_009','doc_ocs_134_2025',69,114).
contract_risk_allocation('contrato_ocs_134_2025','risk_134_2025_010','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('risk_134_2025_010','doc_ocs_134_2025',70,107).
