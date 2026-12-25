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

% === ABox: OCS 017/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_017_2026','Contrato_OCS_017_2026.pdf','345c017144ec8ebbaed53f74f6b451c44ab38b7119abe8a85474e8c92eeeeaac',50).
fkm_document_for_contract('doc_ocs_017_2026','contrato_ocs_017_2026').
source_page('doc_ocs_017_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 017/2026 CONTRATO SAP Nº 4400006824 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IDEALE TECH LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IDEALE TECH LTDA., com sede na Rua Rio de Janeiro, N° 471, Bairro Centro, Belo Horizonte – MG – CEP 30.160-040, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 31.749.330/0001-08, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 035/2025 - BNDES, autorizado em 05/12/2025, por intermédio da IP ATI/DESET nº 037/2025, de 02/12/2025, conforme previsão orçamentária sob rubricas n° 3101700021 e 3101700040, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de Manutenção e Suporte Técnico dos Produtos da HCLTech que Compõem a Plataforma de Portais do BNDES e do Serviço de Atualização de Versão dos produtos HCLTech utilizados no Site Institucional, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 035/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 23/12/2025, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. 1').
source_page('doc_ocs_017_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor com apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.450.000,0000 (dois milhões, quatrocentos e cinquenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. 2').
source_page('doc_ocs_017_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. 3').
source_page('doc_ocs_017_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e 4').
source_page('doc_ocs_017_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da 5').
source_page('doc_ocs_017_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/12/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias- primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. 6').
source_page('doc_ocs_017_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. 7').
source_page('doc_ocs_017_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 122.500,00 (cento e vinte e dois mil e quinhentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. 8').
source_page('doc_ocs_017_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. 9').
source_page('doc_ocs_017_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. 10').
source_page('doc_ocs_017_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte técnico; e XIV. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público- privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou 11').
source_page('doc_ocs_017_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e 12').
source_page('doc_ocs_017_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a 13').
source_page('doc_ocs_017_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. 14').
source_page('doc_ocs_017_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 15').
source_page('doc_ocs_017_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da equipe de plataforma de aplicações da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. 16').
source_page('doc_ocs_017_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e 17').
source_page('doc_ocs_017_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 18').
source_page('doc_ocs_017_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da 19').
source_page('doc_ocs_017_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 035/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 20').
source_page('doc_ocs_017_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. ___________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES ___________________________________________________________________________ IDEALE TECH LTDA. Testemunhas: ____________________________________ ___________________________________ 21').
source_page('doc_ocs_017_2026',22,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO I - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de Serviço de Manutenção e Suporte Técnico dos Softwares da HCLTech que compõem a Plataforma de Portais do BNDES, por um período de 24 meses, e do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Instituci- onal, conforme as especificações adiante descritas. 1.1.1. Os Part Numbers da fornecedora HCLTech inclusas no Objeto, assim como suas respectivas quantidades anuais, são detalhadas na tabela abaixo: Quantidade Part Number Descrição Unidade Total Anual E02Z1LL HCL Portal Server, S&S Renewal PVU 1.050 E026GLL HCL Web Content Manager, S&S Renewal PVU 1.050 E0E0ZLL HCL Connections for Intranet & Extranet, S&S Renewal PVU 1.000 2. CONDIÇÕES GERAIS 2.1. Define-se “Serviço de Manutenção e Suporte Técnico” (também referenciado nesse documento como “subscrição do serviço de manutenção e suporte” ou, simplesmente, “subscrição”) como o modelo de comercialização de serviço oferecido pela fabricante (Software Subscription & Support Renewal – S&S), padronizado e identificado por part numbers, e entregue pela CONTRATADA, que inclui o serviço de suporte técnico da fabricante e acesso a atualizações e novas versões dos softwares relacionados, com novas funcionalidades, versões de manutenção e correções (patches), por períodos padronizados de 12 meses. 2.2. O BNDES manterá o direito de uso e de suporte técnico oferecido pela fabricante a todos os softwares relacionados durante o período de vigência das subscrições con- tratadas. 2.3. Caso a fabricante modifique a descrição, identificadores, ou qualquer característica dos produtos abrangidos pelas subscrições especificadas neste documento, é de res- ponsabilidade da CONTRATADA fornecer ao BNDES, sem custos adicionais, licenças ou subscrições equivalentes ou superiores. 2.3.1. Essas eventuais novas subscrições devem assegurar integralmente o acesso, utili- zação e suporte aos produtos contratados, em quantidades e capacidades iguais ou superiores às existentes na data de assinatura do CONTRATO. Elaborado por: Revisado por: 22 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',23,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 2.4. Será de responsabilidade da CONTRATADA: 2.4.1. Atender a todos os requisitos técnicos, legais e de prazos descritos por este docu- mento; 2.4.2. O acompanhamento e garantia do atendimento dos chamados abertos pelo BNDES, dentro dos prazos estabelecidos no Item 3.1.7, mesmo que eles sejam atendidos pela fabricante HCLTech, podendo sofrer ajustes de pagamento e/ou pe- nalidades caso contrário, conforme listado nos Itens 9 e 10; 2.4.3. O gerenciamento do projeto associado ao acompanhamento das atividades e da execução do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES; 2.4.4. Solicitar à fabricante a emissão, em nome do BNDES, das subscrições acompa- nhadas das correspondentes Provas de Titularidades, conforme descrito no Item 1.1.1, dentro dos prazos e respectivas vigências, a fim de evitar eventuais interrup- ções dos serviços ou questões legais com a fabricante. 2.4.5. Todos os custos de mão de obra, tributos e serviços necessários para execução do CONTRATO. 2.5. A CONTRATADA deverá designar um preposto perante o BNDES para o tratamento de qualquer assunto relativo à execução do objeto contratado. 2.6. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do CONTRATO. 2.7. O BNDES poderá, a qualquer momento, realizar diligências complementares para a verificação das informações, documentos e artefatos enviados pela CONTRATADA, assim como para comprovação de que qualquer item relacionado ao Objeto entregue atende a todos os requisitos técnicos descritos por este documento. 2.8. O BNDES poderá solicitar reuniões periódicas com o preposto e/ou gerente de projeto com a finalidade de tratar questões referentes ao CONTRATO. 2.9. Todos os materiais e documentações passíveis de serem entregues ao BNDES deve- rão ser entregues no formato digital (não impresso), a fim de mitigar impactos ambien- tais, conforme disposto na Política de Compras Sustentáveis do Sistema BNDES. Elaborado por: Revisado por: 23 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',24,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 3. DETALHAMENTO DO OBJETO 3.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO 3.1.1. O Serviço de Manutenção e Suporte Técnico envolverá todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.1.1, durante a vigência do contrato. A constar como exemplos: 3.1.1.1. Resolução de problemas e esclarecimentos a dúvidas relativas à utilização, con- figuração e melhores práticas para uso das funcionalidades da solução; 3.1.1.2. Resolução de problemas de desempenho da solução; 3.1.1.3. Resolução de problemas da solução que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funci- onalidades; 3.1.1.4. Disponibilização de documentos técnicos da fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas; 3.1.1.5. Acesso às novas versões, atualizações e correções dos produtos HCLTech da solução, assim como suporte na implantação, caso solicitado. 3.1.2. O Serviço de Manutenção e Suporte Técnico será acionado através da abertura de chamados via site Web ou correio eletrônico (e-mail). 3.1.3. A CONTRATADA deverá disponibilizar um sistema web, número telefônico e en- dereço de correio eletrônico (e-mail) para acionamento do Serviço de Manutenção e Suporte Técnico, que deverá estar disponível 24 horas por dia, 7 dias por semana, inclusive feriados. 3.1.3.1. Serão aceitas indisponibilidades programadas desde que a CONTRATADA as informe previamente ao BNDES, com antecedência mínima de 24 horas, e que ofereça alternativas para a abertura de chamados. 3.1.3.2. A CONTRATADA poderá utilizar as ferramentas de abertura e gestão de cha- mados disponibilizadas pela fabricante, desde que: 3.1.3.2.1. Seja ela notificada e acompanhe o andamento de todos os chamados aber- tos pelo BNDES; 3.1.3.2.2. Informe, adicionalmente, seus contatos para que o BNDES possa escalar eventuais situações em que chamados não estejam atendendo aos Níveis Elaborado por: Revisado por: 24 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',25,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET de Serviço definidos (Item 3.1.7); 3.1.3.2.3. Esteja ciente que o não cumprimento dos Níveis de Serviços estabelecidos pelo Item 3.1.7 serão de sua total responsabilidade e passíveis de ajustes de pagamento e/ou penalidades prevista pelo Item 9. 3.1.4. O Serviço de Manutenção e Suporte Técnico deverá ser prestado no idioma portu- guês do Brasil, preferencialmente, ou no idioma inglês. 3.1.5. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar necessários durante a vigência do contrato. 3.1.6. Os chamados de suporte técnico abertos serão classificados em Níveis de Severi- dade pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios definidos na tabela do Item 3.1.7. 3.1.7. A tabela abaixo indica os Níveis de Severidade, o escopo de suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade atendimento O funcionamento, no ambiente de produção, de qualquer um dos produ- Severidade 1 tos listados no Item 1.1.1 está impossibilitado ou severamente prejudi- 2 horas corridas cado. Severidade 2 O funcionamento, no ambiente de produção, de qualquer um dos produ- 4 horas úteis tos listados no Item 1.1.1 está severamente degradado ou limitado. O funcionamento, em qualquer ambiente, de qualquer um dos produtos listados no Item 1.1.1 está prejudicado ou apresenta degradação signifi- Severidade 3 cativa de desempenho; 8 horas úteis ou o funcionamento, em qualquer ambiente, de qualquer um dos produtos encontra-se funcionando com a implementação de uma solução de con- torno. Severidade 4 O BNDES requer informações, melhorias ou esclarecimentos relativos à 16 horas úteis documentação sem impacto imediato aos sistemas relacionados. 3.1.8. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados. 3.1.9. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados. 3.1.10. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados encerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura. 3.1.10.1. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções Elaborado por: Revisado por: 25 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',26,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRATADA. 3.1.10.2. Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES poderá a seu critério validar as justificativas da CONTRATADA com o fabricante. 3.1.11. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. 3.1.11.1. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e manutenção; 3.1.11.2. A comunicação do BNDES com esse profissional será realizada obrigatoria- mente em português do Brasil. 3.1.12. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.1.1 deverão ser cor- rigidos pela CONTRATADA, sem ônus adicionais para o BNDES. 3.1.13. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.1.1, bem como a todo patch e hot fix que forem lançados. 3.1.14. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet. 3.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL 3.2.1. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES constitui-se de todas as atividades relacionadas à atualiza- ção de versão das instâncias de HCL Portal Server e HCL Web Content Manager (e de quaisquer subcomponentes dos produtos) que compõem o Portal Institucional do BNDES1, desde o planejamento inicial das atividades até a sua completa imple- mentação e validação. 3.2.1.1. A descrição técnica da arquitetura, customizações e formas de uso do Portal Institucional do BNDES estão descritas no Anexo I a este documento. 3.2.2. O serviço poderá ser prestado presencialmente – na sede do BNDES no Rio de 1 https://www.bndes.gov.br/ Elaborado por: Revisado por: 26 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',27,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Janeiro – ou remotamente. 3.2.2.1. Caso a CONTRATADA opte por prestar os serviços de forma remota deverá atender a todos os regulamentos de segurança e políticas de acesso remoto ao ambiente interno do BNDES; 3.2.2.2. Caso seja identificada a necessidade, pela natureza de alguma atividade relaci- onada aos serviços prestados, ou verificado algum impacto negativo importante na prestação desses serviços, unicamente por estarem sendo prestados de ma- neira remota, o BNDES poderá solicitar que essas atividades sejam executadas presencialmente. 3.2.3. Toda documentação gerada durante a execução do Serviço de Atualização de Ver- são dos produtos HCLTech utilizados pelo Site Institucional do BNDES será de pro- priedade do BNDES e, portanto, sujeitas as suas regras de segurança da informa- ção. 3.2.4. Fará parte do serviço: 3.2.4.1. Planejamento e definição de cronograma de atividades detalhado; 3.2.4.2. Atualização de todos os componentes da solução atualmente disponíveis nas instâncias do HCL Portal Server e HCL Web Content Manager do BNDES para as versões mais recentes disponibilizadas pela fabricante; 3.2.4.3. Atualização ou migração dos componentes para a versão mais recente do Red Hat Enterprise Linux (RHEL), disponibilizado pela fabricante; 3.2.4.3.1. O BNDES irá disponibilizar as licenças RHEL necessárias; 3.2.4.3.2. O BNDES realizará a atualização do sistema operacional, conforme requisi- tos do produto, a ser indicado pela CONTRATADA; 3.2.4.3.3. Atualmente, o HCL Portal Server e HCL Web Content Manager estão em execução no RHEL 7. 3.2.4.4. Eventuais ajustes nas aplicações no Portal em decorrência de incompatibilidade de versões; 3.2.4.4.1. O código fonte de todas as aplicações está sob controle do BNDES, que auxiliará nessas atividades; 3.2.4.5. Eventuais ajustes necessários ao bom funcionamento do Site Institucional do Elaborado por: Revisado por: 27 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',28,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET BNDES, em especial, em relação a desempenho (performance tuning) e confi- guração de cache e stateless friendly URLs. 3.2.5. Não fará parte deste serviço: 3.2.5.1. Implementar nas aplicações atualmente disponíveis no Portal novas funcionali- dades ou realizar modificações visuais no Site Institucional do BNDES que não sejam as necessárias para manter a mesma experiência atual para o público do sistema, mas na versão atualizada do produto; 3.2.5.2. Alteração na arquitetura do HCL Portal Server ou HCL Web Content Manager, a não ser que seja exigido pelas versões mais recentes do produto. 3.2.6. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES iniciará em até 10 dias úteis após a solicitação formal a ser realizada pelo Gestor do Contrato. 3.2.6.1. Dentro desse período deverão ser apresentados os Termos de Confidenciali- dade de todos os profissionais que participarão da execução do serviço, con- forme modelos anexados ao Edital; 3.2.7. O gerenciamento do projeto e coordenação de todas as atividades relacionadas a prestação deste serviço será de responsabilidade da CONTRATADA. 3.2.8. O início deste serviço será marcado por uma Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas, bem como, discutidos e esclarecidos todos os questionamentos técnicos para execução do pro- jeto; 3.2.9. A CONTRATADA deverá apresentar, em até 20 dias úteis, contados a partir da Reunião de Abertura do Projeto, um Plano de Atualização contendo o cronograma com todas as etapas e prazos. 3.2.9.1. O Plano de Atualização deverá ser validado pelo BNDES; 3.2.9.2. Caso seja identificada a necessidade de ajustes, a CONTRATADA terá até 5 dias úteis para realizar todas as correções. 3.2.10. Após o aceite do Plano de Atualização pelo BNDES, a CONTRATADA terá o prazo máximo de 120 dias úteis para finalizar o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES. Elaborado por: Revisado por: 28 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',29,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 3.2.11. Todas as atividades relacionadas a este serviço deverão ocorrer em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dia não útil, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES. 3.2.12. Todo o processo de implantação deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da plata- forma contratada durante a implantação e configuração. 3.2.13. As atividades deverão seguir, quando necessário, todos os procedimentos internos do BNDES, incluindo os processos de registro e aprovação de mudanças, libera- ções e tratamento de incidentes. 3.2.14. Os erros e problemas que ocorrerem durante a execução deste serviço deverão ser tratados e resolvidos pela CONTRATADA. 3.2.15. Finalizadas as atividades relacionadas ao serviço, será emitido pelo BNDES, em até 5 dias úteis, o respectivo Termo de Recebimento Definitivo, autorizando o fatu- ramento do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES. 4. RECEBIMENTO E CONDIÇÕES PARA PAGAMENTO 4.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO 4.1.1. O pagamento referente ao Serviço de Manutenção e Suporte Técnico será efetuado em parcelas anuais, de forma antecipada ao início da prestação de serviços, mas somente após a emissão do certificado de Prova de Titularidade (Proof of Entitle- ment) emitida pela HCLTech em nome do BNDES. 4.1.1.1. O pagamento do Serviço de Manutenção e Suporte Técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual. 4.1.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 4.1.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas Elaborado por: Revisado por: 29 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',30,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRA- TADA emitir novo documento de cobrança com nova data para pagamento, respei- tando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 4.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL 4.2.1. Após a emissão do Termo de Recebimento Definitivo relativo ao Serviço de Atuali- zação de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, pela Comissão de Recebimento, poderá ser criado o respectivo pedido de pagamento pela CONTRATADA, que será submetido ao Gestor do Contrato, res- ponsável por sua autorização. 4.2.2. Aplica-se, também, ao pagamento referente a este serviço os Itens 4.1.2 e 4.1.3. 5. PRAZOS CONTRATUAIS 5.1. A vigência do contrato se iniciará na data da sua assinatura ou em 23/12/2025, o que ocorrer por último, e se encerrará após decorridos 24 meses da data de emissão, em nome do BNDES, das primeiras Provas de Titularidade referentes aos part numbers listados no Item 1.1.1 prorrogável por até 60 meses. 6. REAJUSTE 6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. 6.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 7.1. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico. Elaborado por: Revisado por: 30 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',31,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 7.2. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante. 8. GARANTIA CONTRATUAL 8.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a es- colher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual. 9. AJUSTES DE PAGAMENTO 9.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o Serviço de Ma- nutenção e Suporte Técnico, previsto no Item 3.1.7, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto de 0,1% (um décimo por cento), para cada hora de atraso no início do atendimento, na fatura anual do Serviço de Manutenção e Su- porte Técnico, calculado sobre seu valor. 9.2. Em caso de frações de hora, os descontos estabelecidos no Item 9.1 serão calculados proporcionalmente. 9.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 9.4. Os descontos serão efetuados na fatura anual correspondente à competência imedia- tamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade. 9.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 10. 9.6. Para o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, será aplicado um desconto de 1% no valor total do serviço, a cada dia de atraso, considerando os Itens 3.2.9 e 3.2.10. Elaborado por: Revisado por: 31 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',32,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 10. PENALIDADES 10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justifi- cado, a CONTRATADA ficará sujeita às seguintes penalidades: 10.1.1. Advertência; 10.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de ser- viço no último ano de vigência do contrato, conforme previsto na Seção 9; 10.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites pre- vistos para descontos; 10.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração; 10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração. 10.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual. 11. VALOR ESTIMADO DA CONTRATAÇÃO 11.1. Após pesquisa de mercado, foram apurados valores unitários e global estimados, con- forme tabela a seguir: Serviço de Manutenção e Suporte Técnico Part Preço Unitário Preço Total Descrição Quant. Number (Anual) (2 anos) E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 210,57 R$ 442.197,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 148,70 R$ 312.270,00 E0E0ZLL HCL Connections For Intranet & Extranet, S&S Renewal 1.000 R$ 871,80 R$ 1.743.600,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Quant. Preço Total Serviço de Atualização do Portal Server 1 R$ 120.000,00 Valor Global R$ 2.618.067,00 Elaborado por: Revisado por: 32 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',33,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 11.2. Serão desclassificadas propostas com valores unitários ou globais superiores aos es- timados ou que contenham valores manifestadamente inexequíveis. 12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA 12.1. A Licitante deverá apresentar: 12.1.1. Planilha de Preços preenchida no modelo disposto no edital, conforme restrições estabelecidas na Seção 11; 12.1.2. Declaração da Licitante de que ela pertence ao quadro de parceiras autorizadas a comercializar o Serviço de Manutenção e Suporte Técnico com o BNDES; 12.1.3. Declaração do Licitante de que não houve registro de oportunidade; 12.2. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a Licitante está autorizada ou qualificada a prestar os serviços. Elaborado por: Revisado por: 33 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',34,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Anexo I – Descrição Técnica do Portal Institucional do BNDES 1. UTILIZAÇÃO 1.1. O Site Institucional é usado para acesso externo por cidadãos, clientes e parceiros do BNDES, com uma média de 2.500.000 requisições por dia, com um desvio padrão de 750.000. Há picos de 300.000 acessos por hora, algumas vezes por semana. 1.2. Os acessos de usuários externos são feitos anonimamente, ou seja, não há autentica- ção para visualização do conteúdo. 1.3. A infraestrutura é on-premise, com aproximadamente 50 usuários registrados para re- alizarem administração, alterações e atualizações de conteúdo. 2. O HCL PORTAL SERVER E HCL WEB CONTENT MANAGER 2.1. A versão instalada atualmente é a IBM WebSphere Portal MultiPlatform 8.5.0.0. 2.2. O pacote IBM WebSphere Portal Extend está instalado com a feature eable.upsell. 2.3. O pacote IBM WebSphere Portal Server está instalado com as features Config Engine, Portal Server Binary e Portal Server Profile. 2.4. Existe apenas um portal virtual em uso, com aproximadamente 463 páginas e 12 por- tlets JSR286. 2.5. Não há portlets que utilizem JSF, Spring ou Web Experience Factory. 2.6. Existem integrações com aplicações SaaS externas, por exemplo para Web Analytics (Google Analytics) e análise de informações (Tableau e Power BI), além de Tag Ma- nager e Youtube. 2.7. A autenticação dos usuários administrativos e gestores de conteúdo é feita através da integração com o Microsoft Active Directory. 2.8. As instâncias HCL Portal Server e HCL Web Content Manager instaladas utilizam o banco de dados Oracle na versão 19c. 2.9. Os servidores estão em máquinas virtuais sobre o VMWare vSphere e rodam hoje em RHEL 7. Elaborado por: Revisado por: 34 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',35,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET 3. WCM 3.1. Aproximadamente 10 bibliotecas WCM são usadas hoje e precisarão ser migradas. 3.2. O conteúdo é atualizado diariamente. 3.3. Existem serviços que utilizam as APIs Java do WCM para leitura e escrita em diretórios de rede, indexação externa dos conteúdos etc. 3.4. Um serviço de busca Solr é usado pela instância, em um servidor separado. 4. AMBIENTES 4.1. Há três ambientes de portal: Desenvolvimento, Homologação e Produção. 4.2. Os ambientes são semelhantes, com apenas um servidor WCM/Portal em Desenvol- vimento, dois em Homologação e três em Produção. 4.3. Há dois conjuntos de servidores web antes do IHS do Portal, o Apache como Proxy Reverso por onde chegam as requisições de usuários e o Nginx com cache de conte- údo. Esses dois servidores não estão no escopo da atualização, mas o IHS do HCL Portal Server/HCL Web Content Manager deve ser atualizado. 4.4. A figura abaixo mostra como está organizado o ambiente de Produção, com um cluster de três servidores do Portal: Elaborado por: Revisado por: 35 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',36,'Classificação: Documento Reservado – Sigilo: Empresarial até a publicação do Edital Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Elaborado por: Revisado por: 36 Carlos Roberto Marques Junior Paulo Alípio Suderio Rodrigues Frederico Henrique Argolo Coordenador de Serviço Analista de Sistemas Gerente ATI/DESET/GPLAT ATI/DESET/GPLAT ATI/DESET/GPLAT Matrícula: 11812-5 Matrícula: 20022-7 Matrícula. 10032-3').
source_page('doc_ocs_017_2026',37,'ANEXO II: PROPOSTA ,8''JX: ''!''$8\\&"#: &] 4.^5N4N^ 6 F&*''U %&''[: "" 6 ,8:,:U$% !"#"$%&$''( "*''%!'' $''#+ !$*% #&,-( ./01230..45444/647 ''&*''8''9:( 8;< 8=> ?@ -<A@=B>C 21/ 6 #@ADB> E F@G> +>B=H>AD@ 6 IJ #'', .4/K4642/ $''!''L:&''( MN/O 3722//241 ''6I%"!( P>BQ@0R<G=ST=?@<G@0=> 8'',8''U''&$%&$'' !''J%!( -:8J'' U%!"I $:I%V &''$: &%#":&%!"*%*''(F8%U"!''"8: ''U$%*: #"W"!( #%U%*: ,8:L"UUX:(*"8''$:8 *'' $" LY&9X: &% U:#"''*%*''( *"8''$:8 *'' $" 8J( //K37.172 #,L( /42071K0K416/2 ''U$%F''!''#"I''&$:U W"&#Y!%*:U Z ''[''#Y9X: #:&$8%$Y%! MI%$8"V5L"!"%!O( I%$8"V 8%VX: U:#"%!( "*''%!'' $''#+ !$*% #&,-( ./01230..45444/647 ''&*''8''9:( 8;< 8=> ?@ -<A@=B>C 21/ 6 #@ADB> E F@G> +>B=H>AD@ 6 IJ #'', .4/K4642/ "#$%&$!''$()!*''+, "! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
source_page('doc_ocs_017_2026',38,'!"#$%&''()*!)*)+,"-)*)."%-/!)0*123456789*:3*#32;<79*:3*=6>?53>789*3*#?19253 -@A><A9 :94 49B5C6234 D$E-3AF G?3 A9H1I3H*6*JK656B92H6 :3 J9256<4 3*6*A9>52656789*:9*#32;<79*:3* /5?6K<L6789*:3*M32489*:94*129:?594*D$E-3AF*?5<K<L6:94 13K9 #<53 &>45<5?A<9>6KN A9>B92H3 64 3413A<B<A67I34 :9 3:<56K*3*43?4 6>3O94P IDENTIFICAÇÃO Razão Social !"#$%#&''#()&%''"$ CNPJ *+,-./,**01000+203 &&&&&&&&&&&&&&&&& 4+.45-600-+ Inscrição Estadual Inscrição Municipal !"#!$"%$#&''''!($ Endereço Completo )*+,)-.,/0,1+20-).,$%!,3024).,506.,7.)-8.240,9:,30;,<''!#''(''$! Telefone(s) 7*+8&/-+-++.0-&75+8/3..++.0- Responsável 9:;<#&=$%!>&'':>$?&@#'': E-mail Responsável "#$%&''()*+,-+.&)*&''+# Serviço de Manutenção e Suporte Técnico Part Quant. Preço Unitário Preço Total 2 anos Descrição Number (a) Anual (b) (2 x a x b) =E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 202,32 R$ 424.872,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 142,87 R$ 300.027,00 HCL Connections For Intranet & Extranet, E0E0ZLL 1.000 R$ 837,55 R$ 1.675.100,00 S&S Renewal Valor Total para 2 anos (c) R$ 2.399.999,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Preço Serviço (d) Serviço de Atualização do Portal Server R$ 50.001,00 Valor Global 2 Contrato (c + d) R$ 2.450.000,00 "#$%&$!''$()!*''+, #! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
source_page('doc_ocs_017_2026',39,'O Licitante IDEALE TECH LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.450.000,00(dois milhões quatrocentos e cinquenta mil reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara também que pertence ao quadro de parceiros ou distribuidores do fabricante para prestação do Serviço de Suporte Técnico e Atualização objeto desta proposta. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante IDEALE TECH LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. Belo Horizonte,30 de dezembro de 2025. JORGE SALIM TOMAZ NETO CPF: 104.876.607-14 RG: 11698378-4 JORGE SALIM Assinado de forma DIRETOR DE TI digital por JORGE TOMAZ SALIM TOMAZ NETO:104876 NETO:10487660714 Dados: 2026.01.05 60714 13:38:12 -03''00'' "#$%&$!''$()!*''+, $! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
source_page('doc_ocs_017_2026',40,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura dos Serviço de Manutenção e Diligência pela Atraso na execução do Suporte Técnico, Contratada na objeto contratual por aplicação de Contratada execução culpa da Contratada. penalidades e contratual. contingenciamento do suporte por equipe interna do BNDES. Período sem cobertura dos Fatos retardadores ou serviços de suporte e impeditivos da execução atualização, do Contrato próprios do Planejamento aplicação de Contratada risco ordinário da empresarial. penalidades e atividade empresarial ou contingenciamento do da execução. suporte por equipe interna do BNDES. Período sem Cumprimento pelo cobertura dos BNDES das Atraso na execução do serviços de suporte e atividades objeto contratual por atualização e BNDES necessárias a culpa do BNDES. contingenciamento regular execução Risco Atinente Ao do suporte por equipe contratual. Tempo da interna do BNDES. Execução Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo do ou de força maior, bem produto e/ou do Revisão de preço. BNDES como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou Planejamento mudança da atividade diminuição do lucro Contratada tributário. empresarial, bem como da Contratada. Risco da por erro da Contratada Atividade na avaliação da hipótese Empresarial de incidência tributária. Aumento ou diminuição do custo Previsão de Variação da inflação BNDES do produto e/ou do reajuste. serviço.').
source_page('doc_ocs_017_2026',41,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Impossibilidade instalação de atualização Mapeamento de e/ou correção fornecida customizações e nos termos dos serviços Problemas na planejamento na de suporte, em operação do BNDES implementação de decorrência de software. melhorias do customização realizada software. Risco Técnico pelo BNDES e/ou e/ou Operacional terceiro a seu serviço Período sem Comunicação com cobertura dos antecedência serviços de suporte e mínima estipulada atualização nas Especificações Descontinuidade de associados à(s) Técnicas do Edital. serviço de atualização e ferramenta(s) Supressão de valor suporte pelo fabricante afetada(s), de cobrança ao Contratada para determinada(s) contingenciamento do BNDES referente ferramenta(s). suporte por equipe aos serviços de interna do BNDES, e atualização e cobrança indevida ao suporte associados BNDES por serviços à(s) ferramenta(s) não realizados. afetada(s). Geração de Ressarcimento, custos Responsabilização do pela Contratada, trabalhistas e/ou BNDES por verbas ou retenção de previdenciários trabalhistas e pagamento e Riscos para o BNDES, previdenciárias dos compensação Trabalhista e além de Contratada profissionais da com valores a Previdenciário eventuais Contratada alocados esta devidos, da honorários na execução do quantia advocatícios, objeto contratual. despendido pelo multas e verbas BNDES. sucumbenciais. Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de em valor menor ou Débito ou pagamento e Risco Tributário maior que o crédito tributário compensação e Fiscal (não Contratada necessário, ou ainda ou fiscal (não com valores a tributário). de ausência de tributário). esta devidos, da recolhimento, quando quantia devido, sem que haja despendido pelo culpa do BNDES. BNDES.').
source_page('doc_ocs_017_2026',42,'ANEXO IV – TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS IDEALE TECH LTDA., com sede na Rua Rio de Janeiro, nº 471 – Bairro Centro – Belo Horizonte - MG, CEP 30160-041, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 31.749.330/0001-08, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 017/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 42').
source_page('doc_ocs_017_2026',43,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 017/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 017/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 017/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 43').
source_page('doc_ocs_017_2026',44,'compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 017/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, 44').
source_page('doc_ocs_017_2026',45,'opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 017/2026. DE ACORDO, RESPONSÁVEL 45').
source_page('doc_ocs_017_2026',46,'ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 017/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 46').
source_page('doc_ocs_017_2026',47,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 017/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 017/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 017/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 47').
source_page('doc_ocs_017_2026',48,'de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 017/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 48').
source_page('doc_ocs_017_2026',49,'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 017/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 49').
source_page('doc_ocs_017_2026',50,'Lista de Assinaturas Assinado por: DENISE MARIA SAMPAIO ANDRADE NOVAES SOUZA, 014.*#*.%9"*, assinado em: 23/01/2026 Funcdo: Secretario de Area Papel: Testemunha Assinado por: BRUNO CALVAO DE ABREU, 058. assinado em: 23/01/2026 Funcdo: Encarregado de Servico Papel: Testemunha Assinado por: JORGE SALIM TOMAZ NETO, 104.*«,*%%, assinado em: 26/01/2026 Papel: Representante Legal da Empresa Assinado por, LUCIANA GIULIANI DE OLIVEIRA REIS, 813.14, assinado em: 27/01/2026 Funcdo: Chefe de Departamento Papel: Chefe de Departamento BNDES Assinado por: FERNANDO PASSER LAVRADO, 004.%**.-*, assinado em: 27/01/2026 Funcdo: Superintendente Papél: Superintendente BNDES Sistema SMD /Tramite: 199896').
source_page_extraction_method('doc_ocs_017_2026',50,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_017_2026','legal_service_agreement').
instance_of('c017_2026_provider','agent').
instance_of('c017_2026_customer','agent').
contract('contrato_ocs_017_2026').
plays_role('c017_2026_provider','hired_service_provider_role','contrato_ocs_017_2026').
plays_role('c017_2026_customer','service_customer_role','contrato_ocs_017_2026').
contract_metadata('contrato_ocs_017_2026','numero_ocs','017/2026').
contract_metadata_source('contrato_ocs_017_2026','numero_ocs','doc_ocs_017_2026',1).
contract_metadata('contrato_ocs_017_2026','numero_sap','4400006824').
contract_metadata_source('contrato_ocs_017_2026','numero_sap','doc_ocs_017_2026',1).
contract_metadata('contrato_ocs_017_2026','contratado','IDEALE TECH LTDA.').
contract_metadata_source('contrato_ocs_017_2026','contratado','doc_ocs_017_2026',1).
contract_metadata('contrato_ocs_017_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_017_2026','contratante','doc_ocs_017_2026',1).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400006824').
clause_of('c017_2026_main_00001','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',1,'Preambulo','CONTRATO SAP Nº 4400006824').
contract_source_location('doc_ocs_017_2026',1,pages([1])).
contract_provenance('c017_2026_main_00001','doc_ocs_017_2026',paragraphs([1])).
contract_provenance_page('c017_2026_main_00001','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IDEALE TECH LTDA., NA FORMA ABAIXO:').
clause_of('c017_2026_main_00002','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IDEALE TECH LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_017_2026',2,pages([1])).
contract_provenance('c017_2026_main_00002','doc_ocs_017_2026',paragraphs([2])).
contract_provenance_page('c017_2026_main_00002','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IDEALE TECH LTDA., com sede na Rua Rio de Janeiro, N° 471, Bairro Centro, Belo Horizonte – MG – CEP 30.160-040, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 31.749.330/0001-08, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 035/2025 - BNDES, autorizado em 05/12/2025, por intermédio da IP ATI/DESET nº 037/2025, de 02/12/2025, conforme previsão orçamentária sob rubricas n° 3101700021 e 3101700040, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c017_2026_main_00003','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IDEALE TECH LTDA., com sede na Rua Rio de Janeiro, N° 471, Bairro Centro, Belo Horizonte – MG – CEP 30.160-040, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 31.749.330/0001-08, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 035/2025 - BNDES, autorizado em 05/12/2025, por intermédio da IP ATI/DESET nº 037/2025, de 02/12/2025, conforme previsão orçamentária sob rubricas n° 3101700021 e 3101700040, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_017_2026',3,pages([1])).
contract_provenance('c017_2026_main_00003','doc_ocs_017_2026',paragraphs([3])).
contract_provenance_page('c017_2026_main_00003','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Manutenção e Suporte Técnico dos Produtos da HCLTech que Compõem a Plataforma de Portais do BNDES e do Serviço de Atualização de Versão dos produtos HCLTech utilizados no Site Institucional, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 035/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c017_2026_main_00004','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Manutenção e Suporte Técnico dos Produtos da HCLTech que Compõem a Plataforma de Portais do BNDES e do Serviço de Atualização de Versão dos produtos HCLTech utilizados no Site Institucional, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 035/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_017_2026',4,pages([1])).
contract_provenance('c017_2026_main_00004','doc_ocs_017_2026',paragraphs([4])).
contract_provenance_page('c017_2026_main_00004','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 23/12/2025, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c017_2026_main_00005','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 23/12/2025, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_017_2026',5,pages([1])).
contract_provenance('c017_2026_main_00005','doc_ocs_017_2026',paragraphs([5])).
contract_provenance_page('c017_2026_main_00005','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c017_2026_main_00006','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_017_2026',6,pages([1])).
contract_provenance('c017_2026_main_00006','doc_ocs_017_2026',paragraphs([6])).
contract_provenance_page('c017_2026_main_00006','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c017_2026_main_00007','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_017_2026',7,pages([2])).
contract_provenance('c017_2026_main_00007','doc_ocs_017_2026',paragraphs([7])).
contract_provenance_page('c017_2026_main_00007','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
clause_of('c017_2026_main_00008','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_017_2026',8,pages([2])).
contract_provenance('c017_2026_main_00008','doc_ocs_017_2026',paragraphs([8])).
contract_provenance_page('c017_2026_main_00008','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c017_2026_main_00009','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_017_2026',9,pages([2])).
contract_provenance('c017_2026_main_00009','doc_ocs_017_2026',paragraphs([9])).
contract_provenance_page('c017_2026_main_00009','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c017_2026_main_00010','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_017_2026',10,pages([2])).
contract_provenance('c017_2026_main_00010','doc_ocs_017_2026',paragraphs([10])).
contract_provenance_page('c017_2026_main_00010','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c017_2026_main_00011','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_017_2026',11,pages([2])).
contract_provenance('c017_2026_main_00011','doc_ocs_017_2026',paragraphs([11])).
contract_provenance_page('c017_2026_main_00011','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c017_2026_main_00012','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_017_2026',12,pages([2])).
contract_provenance('c017_2026_main_00012','doc_ocs_017_2026',paragraphs([12])).
contract_provenance_page('c017_2026_main_00012','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor com apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c017_2026_main_00013','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor com apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_017_2026',13,pages([2])).
contract_provenance('c017_2026_main_00013','doc_ocs_017_2026',paragraphs([13])).
contract_provenance_page('c017_2026_main_00013','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.450.000,0000 (dois milhões, quatrocentos e cinquenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c017_2026_main_00014','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.450.000,0000 (dois milhões, quatrocentos e cinquenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_017_2026',14,pages([2])).
contract_provenance('c017_2026_main_00014','doc_ocs_017_2026',paragraphs([14])).
contract_provenance_page('c017_2026_main_00014','doc_ocs_017_2026',pages([2])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c017_2026_main_00015','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_017_2026',15,pages([3])).
contract_provenance('c017_2026_main_00015','doc_ocs_017_2026',paragraphs([15])).
contract_provenance_page('c017_2026_main_00015','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c017_2026_main_00016','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_017_2026',16,pages([3])).
contract_provenance('c017_2026_main_00016','doc_ocs_017_2026',paragraphs([16])).
contract_provenance_page('c017_2026_main_00016','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c017_2026_main_00017','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_017_2026',17,pages([3])).
contract_provenance('c017_2026_main_00017','doc_ocs_017_2026',paragraphs([17])).
contract_provenance_page('c017_2026_main_00017','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c017_2026_main_00018','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_017_2026',18,pages([3])).
contract_provenance('c017_2026_main_00018','doc_ocs_017_2026',paragraphs([18])).
contract_provenance_page('c017_2026_main_00018','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c017_2026_main_00019','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_017_2026',19,pages([3])).
contract_provenance('c017_2026_main_00019','doc_ocs_017_2026',paragraphs([19])).
contract_provenance_page('c017_2026_main_00019','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c017_2026_main_00020','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_017_2026',20,pages([3])).
contract_provenance('c017_2026_main_00020','doc_ocs_017_2026',paragraphs([20])).
contract_provenance_page('c017_2026_main_00020','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c017_2026_main_00021','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_017_2026',21,pages([3])).
contract_provenance('c017_2026_main_00021','doc_ocs_017_2026',paragraphs([21])).
contract_provenance_page('c017_2026_main_00021','doc_ocs_017_2026',pages([3])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c017_2026_main_00022','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_017_2026',22,pages([4])).
contract_provenance('c017_2026_main_00022','doc_ocs_017_2026',paragraphs([22])).
contract_provenance_page('c017_2026_main_00022','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c017_2026_main_00023','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_017_2026',23,pages([4])).
contract_provenance('c017_2026_main_00023','doc_ocs_017_2026',paragraphs([23])).
contract_provenance_page('c017_2026_main_00023','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c017_2026_main_00024','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_017_2026',24,pages([4])).
contract_provenance('c017_2026_main_00024','doc_ocs_017_2026',paragraphs([24])).
contract_provenance_page('c017_2026_main_00024','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c017_2026_main_00025','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',25,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_017_2026',25,pages([4])).
contract_provenance('c017_2026_main_00025','doc_ocs_017_2026',paragraphs([25])).
contract_provenance_page('c017_2026_main_00025','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c017_2026_main_00026','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',26,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_017_2026',26,pages([4])).
contract_provenance('c017_2026_main_00026','doc_ocs_017_2026',paragraphs([26])).
contract_provenance_page('c017_2026_main_00026','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c017_2026_main_00027','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',27,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_017_2026',27,pages([4])).
contract_provenance('c017_2026_main_00027','doc_ocs_017_2026',paragraphs([27])).
contract_provenance_page('c017_2026_main_00027','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c017_2026_main_00028','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',28,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_017_2026',28,pages([4])).
contract_provenance('c017_2026_main_00028','doc_ocs_017_2026',paragraphs([28])).
contract_provenance_page('c017_2026_main_00028','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c017_2026_main_00029','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',29,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_017_2026',29,pages([4])).
contract_provenance('c017_2026_main_00029','doc_ocs_017_2026',paragraphs([29])).
contract_provenance_page('c017_2026_main_00029','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c017_2026_main_00030','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',30,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_017_2026',30,pages([4])).
contract_provenance('c017_2026_main_00030','doc_ocs_017_2026',paragraphs([30])).
contract_provenance_page('c017_2026_main_00030','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c017_2026_main_00031','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_017_2026',31,pages([4])).
contract_provenance('c017_2026_main_00031','doc_ocs_017_2026',paragraphs([31])).
contract_provenance_page('c017_2026_main_00031','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c017_2026_main_00032','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_017_2026',32,pages([4])).
contract_provenance('c017_2026_main_00032','doc_ocs_017_2026',paragraphs([32])).
contract_provenance_page('c017_2026_main_00032','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c017_2026_main_00033','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',33,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_017_2026',33,pages([4])).
contract_provenance('c017_2026_main_00033','doc_ocs_017_2026',paragraphs([33])).
contract_provenance_page('c017_2026_main_00033','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c017_2026_main_00034','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',34,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_017_2026',34,pages([4])).
contract_provenance('c017_2026_main_00034','doc_ocs_017_2026',paragraphs([34])).
contract_provenance_page('c017_2026_main_00034','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c017_2026_main_00035','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',35,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_017_2026',35,pages([4])).
contract_provenance('c017_2026_main_00035','doc_ocs_017_2026',paragraphs([35])).
contract_provenance_page('c017_2026_main_00035','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c017_2026_main_00036','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_017_2026',36,pages([4])).
contract_provenance('c017_2026_main_00036','doc_ocs_017_2026',paragraphs([36])).
contract_provenance_page('c017_2026_main_00036','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c017_2026_main_00037','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_017_2026',37,pages([4])).
contract_provenance('c017_2026_main_00037','doc_ocs_017_2026',paragraphs([37])).
contract_provenance_page('c017_2026_main_00037','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c017_2026_main_00038','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_017_2026',38,pages([4])).
contract_provenance('c017_2026_main_00038','doc_ocs_017_2026',paragraphs([38])).
contract_provenance_page('c017_2026_main_00038','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c017_2026_main_00039','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_017_2026',39,pages([4])).
contract_provenance('c017_2026_main_00039','doc_ocs_017_2026',paragraphs([39])).
contract_provenance_page('c017_2026_main_00039','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c017_2026_main_00040','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_017_2026',40,pages([4])).
contract_provenance('c017_2026_main_00040','doc_ocs_017_2026',paragraphs([40])).
contract_provenance_page('c017_2026_main_00040','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e').
clause_of('c017_2026_main_00041','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e').
contract_source_location('doc_ocs_017_2026',41,pages([4])).
contract_provenance('c017_2026_main_00041','doc_ocs_017_2026',paragraphs([41])).
contract_provenance_page('c017_2026_main_00041','doc_ocs_017_2026',pages([4])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c017_2026_main_00042','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',42,'CLÁUSULA SÉTIMA – PAGAMENTO','destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_017_2026',42,pages([5])).
contract_provenance('c017_2026_main_00042','doc_ocs_017_2026',paragraphs([42])).
contract_provenance_page('c017_2026_main_00042','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c017_2026_main_00043','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_017_2026',43,pages([5])).
contract_provenance('c017_2026_main_00043','doc_ocs_017_2026',paragraphs([43])).
contract_provenance_page('c017_2026_main_00043','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c017_2026_main_00044','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_017_2026',44,pages([5])).
contract_provenance('c017_2026_main_00044','doc_ocs_017_2026',paragraphs([44])).
contract_provenance_page('c017_2026_main_00044','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c017_2026_main_00045','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',45,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_017_2026',45,pages([5])).
contract_provenance('c017_2026_main_00045','doc_ocs_017_2026',paragraphs([45])).
contract_provenance_page('c017_2026_main_00045','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c017_2026_main_00046','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',46,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_017_2026',46,pages([5])).
contract_provenance('c017_2026_main_00046','doc_ocs_017_2026',paragraphs([46])).
contract_provenance_page('c017_2026_main_00046','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c017_2026_main_00047','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',47,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_017_2026',47,pages([5])).
contract_provenance('c017_2026_main_00047','doc_ocs_017_2026',paragraphs([47])).
contract_provenance_page('c017_2026_main_00047','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c017_2026_main_00048','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',48,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_017_2026',48,pages([5])).
contract_provenance('c017_2026_main_00048','doc_ocs_017_2026',paragraphs([48])).
contract_provenance_page('c017_2026_main_00048','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c017_2026_main_00049','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_017_2026',49,pages([5])).
contract_provenance('c017_2026_main_00049','doc_ocs_017_2026',paragraphs([49])).
contract_provenance_page('c017_2026_main_00049','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c017_2026_main_00050','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_017_2026',50,pages([5])).
contract_provenance('c017_2026_main_00050','doc_ocs_017_2026',paragraphs([50])).
contract_provenance_page('c017_2026_main_00050','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c017_2026_main_00051','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_017_2026',51,pages([5])).
contract_provenance('c017_2026_main_00051','doc_ocs_017_2026',paragraphs([51])).
contract_provenance_page('c017_2026_main_00051','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da').
clause_of('c017_2026_main_00052','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e-mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da').
contract_source_location('doc_ocs_017_2026',52,pages([5])).
contract_provenance('c017_2026_main_00052','doc_ocs_017_2026',paragraphs([52])).
contract_provenance_page('c017_2026_main_00052','doc_ocs_017_2026',pages([5])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c017_2026_main_00053','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',53,'CLÁUSULA SÉTIMA – PAGAMENTO','solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_017_2026',53,pages([6])).
contract_provenance('c017_2026_main_00053','doc_ocs_017_2026',paragraphs([53])).
contract_provenance_page('c017_2026_main_00053','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c017_2026_main_00054','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_017_2026',54,pages([6])).
contract_provenance('c017_2026_main_00054','doc_ocs_017_2026',paragraphs([54])).
contract_provenance_page('c017_2026_main_00054','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c017_2026_main_00055','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_017_2026',55,pages([6])).
contract_provenance('c017_2026_main_00055','doc_ocs_017_2026',paragraphs([55])).
contract_provenance_page('c017_2026_main_00055','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/12/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c017_2026_main_00056','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/12/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_017_2026',56,pages([6])).
contract_provenance('c017_2026_main_00056','doc_ocs_017_2026',paragraphs([56])).
contract_provenance_page('c017_2026_main_00056','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c017_2026_main_00057','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_017_2026',57,pages([6])).
contract_provenance('c017_2026_main_00057','doc_ocs_017_2026',paragraphs([57])).
contract_provenance_page('c017_2026_main_00057','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c017_2026_main_00058','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_017_2026',58,pages([6])).
contract_provenance('c017_2026_main_00058','doc_ocs_017_2026',paragraphs([58])).
contract_provenance_page('c017_2026_main_00058','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias- primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c017_2026_main_00059','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias- primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_017_2026',59,pages([6])).
contract_provenance('c017_2026_main_00059','doc_ocs_017_2026',paragraphs([59])).
contract_provenance_page('c017_2026_main_00059','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c017_2026_main_00060','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_017_2026',60,pages([6])).
contract_provenance('c017_2026_main_00060','doc_ocs_017_2026',paragraphs([60])).
contract_provenance_page('c017_2026_main_00060','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c017_2026_main_00061','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_017_2026',61,pages([6])).
contract_provenance('c017_2026_main_00061','doc_ocs_017_2026',paragraphs([61])).
contract_provenance_page('c017_2026_main_00061','doc_ocs_017_2026',pages([6])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c017_2026_main_00062','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_017_2026',62,pages([7])).
contract_provenance('c017_2026_main_00062','doc_ocs_017_2026',paragraphs([62])).
contract_provenance_page('c017_2026_main_00062','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c017_2026_main_00063','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_017_2026',63,pages([7])).
contract_provenance('c017_2026_main_00063','doc_ocs_017_2026',paragraphs([63])).
contract_provenance_page('c017_2026_main_00063','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c017_2026_main_00064','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_017_2026',64,pages([7])).
contract_provenance('c017_2026_main_00064','doc_ocs_017_2026',paragraphs([64])).
contract_provenance_page('c017_2026_main_00064','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c017_2026_main_00065','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_017_2026',65,pages([7])).
contract_provenance('c017_2026_main_00065','doc_ocs_017_2026',paragraphs([65])).
contract_provenance_page('c017_2026_main_00065','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c017_2026_main_00066','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_017_2026',66,pages([7])).
contract_provenance('c017_2026_main_00066','doc_ocs_017_2026',paragraphs([66])).
contract_provenance_page('c017_2026_main_00066','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c017_2026_main_00067','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_017_2026',67,pages([7])).
contract_provenance('c017_2026_main_00067','doc_ocs_017_2026',paragraphs([67])).
contract_provenance_page('c017_2026_main_00067','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c017_2026_main_00068','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_017_2026',68,pages([7])).
contract_provenance('c017_2026_main_00068','doc_ocs_017_2026',paragraphs([68])).
contract_provenance_page('c017_2026_main_00068','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c017_2026_main_00069','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_017_2026',69,pages([7])).
contract_provenance('c017_2026_main_00069','doc_ocs_017_2026',paragraphs([69])).
contract_provenance_page('c017_2026_main_00069','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c017_2026_main_00070','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_017_2026',70,pages([7])).
contract_provenance('c017_2026_main_00070','doc_ocs_017_2026',paragraphs([70])).
contract_provenance_page('c017_2026_main_00070','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c017_2026_main_00071','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_017_2026',71,pages([7])).
contract_provenance('c017_2026_main_00071','doc_ocs_017_2026',paragraphs([71])).
contract_provenance_page('c017_2026_main_00071','doc_ocs_017_2026',pages([7])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c017_2026_main_00072','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_017_2026',72,pages([8])).
contract_provenance('c017_2026_main_00072','doc_ocs_017_2026',paragraphs([72])).
contract_provenance_page('c017_2026_main_00072','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c017_2026_main_00073','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_017_2026',73,pages([8])).
contract_provenance('c017_2026_main_00073','doc_ocs_017_2026',paragraphs([73])).
contract_provenance_page('c017_2026_main_00073','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 122.500,00 (cento e vinte e dois mil e quinhentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c017_2026_main_00074','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 122.500,00 (cento e vinte e dois mil e quinhentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_017_2026',74,pages([8])).
contract_provenance('c017_2026_main_00074','doc_ocs_017_2026',paragraphs([74])).
contract_provenance_page('c017_2026_main_00074','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c017_2026_main_00075','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_017_2026',75,pages([8])).
contract_provenance('c017_2026_main_00075','doc_ocs_017_2026',paragraphs([75])).
contract_provenance_page('c017_2026_main_00075','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c017_2026_main_00076','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_017_2026',76,pages([8])).
contract_provenance('c017_2026_main_00076','doc_ocs_017_2026',paragraphs([76])).
contract_provenance_page('c017_2026_main_00076','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c017_2026_main_00077','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_017_2026',77,pages([8])).
contract_provenance('c017_2026_main_00077','doc_ocs_017_2026',paragraphs([77])).
contract_provenance_page('c017_2026_main_00077','doc_ocs_017_2026',pages([8])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c017_2026_main_00078','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_017_2026',78,pages([9])).
contract_provenance('c017_2026_main_00078','doc_ocs_017_2026',paragraphs([78])).
contract_provenance_page('c017_2026_main_00078','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c017_2026_main_00079','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_017_2026',79,pages([9])).
contract_provenance('c017_2026_main_00079','doc_ocs_017_2026',paragraphs([79])).
contract_provenance_page('c017_2026_main_00079','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c017_2026_main_00080','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_017_2026',80,pages([9])).
contract_provenance('c017_2026_main_00080','doc_ocs_017_2026',paragraphs([80])).
contract_provenance_page('c017_2026_main_00080','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c017_2026_main_00081','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_017_2026',81,pages([9])).
contract_provenance('c017_2026_main_00081','doc_ocs_017_2026',paragraphs([81])).
contract_provenance_page('c017_2026_main_00081','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c017_2026_main_00082','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_017_2026',82,pages([9])).
contract_provenance('c017_2026_main_00082','doc_ocs_017_2026',paragraphs([82])).
contract_provenance_page('c017_2026_main_00082','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c017_2026_main_00083','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_017_2026',83,pages([9])).
contract_provenance('c017_2026_main_00083','doc_ocs_017_2026',paragraphs([83])).
contract_provenance_page('c017_2026_main_00083','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c017_2026_main_00084','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_017_2026',84,pages([9])).
contract_provenance('c017_2026_main_00084','doc_ocs_017_2026',paragraphs([84])).
contract_provenance_page('c017_2026_main_00084','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c017_2026_main_00085','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_017_2026',85,pages([9])).
contract_provenance('c017_2026_main_00085','doc_ocs_017_2026',paragraphs([85])).
contract_provenance_page('c017_2026_main_00085','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c017_2026_main_00086','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_017_2026',86,pages([9])).
contract_provenance('c017_2026_main_00086','doc_ocs_017_2026',paragraphs([86])).
contract_provenance_page('c017_2026_main_00086','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c017_2026_main_00087','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_017_2026',87,pages([9])).
contract_provenance('c017_2026_main_00087','doc_ocs_017_2026',paragraphs([87])).
contract_provenance_page('c017_2026_main_00087','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c017_2026_main_00088','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_017_2026',88,pages([9])).
contract_provenance('c017_2026_main_00088','doc_ocs_017_2026',paragraphs([88])).
contract_provenance_page('c017_2026_main_00088','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c017_2026_main_00089','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_017_2026',89,pages([9])).
contract_provenance('c017_2026_main_00089','doc_ocs_017_2026',paragraphs([89])).
contract_provenance_page('c017_2026_main_00089','doc_ocs_017_2026',pages([9])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c017_2026_main_00090','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_017_2026',90,pages([10])).
contract_provenance('c017_2026_main_00090','doc_ocs_017_2026',paragraphs([90])).
contract_provenance_page('c017_2026_main_00090','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c017_2026_main_00091','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_017_2026',91,pages([10])).
contract_provenance('c017_2026_main_00091','doc_ocs_017_2026',paragraphs([91])).
contract_provenance_page('c017_2026_main_00091','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c017_2026_main_00092','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_017_2026',92,pages([10])).
contract_provenance('c017_2026_main_00092','doc_ocs_017_2026',paragraphs([92])).
contract_provenance_page('c017_2026_main_00092','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c017_2026_main_00093','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_017_2026',93,pages([10])).
contract_provenance('c017_2026_main_00093','doc_ocs_017_2026',paragraphs([93])).
contract_provenance_page('c017_2026_main_00093','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c017_2026_main_00094','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_017_2026',94,pages([10])).
contract_provenance('c017_2026_main_00094','doc_ocs_017_2026',paragraphs([94])).
contract_provenance_page('c017_2026_main_00094','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c017_2026_main_00095','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_017_2026',95,pages([10])).
contract_provenance('c017_2026_main_00095','doc_ocs_017_2026',paragraphs([95])).
contract_provenance_page('c017_2026_main_00095','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c017_2026_main_00096','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_017_2026',96,pages([10])).
contract_provenance('c017_2026_main_00096','doc_ocs_017_2026',paragraphs([96])).
contract_provenance_page('c017_2026_main_00096','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c017_2026_main_00097','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_017_2026',97,pages([10])).
contract_provenance('c017_2026_main_00097','doc_ocs_017_2026',paragraphs([97])).
contract_provenance_page('c017_2026_main_00097','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c017_2026_main_00098','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_017_2026',98,pages([10])).
contract_provenance('c017_2026_main_00098','doc_ocs_017_2026',paragraphs([98])).
contract_provenance_page('c017_2026_main_00098','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c017_2026_main_00099','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_017_2026',99,pages([10])).
contract_provenance('c017_2026_main_00099','doc_ocs_017_2026',paragraphs([99])).
contract_provenance_page('c017_2026_main_00099','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c017_2026_main_00100','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_017_2026',100,pages([10])).
contract_provenance('c017_2026_main_00100','doc_ocs_017_2026',paragraphs([100])).
contract_provenance_page('c017_2026_main_00100','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c017_2026_main_00101','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_017_2026',101,pages([10])).
contract_provenance('c017_2026_main_00101','doc_ocs_017_2026',paragraphs([101])).
contract_provenance_page('c017_2026_main_00101','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c017_2026_main_00102','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_017_2026',102,pages([10])).
contract_provenance('c017_2026_main_00102','doc_ocs_017_2026',paragraphs([102])).
contract_provenance_page('c017_2026_main_00102','doc_ocs_017_2026',pages([10])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c017_2026_main_00103','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_017_2026',103,pages([11])).
contract_provenance('c017_2026_main_00103','doc_ocs_017_2026',paragraphs([103])).
contract_provenance_page('c017_2026_main_00103','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte técnico; e').
clause_of('c017_2026_main_00104','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte técnico; e').
contract_source_location('doc_ocs_017_2026',104,pages([11])).
contract_provenance('c017_2026_main_00104','doc_ocs_017_2026',paragraphs([104])).
contract_provenance_page('c017_2026_main_00104','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante.').
clause_of('c017_2026_main_00105','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante.').
contract_source_location('doc_ocs_017_2026',105,pages([11])).
contract_provenance('c017_2026_main_00105','doc_ocs_017_2026',paragraphs([105])).
contract_provenance_page('c017_2026_main_00105','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público- privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c017_2026_main_00106','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público- privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_017_2026',106,pages([11])).
contract_provenance('c017_2026_main_00106','doc_ocs_017_2026',paragraphs([106])).
contract_provenance_page('c017_2026_main_00106','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c017_2026_main_00107','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_017_2026',107,pages([11])).
contract_provenance('c017_2026_main_00107','doc_ocs_017_2026',paragraphs([107])).
contract_provenance_page('c017_2026_main_00107','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c017_2026_main_00108','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_017_2026',108,pages([11])).
contract_provenance('c017_2026_main_00108','doc_ocs_017_2026',paragraphs([108])).
contract_provenance_page('c017_2026_main_00108','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c017_2026_main_00109','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_017_2026',109,pages([11])).
contract_provenance('c017_2026_main_00109','doc_ocs_017_2026',paragraphs([109])).
contract_provenance_page('c017_2026_main_00109','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c017_2026_main_00110','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_017_2026',110,pages([11])).
contract_provenance('c017_2026_main_00110','doc_ocs_017_2026',paragraphs([110])).
contract_provenance_page('c017_2026_main_00110','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c017_2026_main_00111','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_017_2026',111,pages([11])).
contract_provenance('c017_2026_main_00111','doc_ocs_017_2026',paragraphs([111])).
contract_provenance_page('c017_2026_main_00111','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c017_2026_main_00112','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_017_2026',112,pages([11])).
contract_provenance('c017_2026_main_00112','doc_ocs_017_2026',paragraphs([112])).
contract_provenance_page('c017_2026_main_00112','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c017_2026_main_00113','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_017_2026',113,pages([11])).
contract_provenance('c017_2026_main_00113','doc_ocs_017_2026',paragraphs([113])).
contract_provenance_page('c017_2026_main_00113','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou').
clause_of('c017_2026_main_00114','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou').
contract_source_location('doc_ocs_017_2026',114,pages([11])).
contract_provenance('c017_2026_main_00114','doc_ocs_017_2026',paragraphs([114])).
contract_provenance_page('c017_2026_main_00114','doc_ocs_017_2026',pages([11])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c017_2026_main_00115','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_017_2026',115,pages([12])).
contract_provenance('c017_2026_main_00115','doc_ocs_017_2026',paragraphs([115])).
contract_provenance_page('c017_2026_main_00115','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c017_2026_main_00116','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_017_2026',116,pages([12])).
contract_provenance('c017_2026_main_00116','doc_ocs_017_2026',paragraphs([116])).
contract_provenance_page('c017_2026_main_00116','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c017_2026_main_00117','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_017_2026',117,pages([12])).
contract_provenance('c017_2026_main_00117','doc_ocs_017_2026',paragraphs([117])).
contract_provenance_page('c017_2026_main_00117','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c017_2026_main_00118','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_017_2026',118,pages([12])).
contract_provenance('c017_2026_main_00118','doc_ocs_017_2026',paragraphs([118])).
contract_provenance_page('c017_2026_main_00118','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c017_2026_main_00119','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_017_2026',119,pages([12])).
contract_provenance('c017_2026_main_00119','doc_ocs_017_2026',paragraphs([119])).
contract_provenance_page('c017_2026_main_00119','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c017_2026_main_00120','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_017_2026',120,pages([12])).
contract_provenance('c017_2026_main_00120','doc_ocs_017_2026',paragraphs([120])).
contract_provenance_page('c017_2026_main_00120','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c017_2026_main_00121','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_017_2026',121,pages([12])).
contract_provenance('c017_2026_main_00121','doc_ocs_017_2026',paragraphs([121])).
contract_provenance_page('c017_2026_main_00121','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c017_2026_main_00122','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_017_2026',122,pages([12])).
contract_provenance('c017_2026_main_00122','doc_ocs_017_2026',paragraphs([122])).
contract_provenance_page('c017_2026_main_00122','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c017_2026_main_00123','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_017_2026',123,pages([12])).
contract_provenance('c017_2026_main_00123','doc_ocs_017_2026',paragraphs([123])).
contract_provenance_page('c017_2026_main_00123','doc_ocs_017_2026',pages([12])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c017_2026_main_00124','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_017_2026',124,pages([13])).
contract_provenance('c017_2026_main_00124','doc_ocs_017_2026',paragraphs([124])).
contract_provenance_page('c017_2026_main_00124','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c017_2026_main_00125','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_017_2026',125,pages([13])).
contract_provenance('c017_2026_main_00125','doc_ocs_017_2026',paragraphs([125])).
contract_provenance_page('c017_2026_main_00125','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c017_2026_main_00126','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_017_2026',126,pages([13])).
contract_provenance('c017_2026_main_00126','doc_ocs_017_2026',paragraphs([126])).
contract_provenance_page('c017_2026_main_00126','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c017_2026_main_00127','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_017_2026',127,pages([13])).
contract_provenance('c017_2026_main_00127','doc_ocs_017_2026',paragraphs([127])).
contract_provenance_page('c017_2026_main_00127','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c017_2026_main_00128','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_017_2026',128,pages([13])).
contract_provenance('c017_2026_main_00128','doc_ocs_017_2026',paragraphs([128])).
contract_provenance_page('c017_2026_main_00128','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c017_2026_main_00129','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_017_2026',129,pages([13])).
contract_provenance('c017_2026_main_00129','doc_ocs_017_2026',paragraphs([129])).
contract_provenance_page('c017_2026_main_00129','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c017_2026_main_00130','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_017_2026',130,pages([13])).
contract_provenance('c017_2026_main_00130','doc_ocs_017_2026',paragraphs([130])).
contract_provenance_page('c017_2026_main_00130','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c017_2026_main_00131','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_017_2026',131,pages([13])).
contract_provenance('c017_2026_main_00131','doc_ocs_017_2026',paragraphs([131])).
contract_provenance_page('c017_2026_main_00131','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c017_2026_main_00132','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_017_2026',132,pages([13])).
contract_provenance('c017_2026_main_00132','doc_ocs_017_2026',paragraphs([132])).
contract_provenance_page('c017_2026_main_00132','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a').
clause_of('c017_2026_main_00133','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a').
contract_source_location('doc_ocs_017_2026',133,pages([13])).
contract_provenance('c017_2026_main_00133','doc_ocs_017_2026',paragraphs([133])).
contract_provenance_page('c017_2026_main_00133','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c017_2026_main_00134','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_017_2026',134,pages([14])).
contract_provenance('c017_2026_main_00134','doc_ocs_017_2026',paragraphs([134])).
contract_provenance_page('c017_2026_main_00134','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c017_2026_main_00135','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_017_2026',135,pages([14])).
contract_provenance('c017_2026_main_00135','doc_ocs_017_2026',paragraphs([135])).
contract_provenance_page('c017_2026_main_00135','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c017_2026_main_00136','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_017_2026',136,pages([14])).
contract_provenance('c017_2026_main_00136','doc_ocs_017_2026',paragraphs([136])).
contract_provenance_page('c017_2026_main_00136','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c017_2026_main_00137','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_017_2026',137,pages([14])).
contract_provenance('c017_2026_main_00137','doc_ocs_017_2026',paragraphs([137])).
contract_provenance_page('c017_2026_main_00137','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c017_2026_main_00138','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_017_2026',138,pages([14])).
contract_provenance('c017_2026_main_00138','doc_ocs_017_2026',paragraphs([138])).
contract_provenance_page('c017_2026_main_00138','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c017_2026_main_00139','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_017_2026',139,pages([14])).
contract_provenance('c017_2026_main_00139','doc_ocs_017_2026',paragraphs([139])).
contract_provenance_page('c017_2026_main_00139','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c017_2026_main_00140','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_017_2026',140,pages([14])).
contract_provenance('c017_2026_main_00140','doc_ocs_017_2026',paragraphs([140])).
contract_provenance_page('c017_2026_main_00140','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c017_2026_main_00141','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_017_2026',141,pages([14])).
contract_provenance('c017_2026_main_00141','doc_ocs_017_2026',paragraphs([141])).
contract_provenance_page('c017_2026_main_00141','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c017_2026_main_00142','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_017_2026',142,pages([14])).
contract_provenance('c017_2026_main_00142','doc_ocs_017_2026',paragraphs([142])).
contract_provenance_page('c017_2026_main_00142','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c017_2026_main_00143','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_017_2026',143,pages([14])).
contract_provenance('c017_2026_main_00143','doc_ocs_017_2026',paragraphs([143])).
contract_provenance_page('c017_2026_main_00143','doc_ocs_017_2026',pages([14])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c017_2026_main_00144','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_017_2026',144,pages([15])).
contract_provenance('c017_2026_main_00144','doc_ocs_017_2026',paragraphs([144])).
contract_provenance_page('c017_2026_main_00144','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c017_2026_main_00145','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_017_2026',145,pages([15])).
contract_provenance('c017_2026_main_00145','doc_ocs_017_2026',paragraphs([145])).
contract_provenance_page('c017_2026_main_00145','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c017_2026_main_00146','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_017_2026',146,pages([15])).
contract_provenance('c017_2026_main_00146','doc_ocs_017_2026',paragraphs([146])).
contract_provenance_page('c017_2026_main_00146','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c017_2026_main_00147','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_017_2026',147,pages([15])).
contract_provenance('c017_2026_main_00147','doc_ocs_017_2026',paragraphs([147])).
contract_provenance_page('c017_2026_main_00147','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c017_2026_main_00148','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_017_2026',148,pages([15])).
contract_provenance('c017_2026_main_00148','doc_ocs_017_2026',paragraphs([148])).
contract_provenance_page('c017_2026_main_00148','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c017_2026_main_00149','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_017_2026',149,pages([15])).
contract_provenance('c017_2026_main_00149','doc_ocs_017_2026',paragraphs([149])).
contract_provenance_page('c017_2026_main_00149','doc_ocs_017_2026',pages([15])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c017_2026_main_00150','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_017_2026',150,pages([16])).
contract_provenance('c017_2026_main_00150','doc_ocs_017_2026',paragraphs([150])).
contract_provenance_page('c017_2026_main_00150','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c017_2026_main_00151','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_017_2026',151,pages([16])).
contract_provenance('c017_2026_main_00151','doc_ocs_017_2026',paragraphs([151])).
contract_provenance_page('c017_2026_main_00151','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da equipe de plataforma de aplicações da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c017_2026_main_00152','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da equipe de plataforma de aplicações da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_017_2026',152,pages([16])).
contract_provenance('c017_2026_main_00152','doc_ocs_017_2026',paragraphs([152])).
contract_provenance_page('c017_2026_main_00152','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT;').
clause_of('c017_2026_main_00153','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT;').
contract_source_location('doc_ocs_017_2026',153,pages([16])).
contract_provenance('c017_2026_main_00153','doc_ocs_017_2026',paragraphs([153])).
contract_provenance_page('c017_2026_main_00153','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c017_2026_main_00154','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_017_2026',154,pages([16])).
contract_provenance('c017_2026_main_00154','doc_ocs_017_2026',paragraphs([154])).
contract_provenance_page('c017_2026_main_00154','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c017_2026_main_00155','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_017_2026',155,pages([16])).
contract_provenance('c017_2026_main_00155','doc_ocs_017_2026',paragraphs([155])).
contract_provenance_page('c017_2026_main_00155','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c017_2026_main_00156','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_017_2026',156,pages([16])).
contract_provenance('c017_2026_main_00156','doc_ocs_017_2026',paragraphs([156])).
contract_provenance_page('c017_2026_main_00156','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c017_2026_main_00157','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_017_2026',157,pages([16])).
contract_provenance('c017_2026_main_00157','doc_ocs_017_2026',paragraphs([157])).
contract_provenance_page('c017_2026_main_00157','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c017_2026_main_00158','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_017_2026',158,pages([16])).
contract_provenance('c017_2026_main_00158','doc_ocs_017_2026',paragraphs([158])).
contract_provenance_page('c017_2026_main_00158','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00159','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c017_2026_main_00159','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',159,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_017_2026',159,pages([16])).
contract_provenance('c017_2026_main_00159','doc_ocs_017_2026',paragraphs([159])).
contract_provenance_page('c017_2026_main_00159','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00160','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c017_2026_main_00160','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',160,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_017_2026',160,pages([16])).
contract_provenance('c017_2026_main_00160','doc_ocs_017_2026',paragraphs([160])).
contract_provenance_page('c017_2026_main_00160','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00161','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c017_2026_main_00161','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',161,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_017_2026',161,pages([17])).
contract_provenance('c017_2026_main_00161','doc_ocs_017_2026',paragraphs([161])).
contract_provenance_page('c017_2026_main_00161','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00162','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c017_2026_main_00162','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',162,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_017_2026',162,pages([17])).
contract_provenance('c017_2026_main_00162','doc_ocs_017_2026',paragraphs([162])).
contract_provenance_page('c017_2026_main_00162','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c017_2026_main_00163','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_017_2026',163,pages([17])).
contract_provenance('c017_2026_main_00163','doc_ocs_017_2026',paragraphs([163])).
contract_provenance_page('c017_2026_main_00163','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c017_2026_main_00164','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_017_2026',164,pages([17])).
contract_provenance('c017_2026_main_00164','doc_ocs_017_2026',paragraphs([164])).
contract_provenance_page('c017_2026_main_00164','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c017_2026_main_00165','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_017_2026',165,pages([17])).
contract_provenance('c017_2026_main_00165','doc_ocs_017_2026',paragraphs([165])).
contract_provenance_page('c017_2026_main_00165','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c017_2026_main_00166','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',166,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_017_2026',166,pages([17])).
contract_provenance('c017_2026_main_00166','doc_ocs_017_2026',paragraphs([166])).
contract_provenance_page('c017_2026_main_00166','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00167','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c017_2026_main_00167','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',167,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_017_2026',167,pages([17])).
contract_provenance('c017_2026_main_00167','doc_ocs_017_2026',paragraphs([167])).
contract_provenance_page('c017_2026_main_00167','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00168','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c017_2026_main_00168','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',168,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_017_2026',168,pages([17])).
contract_provenance('c017_2026_main_00168','doc_ocs_017_2026',paragraphs([168])).
contract_provenance_page('c017_2026_main_00168','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c017_2026_main_00169','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_017_2026',169,pages([17])).
contract_provenance('c017_2026_main_00169','doc_ocs_017_2026',paragraphs([169])).
contract_provenance_page('c017_2026_main_00169','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c017_2026_main_00170','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_017_2026',170,pages([17])).
contract_provenance('c017_2026_main_00170','doc_ocs_017_2026',paragraphs([170])).
contract_provenance_page('c017_2026_main_00170','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c017_2026_main_00171','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_017_2026',171,pages([17])).
contract_provenance('c017_2026_main_00171','doc_ocs_017_2026',paragraphs([171])).
contract_provenance_page('c017_2026_main_00171','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c017_2026_main_00172','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_017_2026',172,pages([18])).
contract_provenance('c017_2026_main_00172','doc_ocs_017_2026',paragraphs([172])).
contract_provenance_page('c017_2026_main_00172','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c017_2026_main_00173','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_017_2026',173,pages([18])).
contract_provenance('c017_2026_main_00173','doc_ocs_017_2026',paragraphs([173])).
contract_provenance_page('c017_2026_main_00173','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c017_2026_main_00174','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_017_2026',174,pages([18])).
contract_provenance('c017_2026_main_00174','doc_ocs_017_2026',paragraphs([174])).
contract_provenance_page('c017_2026_main_00174','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c017_2026_main_00175','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_017_2026',175,pages([18])).
contract_provenance('c017_2026_main_00175','doc_ocs_017_2026',paragraphs([175])).
contract_provenance_page('c017_2026_main_00175','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c017_2026_main_00176','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_017_2026',176,pages([18])).
contract_provenance('c017_2026_main_00176','doc_ocs_017_2026',paragraphs([176])).
contract_provenance_page('c017_2026_main_00176','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c017_2026_main_00177','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_017_2026',177,pages([18])).
contract_provenance('c017_2026_main_00177','doc_ocs_017_2026',paragraphs([177])).
contract_provenance_page('c017_2026_main_00177','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c017_2026_main_00178','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_017_2026',178,pages([18])).
contract_provenance('c017_2026_main_00178','doc_ocs_017_2026',paragraphs([178])).
contract_provenance_page('c017_2026_main_00178','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c017_2026_main_00179','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_017_2026',179,pages([18])).
contract_provenance('c017_2026_main_00179','doc_ocs_017_2026',paragraphs([179])).
contract_provenance_page('c017_2026_main_00179','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c017_2026_main_00180','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_017_2026',180,pages([18])).
contract_provenance('c017_2026_main_00180','doc_ocs_017_2026',paragraphs([180])).
contract_provenance_page('c017_2026_main_00180','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c017_2026_main_00181','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_017_2026',181,pages([18])).
contract_provenance('c017_2026_main_00181','doc_ocs_017_2026',paragraphs([181])).
contract_provenance_page('c017_2026_main_00181','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c017_2026_main_00182','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_017_2026',182,pages([18])).
contract_provenance('c017_2026_main_00182','doc_ocs_017_2026',paragraphs([182])).
contract_provenance_page('c017_2026_main_00182','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00183','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c017_2026_main_00183','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',183,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_017_2026',183,pages([18])).
contract_provenance('c017_2026_main_00183','doc_ocs_017_2026',paragraphs([183])).
contract_provenance_page('c017_2026_main_00183','doc_ocs_017_2026',pages([18])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c017_2026_main_00184','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_017_2026',184,pages([19])).
contract_provenance('c017_2026_main_00184','doc_ocs_017_2026',paragraphs([184])).
contract_provenance_page('c017_2026_main_00184','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c017_2026_main_00185','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_017_2026',185,pages([19])).
contract_provenance('c017_2026_main_00185','doc_ocs_017_2026',paragraphs([185])).
contract_provenance_page('c017_2026_main_00185','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c017_2026_main_00186','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_017_2026',186,pages([19])).
contract_provenance('c017_2026_main_00186','doc_ocs_017_2026',paragraphs([186])).
contract_provenance_page('c017_2026_main_00186','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c017_2026_main_00187','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',187,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_017_2026',187,pages([19])).
contract_provenance('c017_2026_main_00187','doc_ocs_017_2026',paragraphs([187])).
contract_provenance_page('c017_2026_main_00187','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00188','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
clause_of('c017_2026_main_00188','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',188,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
contract_source_location('doc_ocs_017_2026',188,pages([19])).
contract_provenance('c017_2026_main_00188','doc_ocs_017_2026',paragraphs([188])).
contract_provenance_page('c017_2026_main_00188','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00189','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c017_2026_main_00189','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',189,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_017_2026',189,pages([19])).
contract_provenance('c017_2026_main_00189','doc_ocs_017_2026',paragraphs([189])).
contract_provenance_page('c017_2026_main_00189','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00190','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c017_2026_main_00190','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',190,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_017_2026',190,pages([19])).
contract_provenance('c017_2026_main_00190','doc_ocs_017_2026',paragraphs([190])).
contract_provenance_page('c017_2026_main_00190','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c017_2026_main_00191','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_017_2026',191,pages([19])).
contract_provenance('c017_2026_main_00191','doc_ocs_017_2026',paragraphs([191])).
contract_provenance_page('c017_2026_main_00191','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c017_2026_main_00192','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_017_2026',192,pages([19])).
contract_provenance('c017_2026_main_00192','doc_ocs_017_2026',paragraphs([192])).
contract_provenance_page('c017_2026_main_00192','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c017_2026_main_00193','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_017_2026',193,pages([19])).
contract_provenance('c017_2026_main_00193','doc_ocs_017_2026',paragraphs([193])).
contract_provenance_page('c017_2026_main_00193','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c017_2026_main_00194','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_017_2026',194,pages([19])).
contract_provenance('c017_2026_main_00194','doc_ocs_017_2026',paragraphs([194])).
contract_provenance_page('c017_2026_main_00194','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c017_2026_main_00195','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_017_2026',195,pages([19])).
contract_provenance('c017_2026_main_00195','doc_ocs_017_2026',paragraphs([195])).
contract_provenance_page('c017_2026_main_00195','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c017_2026_main_00196','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_017_2026',196,pages([19])).
contract_provenance('c017_2026_main_00196','doc_ocs_017_2026',paragraphs([196])).
contract_provenance_page('c017_2026_main_00196','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da').
clause_of('c017_2026_main_00197','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da').
contract_source_location('doc_ocs_017_2026',197,pages([19])).
contract_provenance('c017_2026_main_00197','doc_ocs_017_2026',paragraphs([197])).
contract_provenance_page('c017_2026_main_00197','doc_ocs_017_2026',pages([19])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','contratação;').
clause_of('c017_2026_main_00198','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','contratação;').
contract_source_location('doc_ocs_017_2026',198,pages([20])).
contract_provenance('c017_2026_main_00198','doc_ocs_017_2026',paragraphs([198])).
contract_provenance_page('c017_2026_main_00198','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c017_2026_main_00199','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_017_2026',199,pages([20])).
contract_provenance('c017_2026_main_00199','doc_ocs_017_2026',paragraphs([199])).
contract_provenance_page('c017_2026_main_00199','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c017_2026_main_00200','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_017_2026',200,pages([20])).
contract_provenance('c017_2026_main_00200','doc_ocs_017_2026',paragraphs([200])).
contract_provenance_page('c017_2026_main_00200','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c017_2026_main_00201','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_017_2026',201,pages([20])).
contract_provenance('c017_2026_main_00201','doc_ocs_017_2026',paragraphs([201])).
contract_provenance_page('c017_2026_main_00201','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c017_2026_main_00202','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_017_2026',202,pages([20])).
contract_provenance('c017_2026_main_00202','doc_ocs_017_2026',paragraphs([202])).
contract_provenance_page('c017_2026_main_00202','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c017_2026_main_00203','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_017_2026',203,pages([20])).
contract_provenance('c017_2026_main_00203','doc_ocs_017_2026',paragraphs([203])).
contract_provenance_page('c017_2026_main_00203','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00204','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c017_2026_main_00204','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',204,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_017_2026',204,pages([20])).
contract_provenance('c017_2026_main_00204','doc_ocs_017_2026',paragraphs([204])).
contract_provenance_page('c017_2026_main_00204','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00205','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c017_2026_main_00205','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',205,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_017_2026',205,pages([20])).
contract_provenance('c017_2026_main_00205','doc_ocs_017_2026',paragraphs([205])).
contract_provenance_page('c017_2026_main_00205','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00206','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c017_2026_main_00206','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',206,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_017_2026',206,pages([20])).
contract_provenance('c017_2026_main_00206','doc_ocs_017_2026',paragraphs([206])).
contract_provenance_page('c017_2026_main_00206','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c017_2026_main_00207','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_017_2026',207,pages([20])).
contract_provenance('c017_2026_main_00207','doc_ocs_017_2026',paragraphs([207])).
contract_provenance_page('c017_2026_main_00207','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00208','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 035/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c017_2026_main_00208','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',208,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 035/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_017_2026',208,pages([20])).
contract_provenance('c017_2026_main_00208','doc_ocs_017_2026',paragraphs([208])).
contract_provenance_page('c017_2026_main_00208','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00209','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c017_2026_main_00209','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',209,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_017_2026',209,pages([20])).
contract_provenance('c017_2026_main_00209','doc_ocs_017_2026',paragraphs([209])).
contract_provenance_page('c017_2026_main_00209','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00210','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c017_2026_main_00210','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',210,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_017_2026',210,pages([20])).
contract_provenance('c017_2026_main_00210','doc_ocs_017_2026',paragraphs([210])).
contract_provenance_page('c017_2026_main_00210','doc_ocs_017_2026',pages([20])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00211','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c017_2026_main_00211','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',211,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_017_2026',211,pages([21])).
contract_provenance('c017_2026_main_00211','doc_ocs_017_2026',paragraphs([211])).
contract_provenance_page('c017_2026_main_00211','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00212','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c017_2026_main_00212','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',212,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_017_2026',212,pages([21])).
contract_provenance('c017_2026_main_00212','doc_ocs_017_2026',paragraphs([212])).
contract_provenance_page('c017_2026_main_00212','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00213','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c017_2026_main_00213','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',213,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_017_2026',213,pages([21])).
contract_provenance('c017_2026_main_00213','doc_ocs_017_2026',paragraphs([213])).
contract_provenance_page('c017_2026_main_00213','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00214','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________________________________________________ IDEALE TECH LTDA.').
clause_of('c017_2026_main_00214','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',214,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________________________________________________ IDEALE TECH LTDA.').
contract_source_location('doc_ocs_017_2026',214,pages([21])).
contract_provenance('c017_2026_main_00214','doc_ocs_017_2026',paragraphs([214])).
contract_provenance_page('c017_2026_main_00214','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00215','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c017_2026_main_00215','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',215,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_017_2026',215,pages([21])).
contract_provenance('c017_2026_main_00215','doc_ocs_017_2026',paragraphs([215])).
contract_provenance_page('c017_2026_main_00215','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_main_00216','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','____________________________________ ___________________________________').
clause_of('c017_2026_main_00216','contrato_ocs_017_2026').
contract_source_unit('doc_ocs_017_2026',216,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','____________________________________ ___________________________________').
contract_source_location('doc_ocs_017_2026',216,pages([21])).
contract_provenance('c017_2026_main_00216','doc_ocs_017_2026',paragraphs([216])).
contract_provenance_page('c017_2026_main_00216','doc_ocs_017_2026',pages([21])).
contract_clause('contrato_ocs_017_2026','c017_2026_et_00001','Preambulo','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c017_2026_et_00001','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',1,'ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_017_2026',1,'pagina_22').
et_source_location('et_ocs_017_2026',1,pages([22])).
et_specification('et_ocs_017_2026',1,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c017_2026_et_00001','et_ocs_017_2026',paragraphs([1])).
et_provenance_page('c017_2026_et_00001','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00001','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00002','ET 1','1. OBJETO').
clause_of('c017_2026_et_00002','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',2,'1. OBJETO').
et_source_item('et_ocs_017_2026',2,'1').
et_source_location('et_ocs_017_2026',2,pages([22])).
et_specification('et_ocs_017_2026',2,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1. OBJETO').
et_provenance('c017_2026_et_00002','et_ocs_017_2026',paragraphs([2])).
et_provenance_page('c017_2026_et_00002','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00002','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00003','ET 1.1','1.1. Contratação de Serviço de Manutenção e Suporte Técnico dos Softwares da HCLTech que compõem a Plataforma de Portais do BNDES, por um período de 24 meses, e do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Instituci- onal, conforme as especificações adiante descritas.').
clause_of('c017_2026_et_00003','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',3,'1.1. Contratação de Serviço de Manutenção e Suporte Técnico dos Softwares da HCLTech que compõem a Plataforma de Portais do BNDES, por um período de 24 meses, e do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Instituci- onal, conforme as especificações adiante descritas.').
et_source_item('et_ocs_017_2026',3,'1.1').
et_source_location('et_ocs_017_2026',3,pages([22])).
et_specification('et_ocs_017_2026',3,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.1. Contratação de Serviço de Manutenção e Suporte Técnico dos Softwares da HCLTech que compõem a Plataforma de Portais do BNDES, por um período de 24 meses, e do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Instituci- onal, conforme as especificações adiante descritas.').
et_provenance('c017_2026_et_00003','et_ocs_017_2026',paragraphs([3])).
et_provenance_page('c017_2026_et_00003','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00003','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00004','ET 1.1.1','1.1.1. Os Part Numbers da fornecedora HCLTech inclusas no Objeto, assim como suas respectivas quantidades anuais, são detalhadas na tabela abaixo: Quantidade Part Number Descrição Unidade Total Anual E02Z1LL HCL Portal Server, S&S Renewal PVU 1.050 E026GLL HCL Web Content Manager, S&S Renewal PVU 1.050 E0E0ZLL HCL Connections for Intranet & Extranet, S&S Renewal PVU 1.000').
clause_of('c017_2026_et_00004','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',4,'1.1.1. Os Part Numbers da fornecedora HCLTech inclusas no Objeto, assim como suas respectivas quantidades anuais, são detalhadas na tabela abaixo: Quantidade Part Number Descrição Unidade Total Anual E02Z1LL HCL Portal Server, S&S Renewal PVU 1.050 E026GLL HCL Web Content Manager, S&S Renewal PVU 1.050 E0E0ZLL HCL Connections for Intranet & Extranet, S&S Renewal PVU 1.000').
et_source_item('et_ocs_017_2026',4,'1.1.1').
et_source_location('et_ocs_017_2026',4,pages([22])).
et_specification('et_ocs_017_2026',4,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.1.1. Os Part Numbers da fornecedora HCLTech inclusas no Objeto, assim como suas respectivas quantidades anuais, são detalhadas na tabela abaixo: Quantidade Part Number Descrição Unidade Total Anual E02Z1LL HCL Portal Server, S&S Renewal PVU 1.050 E026GLL HCL Web Content Manager, S&S Renewal PVU 1.050 E0E0ZLL HCL Connections for Intranet & Extranet, S&S Renewal PVU 1.000').
et_provenance('c017_2026_et_00004','et_ocs_017_2026',paragraphs([4])).
et_provenance_page('c017_2026_et_00004','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00004','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00005','ET 2','2. CONDIÇÕES GERAIS').
clause_of('c017_2026_et_00005','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',5,'2. CONDIÇÕES GERAIS').
et_source_item('et_ocs_017_2026',5,'2').
et_source_location('et_ocs_017_2026',5,pages([22])).
et_specification('et_ocs_017_2026',5,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2. CONDIÇÕES GERAIS').
et_provenance('c017_2026_et_00005','et_ocs_017_2026',paragraphs([5])).
et_provenance_page('c017_2026_et_00005','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00005','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00006','ET 2.1','2.1. Define-se “Serviço de Manutenção e Suporte Técnico” (também referenciado nesse documento como “subscrição do serviço de manutenção e suporte” ou, simplesmente, “subscrição”) como o modelo de comercialização de serviço oferecido pela fabricante (Software Subscription & Support Renewal – S&S), padronizado e identificado por part numbers, e entregue pela CONTRATADA, que inclui o serviço de suporte técnico da fabricante e acesso a atualizações e novas versões dos softwares relacionados, com novas funcionalidades, versões de manutenção e correções (patches), por períodos padronizados de 12 meses.').
clause_of('c017_2026_et_00006','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',6,'2.1. Define-se “Serviço de Manutenção e Suporte Técnico” (também referenciado nesse documento como “subscrição do serviço de manutenção e suporte” ou, simplesmente, “subscrição”) como o modelo de comercialização de serviço oferecido pela fabricante (Software Subscription & Support Renewal – S&S), padronizado e identificado por part numbers, e entregue pela CONTRATADA, que inclui o serviço de suporte técnico da fabricante e acesso a atualizações e novas versões dos softwares relacionados, com novas funcionalidades, versões de manutenção e correções (patches), por períodos padronizados de 12 meses.').
et_source_item('et_ocs_017_2026',6,'2.1').
et_source_location('et_ocs_017_2026',6,pages([22])).
et_specification('et_ocs_017_2026',6,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.1. Define-se “Serviço de Manutenção e Suporte Técnico” (também referenciado nesse documento como “subscrição do serviço de manutenção e suporte” ou, simplesmente, “subscrição”) como o modelo de comercialização de serviço oferecido pela fabricante (Software Subscription & Support Renewal – S&S), padronizado e identificado por part numbers, e entregue pela CONTRATADA, que inclui o serviço de suporte técnico da fabricante e acesso a atualizações e novas versões dos softwares relacionados, com novas funcionalidades, versões de manutenção e correções (patches), por períodos padronizados de 12 meses.').
et_provenance('c017_2026_et_00006','et_ocs_017_2026',paragraphs([6])).
et_provenance_page('c017_2026_et_00006','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00006','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00007','ET 2.2','2.2. O BNDES manterá o direito de uso e de suporte técnico oferecido pela fabricante a todos os softwares relacionados durante o período de vigência das subscrições con- tratadas.').
clause_of('c017_2026_et_00007','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',7,'2.2. O BNDES manterá o direito de uso e de suporte técnico oferecido pela fabricante a todos os softwares relacionados durante o período de vigência das subscrições con- tratadas.').
et_source_item('et_ocs_017_2026',7,'2.2').
et_source_location('et_ocs_017_2026',7,pages([22])).
et_specification('et_ocs_017_2026',7,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.2. O BNDES manterá o direito de uso e de suporte técnico oferecido pela fabricante a todos os softwares relacionados durante o período de vigência das subscrições con- tratadas.').
et_provenance('c017_2026_et_00007','et_ocs_017_2026',paragraphs([7])).
et_provenance_page('c017_2026_et_00007','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00007','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00008','ET 2.3','2.3. Caso a fabricante modifique a descrição, identificadores, ou qualquer característica dos produtos abrangidos pelas subscrições especificadas neste documento, é de res- ponsabilidade da CONTRATADA fornecer ao BNDES, sem custos adicionais, licenças ou subscrições equivalentes ou superiores.').
clause_of('c017_2026_et_00008','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',8,'2.3. Caso a fabricante modifique a descrição, identificadores, ou qualquer característica dos produtos abrangidos pelas subscrições especificadas neste documento, é de res- ponsabilidade da CONTRATADA fornecer ao BNDES, sem custos adicionais, licenças ou subscrições equivalentes ou superiores.').
et_source_item('et_ocs_017_2026',8,'2.3').
et_source_location('et_ocs_017_2026',8,pages([22])).
et_specification('et_ocs_017_2026',8,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.3. Caso a fabricante modifique a descrição, identificadores, ou qualquer característica dos produtos abrangidos pelas subscrições especificadas neste documento, é de res- ponsabilidade da CONTRATADA fornecer ao BNDES, sem custos adicionais, licenças ou subscrições equivalentes ou superiores.').
et_provenance('c017_2026_et_00008','et_ocs_017_2026',paragraphs([8])).
et_provenance_page('c017_2026_et_00008','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00008','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00009','ET 2.3.1','2.3.1. Essas eventuais novas subscrições devem assegurar integralmente o acesso, utili- zação e suporte aos produtos contratados, em quantidades e capacidades iguais ou superiores às existentes na data de assinatura do CONTRATO.').
clause_of('c017_2026_et_00009','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',9,'2.3.1. Essas eventuais novas subscrições devem assegurar integralmente o acesso, utili- zação e suporte aos produtos contratados, em quantidades e capacidades iguais ou superiores às existentes na data de assinatura do CONTRATO.').
et_source_item('et_ocs_017_2026',9,'2.3.1').
et_source_location('et_ocs_017_2026',9,pages([22])).
et_specification('et_ocs_017_2026',9,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.3.1. Essas eventuais novas subscrições devem assegurar integralmente o acesso, utili- zação e suporte aos produtos contratados, em quantidades e capacidades iguais ou superiores às existentes na data de assinatura do CONTRATO.').
et_provenance('c017_2026_et_00009','et_ocs_017_2026',paragraphs([9])).
et_provenance_page('c017_2026_et_00009','et_ocs_017_2026',pages([22])).
et_clause_scope('c017_2026_et_00009','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00010','ET 2.4','2.4. Será de responsabilidade da CONTRATADA:').
clause_of('c017_2026_et_00010','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',10,'2.4. Será de responsabilidade da CONTRATADA:').
et_source_item('et_ocs_017_2026',10,'2.4').
et_source_location('et_ocs_017_2026',10,pages([23])).
et_specification('et_ocs_017_2026',10,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4. Será de responsabilidade da CONTRATADA:').
et_provenance('c017_2026_et_00010','et_ocs_017_2026',paragraphs([10])).
et_provenance_page('c017_2026_et_00010','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00010','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00011','ET 2.4.1','2.4.1. Atender a todos os requisitos técnicos, legais e de prazos descritos por este docu- mento;').
clause_of('c017_2026_et_00011','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',11,'2.4.1. Atender a todos os requisitos técnicos, legais e de prazos descritos por este docu- mento;').
et_source_item('et_ocs_017_2026',11,'2.4.1').
et_source_location('et_ocs_017_2026',11,pages([23])).
et_specification('et_ocs_017_2026',11,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4.1. Atender a todos os requisitos técnicos, legais e de prazos descritos por este docu- mento;').
et_provenance('c017_2026_et_00011','et_ocs_017_2026',paragraphs([11])).
et_provenance_page('c017_2026_et_00011','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00011','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00012','ET 2.4.2','2.4.2. O acompanhamento e garantia do atendimento dos chamados abertos pelo BNDES, dentro dos prazos estabelecidos no Item 3.1.7, mesmo que eles sejam atendidos pela fabricante HCLTech, podendo sofrer ajustes de pagamento e/ou pe- nalidades caso contrário, conforme listado nos Itens 9 e 10;').
clause_of('c017_2026_et_00012','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',12,'2.4.2. O acompanhamento e garantia do atendimento dos chamados abertos pelo BNDES, dentro dos prazos estabelecidos no Item 3.1.7, mesmo que eles sejam atendidos pela fabricante HCLTech, podendo sofrer ajustes de pagamento e/ou pe- nalidades caso contrário, conforme listado nos Itens 9 e 10;').
et_source_item('et_ocs_017_2026',12,'2.4.2').
et_source_location('et_ocs_017_2026',12,pages([23])).
et_specification('et_ocs_017_2026',12,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4.2. O acompanhamento e garantia do atendimento dos chamados abertos pelo BNDES, dentro dos prazos estabelecidos no Item 3.1.7, mesmo que eles sejam atendidos pela fabricante HCLTech, podendo sofrer ajustes de pagamento e/ou pe- nalidades caso contrário, conforme listado nos Itens 9 e 10;').
et_provenance('c017_2026_et_00012','et_ocs_017_2026',paragraphs([12])).
et_provenance_page('c017_2026_et_00012','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00012','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00013','ET 2.4.3','2.4.3. O gerenciamento do projeto associado ao acompanhamento das atividades e da execução do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES;').
clause_of('c017_2026_et_00013','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',13,'2.4.3. O gerenciamento do projeto associado ao acompanhamento das atividades e da execução do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES;').
et_source_item('et_ocs_017_2026',13,'2.4.3').
et_source_location('et_ocs_017_2026',13,pages([23])).
et_specification('et_ocs_017_2026',13,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4.3. O gerenciamento do projeto associado ao acompanhamento das atividades e da execução do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES;').
et_provenance('c017_2026_et_00013','et_ocs_017_2026',paragraphs([13])).
et_provenance_page('c017_2026_et_00013','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00013','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00014','ET 2.4.4','2.4.4. Solicitar à fabricante a emissão, em nome do BNDES, das subscrições acompa- nhadas das correspondentes Provas de Titularidades, conforme descrito no Item').
clause_of('c017_2026_et_00014','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',14,'2.4.4. Solicitar à fabricante a emissão, em nome do BNDES, das subscrições acompa- nhadas das correspondentes Provas de Titularidades, conforme descrito no Item').
et_source_item('et_ocs_017_2026',14,'2.4.4').
et_source_location('et_ocs_017_2026',14,pages([23])).
et_specification('et_ocs_017_2026',14,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4.4. Solicitar à fabricante a emissão, em nome do BNDES, das subscrições acompa- nhadas das correspondentes Provas de Titularidades, conforme descrito no Item').
et_provenance('c017_2026_et_00014','et_ocs_017_2026',paragraphs([14])).
et_provenance_page('c017_2026_et_00014','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00014','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00015','ET 1.1.1','1.1.1, dentro dos prazos e respectivas vigências, a fim de evitar eventuais interrup- ções dos serviços ou questões legais com a fabricante.').
clause_of('c017_2026_et_00015','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',15,'1.1.1, dentro dos prazos e respectivas vigências, a fim de evitar eventuais interrup- ções dos serviços ou questões legais com a fabricante.').
et_source_item('et_ocs_017_2026',15,'1.1.1').
et_source_location('et_ocs_017_2026',15,pages([23])).
et_specification('et_ocs_017_2026',15,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.1.1, dentro dos prazos e respectivas vigências, a fim de evitar eventuais interrup- ções dos serviços ou questões legais com a fabricante.').
et_provenance('c017_2026_et_00015','et_ocs_017_2026',paragraphs([15])).
et_provenance_page('c017_2026_et_00015','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00015','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00016','ET 2.4.5','2.4.5. Todos os custos de mão de obra, tributos e serviços necessários para execução do CONTRATO.').
clause_of('c017_2026_et_00016','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',16,'2.4.5. Todos os custos de mão de obra, tributos e serviços necessários para execução do CONTRATO.').
et_source_item('et_ocs_017_2026',16,'2.4.5').
et_source_location('et_ocs_017_2026',16,pages([23])).
et_specification('et_ocs_017_2026',16,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4.5. Todos os custos de mão de obra, tributos e serviços necessários para execução do CONTRATO.').
et_provenance('c017_2026_et_00016','et_ocs_017_2026',paragraphs([16])).
et_provenance_page('c017_2026_et_00016','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00016','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00017','ET 2.5','2.5. A CONTRATADA deverá designar um preposto perante o BNDES para o tratamento de qualquer assunto relativo à execução do objeto contratado.').
clause_of('c017_2026_et_00017','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',17,'2.5. A CONTRATADA deverá designar um preposto perante o BNDES para o tratamento de qualquer assunto relativo à execução do objeto contratado.').
et_source_item('et_ocs_017_2026',17,'2.5').
et_source_location('et_ocs_017_2026',17,pages([23])).
et_specification('et_ocs_017_2026',17,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.5. A CONTRATADA deverá designar um preposto perante o BNDES para o tratamento de qualquer assunto relativo à execução do objeto contratado.').
et_provenance('c017_2026_et_00017','et_ocs_017_2026',paragraphs([17])).
et_provenance_page('c017_2026_et_00017','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00017','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00018','ET 2.6','2.6. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do CONTRATO.').
clause_of('c017_2026_et_00018','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',18,'2.6. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do CONTRATO.').
et_source_item('et_ocs_017_2026',18,'2.6').
et_source_location('et_ocs_017_2026',18,pages([23])).
et_specification('et_ocs_017_2026',18,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.6. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do CONTRATO.').
et_provenance('c017_2026_et_00018','et_ocs_017_2026',paragraphs([18])).
et_provenance_page('c017_2026_et_00018','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00018','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00019','ET 2.7','2.7. O BNDES poderá, a qualquer momento, realizar diligências complementares para a verificação das informações, documentos e artefatos enviados pela CONTRATADA, assim como para comprovação de que qualquer item relacionado ao Objeto entregue atende a todos os requisitos técnicos descritos por este documento.').
clause_of('c017_2026_et_00019','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',19,'2.7. O BNDES poderá, a qualquer momento, realizar diligências complementares para a verificação das informações, documentos e artefatos enviados pela CONTRATADA, assim como para comprovação de que qualquer item relacionado ao Objeto entregue atende a todos os requisitos técnicos descritos por este documento.').
et_source_item('et_ocs_017_2026',19,'2.7').
et_source_location('et_ocs_017_2026',19,pages([23])).
et_specification('et_ocs_017_2026',19,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.7. O BNDES poderá, a qualquer momento, realizar diligências complementares para a verificação das informações, documentos e artefatos enviados pela CONTRATADA, assim como para comprovação de que qualquer item relacionado ao Objeto entregue atende a todos os requisitos técnicos descritos por este documento.').
et_provenance('c017_2026_et_00019','et_ocs_017_2026',paragraphs([19])).
et_provenance_page('c017_2026_et_00019','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00019','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00020','ET 2.8','2.8. O BNDES poderá solicitar reuniões periódicas com o preposto e/ou gerente de projeto com a finalidade de tratar questões referentes ao CONTRATO.').
clause_of('c017_2026_et_00020','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',20,'2.8. O BNDES poderá solicitar reuniões periódicas com o preposto e/ou gerente de projeto com a finalidade de tratar questões referentes ao CONTRATO.').
et_source_item('et_ocs_017_2026',20,'2.8').
et_source_location('et_ocs_017_2026',20,pages([23])).
et_specification('et_ocs_017_2026',20,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.8. O BNDES poderá solicitar reuniões periódicas com o preposto e/ou gerente de projeto com a finalidade de tratar questões referentes ao CONTRATO.').
et_provenance('c017_2026_et_00020','et_ocs_017_2026',paragraphs([20])).
et_provenance_page('c017_2026_et_00020','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00020','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00021','ET 2.9','2.9. Todos os materiais e documentações passíveis de serem entregues ao BNDES deve- rão ser entregues no formato digital (não impresso), a fim de mitigar impactos ambien- tais, conforme disposto na Política de Compras Sustentáveis do Sistema BNDES.').
clause_of('c017_2026_et_00021','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',21,'2.9. Todos os materiais e documentações passíveis de serem entregues ao BNDES deve- rão ser entregues no formato digital (não impresso), a fim de mitigar impactos ambien- tais, conforme disposto na Política de Compras Sustentáveis do Sistema BNDES.').
et_source_item('et_ocs_017_2026',21,'2.9').
et_source_location('et_ocs_017_2026',21,pages([23])).
et_specification('et_ocs_017_2026',21,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.9. Todos os materiais e documentações passíveis de serem entregues ao BNDES deve- rão ser entregues no formato digital (não impresso), a fim de mitigar impactos ambien- tais, conforme disposto na Política de Compras Sustentáveis do Sistema BNDES.').
et_provenance('c017_2026_et_00021','et_ocs_017_2026',paragraphs([21])).
et_provenance_page('c017_2026_et_00021','et_ocs_017_2026',pages([23])).
et_clause_scope('c017_2026_et_00021','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00022','ET 3','3. DETALHAMENTO DO OBJETO').
clause_of('c017_2026_et_00022','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',22,'3. DETALHAMENTO DO OBJETO').
et_source_item('et_ocs_017_2026',22,'3').
et_source_location('et_ocs_017_2026',22,pages([24])).
et_specification('et_ocs_017_2026',22,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3. DETALHAMENTO DO OBJETO').
et_provenance('c017_2026_et_00022','et_ocs_017_2026',paragraphs([22])).
et_provenance_page('c017_2026_et_00022','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00022','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00023','ET 3.1','3.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
clause_of('c017_2026_et_00023','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',23,'3.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
et_source_item('et_ocs_017_2026',23,'3.1').
et_source_location('et_ocs_017_2026',23,pages([24])).
et_specification('et_ocs_017_2026',23,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
et_provenance('c017_2026_et_00023','et_ocs_017_2026',paragraphs([23])).
et_provenance_page('c017_2026_et_00023','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00023','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00024','ET 3.1.1','3.1.1. O Serviço de Manutenção e Suporte Técnico envolverá todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.1.1, durante a vigência do contrato. A constar como exemplos:').
clause_of('c017_2026_et_00024','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',24,'3.1.1. O Serviço de Manutenção e Suporte Técnico envolverá todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.1.1, durante a vigência do contrato. A constar como exemplos:').
et_source_item('et_ocs_017_2026',24,'3.1.1').
et_source_location('et_ocs_017_2026',24,pages([24])).
et_specification('et_ocs_017_2026',24,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1. O Serviço de Manutenção e Suporte Técnico envolverá todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.1.1, durante a vigência do contrato. A constar como exemplos:').
et_provenance('c017_2026_et_00024','et_ocs_017_2026',paragraphs([24])).
et_provenance_page('c017_2026_et_00024','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00024','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00025','ET 3.1.1.1','3.1.1.1. Resolução de problemas e esclarecimentos a dúvidas relativas à utilização, con- figuração e melhores práticas para uso das funcionalidades da solução;').
clause_of('c017_2026_et_00025','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',25,'3.1.1.1. Resolução de problemas e esclarecimentos a dúvidas relativas à utilização, con- figuração e melhores práticas para uso das funcionalidades da solução;').
et_source_item('et_ocs_017_2026',25,'3.1.1.1').
et_source_location('et_ocs_017_2026',25,pages([24])).
et_specification('et_ocs_017_2026',25,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1.1. Resolução de problemas e esclarecimentos a dúvidas relativas à utilização, con- figuração e melhores práticas para uso das funcionalidades da solução;').
et_provenance('c017_2026_et_00025','et_ocs_017_2026',paragraphs([25])).
et_provenance_page('c017_2026_et_00025','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00025','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00026','ET 3.1.1.2','3.1.1.2. Resolução de problemas de desempenho da solução;').
clause_of('c017_2026_et_00026','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',26,'3.1.1.2. Resolução de problemas de desempenho da solução;').
et_source_item('et_ocs_017_2026',26,'3.1.1.2').
et_source_location('et_ocs_017_2026',26,pages([24])).
et_specification('et_ocs_017_2026',26,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1.2. Resolução de problemas de desempenho da solução;').
et_provenance('c017_2026_et_00026','et_ocs_017_2026',paragraphs([26])).
et_provenance_page('c017_2026_et_00026','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00026','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00027','ET 3.1.1.3','3.1.1.3. Resolução de problemas da solução que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funci- onalidades;').
clause_of('c017_2026_et_00027','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',27,'3.1.1.3. Resolução de problemas da solução que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funci- onalidades;').
et_source_item('et_ocs_017_2026',27,'3.1.1.3').
et_source_location('et_ocs_017_2026',27,pages([24])).
et_specification('et_ocs_017_2026',27,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1.3. Resolução de problemas da solução que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funci- onalidades;').
et_provenance('c017_2026_et_00027','et_ocs_017_2026',paragraphs([27])).
et_provenance_page('c017_2026_et_00027','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00027','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00028','ET 3.1.1.4','3.1.1.4. Disponibilização de documentos técnicos da fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
clause_of('c017_2026_et_00028','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',28,'3.1.1.4. Disponibilização de documentos técnicos da fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
et_source_item('et_ocs_017_2026',28,'3.1.1.4').
et_source_location('et_ocs_017_2026',28,pages([24])).
et_specification('et_ocs_017_2026',28,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1.4. Disponibilização de documentos técnicos da fabricante e de estrutura de pes- quisa em base de conhecimento para solução de problemas;').
et_provenance('c017_2026_et_00028','et_ocs_017_2026',paragraphs([28])).
et_provenance_page('c017_2026_et_00028','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00028','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00029','ET 3.1.1.5','3.1.1.5. Acesso às novas versões, atualizações e correções dos produtos HCLTech da solução, assim como suporte na implantação, caso solicitado.').
clause_of('c017_2026_et_00029','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',29,'3.1.1.5. Acesso às novas versões, atualizações e correções dos produtos HCLTech da solução, assim como suporte na implantação, caso solicitado.').
et_source_item('et_ocs_017_2026',29,'3.1.1.5').
et_source_location('et_ocs_017_2026',29,pages([24])).
et_specification('et_ocs_017_2026',29,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.1.5. Acesso às novas versões, atualizações e correções dos produtos HCLTech da solução, assim como suporte na implantação, caso solicitado.').
et_provenance('c017_2026_et_00029','et_ocs_017_2026',paragraphs([29])).
et_provenance_page('c017_2026_et_00029','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00029','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00030','ET 3.1.2','3.1.2. O Serviço de Manutenção e Suporte Técnico será acionado através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
clause_of('c017_2026_et_00030','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',30,'3.1.2. O Serviço de Manutenção e Suporte Técnico será acionado através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
et_source_item('et_ocs_017_2026',30,'3.1.2').
et_source_location('et_ocs_017_2026',30,pages([24])).
et_specification('et_ocs_017_2026',30,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.2. O Serviço de Manutenção e Suporte Técnico será acionado através da abertura de chamados via site Web ou correio eletrônico (e-mail).').
et_provenance('c017_2026_et_00030','et_ocs_017_2026',paragraphs([30])).
et_provenance_page('c017_2026_et_00030','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00030','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00031','ET 3.1.3','3.1.3. A CONTRATADA deverá disponibilizar um sistema web, número telefônico e en- dereço de correio eletrônico (e-mail) para acionamento do Serviço de Manutenção e Suporte Técnico, que deverá estar disponível 24 horas por dia, 7 dias por semana, inclusive feriados.').
clause_of('c017_2026_et_00031','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',31,'3.1.3. A CONTRATADA deverá disponibilizar um sistema web, número telefônico e en- dereço de correio eletrônico (e-mail) para acionamento do Serviço de Manutenção e Suporte Técnico, que deverá estar disponível 24 horas por dia, 7 dias por semana, inclusive feriados.').
et_source_item('et_ocs_017_2026',31,'3.1.3').
et_source_location('et_ocs_017_2026',31,pages([24])).
et_specification('et_ocs_017_2026',31,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3. A CONTRATADA deverá disponibilizar um sistema web, número telefônico e en- dereço de correio eletrônico (e-mail) para acionamento do Serviço de Manutenção e Suporte Técnico, que deverá estar disponível 24 horas por dia, 7 dias por semana, inclusive feriados.').
et_provenance('c017_2026_et_00031','et_ocs_017_2026',paragraphs([31])).
et_provenance_page('c017_2026_et_00031','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00031','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00032','ET 3.1.3.1','3.1.3.1. Serão aceitas indisponibilidades programadas desde que a CONTRATADA as informe previamente ao BNDES, com antecedência mínima de 24 horas, e que ofereça alternativas para a abertura de chamados.').
clause_of('c017_2026_et_00032','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',32,'3.1.3.1. Serão aceitas indisponibilidades programadas desde que a CONTRATADA as informe previamente ao BNDES, com antecedência mínima de 24 horas, e que ofereça alternativas para a abertura de chamados.').
et_source_item('et_ocs_017_2026',32,'3.1.3.1').
et_source_location('et_ocs_017_2026',32,pages([24])).
et_specification('et_ocs_017_2026',32,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3.1. Serão aceitas indisponibilidades programadas desde que a CONTRATADA as informe previamente ao BNDES, com antecedência mínima de 24 horas, e que ofereça alternativas para a abertura de chamados.').
et_provenance('c017_2026_et_00032','et_ocs_017_2026',paragraphs([32])).
et_provenance_page('c017_2026_et_00032','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00032','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00033','ET 3.1.3.2','3.1.3.2. A CONTRATADA poderá utilizar as ferramentas de abertura e gestão de cha- mados disponibilizadas pela fabricante, desde que:').
clause_of('c017_2026_et_00033','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',33,'3.1.3.2. A CONTRATADA poderá utilizar as ferramentas de abertura e gestão de cha- mados disponibilizadas pela fabricante, desde que:').
et_source_item('et_ocs_017_2026',33,'3.1.3.2').
et_source_location('et_ocs_017_2026',33,pages([24])).
et_specification('et_ocs_017_2026',33,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3.2. A CONTRATADA poderá utilizar as ferramentas de abertura e gestão de cha- mados disponibilizadas pela fabricante, desde que:').
et_provenance('c017_2026_et_00033','et_ocs_017_2026',paragraphs([33])).
et_provenance_page('c017_2026_et_00033','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00033','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00034','ET 3.1.3.2.1','3.1.3.2.1. Seja ela notificada e acompanhe o andamento de todos os chamados aber- tos pelo BNDES;').
clause_of('c017_2026_et_00034','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',34,'3.1.3.2.1. Seja ela notificada e acompanhe o andamento de todos os chamados aber- tos pelo BNDES;').
et_source_item('et_ocs_017_2026',34,'3.1.3.2.1').
et_source_location('et_ocs_017_2026',34,pages([24])).
et_specification('et_ocs_017_2026',34,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3.2.1. Seja ela notificada e acompanhe o andamento de todos os chamados aber- tos pelo BNDES;').
et_provenance('c017_2026_et_00034','et_ocs_017_2026',paragraphs([34])).
et_provenance_page('c017_2026_et_00034','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00034','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00035','ET 3.1.3.2.2','3.1.3.2.2. Informe, adicionalmente, seus contatos para que o BNDES possa escalar eventuais situações em que chamados não estejam atendendo aos Níveis').
clause_of('c017_2026_et_00035','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',35,'3.1.3.2.2. Informe, adicionalmente, seus contatos para que o BNDES possa escalar eventuais situações em que chamados não estejam atendendo aos Níveis').
et_source_item('et_ocs_017_2026',35,'3.1.3.2.2').
et_source_location('et_ocs_017_2026',35,pages([24])).
et_specification('et_ocs_017_2026',35,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3.2.2. Informe, adicionalmente, seus contatos para que o BNDES possa escalar eventuais situações em que chamados não estejam atendendo aos Níveis').
et_provenance('c017_2026_et_00035','et_ocs_017_2026',paragraphs([35])).
et_provenance_page('c017_2026_et_00035','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_et_00035','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00036','ET 3.1.3.2.2','de Serviço definidos (Item 3.1.7);').
clause_of('c017_2026_et_00036','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',36,'de Serviço definidos (Item 3.1.7);').
et_source_item('et_ocs_017_2026',36,'pagina_25').
et_source_location('et_ocs_017_2026',36,pages([25])).
et_specification('et_ocs_017_2026',36,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','de Serviço definidos (Item 3.1.7);').
et_provenance('c017_2026_et_00036','et_ocs_017_2026',paragraphs([36])).
et_provenance_page('c017_2026_et_00036','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00036','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00037','ET 3.1.3.2.3','3.1.3.2.3. Esteja ciente que o não cumprimento dos Níveis de Serviços estabelecidos pelo Item 3.1.7 serão de sua total responsabilidade e passíveis de ajustes de pagamento e/ou penalidades prevista pelo Item 9.').
clause_of('c017_2026_et_00037','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',37,'3.1.3.2.3. Esteja ciente que o não cumprimento dos Níveis de Serviços estabelecidos pelo Item 3.1.7 serão de sua total responsabilidade e passíveis de ajustes de pagamento e/ou penalidades prevista pelo Item 9.').
et_source_item('et_ocs_017_2026',37,'3.1.3.2.3').
et_source_location('et_ocs_017_2026',37,pages([25])).
et_specification('et_ocs_017_2026',37,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.3.2.3. Esteja ciente que o não cumprimento dos Níveis de Serviços estabelecidos pelo Item 3.1.7 serão de sua total responsabilidade e passíveis de ajustes de pagamento e/ou penalidades prevista pelo Item 9.').
et_provenance('c017_2026_et_00037','et_ocs_017_2026',paragraphs([37])).
et_provenance_page('c017_2026_et_00037','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00037','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00038','ET 3.1.4','3.1.4. O Serviço de Manutenção e Suporte Técnico deverá ser prestado no idioma portu- guês do Brasil, preferencialmente, ou no idioma inglês.').
clause_of('c017_2026_et_00038','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',38,'3.1.4. O Serviço de Manutenção e Suporte Técnico deverá ser prestado no idioma portu- guês do Brasil, preferencialmente, ou no idioma inglês.').
et_source_item('et_ocs_017_2026',38,'3.1.4').
et_source_location('et_ocs_017_2026',38,pages([25])).
et_specification('et_ocs_017_2026',38,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.4. O Serviço de Manutenção e Suporte Técnico deverá ser prestado no idioma portu- guês do Brasil, preferencialmente, ou no idioma inglês.').
et_provenance('c017_2026_et_00038','et_ocs_017_2026',paragraphs([38])).
et_provenance_page('c017_2026_et_00038','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00038','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00039','ET 3.1.5','3.1.5. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar necessários durante a vigência do contrato.').
clause_of('c017_2026_et_00039','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',39,'3.1.5. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar necessários durante a vigência do contrato.').
et_source_item('et_ocs_017_2026',39,'3.1.5').
et_source_location('et_ocs_017_2026',39,pages([25])).
et_specification('et_ocs_017_2026',39,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.5. O BNDES poderá realizar a abertura de tantos chamados técnicos quanto julgar necessários durante a vigência do contrato.').
et_provenance('c017_2026_et_00039','et_ocs_017_2026',paragraphs([39])).
et_provenance_page('c017_2026_et_00039','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00039','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00040','ET 3.1.6','3.1.6. Os chamados de suporte técnico abertos serão classificados em Níveis de Severi- dade pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios definidos na tabela do Item 3.1.7.').
clause_of('c017_2026_et_00040','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',40,'3.1.6. Os chamados de suporte técnico abertos serão classificados em Níveis de Severi- dade pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios definidos na tabela do Item 3.1.7.').
et_source_item('et_ocs_017_2026',40,'3.1.6').
et_source_location('et_ocs_017_2026',40,pages([25])).
et_specification('et_ocs_017_2026',40,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.6. Os chamados de suporte técnico abertos serão classificados em Níveis de Severi- dade pelos profissionais do BNDES, no ato da abertura, de acordo com os critérios definidos na tabela do Item 3.1.7.').
et_provenance('c017_2026_et_00040','et_ocs_017_2026',paragraphs([40])).
et_provenance_page('c017_2026_et_00040','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00040','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00041','ET 3.1.7','3.1.7. A tabela abaixo indica os Níveis de Severidade, o escopo de suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade atendimento O funcionamento, no ambiente de produção, de qualquer um dos produ- Severidade 1 tos listados no Item 1.1.1 está impossibilitado ou severamente prejudi- 2 horas corridas cado. Severidade 2 O funcionamento, no ambiente de produção, de qualquer um dos produ- 4 horas úteis tos listados no Item 1.1.1 está severamente degradado ou limitado. O funcionamento, em qualquer ambiente, de qualquer um dos produtos listados no Item 1.1.1 está prejudicado ou apresenta degradação signifi- Severidade 3 cativa de desempenho; 8 horas úteis ou o funcionamento, em qualquer ambiente, de qualquer um dos produtos encontra-se funcionando com a implementação de uma solução de con- torno. Severidade 4 O BNDES requer informações, melhorias ou esclarecimentos relativos à 16 horas úteis documentação sem impacto imediato aos sistemas relacionados.').
clause_of('c017_2026_et_00041','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',41,'3.1.7. A tabela abaixo indica os Níveis de Severidade, o escopo de suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade atendimento O funcionamento, no ambiente de produção, de qualquer um dos produ- Severidade 1 tos listados no Item 1.1.1 está impossibilitado ou severamente prejudi- 2 horas corridas cado. Severidade 2 O funcionamento, no ambiente de produção, de qualquer um dos produ- 4 horas úteis tos listados no Item 1.1.1 está severamente degradado ou limitado. O funcionamento, em qualquer ambiente, de qualquer um dos produtos listados no Item 1.1.1 está prejudicado ou apresenta degradação signifi- Severidade 3 cativa de desempenho; 8 horas úteis ou o funcionamento, em qualquer ambiente, de qualquer um dos produtos encontra-se funcionando com a implementação de uma solução de con- torno. Severidade 4 O BNDES requer informações, melhorias ou esclarecimentos relativos à 16 horas úteis documentação sem impacto imediato aos sistemas relacionados.').
et_source_item('et_ocs_017_2026',41,'3.1.7').
et_source_location('et_ocs_017_2026',41,pages([25])).
et_specification('et_ocs_017_2026',41,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.7. A tabela abaixo indica os Níveis de Severidade, o escopo de suporte e o prazo para iniciar o atendimento. Prazo para iniciar Severidade Descrição da Severidade atendimento O funcionamento, no ambiente de produção, de qualquer um dos produ- Severidade 1 tos listados no Item 1.1.1 está impossibilitado ou severamente prejudi- 2 horas corridas cado. Severidade 2 O funcionamento, no ambiente de produção, de qualquer um dos produ- 4 horas úteis tos listados no Item 1.1.1 está severamente degradado ou limitado. O funcionamento, em qualquer ambiente, de qualquer um dos produtos listados no Item 1.1.1 está prejudicado ou apresenta degradação signifi- Severidade 3 cativa de desempenho; 8 horas úteis ou o funcionamento, em qualquer ambiente, de qualquer um dos produtos encontra-se funcionando com a implementação de uma solução de con- torno. Severidade 4 O BNDES requer informações, melhorias ou esclarecimentos relativos à 16 horas úteis documentação sem impacto imediato aos sistemas relacionados.').
et_provenance('c017_2026_et_00041','et_ocs_017_2026',paragraphs([41])).
et_provenance_page('c017_2026_et_00041','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00041','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00042','ET 3.1.8','3.1.8. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
clause_of('c017_2026_et_00042','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',42,'3.1.8. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
et_source_item('et_ocs_017_2026',42,'3.1.8').
et_source_location('et_ocs_017_2026',42,pages([25])).
et_specification('et_ocs_017_2026',42,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.8. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta- feira, exceto feriados.').
et_provenance('c017_2026_et_00042','et_ocs_017_2026',paragraphs([42])).
et_provenance_page('c017_2026_et_00042','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00042','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00043','ET 3.1.9','3.1.9. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
clause_of('c017_2026_et_00043','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',43,'3.1.9. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
et_source_item('et_ocs_017_2026',43,'3.1.9').
et_source_location('et_ocs_017_2026',43,pages([25])).
et_specification('et_ocs_017_2026',43,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.9. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados.').
et_provenance('c017_2026_et_00043','et_ocs_017_2026',paragraphs([43])).
et_provenance_page('c017_2026_et_00043','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00043','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00044','ET 3.1.10','3.1.10. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados encerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura.').
clause_of('c017_2026_et_00044','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',44,'3.1.10. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados encerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura.').
et_source_item('et_ocs_017_2026',44,'3.1.10').
et_source_location('et_ocs_017_2026',44,pages([25])).
et_specification('et_ocs_017_2026',44,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.10. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados encerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura.').
et_provenance('c017_2026_et_00044','et_ocs_017_2026',paragraphs([44])).
et_provenance_page('c017_2026_et_00044','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00044','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00045','ET 3.1.10.1','3.1.10.1. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções').
clause_of('c017_2026_et_00045','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',45,'3.1.10.1. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções').
et_source_item('et_ocs_017_2026',45,'3.1.10.1').
et_source_location('et_ocs_017_2026',45,pages([25])).
et_specification('et_ocs_017_2026',45,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.10.1. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções').
et_provenance('c017_2026_et_00045','et_ocs_017_2026',paragraphs([45])).
et_provenance_page('c017_2026_et_00045','et_ocs_017_2026',pages([25])).
et_clause_scope('c017_2026_et_00045','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00046','ET 3.1.10.1','de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRATADA.').
clause_of('c017_2026_et_00046','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',46,'de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRATADA.').
et_source_item('et_ocs_017_2026',46,'pagina_26').
et_source_location('et_ocs_017_2026',46,pages([26])).
et_specification('et_ocs_017_2026',46,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRATADA.').
et_provenance('c017_2026_et_00046','et_ocs_017_2026',paragraphs([46])).
et_provenance_page('c017_2026_et_00046','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00046','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00047','ET 3.1.10.2','3.1.10.2. Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES poderá a seu critério validar as justificativas da CONTRATADA com o fabricante.').
clause_of('c017_2026_et_00047','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',47,'3.1.10.2. Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES poderá a seu critério validar as justificativas da CONTRATADA com o fabricante.').
et_source_item('et_ocs_017_2026',47,'3.1.10.2').
et_source_location('et_ocs_017_2026',47,pages([26])).
et_specification('et_ocs_017_2026',47,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.10.2. Essas justificativas poderão ou não ser aceitas pelo BNDES. O BNDES poderá a seu critério validar as justificativas da CONTRATADA com o fabricante.').
et_provenance('c017_2026_et_00047','et_ocs_017_2026',paragraphs([47])).
et_provenance_page('c017_2026_et_00047','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00047','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00048','ET 3.1.11','3.1.11. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
clause_of('c017_2026_et_00048','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',48,'3.1.11. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
et_source_item('et_ocs_017_2026',48,'3.1.11').
et_source_location('et_ocs_017_2026',48,pages([26])).
et_specification('et_ocs_017_2026',48,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.11. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
et_provenance('c017_2026_et_00048','et_ocs_017_2026',paragraphs([48])).
et_provenance_page('c017_2026_et_00048','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00048','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00049','ET 3.1.11.1','3.1.11.1. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e manutenção;').
clause_of('c017_2026_et_00049','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',49,'3.1.11.1. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e manutenção;').
et_source_item('et_ocs_017_2026',49,'3.1.11.1').
et_source_location('et_ocs_017_2026',49,pages([26])).
et_specification('et_ocs_017_2026',49,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.11.1. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e manutenção;').
et_provenance('c017_2026_et_00049','et_ocs_017_2026',paragraphs([49])).
et_provenance_page('c017_2026_et_00049','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00049','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00050','ET 3.1.11.2','3.1.11.2. A comunicação do BNDES com esse profissional será realizada obrigatoria- mente em português do Brasil.').
clause_of('c017_2026_et_00050','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',50,'3.1.11.2. A comunicação do BNDES com esse profissional será realizada obrigatoria- mente em português do Brasil.').
et_source_item('et_ocs_017_2026',50,'3.1.11.2').
et_source_location('et_ocs_017_2026',50,pages([26])).
et_specification('et_ocs_017_2026',50,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.11.2. A comunicação do BNDES com esse profissional será realizada obrigatoria- mente em português do Brasil.').
et_provenance('c017_2026_et_00050','et_ocs_017_2026',paragraphs([50])).
et_provenance_page('c017_2026_et_00050','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00050','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00051','ET 3.1.12','3.1.12. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.1.1 deverão ser cor- rigidos pela CONTRATADA, sem ônus adicionais para o BNDES.').
clause_of('c017_2026_et_00051','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',51,'3.1.12. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.1.1 deverão ser cor- rigidos pela CONTRATADA, sem ônus adicionais para o BNDES.').
et_source_item('et_ocs_017_2026',51,'3.1.12').
et_source_location('et_ocs_017_2026',51,pages([26])).
et_specification('et_ocs_017_2026',51,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.12. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.1.1 deverão ser cor- rigidos pela CONTRATADA, sem ônus adicionais para o BNDES.').
et_provenance('c017_2026_et_00051','et_ocs_017_2026',paragraphs([51])).
et_provenance_page('c017_2026_et_00051','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00051','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00052','ET 3.1.13','3.1.13. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.1.1, bem como a todo patch e hot fix que forem lançados.').
clause_of('c017_2026_et_00052','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',52,'3.1.13. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.1.1, bem como a todo patch e hot fix que forem lançados.').
et_source_item('et_ocs_017_2026',52,'3.1.13').
et_source_location('et_ocs_017_2026',52,pages([26])).
et_specification('et_ocs_017_2026',52,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.13. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.1.1, bem como a todo patch e hot fix que forem lançados.').
et_provenance('c017_2026_et_00052','et_ocs_017_2026',paragraphs([52])).
et_provenance_page('c017_2026_et_00052','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00052','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00053','ET 3.1.14','3.1.14. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
clause_of('c017_2026_et_00053','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',53,'3.1.14. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
et_source_item('et_ocs_017_2026',53,'3.1.14').
et_source_location('et_ocs_017_2026',53,pages([26])).
et_specification('et_ocs_017_2026',53,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1.14. As correções lançadas e seus roteiros de implantação deverão estar disponíveis ao BNDES para download, via Internet.').
et_provenance('c017_2026_et_00053','et_ocs_017_2026',paragraphs([53])).
et_provenance_page('c017_2026_et_00053','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00053','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00054','ET 3.2','3.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
clause_of('c017_2026_et_00054','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',54,'3.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
et_source_item('et_ocs_017_2026',54,'3.2').
et_source_location('et_ocs_017_2026',54,pages([26])).
et_specification('et_ocs_017_2026',54,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
et_provenance('c017_2026_et_00054','et_ocs_017_2026',paragraphs([54])).
et_provenance_page('c017_2026_et_00054','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00054','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00055','ET 3.2.1','3.2.1. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES constitui-se de todas as atividades relacionadas à atualiza- ção de versão das instâncias de HCL Portal Server e HCL Web Content Manager (e de quaisquer subcomponentes dos produtos) que compõem o Portal Institucional do BNDES1, desde o planejamento inicial das atividades até a sua completa imple- mentação e validação.').
clause_of('c017_2026_et_00055','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',55,'3.2.1. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES constitui-se de todas as atividades relacionadas à atualiza- ção de versão das instâncias de HCL Portal Server e HCL Web Content Manager (e de quaisquer subcomponentes dos produtos) que compõem o Portal Institucional do BNDES1, desde o planejamento inicial das atividades até a sua completa imple- mentação e validação.').
et_source_item('et_ocs_017_2026',55,'3.2.1').
et_source_location('et_ocs_017_2026',55,pages([26])).
et_specification('et_ocs_017_2026',55,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.1. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES constitui-se de todas as atividades relacionadas à atualiza- ção de versão das instâncias de HCL Portal Server e HCL Web Content Manager (e de quaisquer subcomponentes dos produtos) que compõem o Portal Institucional do BNDES1, desde o planejamento inicial das atividades até a sua completa imple- mentação e validação.').
et_provenance('c017_2026_et_00055','et_ocs_017_2026',paragraphs([55])).
et_provenance_page('c017_2026_et_00055','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00055','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00056','ET 3.2.1.1','3.2.1.1. A descrição técnica da arquitetura, customizações e formas de uso do Portal Institucional do BNDES estão descritas no Anexo I a este documento.').
clause_of('c017_2026_et_00056','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',56,'3.2.1.1. A descrição técnica da arquitetura, customizações e formas de uso do Portal Institucional do BNDES estão descritas no Anexo I a este documento.').
et_source_item('et_ocs_017_2026',56,'3.2.1.1').
et_source_location('et_ocs_017_2026',56,pages([26])).
et_specification('et_ocs_017_2026',56,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.1.1. A descrição técnica da arquitetura, customizações e formas de uso do Portal Institucional do BNDES estão descritas no Anexo I a este documento.').
et_provenance('c017_2026_et_00056','et_ocs_017_2026',paragraphs([56])).
et_provenance_page('c017_2026_et_00056','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00056','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00057','ET 3.2.2','3.2.2. O serviço poderá ser prestado presencialmente – na sede do BNDES no Rio de https://www.bndes.gov.br/').
clause_of('c017_2026_et_00057','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',57,'3.2.2. O serviço poderá ser prestado presencialmente – na sede do BNDES no Rio de https://www.bndes.gov.br/').
et_source_item('et_ocs_017_2026',57,'3.2.2').
et_source_location('et_ocs_017_2026',57,pages([26])).
et_specification('et_ocs_017_2026',57,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.2. O serviço poderá ser prestado presencialmente – na sede do BNDES no Rio de https://www.bndes.gov.br/').
et_provenance('c017_2026_et_00057','et_ocs_017_2026',paragraphs([57])).
et_provenance_page('c017_2026_et_00057','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_et_00057','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00058','ET 3.2.2','Janeiro – ou remotamente.').
clause_of('c017_2026_et_00058','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',58,'Janeiro – ou remotamente.').
et_source_item('et_ocs_017_2026',58,'pagina_27').
et_source_location('et_ocs_017_2026',58,pages([27])).
et_specification('et_ocs_017_2026',58,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','Janeiro – ou remotamente.').
et_provenance('c017_2026_et_00058','et_ocs_017_2026',paragraphs([58])).
et_provenance_page('c017_2026_et_00058','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00058','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00059','ET 3.2.2.1','3.2.2.1. Caso a CONTRATADA opte por prestar os serviços de forma remota deverá atender a todos os regulamentos de segurança e políticas de acesso remoto ao ambiente interno do BNDES;').
clause_of('c017_2026_et_00059','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',59,'3.2.2.1. Caso a CONTRATADA opte por prestar os serviços de forma remota deverá atender a todos os regulamentos de segurança e políticas de acesso remoto ao ambiente interno do BNDES;').
et_source_item('et_ocs_017_2026',59,'3.2.2.1').
et_source_location('et_ocs_017_2026',59,pages([27])).
et_specification('et_ocs_017_2026',59,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.2.1. Caso a CONTRATADA opte por prestar os serviços de forma remota deverá atender a todos os regulamentos de segurança e políticas de acesso remoto ao ambiente interno do BNDES;').
et_provenance('c017_2026_et_00059','et_ocs_017_2026',paragraphs([59])).
et_provenance_page('c017_2026_et_00059','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00059','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00060','ET 3.2.2.2','3.2.2.2. Caso seja identificada a necessidade, pela natureza de alguma atividade relaci- onada aos serviços prestados, ou verificado algum impacto negativo importante na prestação desses serviços, unicamente por estarem sendo prestados de ma- neira remota, o BNDES poderá solicitar que essas atividades sejam executadas presencialmente.').
clause_of('c017_2026_et_00060','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',60,'3.2.2.2. Caso seja identificada a necessidade, pela natureza de alguma atividade relaci- onada aos serviços prestados, ou verificado algum impacto negativo importante na prestação desses serviços, unicamente por estarem sendo prestados de ma- neira remota, o BNDES poderá solicitar que essas atividades sejam executadas presencialmente.').
et_source_item('et_ocs_017_2026',60,'3.2.2.2').
et_source_location('et_ocs_017_2026',60,pages([27])).
et_specification('et_ocs_017_2026',60,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.2.2. Caso seja identificada a necessidade, pela natureza de alguma atividade relaci- onada aos serviços prestados, ou verificado algum impacto negativo importante na prestação desses serviços, unicamente por estarem sendo prestados de ma- neira remota, o BNDES poderá solicitar que essas atividades sejam executadas presencialmente.').
et_provenance('c017_2026_et_00060','et_ocs_017_2026',paragraphs([60])).
et_provenance_page('c017_2026_et_00060','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00060','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00061','ET 3.2.3','3.2.3. Toda documentação gerada durante a execução do Serviço de Atualização de Ver- são dos produtos HCLTech utilizados pelo Site Institucional do BNDES será de pro- priedade do BNDES e, portanto, sujeitas as suas regras de segurança da informa- ção.').
clause_of('c017_2026_et_00061','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',61,'3.2.3. Toda documentação gerada durante a execução do Serviço de Atualização de Ver- são dos produtos HCLTech utilizados pelo Site Institucional do BNDES será de pro- priedade do BNDES e, portanto, sujeitas as suas regras de segurança da informa- ção.').
et_source_item('et_ocs_017_2026',61,'3.2.3').
et_source_location('et_ocs_017_2026',61,pages([27])).
et_specification('et_ocs_017_2026',61,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.3. Toda documentação gerada durante a execução do Serviço de Atualização de Ver- são dos produtos HCLTech utilizados pelo Site Institucional do BNDES será de pro- priedade do BNDES e, portanto, sujeitas as suas regras de segurança da informa- ção.').
et_provenance('c017_2026_et_00061','et_ocs_017_2026',paragraphs([61])).
et_provenance_page('c017_2026_et_00061','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00061','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00062','ET 3.2.4','3.2.4. Fará parte do serviço:').
clause_of('c017_2026_et_00062','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',62,'3.2.4. Fará parte do serviço:').
et_source_item('et_ocs_017_2026',62,'3.2.4').
et_source_location('et_ocs_017_2026',62,pages([27])).
et_specification('et_ocs_017_2026',62,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4. Fará parte do serviço:').
et_provenance('c017_2026_et_00062','et_ocs_017_2026',paragraphs([62])).
et_provenance_page('c017_2026_et_00062','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00062','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00063','ET 3.2.4.1','3.2.4.1. Planejamento e definição de cronograma de atividades detalhado;').
clause_of('c017_2026_et_00063','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',63,'3.2.4.1. Planejamento e definição de cronograma de atividades detalhado;').
et_source_item('et_ocs_017_2026',63,'3.2.4.1').
et_source_location('et_ocs_017_2026',63,pages([27])).
et_specification('et_ocs_017_2026',63,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.1. Planejamento e definição de cronograma de atividades detalhado;').
et_provenance('c017_2026_et_00063','et_ocs_017_2026',paragraphs([63])).
et_provenance_page('c017_2026_et_00063','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00063','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00064','ET 3.2.4.2','3.2.4.2. Atualização de todos os componentes da solução atualmente disponíveis nas instâncias do HCL Portal Server e HCL Web Content Manager do BNDES para as versões mais recentes disponibilizadas pela fabricante;').
clause_of('c017_2026_et_00064','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',64,'3.2.4.2. Atualização de todos os componentes da solução atualmente disponíveis nas instâncias do HCL Portal Server e HCL Web Content Manager do BNDES para as versões mais recentes disponibilizadas pela fabricante;').
et_source_item('et_ocs_017_2026',64,'3.2.4.2').
et_source_location('et_ocs_017_2026',64,pages([27])).
et_specification('et_ocs_017_2026',64,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.2. Atualização de todos os componentes da solução atualmente disponíveis nas instâncias do HCL Portal Server e HCL Web Content Manager do BNDES para as versões mais recentes disponibilizadas pela fabricante;').
et_provenance('c017_2026_et_00064','et_ocs_017_2026',paragraphs([64])).
et_provenance_page('c017_2026_et_00064','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00064','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00065','ET 3.2.4.3','3.2.4.3. Atualização ou migração dos componentes para a versão mais recente do Red Hat Enterprise Linux (RHEL), disponibilizado pela fabricante;').
clause_of('c017_2026_et_00065','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',65,'3.2.4.3. Atualização ou migração dos componentes para a versão mais recente do Red Hat Enterprise Linux (RHEL), disponibilizado pela fabricante;').
et_source_item('et_ocs_017_2026',65,'3.2.4.3').
et_source_location('et_ocs_017_2026',65,pages([27])).
et_specification('et_ocs_017_2026',65,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.3. Atualização ou migração dos componentes para a versão mais recente do Red Hat Enterprise Linux (RHEL), disponibilizado pela fabricante;').
et_provenance('c017_2026_et_00065','et_ocs_017_2026',paragraphs([65])).
et_provenance_page('c017_2026_et_00065','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00065','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00066','ET 3.2.4.3.1','3.2.4.3.1. O BNDES irá disponibilizar as licenças RHEL necessárias;').
clause_of('c017_2026_et_00066','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',66,'3.2.4.3.1. O BNDES irá disponibilizar as licenças RHEL necessárias;').
et_source_item('et_ocs_017_2026',66,'3.2.4.3.1').
et_source_location('et_ocs_017_2026',66,pages([27])).
et_specification('et_ocs_017_2026',66,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.3.1. O BNDES irá disponibilizar as licenças RHEL necessárias;').
et_provenance('c017_2026_et_00066','et_ocs_017_2026',paragraphs([66])).
et_provenance_page('c017_2026_et_00066','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00066','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00067','ET 3.2.4.3.2','3.2.4.3.2. O BNDES realizará a atualização do sistema operacional, conforme requisi- tos do produto, a ser indicado pela CONTRATADA;').
clause_of('c017_2026_et_00067','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',67,'3.2.4.3.2. O BNDES realizará a atualização do sistema operacional, conforme requisi- tos do produto, a ser indicado pela CONTRATADA;').
et_source_item('et_ocs_017_2026',67,'3.2.4.3.2').
et_source_location('et_ocs_017_2026',67,pages([27])).
et_specification('et_ocs_017_2026',67,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.3.2. O BNDES realizará a atualização do sistema operacional, conforme requisi- tos do produto, a ser indicado pela CONTRATADA;').
et_provenance('c017_2026_et_00067','et_ocs_017_2026',paragraphs([67])).
et_provenance_page('c017_2026_et_00067','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00067','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00068','ET 3.2.4.3.3','3.2.4.3.3. Atualmente, o HCL Portal Server e HCL Web Content Manager estão em execução no RHEL 7.').
clause_of('c017_2026_et_00068','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',68,'3.2.4.3.3. Atualmente, o HCL Portal Server e HCL Web Content Manager estão em execução no RHEL 7.').
et_source_item('et_ocs_017_2026',68,'3.2.4.3.3').
et_source_location('et_ocs_017_2026',68,pages([27])).
et_specification('et_ocs_017_2026',68,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.3.3. Atualmente, o HCL Portal Server e HCL Web Content Manager estão em execução no RHEL 7.').
et_provenance('c017_2026_et_00068','et_ocs_017_2026',paragraphs([68])).
et_provenance_page('c017_2026_et_00068','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00068','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00069','ET 3.2.4.4','3.2.4.4. Eventuais ajustes nas aplicações no Portal em decorrência de incompatibilidade de versões;').
clause_of('c017_2026_et_00069','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',69,'3.2.4.4. Eventuais ajustes nas aplicações no Portal em decorrência de incompatibilidade de versões;').
et_source_item('et_ocs_017_2026',69,'3.2.4.4').
et_source_location('et_ocs_017_2026',69,pages([27])).
et_specification('et_ocs_017_2026',69,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.4. Eventuais ajustes nas aplicações no Portal em decorrência de incompatibilidade de versões;').
et_provenance('c017_2026_et_00069','et_ocs_017_2026',paragraphs([69])).
et_provenance_page('c017_2026_et_00069','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00069','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00070','ET 3.2.4.4.1','3.2.4.4.1. O código fonte de todas as aplicações está sob controle do BNDES, que auxiliará nessas atividades;').
clause_of('c017_2026_et_00070','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',70,'3.2.4.4.1. O código fonte de todas as aplicações está sob controle do BNDES, que auxiliará nessas atividades;').
et_source_item('et_ocs_017_2026',70,'3.2.4.4.1').
et_source_location('et_ocs_017_2026',70,pages([27])).
et_specification('et_ocs_017_2026',70,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.4.1. O código fonte de todas as aplicações está sob controle do BNDES, que auxiliará nessas atividades;').
et_provenance('c017_2026_et_00070','et_ocs_017_2026',paragraphs([70])).
et_provenance_page('c017_2026_et_00070','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00070','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00071','ET 3.2.4.5','3.2.4.5. Eventuais ajustes necessários ao bom funcionamento do Site Institucional do').
clause_of('c017_2026_et_00071','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',71,'3.2.4.5. Eventuais ajustes necessários ao bom funcionamento do Site Institucional do').
et_source_item('et_ocs_017_2026',71,'3.2.4.5').
et_source_location('et_ocs_017_2026',71,pages([27])).
et_specification('et_ocs_017_2026',71,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.4.5. Eventuais ajustes necessários ao bom funcionamento do Site Institucional do').
et_provenance('c017_2026_et_00071','et_ocs_017_2026',paragraphs([71])).
et_provenance_page('c017_2026_et_00071','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_et_00071','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00072','ET 3.2.4.5','BNDES, em especial, em relação a desempenho (performance tuning) e confi- guração de cache e stateless friendly URLs.').
clause_of('c017_2026_et_00072','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',72,'BNDES, em especial, em relação a desempenho (performance tuning) e confi- guração de cache e stateless friendly URLs.').
et_source_item('et_ocs_017_2026',72,'pagina_28').
et_source_location('et_ocs_017_2026',72,pages([28])).
et_specification('et_ocs_017_2026',72,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','BNDES, em especial, em relação a desempenho (performance tuning) e confi- guração de cache e stateless friendly URLs.').
et_provenance('c017_2026_et_00072','et_ocs_017_2026',paragraphs([72])).
et_provenance_page('c017_2026_et_00072','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00072','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00073','ET 3.2.5','3.2.5. Não fará parte deste serviço:').
clause_of('c017_2026_et_00073','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',73,'3.2.5. Não fará parte deste serviço:').
et_source_item('et_ocs_017_2026',73,'3.2.5').
et_source_location('et_ocs_017_2026',73,pages([28])).
et_specification('et_ocs_017_2026',73,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.5. Não fará parte deste serviço:').
et_provenance('c017_2026_et_00073','et_ocs_017_2026',paragraphs([73])).
et_provenance_page('c017_2026_et_00073','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00073','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00074','ET 3.2.5.1','3.2.5.1. Implementar nas aplicações atualmente disponíveis no Portal novas funcionali- dades ou realizar modificações visuais no Site Institucional do BNDES que não sejam as necessárias para manter a mesma experiência atual para o público do sistema, mas na versão atualizada do produto;').
clause_of('c017_2026_et_00074','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',74,'3.2.5.1. Implementar nas aplicações atualmente disponíveis no Portal novas funcionali- dades ou realizar modificações visuais no Site Institucional do BNDES que não sejam as necessárias para manter a mesma experiência atual para o público do sistema, mas na versão atualizada do produto;').
et_source_item('et_ocs_017_2026',74,'3.2.5.1').
et_source_location('et_ocs_017_2026',74,pages([28])).
et_specification('et_ocs_017_2026',74,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.5.1. Implementar nas aplicações atualmente disponíveis no Portal novas funcionali- dades ou realizar modificações visuais no Site Institucional do BNDES que não sejam as necessárias para manter a mesma experiência atual para o público do sistema, mas na versão atualizada do produto;').
et_provenance('c017_2026_et_00074','et_ocs_017_2026',paragraphs([74])).
et_provenance_page('c017_2026_et_00074','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00074','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00075','ET 3.2.5.2','3.2.5.2. Alteração na arquitetura do HCL Portal Server ou HCL Web Content Manager, a não ser que seja exigido pelas versões mais recentes do produto.').
clause_of('c017_2026_et_00075','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',75,'3.2.5.2. Alteração na arquitetura do HCL Portal Server ou HCL Web Content Manager, a não ser que seja exigido pelas versões mais recentes do produto.').
et_source_item('et_ocs_017_2026',75,'3.2.5.2').
et_source_location('et_ocs_017_2026',75,pages([28])).
et_specification('et_ocs_017_2026',75,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.5.2. Alteração na arquitetura do HCL Portal Server ou HCL Web Content Manager, a não ser que seja exigido pelas versões mais recentes do produto.').
et_provenance('c017_2026_et_00075','et_ocs_017_2026',paragraphs([75])).
et_provenance_page('c017_2026_et_00075','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00075','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00076','ET 3.2.6','3.2.6. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES iniciará em até 10 dias úteis após a solicitação formal a ser realizada pelo Gestor do Contrato.').
clause_of('c017_2026_et_00076','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',76,'3.2.6. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES iniciará em até 10 dias úteis após a solicitação formal a ser realizada pelo Gestor do Contrato.').
et_source_item('et_ocs_017_2026',76,'3.2.6').
et_source_location('et_ocs_017_2026',76,pages([28])).
et_specification('et_ocs_017_2026',76,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.6. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES iniciará em até 10 dias úteis após a solicitação formal a ser realizada pelo Gestor do Contrato.').
et_provenance('c017_2026_et_00076','et_ocs_017_2026',paragraphs([76])).
et_provenance_page('c017_2026_et_00076','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00076','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00077','ET 3.2.6.1','3.2.6.1. Dentro desse período deverão ser apresentados os Termos de Confidenciali- dade de todos os profissionais que participarão da execução do serviço, con- forme modelos anexados ao Edital;').
clause_of('c017_2026_et_00077','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',77,'3.2.6.1. Dentro desse período deverão ser apresentados os Termos de Confidenciali- dade de todos os profissionais que participarão da execução do serviço, con- forme modelos anexados ao Edital;').
et_source_item('et_ocs_017_2026',77,'3.2.6.1').
et_source_location('et_ocs_017_2026',77,pages([28])).
et_specification('et_ocs_017_2026',77,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.6.1. Dentro desse período deverão ser apresentados os Termos de Confidenciali- dade de todos os profissionais que participarão da execução do serviço, con- forme modelos anexados ao Edital;').
et_provenance('c017_2026_et_00077','et_ocs_017_2026',paragraphs([77])).
et_provenance_page('c017_2026_et_00077','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00077','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00078','ET 3.2.7','3.2.7. O gerenciamento do projeto e coordenação de todas as atividades relacionadas a prestação deste serviço será de responsabilidade da CONTRATADA.').
clause_of('c017_2026_et_00078','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',78,'3.2.7. O gerenciamento do projeto e coordenação de todas as atividades relacionadas a prestação deste serviço será de responsabilidade da CONTRATADA.').
et_source_item('et_ocs_017_2026',78,'3.2.7').
et_source_location('et_ocs_017_2026',78,pages([28])).
et_specification('et_ocs_017_2026',78,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.7. O gerenciamento do projeto e coordenação de todas as atividades relacionadas a prestação deste serviço será de responsabilidade da CONTRATADA.').
et_provenance('c017_2026_et_00078','et_ocs_017_2026',paragraphs([78])).
et_provenance_page('c017_2026_et_00078','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00078','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00079','ET 3.2.8','3.2.8. O início deste serviço será marcado por uma Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas, bem como, discutidos e esclarecidos todos os questionamentos técnicos para execução do pro- jeto;').
clause_of('c017_2026_et_00079','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',79,'3.2.8. O início deste serviço será marcado por uma Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas, bem como, discutidos e esclarecidos todos os questionamentos técnicos para execução do pro- jeto;').
et_source_item('et_ocs_017_2026',79,'3.2.8').
et_source_location('et_ocs_017_2026',79,pages([28])).
et_specification('et_ocs_017_2026',79,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.8. O início deste serviço será marcado por uma Reunião de Abertura do Projeto com a equipe do BNDES, onde serão apresentadas as equipes envolvidas, bem como, discutidos e esclarecidos todos os questionamentos técnicos para execução do pro- jeto;').
et_provenance('c017_2026_et_00079','et_ocs_017_2026',paragraphs([79])).
et_provenance_page('c017_2026_et_00079','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00079','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00080','ET 3.2.9','3.2.9. A CONTRATADA deverá apresentar, em até 20 dias úteis, contados a partir da Reunião de Abertura do Projeto, um Plano de Atualização contendo o cronograma com todas as etapas e prazos.').
clause_of('c017_2026_et_00080','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',80,'3.2.9. A CONTRATADA deverá apresentar, em até 20 dias úteis, contados a partir da Reunião de Abertura do Projeto, um Plano de Atualização contendo o cronograma com todas as etapas e prazos.').
et_source_item('et_ocs_017_2026',80,'3.2.9').
et_source_location('et_ocs_017_2026',80,pages([28])).
et_specification('et_ocs_017_2026',80,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.9. A CONTRATADA deverá apresentar, em até 20 dias úteis, contados a partir da Reunião de Abertura do Projeto, um Plano de Atualização contendo o cronograma com todas as etapas e prazos.').
et_provenance('c017_2026_et_00080','et_ocs_017_2026',paragraphs([80])).
et_provenance_page('c017_2026_et_00080','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00080','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00081','ET 3.2.9.1','3.2.9.1. O Plano de Atualização deverá ser validado pelo BNDES;').
clause_of('c017_2026_et_00081','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',81,'3.2.9.1. O Plano de Atualização deverá ser validado pelo BNDES;').
et_source_item('et_ocs_017_2026',81,'3.2.9.1').
et_source_location('et_ocs_017_2026',81,pages([28])).
et_specification('et_ocs_017_2026',81,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.9.1. O Plano de Atualização deverá ser validado pelo BNDES;').
et_provenance('c017_2026_et_00081','et_ocs_017_2026',paragraphs([81])).
et_provenance_page('c017_2026_et_00081','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00081','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00082','ET 3.2.9.2','3.2.9.2. Caso seja identificada a necessidade de ajustes, a CONTRATADA terá até 5 dias úteis para realizar todas as correções.').
clause_of('c017_2026_et_00082','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',82,'3.2.9.2. Caso seja identificada a necessidade de ajustes, a CONTRATADA terá até 5 dias úteis para realizar todas as correções.').
et_source_item('et_ocs_017_2026',82,'3.2.9.2').
et_source_location('et_ocs_017_2026',82,pages([28])).
et_specification('et_ocs_017_2026',82,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.9.2. Caso seja identificada a necessidade de ajustes, a CONTRATADA terá até 5 dias úteis para realizar todas as correções.').
et_provenance('c017_2026_et_00082','et_ocs_017_2026',paragraphs([82])).
et_provenance_page('c017_2026_et_00082','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00082','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00083','ET 3.2.10','3.2.10. Após o aceite do Plano de Atualização pelo BNDES, a CONTRATADA terá o prazo máximo de 120 dias úteis para finalizar o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
clause_of('c017_2026_et_00083','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',83,'3.2.10. Após o aceite do Plano de Atualização pelo BNDES, a CONTRATADA terá o prazo máximo de 120 dias úteis para finalizar o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
et_source_item('et_ocs_017_2026',83,'3.2.10').
et_source_location('et_ocs_017_2026',83,pages([28])).
et_specification('et_ocs_017_2026',83,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.10. Após o aceite do Plano de Atualização pelo BNDES, a CONTRATADA terá o prazo máximo de 120 dias úteis para finalizar o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
et_provenance('c017_2026_et_00083','et_ocs_017_2026',paragraphs([83])).
et_provenance_page('c017_2026_et_00083','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_et_00083','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00084','ET 3.2.11','3.2.11. Todas as atividades relacionadas a este serviço deverão ocorrer em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dia não útil, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
clause_of('c017_2026_et_00084','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',84,'3.2.11. Todas as atividades relacionadas a este serviço deverão ocorrer em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dia não útil, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_source_item('et_ocs_017_2026',84,'3.2.11').
et_source_location('et_ocs_017_2026',84,pages([29])).
et_specification('et_ocs_017_2026',84,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.11. Todas as atividades relacionadas a este serviço deverão ocorrer em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dia não útil, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_provenance('c017_2026_et_00084','et_ocs_017_2026',paragraphs([84])).
et_provenance_page('c017_2026_et_00084','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00084','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00085','ET 3.2.12','3.2.12. Todo o processo de implantação deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da plata- forma contratada durante a implantação e configuração.').
clause_of('c017_2026_et_00085','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',85,'3.2.12. Todo o processo de implantação deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da plata- forma contratada durante a implantação e configuração.').
et_source_item('et_ocs_017_2026',85,'3.2.12').
et_source_location('et_ocs_017_2026',85,pages([29])).
et_specification('et_ocs_017_2026',85,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.12. Todo o processo de implantação deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da plata- forma contratada durante a implantação e configuração.').
et_provenance('c017_2026_et_00085','et_ocs_017_2026',paragraphs([85])).
et_provenance_page('c017_2026_et_00085','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00085','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00086','ET 3.2.13','3.2.13. As atividades deverão seguir, quando necessário, todos os procedimentos internos do BNDES, incluindo os processos de registro e aprovação de mudanças, libera- ções e tratamento de incidentes.').
clause_of('c017_2026_et_00086','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',86,'3.2.13. As atividades deverão seguir, quando necessário, todos os procedimentos internos do BNDES, incluindo os processos de registro e aprovação de mudanças, libera- ções e tratamento de incidentes.').
et_source_item('et_ocs_017_2026',86,'3.2.13').
et_source_location('et_ocs_017_2026',86,pages([29])).
et_specification('et_ocs_017_2026',86,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.13. As atividades deverão seguir, quando necessário, todos os procedimentos internos do BNDES, incluindo os processos de registro e aprovação de mudanças, libera- ções e tratamento de incidentes.').
et_provenance('c017_2026_et_00086','et_ocs_017_2026',paragraphs([86])).
et_provenance_page('c017_2026_et_00086','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00086','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00087','ET 3.2.14','3.2.14. Os erros e problemas que ocorrerem durante a execução deste serviço deverão ser tratados e resolvidos pela CONTRATADA.').
clause_of('c017_2026_et_00087','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',87,'3.2.14. Os erros e problemas que ocorrerem durante a execução deste serviço deverão ser tratados e resolvidos pela CONTRATADA.').
et_source_item('et_ocs_017_2026',87,'3.2.14').
et_source_location('et_ocs_017_2026',87,pages([29])).
et_specification('et_ocs_017_2026',87,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.14. Os erros e problemas que ocorrerem durante a execução deste serviço deverão ser tratados e resolvidos pela CONTRATADA.').
et_provenance('c017_2026_et_00087','et_ocs_017_2026',paragraphs([87])).
et_provenance_page('c017_2026_et_00087','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00087','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00088','ET 3.2.15','3.2.15. Finalizadas as atividades relacionadas ao serviço, será emitido pelo BNDES, em até 5 dias úteis, o respectivo Termo de Recebimento Definitivo, autorizando o fatu- ramento do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
clause_of('c017_2026_et_00088','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',88,'3.2.15. Finalizadas as atividades relacionadas ao serviço, será emitido pelo BNDES, em até 5 dias úteis, o respectivo Termo de Recebimento Definitivo, autorizando o fatu- ramento do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
et_source_item('et_ocs_017_2026',88,'3.2.15').
et_source_location('et_ocs_017_2026',88,pages([29])).
et_specification('et_ocs_017_2026',88,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2.15. Finalizadas as atividades relacionadas ao serviço, será emitido pelo BNDES, em até 5 dias úteis, o respectivo Termo de Recebimento Definitivo, autorizando o fatu- ramento do Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES.').
et_provenance('c017_2026_et_00088','et_ocs_017_2026',paragraphs([88])).
et_provenance_page('c017_2026_et_00088','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00088','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00089','ET 4','4. RECEBIMENTO E CONDIÇÕES PARA PAGAMENTO').
clause_of('c017_2026_et_00089','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',89,'4. RECEBIMENTO E CONDIÇÕES PARA PAGAMENTO').
et_source_item('et_ocs_017_2026',89,'4').
et_source_location('et_ocs_017_2026',89,pages([29])).
et_specification('et_ocs_017_2026',89,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4. RECEBIMENTO E CONDIÇÕES PARA PAGAMENTO').
et_provenance('c017_2026_et_00089','et_ocs_017_2026',paragraphs([89])).
et_provenance_page('c017_2026_et_00089','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00089','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00090','ET 4.1','4.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
clause_of('c017_2026_et_00090','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',90,'4.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
et_source_item('et_ocs_017_2026',90,'4.1').
et_source_location('et_ocs_017_2026',90,pages([29])).
et_specification('et_ocs_017_2026',90,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1. SERVIÇO DE MANUTENÇÃO E SUPORTE TÉCNICO').
et_provenance('c017_2026_et_00090','et_ocs_017_2026',paragraphs([90])).
et_provenance_page('c017_2026_et_00090','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00090','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00091','ET 4.1.1','4.1.1. O pagamento referente ao Serviço de Manutenção e Suporte Técnico será efetuado em parcelas anuais, de forma antecipada ao início da prestação de serviços, mas somente após a emissão do certificado de Prova de Titularidade (Proof of Entitle- ment) emitida pela HCLTech em nome do BNDES.').
clause_of('c017_2026_et_00091','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',91,'4.1.1. O pagamento referente ao Serviço de Manutenção e Suporte Técnico será efetuado em parcelas anuais, de forma antecipada ao início da prestação de serviços, mas somente após a emissão do certificado de Prova de Titularidade (Proof of Entitle- ment) emitida pela HCLTech em nome do BNDES.').
et_source_item('et_ocs_017_2026',91,'4.1.1').
et_source_location('et_ocs_017_2026',91,pages([29])).
et_specification('et_ocs_017_2026',91,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1.1. O pagamento referente ao Serviço de Manutenção e Suporte Técnico será efetuado em parcelas anuais, de forma antecipada ao início da prestação de serviços, mas somente após a emissão do certificado de Prova de Titularidade (Proof of Entitle- ment) emitida pela HCLTech em nome do BNDES.').
et_provenance('c017_2026_et_00091','et_ocs_017_2026',paragraphs([91])).
et_provenance_page('c017_2026_et_00091','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00091','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00092','ET 4.1.1.1','4.1.1.1. O pagamento do Serviço de Manutenção e Suporte Técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
clause_of('c017_2026_et_00092','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',92,'4.1.1.1. O pagamento do Serviço de Manutenção e Suporte Técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
et_source_item('et_ocs_017_2026',92,'4.1.1.1').
et_source_location('et_ocs_017_2026',92,pages([29])).
et_specification('et_ocs_017_2026',92,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1.1.1. O pagamento do Serviço de Manutenção e Suporte Técnico estará condicionado à validação da regularidade do certificado de Prova de Titularidade, durante todo o período contratual.').
et_provenance('c017_2026_et_00092','et_ocs_017_2026',paragraphs([92])).
et_provenance_page('c017_2026_et_00092','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00092','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00093','ET 4.1.2','4.1.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of('c017_2026_et_00093','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',93,'4.1.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_017_2026',93,'4.1.2').
et_source_location('et_ocs_017_2026',93,pages([29])).
et_specification('et_ocs_017_2026',93,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_provenance('c017_2026_et_00093','et_ocs_017_2026',paragraphs([93])).
et_provenance_page('c017_2026_et_00093','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00093','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00094','ET 4.1.3','4.1.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas').
clause_of('c017_2026_et_00094','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',94,'4.1.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas').
et_source_item('et_ocs_017_2026',94,'4.1.3').
et_source_location('et_ocs_017_2026',94,pages([29])).
et_specification('et_ocs_017_2026',94,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas').
et_provenance('c017_2026_et_00094','et_ocs_017_2026',paragraphs([94])).
et_provenance_page('c017_2026_et_00094','et_ocs_017_2026',pages([29])).
et_clause_scope('c017_2026_et_00094','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00095','ET 4.1.3','pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRA- TADA emitir novo documento de cobrança com nova data para pagamento, respei- tando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c017_2026_et_00095','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',95,'pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRA- TADA emitir novo documento de cobrança com nova data para pagamento, respei- tando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_017_2026',95,'pagina_30').
et_source_location('et_ocs_017_2026',95,pages([30])).
et_specification('et_ocs_017_2026',95,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','pelo BNDES, seja comprovada a correção dos valores, será facultado à CONTRA- TADA emitir novo documento de cobrança com nova data para pagamento, respei- tando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c017_2026_et_00095','et_ocs_017_2026',paragraphs([95])).
et_provenance_page('c017_2026_et_00095','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00095','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00096','ET 4.2','4.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
clause_of('c017_2026_et_00096','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',96,'4.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
et_source_item('et_ocs_017_2026',96,'4.2').
et_source_location('et_ocs_017_2026',96,pages([30])).
et_specification('et_ocs_017_2026',96,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.2. SERVIÇO DE ATUALIZAÇÃO DE VERSÃO DOS PRODUTOS HCLTECH UTILIZA- DOS PELO SITE INSTITUCIONAL').
et_provenance('c017_2026_et_00096','et_ocs_017_2026',paragraphs([96])).
et_provenance_page('c017_2026_et_00096','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00096','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00097','ET 4.2.1','4.2.1. Após a emissão do Termo de Recebimento Definitivo relativo ao Serviço de Atuali- zação de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, pela Comissão de Recebimento, poderá ser criado o respectivo pedido de pagamento pela CONTRATADA, que será submetido ao Gestor do Contrato, res- ponsável por sua autorização.').
clause_of('c017_2026_et_00097','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',97,'4.2.1. Após a emissão do Termo de Recebimento Definitivo relativo ao Serviço de Atuali- zação de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, pela Comissão de Recebimento, poderá ser criado o respectivo pedido de pagamento pela CONTRATADA, que será submetido ao Gestor do Contrato, res- ponsável por sua autorização.').
et_source_item('et_ocs_017_2026',97,'4.2.1').
et_source_location('et_ocs_017_2026',97,pages([30])).
et_specification('et_ocs_017_2026',97,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.2.1. Após a emissão do Termo de Recebimento Definitivo relativo ao Serviço de Atuali- zação de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, pela Comissão de Recebimento, poderá ser criado o respectivo pedido de pagamento pela CONTRATADA, que será submetido ao Gestor do Contrato, res- ponsável por sua autorização.').
et_provenance('c017_2026_et_00097','et_ocs_017_2026',paragraphs([97])).
et_provenance_page('c017_2026_et_00097','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00097','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00098','ET 4.2.2','4.2.2. Aplica-se, também, ao pagamento referente a este serviço os Itens 4.1.2 e 4.1.3.').
clause_of('c017_2026_et_00098','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',98,'4.2.2. Aplica-se, também, ao pagamento referente a este serviço os Itens 4.1.2 e 4.1.3.').
et_source_item('et_ocs_017_2026',98,'4.2.2').
et_source_location('et_ocs_017_2026',98,pages([30])).
et_specification('et_ocs_017_2026',98,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.2.2. Aplica-se, também, ao pagamento referente a este serviço os Itens 4.1.2 e 4.1.3.').
et_provenance('c017_2026_et_00098','et_ocs_017_2026',paragraphs([98])).
et_provenance_page('c017_2026_et_00098','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00098','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00099','ET 5','5. PRAZOS CONTRATUAIS').
clause_of('c017_2026_et_00099','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',99,'5. PRAZOS CONTRATUAIS').
et_source_item('et_ocs_017_2026',99,'5').
et_source_location('et_ocs_017_2026',99,pages([30])).
et_specification('et_ocs_017_2026',99,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','5. PRAZOS CONTRATUAIS').
et_provenance('c017_2026_et_00099','et_ocs_017_2026',paragraphs([99])).
et_provenance_page('c017_2026_et_00099','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00099','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00100','ET 5.1','5.1. A vigência do contrato se iniciará na data da sua assinatura ou em 23/12/2025, o que ocorrer por último, e se encerrará após decorridos 24 meses da data de emissão, em nome do BNDES, das primeiras Provas de Titularidade referentes aos part numbers listados no Item 1.1.1 prorrogável por até 60 meses.').
clause_of('c017_2026_et_00100','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',100,'5.1. A vigência do contrato se iniciará na data da sua assinatura ou em 23/12/2025, o que ocorrer por último, e se encerrará após decorridos 24 meses da data de emissão, em nome do BNDES, das primeiras Provas de Titularidade referentes aos part numbers listados no Item 1.1.1 prorrogável por até 60 meses.').
et_source_item('et_ocs_017_2026',100,'5.1').
et_source_location('et_ocs_017_2026',100,pages([30])).
et_specification('et_ocs_017_2026',100,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','5.1. A vigência do contrato se iniciará na data da sua assinatura ou em 23/12/2025, o que ocorrer por último, e se encerrará após decorridos 24 meses da data de emissão, em nome do BNDES, das primeiras Provas de Titularidade referentes aos part numbers listados no Item 1.1.1 prorrogável por até 60 meses.').
et_provenance('c017_2026_et_00100','et_ocs_017_2026',paragraphs([100])).
et_provenance_page('c017_2026_et_00100','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00100','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00101','ET 6','6. REAJUSTE').
clause_of('c017_2026_et_00101','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',101,'6. REAJUSTE').
et_source_item('et_ocs_017_2026',101,'6').
et_source_location('et_ocs_017_2026',101,pages([30])).
et_specification('et_ocs_017_2026',101,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','6. REAJUSTE').
et_provenance('c017_2026_et_00101','et_ocs_017_2026',paragraphs([101])).
et_provenance_page('c017_2026_et_00101','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00101','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00102','ET 6.1','6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES.').
clause_of('c017_2026_et_00102','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',102,'6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES.').
et_source_item('et_ocs_017_2026',102,'6.1').
et_source_location('et_ocs_017_2026',102,pages([30])).
et_specification('et_ocs_017_2026',102,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','6.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES.').
et_provenance('c017_2026_et_00102','et_ocs_017_2026',paragraphs([102])).
et_provenance_page('c017_2026_et_00102','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00102','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00103','ET 6.2','6.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c017_2026_et_00103','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',103,'6.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_017_2026',103,'6.2').
et_source_location('et_ocs_017_2026',103,pages([30])).
et_specification('et_ocs_017_2026',103,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','6.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c017_2026_et_00103','et_ocs_017_2026',paragraphs([103])).
et_provenance_page('c017_2026_et_00103','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00103','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00104','ET 7','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c017_2026_et_00104','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',104,'7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_017_2026',104,'7').
et_source_location('et_ocs_017_2026',104,pages([30])).
et_specification('et_ocs_017_2026',104,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c017_2026_et_00104','et_ocs_017_2026',paragraphs([104])).
et_provenance_page('c017_2026_et_00104','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00104','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00105','ET 7.1','7.1. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
clause_of('c017_2026_et_00105','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',105,'7.1. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
et_source_item('et_ocs_017_2026',105,'7.1').
et_source_location('et_ocs_017_2026',105,pages([30])).
et_specification('et_ocs_017_2026',105,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','7.1. Informar, em até 10 (dez) dias úteis após assinatura do contrato, endereço de correio eletrônico e endereço do site para abertura de chamados referentes ao suporte téc- nico.').
et_provenance('c017_2026_et_00105','et_ocs_017_2026',paragraphs([105])).
et_provenance_page('c017_2026_et_00105','et_ocs_017_2026',pages([30])).
et_clause_scope('c017_2026_et_00105','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00106','ET 7.2','7.2. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante.').
clause_of('c017_2026_et_00106','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',106,'7.2. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante.').
et_source_item('et_ocs_017_2026',106,'7.2').
et_source_location('et_ocs_017_2026',106,pages([31])).
et_specification('et_ocs_017_2026',106,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','7.2. Garantir a emissão das subscrições nas datas corretas a fim de garantir a prestação dos serviços contratados e evitar questões legais com a fabricante.').
et_provenance('c017_2026_et_00106','et_ocs_017_2026',paragraphs([106])).
et_provenance_page('c017_2026_et_00106','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00106','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00107','ET 8','8. GARANTIA CONTRATUAL').
clause_of('c017_2026_et_00107','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',107,'8. GARANTIA CONTRATUAL').
et_source_item('et_ocs_017_2026',107,'8').
et_source_location('et_ocs_017_2026',107,pages([31])).
et_specification('et_ocs_017_2026',107,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','8. GARANTIA CONTRATUAL').
et_provenance('c017_2026_et_00107','et_ocs_017_2026',paragraphs([107])).
et_provenance_page('c017_2026_et_00107','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00107','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00108','ET 8.1','8.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a es- colher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
clause_of('c017_2026_et_00108','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',108,'8.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a es- colher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
et_source_item('et_ocs_017_2026',108,'8.1').
et_source_location('et_ocs_017_2026',108,pages([31])).
et_specification('et_ocs_017_2026',108,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','8.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a es- colher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
et_provenance('c017_2026_et_00108','et_ocs_017_2026',paragraphs([108])).
et_provenance_page('c017_2026_et_00108','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00108','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00109','ET 9','9. AJUSTES DE PAGAMENTO').
clause_of('c017_2026_et_00109','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',109,'9. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_017_2026',109,'9').
et_source_location('et_ocs_017_2026',109,pages([31])).
et_specification('et_ocs_017_2026',109,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9. AJUSTES DE PAGAMENTO').
et_provenance('c017_2026_et_00109','et_ocs_017_2026',paragraphs([109])).
et_provenance_page('c017_2026_et_00109','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00109','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00110','ET 9.1','9.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o Serviço de Ma- nutenção e Suporte Técnico, previsto no Item 3.1.7, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto de 0,1% (um décimo por cento), para cada hora de atraso no início do atendimento, na fatura anual do Serviço de Manutenção e Su- porte Técnico, calculado sobre seu valor.').
clause_of('c017_2026_et_00110','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',110,'9.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o Serviço de Ma- nutenção e Suporte Técnico, previsto no Item 3.1.7, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto de 0,1% (um décimo por cento), para cada hora de atraso no início do atendimento, na fatura anual do Serviço de Manutenção e Su- porte Técnico, calculado sobre seu valor.').
et_source_item('et_ocs_017_2026',110,'9.1').
et_source_location('et_ocs_017_2026',110,pages([31])).
et_specification('et_ocs_017_2026',110,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.1. Na hipótese de a CONTRATADA deixar de garantir os níveis para o Serviço de Ma- nutenção e Suporte Técnico, previsto no Item 3.1.7, por problemas alheios ao BNDES, ficará sujeita à aplicação de desconto de 0,1% (um décimo por cento), para cada hora de atraso no início do atendimento, na fatura anual do Serviço de Manutenção e Su- porte Técnico, calculado sobre seu valor.').
et_provenance('c017_2026_et_00110','et_ocs_017_2026',paragraphs([110])).
et_provenance_page('c017_2026_et_00110','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00110','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00111','ET 9.2','9.2. Em caso de frações de hora, os descontos estabelecidos no Item 9.1 serão calculados proporcionalmente.').
clause_of('c017_2026_et_00111','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',111,'9.2. Em caso de frações de hora, os descontos estabelecidos no Item 9.1 serão calculados proporcionalmente.').
et_source_item('et_ocs_017_2026',111,'9.2').
et_source_location('et_ocs_017_2026',111,pages([31])).
et_specification('et_ocs_017_2026',111,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.2. Em caso de frações de hora, os descontos estabelecidos no Item 9.1 serão calculados proporcionalmente.').
et_provenance('c017_2026_et_00111','et_ocs_017_2026',paragraphs([111])).
et_provenance_page('c017_2026_et_00111','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00111','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00112','ET 9.3','9.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c017_2026_et_00112','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',112,'9.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_017_2026',112,'9.3').
et_source_location('et_ocs_017_2026',112,pages([31])).
et_specification('et_ocs_017_2026',112,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.3. Os tempos para início de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c017_2026_et_00112','et_ocs_017_2026',paragraphs([112])).
et_provenance_page('c017_2026_et_00112','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00112','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00113','ET 9.4','9.4. Os descontos serão efetuados na fatura anual correspondente à competência imedia- tamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
clause_of('c017_2026_et_00113','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',113,'9.4. Os descontos serão efetuados na fatura anual correspondente à competência imedia- tamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
et_source_item('et_ocs_017_2026',113,'9.4').
et_source_location('et_ocs_017_2026',113,pages([31])).
et_specification('et_ocs_017_2026',113,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.4. Os descontos serão efetuados na fatura anual correspondente à competência imedia- tamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último ano de vigência do contrato, quando serão efetuados mediante aplicação de penalidade.').
et_provenance('c017_2026_et_00113','et_ocs_017_2026',paragraphs([113])).
et_provenance_page('c017_2026_et_00113','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00113','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00114','ET 9.5','9.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 10.').
clause_of('c017_2026_et_00114','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',114,'9.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 10.').
et_source_item('et_ocs_017_2026',114,'9.5').
et_source_location('et_ocs_017_2026',114,pages([31])).
et_specification('et_ocs_017_2026',114,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.5. Os descontos efetuados na fatura anual do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 10.').
et_provenance('c017_2026_et_00114','et_ocs_017_2026',paragraphs([114])).
et_provenance_page('c017_2026_et_00114','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00114','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00115','ET 9.6','9.6. Para o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, será aplicado um desconto de 1% no valor total do serviço, a cada dia de atraso, considerando os Itens 3.2.9 e 3.2.10.').
clause_of('c017_2026_et_00115','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',115,'9.6. Para o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, será aplicado um desconto de 1% no valor total do serviço, a cada dia de atraso, considerando os Itens 3.2.9 e 3.2.10.').
et_source_item('et_ocs_017_2026',115,'9.6').
et_source_location('et_ocs_017_2026',115,pages([31])).
et_specification('et_ocs_017_2026',115,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','9.6. Para o Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES, será aplicado um desconto de 1% no valor total do serviço, a cada dia de atraso, considerando os Itens 3.2.9 e 3.2.10.').
et_provenance('c017_2026_et_00115','et_ocs_017_2026',paragraphs([115])).
et_provenance_page('c017_2026_et_00115','et_ocs_017_2026',pages([31])).
et_clause_scope('c017_2026_et_00115','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00116','ET 10','10. PENALIDADES').
clause_of('c017_2026_et_00116','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',116,'10. PENALIDADES').
et_source_item('et_ocs_017_2026',116,'10').
et_source_location('et_ocs_017_2026',116,pages([32])).
et_specification('et_ocs_017_2026',116,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10. PENALIDADES').
et_provenance('c017_2026_et_00116','et_ocs_017_2026',paragraphs([116])).
et_provenance_page('c017_2026_et_00116','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00116','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00117','ET 10.1','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justifi- cado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c017_2026_et_00117','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',117,'10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justifi- cado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_017_2026',117,'10.1').
et_source_location('et_ocs_017_2026',117,pages([32])).
et_specification('et_ocs_017_2026',117,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justifi- cado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c017_2026_et_00117','et_ocs_017_2026',paragraphs([117])).
et_provenance_page('c017_2026_et_00117','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00117','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00118','ET 10.1.1','10.1.1. Advertência;').
clause_of('c017_2026_et_00118','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',118,'10.1.1. Advertência;').
et_source_item('et_ocs_017_2026',118,'10.1.1').
et_source_location('et_ocs_017_2026',118,pages([32])).
et_specification('et_ocs_017_2026',118,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1.1. Advertência;').
et_provenance('c017_2026_et_00118','et_ocs_017_2026',paragraphs([118])).
et_provenance_page('c017_2026_et_00118','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00118','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00119','ET 10.1.2','10.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de ser- viço no último ano de vigência do contrato, conforme previsto na Seção 9;').
clause_of('c017_2026_et_00119','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',119,'10.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de ser- viço no último ano de vigência do contrato, conforme previsto na Seção 9;').
et_source_item('et_ocs_017_2026',119,'10.1.2').
et_source_location('et_ocs_017_2026',119,pages([32])).
et_specification('et_ocs_017_2026',119,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1.2. Multa decorrente de ajustes de pagamento por quebra do acordo de níveis de ser- viço no último ano de vigência do contrato, conforme previsto na Seção 9;').
et_provenance('c017_2026_et_00119','et_ocs_017_2026',paragraphs([119])).
et_provenance_page('c017_2026_et_00119','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00119','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00120','ET 10.1.3','10.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites pre- vistos para descontos;').
clause_of('c017_2026_et_00120','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',120,'10.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites pre- vistos para descontos;').
et_source_item('et_ocs_017_2026',120,'10.1.3').
et_source_location('et_ocs_017_2026',120,pages([32])).
et_specification('et_ocs_017_2026',120,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1.3. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites pre- vistos para descontos;').
et_provenance('c017_2026_et_00120','et_ocs_017_2026',paragraphs([120])).
et_provenance_page('c017_2026_et_00120','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00120','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00121','ET 10.1.4','10.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
clause_of('c017_2026_et_00121','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',121,'10.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_source_item('et_ocs_017_2026',121,'10.1.4').
et_source_location('et_ocs_017_2026',121,pages([32])).
et_specification('et_ocs_017_2026',121,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1.4. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_provenance('c017_2026_et_00121','et_ocs_017_2026',paragraphs([121])).
et_provenance_page('c017_2026_et_00121','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00121','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00122','ET 10.1.5','10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
clause_of('c017_2026_et_00122','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',122,'10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_017_2026',122,'10.1.5').
et_source_location('et_ocs_017_2026',122,pages([32])).
et_specification('et_ocs_017_2026',122,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
et_provenance('c017_2026_et_00122','et_ocs_017_2026',paragraphs([122])).
et_provenance_page('c017_2026_et_00122','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00122','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00123','ET 10.2','10.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual.').
clause_of('c017_2026_et_00123','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',123,'10.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual.').
et_source_item('et_ocs_017_2026',123,'10.2').
et_source_location('et_ocs_017_2026',123,pages([32])).
et_specification('et_ocs_017_2026',123,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','10.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do contrato durante a vigência contratual.').
et_provenance('c017_2026_et_00123','et_ocs_017_2026',paragraphs([123])).
et_provenance_page('c017_2026_et_00123','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00123','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00124','ET 11','11. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c017_2026_et_00124','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',124,'11. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_017_2026',124,'11').
et_source_location('et_ocs_017_2026',124,pages([32])).
et_specification('et_ocs_017_2026',124,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','11. VALOR ESTIMADO DA CONTRATAÇÃO').
et_provenance('c017_2026_et_00124','et_ocs_017_2026',paragraphs([124])).
et_provenance_page('c017_2026_et_00124','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00124','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00125','ET 11.1','11.1. Após pesquisa de mercado, foram apurados valores unitários e global estimados, con- forme tabela a seguir: Serviço de Manutenção e Suporte Técnico Part Preço Unitário Preço Total Descrição Quant. Number (Anual) (2 anos) E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 210,57 R$ 442.197,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 148,70 R$ 312.270,00 E0E0ZLL HCL Connections For Intranet & Extranet, S&S Renewal 1.000 R$ 871,80 R$ 1.743.600,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Quant. Preço Total Serviço de Atualização do Portal Server 1 R$ 120.000,00 Valor Global R$ 2.618.067,00').
clause_of('c017_2026_et_00125','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',125,'11.1. Após pesquisa de mercado, foram apurados valores unitários e global estimados, con- forme tabela a seguir: Serviço de Manutenção e Suporte Técnico Part Preço Unitário Preço Total Descrição Quant. Number (Anual) (2 anos) E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 210,57 R$ 442.197,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 148,70 R$ 312.270,00 E0E0ZLL HCL Connections For Intranet & Extranet, S&S Renewal 1.000 R$ 871,80 R$ 1.743.600,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Quant. Preço Total Serviço de Atualização do Portal Server 1 R$ 120.000,00 Valor Global R$ 2.618.067,00').
et_source_item('et_ocs_017_2026',125,'11.1').
et_source_location('et_ocs_017_2026',125,pages([32])).
et_specification('et_ocs_017_2026',125,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','11.1. Após pesquisa de mercado, foram apurados valores unitários e global estimados, con- forme tabela a seguir: Serviço de Manutenção e Suporte Técnico Part Preço Unitário Preço Total Descrição Quant. Number (Anual) (2 anos) E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 210,57 R$ 442.197,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 148,70 R$ 312.270,00 E0E0ZLL HCL Connections For Intranet & Extranet, S&S Renewal 1.000 R$ 871,80 R$ 1.743.600,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Quant. Preço Total Serviço de Atualização do Portal Server 1 R$ 120.000,00 Valor Global R$ 2.618.067,00').
et_provenance('c017_2026_et_00125','et_ocs_017_2026',paragraphs([125])).
et_provenance_page('c017_2026_et_00125','et_ocs_017_2026',pages([32])).
et_clause_scope('c017_2026_et_00125','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00126','ET 11.2','11.2. Serão desclassificadas propostas com valores unitários ou globais superiores aos es- timados ou que contenham valores manifestadamente inexequíveis.').
clause_of('c017_2026_et_00126','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',126,'11.2. Serão desclassificadas propostas com valores unitários ou globais superiores aos es- timados ou que contenham valores manifestadamente inexequíveis.').
et_source_item('et_ocs_017_2026',126,'11.2').
et_source_location('et_ocs_017_2026',126,pages([33])).
et_specification('et_ocs_017_2026',126,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','11.2. Serão desclassificadas propostas com valores unitários ou globais superiores aos es- timados ou que contenham valores manifestadamente inexequíveis.').
et_provenance('c017_2026_et_00126','et_ocs_017_2026',paragraphs([126])).
et_provenance_page('c017_2026_et_00126','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00126','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00127','ET 12','12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c017_2026_et_00127','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',127,'12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_017_2026',127,'12').
et_source_location('et_ocs_017_2026',127,pages([33])).
et_specification('et_ocs_017_2026',127,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c017_2026_et_00127','et_ocs_017_2026',paragraphs([127])).
et_provenance_page('c017_2026_et_00127','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00127','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00128','ET 12.1','12.1. A Licitante deverá apresentar:').
clause_of('c017_2026_et_00128','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',128,'12.1. A Licitante deverá apresentar:').
et_source_item('et_ocs_017_2026',128,'12.1').
et_source_location('et_ocs_017_2026',128,pages([33])).
et_specification('et_ocs_017_2026',128,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12.1. A Licitante deverá apresentar:').
et_provenance('c017_2026_et_00128','et_ocs_017_2026',paragraphs([128])).
et_provenance_page('c017_2026_et_00128','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00128','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00129','ET 12.1.1','12.1.1. Planilha de Preços preenchida no modelo disposto no edital, conforme restrições estabelecidas na Seção 11;').
clause_of('c017_2026_et_00129','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',129,'12.1.1. Planilha de Preços preenchida no modelo disposto no edital, conforme restrições estabelecidas na Seção 11;').
et_source_item('et_ocs_017_2026',129,'12.1.1').
et_source_location('et_ocs_017_2026',129,pages([33])).
et_specification('et_ocs_017_2026',129,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12.1.1. Planilha de Preços preenchida no modelo disposto no edital, conforme restrições estabelecidas na Seção 11;').
et_provenance('c017_2026_et_00129','et_ocs_017_2026',paragraphs([129])).
et_provenance_page('c017_2026_et_00129','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00129','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00130','ET 12.1.2','12.1.2. Declaração da Licitante de que ela pertence ao quadro de parceiras autorizadas a comercializar o Serviço de Manutenção e Suporte Técnico com o BNDES;').
clause_of('c017_2026_et_00130','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',130,'12.1.2. Declaração da Licitante de que ela pertence ao quadro de parceiras autorizadas a comercializar o Serviço de Manutenção e Suporte Técnico com o BNDES;').
et_source_item('et_ocs_017_2026',130,'12.1.2').
et_source_location('et_ocs_017_2026',130,pages([33])).
et_specification('et_ocs_017_2026',130,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12.1.2. Declaração da Licitante de que ela pertence ao quadro de parceiras autorizadas a comercializar o Serviço de Manutenção e Suporte Técnico com o BNDES;').
et_provenance('c017_2026_et_00130','et_ocs_017_2026',paragraphs([130])).
et_provenance_page('c017_2026_et_00130','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00130','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00131','ET 12.1.3','12.1.3. Declaração do Licitante de que não houve registro de oportunidade;').
clause_of('c017_2026_et_00131','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',131,'12.1.3. Declaração do Licitante de que não houve registro de oportunidade;').
et_source_item('et_ocs_017_2026',131,'12.1.3').
et_source_location('et_ocs_017_2026',131,pages([33])).
et_specification('et_ocs_017_2026',131,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12.1.3. Declaração do Licitante de que não houve registro de oportunidade;').
et_provenance('c017_2026_et_00131','et_ocs_017_2026',paragraphs([131])).
et_provenance_page('c017_2026_et_00131','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00131','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00132','ET 12.2','12.2. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a Licitante está autorizada ou qualificada a prestar os serviços.').
clause_of('c017_2026_et_00132','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',132,'12.2. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a Licitante está autorizada ou qualificada a prestar os serviços.').
et_source_item('et_ocs_017_2026',132,'12.2').
et_source_location('et_ocs_017_2026',132,pages([33])).
et_specification('et_ocs_017_2026',132,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','12.2. Caso o BNDES julgue necessário, poderá proceder diligência à fabricante ou consulta ao seu site visando a comprovação de que a Licitante está autorizada ou qualificada a prestar os serviços.').
et_provenance('c017_2026_et_00132','et_ocs_017_2026',paragraphs([132])).
et_provenance_page('c017_2026_et_00132','et_ocs_017_2026',pages([33])).
et_clause_scope('c017_2026_et_00132','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00133','ET 12.2','Anexo I – Descrição Técnica do Portal Institucional do BNDES').
clause_of('c017_2026_et_00133','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',133,'Anexo I – Descrição Técnica do Portal Institucional do BNDES').
et_source_item('et_ocs_017_2026',133,'pagina_34').
et_source_location('et_ocs_017_2026',133,pages([34])).
et_specification('et_ocs_017_2026',133,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','Anexo I – Descrição Técnica do Portal Institucional do BNDES').
et_provenance('c017_2026_et_00133','et_ocs_017_2026',paragraphs([133])).
et_provenance_page('c017_2026_et_00133','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00133','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00134','ET 1','1. UTILIZAÇÃO').
clause_of('c017_2026_et_00134','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',134,'1. UTILIZAÇÃO').
et_source_item('et_ocs_017_2026',134,'1').
et_source_location('et_ocs_017_2026',134,pages([34])).
et_specification('et_ocs_017_2026',134,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1. UTILIZAÇÃO').
et_provenance('c017_2026_et_00134','et_ocs_017_2026',paragraphs([134])).
et_provenance_page('c017_2026_et_00134','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00134','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00135','ET 1.1','1.1. O Site Institucional é usado para acesso externo por cidadãos, clientes e parceiros do BNDES, com uma média de 2.500.000 requisições por dia, com um desvio padrão de').
clause_of('c017_2026_et_00135','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',135,'1.1. O Site Institucional é usado para acesso externo por cidadãos, clientes e parceiros do BNDES, com uma média de 2.500.000 requisições por dia, com um desvio padrão de').
et_source_item('et_ocs_017_2026',135,'1.1').
et_source_location('et_ocs_017_2026',135,pages([34])).
et_specification('et_ocs_017_2026',135,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.1. O Site Institucional é usado para acesso externo por cidadãos, clientes e parceiros do BNDES, com uma média de 2.500.000 requisições por dia, com um desvio padrão de').
et_provenance('c017_2026_et_00135','et_ocs_017_2026',paragraphs([135])).
et_provenance_page('c017_2026_et_00135','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00135','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00136','ET 750.000','750.000. Há picos de 300.000 acessos por hora, algumas vezes por semana.').
clause_of('c017_2026_et_00136','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',136,'750.000. Há picos de 300.000 acessos por hora, algumas vezes por semana.').
et_source_item('et_ocs_017_2026',136,'750.000').
et_source_location('et_ocs_017_2026',136,pages([34])).
et_specification('et_ocs_017_2026',136,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','750.000. Há picos de 300.000 acessos por hora, algumas vezes por semana.').
et_provenance('c017_2026_et_00136','et_ocs_017_2026',paragraphs([136])).
et_provenance_page('c017_2026_et_00136','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00136','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00137','ET 1.2','1.2. Os acessos de usuários externos são feitos anonimamente, ou seja, não há autentica- ção para visualização do conteúdo.').
clause_of('c017_2026_et_00137','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',137,'1.2. Os acessos de usuários externos são feitos anonimamente, ou seja, não há autentica- ção para visualização do conteúdo.').
et_source_item('et_ocs_017_2026',137,'1.2').
et_source_location('et_ocs_017_2026',137,pages([34])).
et_specification('et_ocs_017_2026',137,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.2. Os acessos de usuários externos são feitos anonimamente, ou seja, não há autentica- ção para visualização do conteúdo.').
et_provenance('c017_2026_et_00137','et_ocs_017_2026',paragraphs([137])).
et_provenance_page('c017_2026_et_00137','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00137','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00138','ET 1.3','1.3. A infraestrutura é on-premise, com aproximadamente 50 usuários registrados para re- alizarem administração, alterações e atualizações de conteúdo.').
clause_of('c017_2026_et_00138','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',138,'1.3. A infraestrutura é on-premise, com aproximadamente 50 usuários registrados para re- alizarem administração, alterações e atualizações de conteúdo.').
et_source_item('et_ocs_017_2026',138,'1.3').
et_source_location('et_ocs_017_2026',138,pages([34])).
et_specification('et_ocs_017_2026',138,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','1.3. A infraestrutura é on-premise, com aproximadamente 50 usuários registrados para re- alizarem administração, alterações e atualizações de conteúdo.').
et_provenance('c017_2026_et_00138','et_ocs_017_2026',paragraphs([138])).
et_provenance_page('c017_2026_et_00138','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00138','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00139','ET 2','2. O HCL PORTAL SERVER E HCL WEB CONTENT MANAGER').
clause_of('c017_2026_et_00139','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',139,'2. O HCL PORTAL SERVER E HCL WEB CONTENT MANAGER').
et_source_item('et_ocs_017_2026',139,'2').
et_source_location('et_ocs_017_2026',139,pages([34])).
et_specification('et_ocs_017_2026',139,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2. O HCL PORTAL SERVER E HCL WEB CONTENT MANAGER').
et_provenance('c017_2026_et_00139','et_ocs_017_2026',paragraphs([139])).
et_provenance_page('c017_2026_et_00139','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00139','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00140','ET 2.1','2.1. A versão instalada atualmente é a IBM WebSphere Portal MultiPlatform 8.5.0.0.').
clause_of('c017_2026_et_00140','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',140,'2.1. A versão instalada atualmente é a IBM WebSphere Portal MultiPlatform 8.5.0.0.').
et_source_item('et_ocs_017_2026',140,'2.1').
et_source_location('et_ocs_017_2026',140,pages([34])).
et_specification('et_ocs_017_2026',140,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.1. A versão instalada atualmente é a IBM WebSphere Portal MultiPlatform 8.5.0.0.').
et_provenance('c017_2026_et_00140','et_ocs_017_2026',paragraphs([140])).
et_provenance_page('c017_2026_et_00140','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00140','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00141','ET 2.2','2.2. O pacote IBM WebSphere Portal Extend está instalado com a feature eable.upsell.').
clause_of('c017_2026_et_00141','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',141,'2.2. O pacote IBM WebSphere Portal Extend está instalado com a feature eable.upsell.').
et_source_item('et_ocs_017_2026',141,'2.2').
et_source_location('et_ocs_017_2026',141,pages([34])).
et_specification('et_ocs_017_2026',141,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.2. O pacote IBM WebSphere Portal Extend está instalado com a feature eable.upsell.').
et_provenance('c017_2026_et_00141','et_ocs_017_2026',paragraphs([141])).
et_provenance_page('c017_2026_et_00141','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00141','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00142','ET 2.3','2.3. O pacote IBM WebSphere Portal Server está instalado com as features Config Engine, Portal Server Binary e Portal Server Profile.').
clause_of('c017_2026_et_00142','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',142,'2.3. O pacote IBM WebSphere Portal Server está instalado com as features Config Engine, Portal Server Binary e Portal Server Profile.').
et_source_item('et_ocs_017_2026',142,'2.3').
et_source_location('et_ocs_017_2026',142,pages([34])).
et_specification('et_ocs_017_2026',142,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.3. O pacote IBM WebSphere Portal Server está instalado com as features Config Engine, Portal Server Binary e Portal Server Profile.').
et_provenance('c017_2026_et_00142','et_ocs_017_2026',paragraphs([142])).
et_provenance_page('c017_2026_et_00142','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00142','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00143','ET 2.4','2.4. Existe apenas um portal virtual em uso, com aproximadamente 463 páginas e 12 por- tlets JSR286.').
clause_of('c017_2026_et_00143','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',143,'2.4. Existe apenas um portal virtual em uso, com aproximadamente 463 páginas e 12 por- tlets JSR286.').
et_source_item('et_ocs_017_2026',143,'2.4').
et_source_location('et_ocs_017_2026',143,pages([34])).
et_specification('et_ocs_017_2026',143,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.4. Existe apenas um portal virtual em uso, com aproximadamente 463 páginas e 12 por- tlets JSR286.').
et_provenance('c017_2026_et_00143','et_ocs_017_2026',paragraphs([143])).
et_provenance_page('c017_2026_et_00143','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00143','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00144','ET 2.5','2.5. Não há portlets que utilizem JSF, Spring ou Web Experience Factory.').
clause_of('c017_2026_et_00144','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',144,'2.5. Não há portlets que utilizem JSF, Spring ou Web Experience Factory.').
et_source_item('et_ocs_017_2026',144,'2.5').
et_source_location('et_ocs_017_2026',144,pages([34])).
et_specification('et_ocs_017_2026',144,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.5. Não há portlets que utilizem JSF, Spring ou Web Experience Factory.').
et_provenance('c017_2026_et_00144','et_ocs_017_2026',paragraphs([144])).
et_provenance_page('c017_2026_et_00144','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00144','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00145','ET 2.6','2.6. Existem integrações com aplicações SaaS externas, por exemplo para Web Analytics (Google Analytics) e análise de informações (Tableau e Power BI), além de Tag Ma- nager e Youtube.').
clause_of('c017_2026_et_00145','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',145,'2.6. Existem integrações com aplicações SaaS externas, por exemplo para Web Analytics (Google Analytics) e análise de informações (Tableau e Power BI), além de Tag Ma- nager e Youtube.').
et_source_item('et_ocs_017_2026',145,'2.6').
et_source_location('et_ocs_017_2026',145,pages([34])).
et_specification('et_ocs_017_2026',145,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.6. Existem integrações com aplicações SaaS externas, por exemplo para Web Analytics (Google Analytics) e análise de informações (Tableau e Power BI), além de Tag Ma- nager e Youtube.').
et_provenance('c017_2026_et_00145','et_ocs_017_2026',paragraphs([145])).
et_provenance_page('c017_2026_et_00145','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00145','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00146','ET 2.7','2.7. A autenticação dos usuários administrativos e gestores de conteúdo é feita através da integração com o Microsoft Active Directory.').
clause_of('c017_2026_et_00146','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',146,'2.7. A autenticação dos usuários administrativos e gestores de conteúdo é feita através da integração com o Microsoft Active Directory.').
et_source_item('et_ocs_017_2026',146,'2.7').
et_source_location('et_ocs_017_2026',146,pages([34])).
et_specification('et_ocs_017_2026',146,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.7. A autenticação dos usuários administrativos e gestores de conteúdo é feita através da integração com o Microsoft Active Directory.').
et_provenance('c017_2026_et_00146','et_ocs_017_2026',paragraphs([146])).
et_provenance_page('c017_2026_et_00146','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00146','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00147','ET 2.8','2.8. As instâncias HCL Portal Server e HCL Web Content Manager instaladas utilizam o banco de dados Oracle na versão 19c.').
clause_of('c017_2026_et_00147','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',147,'2.8. As instâncias HCL Portal Server e HCL Web Content Manager instaladas utilizam o banco de dados Oracle na versão 19c.').
et_source_item('et_ocs_017_2026',147,'2.8').
et_source_location('et_ocs_017_2026',147,pages([34])).
et_specification('et_ocs_017_2026',147,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.8. As instâncias HCL Portal Server e HCL Web Content Manager instaladas utilizam o banco de dados Oracle na versão 19c.').
et_provenance('c017_2026_et_00147','et_ocs_017_2026',paragraphs([147])).
et_provenance_page('c017_2026_et_00147','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00147','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00148','ET 2.9','2.9. Os servidores estão em máquinas virtuais sobre o VMWare vSphere e rodam hoje em RHEL 7.').
clause_of('c017_2026_et_00148','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',148,'2.9. Os servidores estão em máquinas virtuais sobre o VMWare vSphere e rodam hoje em RHEL 7.').
et_source_item('et_ocs_017_2026',148,'2.9').
et_source_location('et_ocs_017_2026',148,pages([34])).
et_specification('et_ocs_017_2026',148,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','2.9. Os servidores estão em máquinas virtuais sobre o VMWare vSphere e rodam hoje em RHEL 7.').
et_provenance('c017_2026_et_00148','et_ocs_017_2026',paragraphs([148])).
et_provenance_page('c017_2026_et_00148','et_ocs_017_2026',pages([34])).
et_clause_scope('c017_2026_et_00148','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00149','ET 3','3. WCM').
clause_of('c017_2026_et_00149','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',149,'3. WCM').
et_source_item('et_ocs_017_2026',149,'3').
et_source_location('et_ocs_017_2026',149,pages([35])).
et_specification('et_ocs_017_2026',149,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3. WCM').
et_provenance('c017_2026_et_00149','et_ocs_017_2026',paragraphs([149])).
et_provenance_page('c017_2026_et_00149','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00149','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00150','ET 3.1','3.1. Aproximadamente 10 bibliotecas WCM são usadas hoje e precisarão ser migradas.').
clause_of('c017_2026_et_00150','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',150,'3.1. Aproximadamente 10 bibliotecas WCM são usadas hoje e precisarão ser migradas.').
et_source_item('et_ocs_017_2026',150,'3.1').
et_source_location('et_ocs_017_2026',150,pages([35])).
et_specification('et_ocs_017_2026',150,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.1. Aproximadamente 10 bibliotecas WCM são usadas hoje e precisarão ser migradas.').
et_provenance('c017_2026_et_00150','et_ocs_017_2026',paragraphs([150])).
et_provenance_page('c017_2026_et_00150','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00150','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00151','ET 3.2','3.2. O conteúdo é atualizado diariamente.').
clause_of('c017_2026_et_00151','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',151,'3.2. O conteúdo é atualizado diariamente.').
et_source_item('et_ocs_017_2026',151,'3.2').
et_source_location('et_ocs_017_2026',151,pages([35])).
et_specification('et_ocs_017_2026',151,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.2. O conteúdo é atualizado diariamente.').
et_provenance('c017_2026_et_00151','et_ocs_017_2026',paragraphs([151])).
et_provenance_page('c017_2026_et_00151','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00151','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00152','ET 3.3','3.3. Existem serviços que utilizam as APIs Java do WCM para leitura e escrita em diretórios de rede, indexação externa dos conteúdos etc.').
clause_of('c017_2026_et_00152','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',152,'3.3. Existem serviços que utilizam as APIs Java do WCM para leitura e escrita em diretórios de rede, indexação externa dos conteúdos etc.').
et_source_item('et_ocs_017_2026',152,'3.3').
et_source_location('et_ocs_017_2026',152,pages([35])).
et_specification('et_ocs_017_2026',152,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.3. Existem serviços que utilizam as APIs Java do WCM para leitura e escrita em diretórios de rede, indexação externa dos conteúdos etc.').
et_provenance('c017_2026_et_00152','et_ocs_017_2026',paragraphs([152])).
et_provenance_page('c017_2026_et_00152','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00152','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00153','ET 3.4','3.4. Um serviço de busca Solr é usado pela instância, em um servidor separado.').
clause_of('c017_2026_et_00153','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',153,'3.4. Um serviço de busca Solr é usado pela instância, em um servidor separado.').
et_source_item('et_ocs_017_2026',153,'3.4').
et_source_location('et_ocs_017_2026',153,pages([35])).
et_specification('et_ocs_017_2026',153,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','3.4. Um serviço de busca Solr é usado pela instância, em um servidor separado.').
et_provenance('c017_2026_et_00153','et_ocs_017_2026',paragraphs([153])).
et_provenance_page('c017_2026_et_00153','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00153','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00154','ET 4','4. AMBIENTES').
clause_of('c017_2026_et_00154','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',154,'4. AMBIENTES').
et_source_item('et_ocs_017_2026',154,'4').
et_source_location('et_ocs_017_2026',154,pages([35])).
et_specification('et_ocs_017_2026',154,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4. AMBIENTES').
et_provenance('c017_2026_et_00154','et_ocs_017_2026',paragraphs([154])).
et_provenance_page('c017_2026_et_00154','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00154','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00155','ET 4.1','4.1. Há três ambientes de portal: Desenvolvimento, Homologação e Produção.').
clause_of('c017_2026_et_00155','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',155,'4.1. Há três ambientes de portal: Desenvolvimento, Homologação e Produção.').
et_source_item('et_ocs_017_2026',155,'4.1').
et_source_location('et_ocs_017_2026',155,pages([35])).
et_specification('et_ocs_017_2026',155,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.1. Há três ambientes de portal: Desenvolvimento, Homologação e Produção.').
et_provenance('c017_2026_et_00155','et_ocs_017_2026',paragraphs([155])).
et_provenance_page('c017_2026_et_00155','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00155','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00156','ET 4.2','4.2. Os ambientes são semelhantes, com apenas um servidor WCM/Portal em Desenvol- vimento, dois em Homologação e três em Produção.').
clause_of('c017_2026_et_00156','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',156,'4.2. Os ambientes são semelhantes, com apenas um servidor WCM/Portal em Desenvol- vimento, dois em Homologação e três em Produção.').
et_source_item('et_ocs_017_2026',156,'4.2').
et_source_location('et_ocs_017_2026',156,pages([35])).
et_specification('et_ocs_017_2026',156,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.2. Os ambientes são semelhantes, com apenas um servidor WCM/Portal em Desenvol- vimento, dois em Homologação e três em Produção.').
et_provenance('c017_2026_et_00156','et_ocs_017_2026',paragraphs([156])).
et_provenance_page('c017_2026_et_00156','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00156','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00157','ET 4.3','4.3. Há dois conjuntos de servidores web antes do IHS do Portal, o Apache como Proxy Reverso por onde chegam as requisições de usuários e o Nginx com cache de conte- údo. Esses dois servidores não estão no escopo da atualização, mas o IHS do HCL Portal Server/HCL Web Content Manager deve ser atualizado.').
clause_of('c017_2026_et_00157','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',157,'4.3. Há dois conjuntos de servidores web antes do IHS do Portal, o Apache como Proxy Reverso por onde chegam as requisições de usuários e o Nginx com cache de conte- údo. Esses dois servidores não estão no escopo da atualização, mas o IHS do HCL Portal Server/HCL Web Content Manager deve ser atualizado.').
et_source_item('et_ocs_017_2026',157,'4.3').
et_source_location('et_ocs_017_2026',157,pages([35])).
et_specification('et_ocs_017_2026',157,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.3. Há dois conjuntos de servidores web antes do IHS do Portal, o Apache como Proxy Reverso por onde chegam as requisições de usuários e o Nginx com cache de conte- údo. Esses dois servidores não estão no escopo da atualização, mas o IHS do HCL Portal Server/HCL Web Content Manager deve ser atualizado.').
et_provenance('c017_2026_et_00157','et_ocs_017_2026',paragraphs([157])).
et_provenance_page('c017_2026_et_00157','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00157','general').
contract_clause('contrato_ocs_017_2026','c017_2026_et_00158','ET 4.4','4.4. A figura abaixo mostra como está organizado o ambiente de Produção, com um cluster de três servidores do Portal:').
clause_of('c017_2026_et_00158','contrato_ocs_017_2026').
et_source_paragraph('et_ocs_017_2026',158,'4.4. A figura abaixo mostra como está organizado o ambiente de Produção, com um cluster de três servidores do Portal:').
et_source_item('et_ocs_017_2026',158,'4.4').
et_source_location('et_ocs_017_2026',158,pages([35])).
et_specification('et_ocs_017_2026',158,'hcl_portal_maintenance_support_and_institutional_site_version_update','documented_item','4.4. A figura abaixo mostra como está organizado o ambiente de Produção, com um cluster de três servidores do Portal:').
et_provenance('c017_2026_et_00158','et_ocs_017_2026',paragraphs([158])).
et_provenance_page('c017_2026_et_00158','et_ocs_017_2026',pages([35])).
et_clause_scope('c017_2026_et_00158','general').
et_document('et_ocs_017_2026','Contrato_OCS_017_2026.pdf','345c017144ec8ebbaed53f74f6b451c44ab38b7119abe8a85474e8c92eeeeaac').
et_document_for_contract('et_ocs_017_2026','contrato_ocs_017_2026').
et_document_pdf_pages('et_ocs_017_2026',[22,23,24,25,26,27,28,29,30,31,32,33,34,35,36]).
et_document_link('et_ocs_017_2026','contrato_ocs_017_2026','c017_2026_main_00004').
annex_document_status('contrato_ocs_017_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_017_2026',2,'page_37',[37],'ANEXO II: PROPOSTA ,8''JX: ''!''$8\\&"#: &] 4.^5N4N^ 6 F&*''U %&''[: "" 6 ,8:,:U$% !"#"$%&$''( "*''%!'' $''#+ !$*% #&,-( ./01230..45444/647 ''&*''8''9:( 8;< 8=> ?@ -<A@=B>C 21/ 6 #@ADB> E F@G> +>B=H>AD@ 6 IJ #'', .4/K4642/ $''!''L:&''( MN/O 3722//241 ''6I%"!( P>BQ@0R<G=ST=?@<G@0=> 8'',8''U''&$%&$'' !''J%!( -:8J'' U%!"I $:I%V &''$: &%#":&%!"*%*''(F8%U"!''"8: ''U$%*: #"W"!( #%U%*: ,8:L"UUX:(*"8''$:8 *'' $" LY&9X: &% U:#"''*%*''( *"8''$:8 *'' $" 8J( //K37.172 #,L( /42071K0K416/2 ''U$%F''!''#"I''&$:U W"&#Y!%*:U Z ''[''#Y9X: #:&$8%$Y%! MI%$8"V5L"!"%!O( I%$8"V 8%VX: U:#"%!( "*''%!'' $''#+ !$*% #&,-( ./01230..45444/647 ''&*''8''9:( 8;< 8=> ?@ -<A@=B>C 21/ 6 #@ADB> E F@G> +>B=H>AD@ 6 IJ #'', .4/K4642/ "#$%&$!''$()!*''+, "! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
annex_source_unit('doc_ocs_017_2026',2,'page_38',[38],'!"#$%&''()*!)*)+,"-)*)."%-/!)0*123456789*:3*#32;<79*:3*=6>?53>789*3*#?19253 -@A><A9 :94 49B5C6234 D$E-3AF G?3 A9H1I3H*6*JK656B92H6 :3 J9256<4 3*6*A9>52656789*:9*#32;<79*:3* /5?6K<L6789*:3*M32489*:94*129:?594*D$E-3AF*?5<K<L6:94 13K9 #<53 &>45<5?A<9>6KN A9>B92H3 64 3413A<B<A67I34 :9 3:<56K*3*43?4 6>3O94P IDENTIFICAÇÃO Razão Social !"#$%#&''#()&%''"$ CNPJ *+,-./,**01000+203 &&&&&&&&&&&&&&&&& 4+.45-600-+ Inscrição Estadual Inscrição Municipal !"#!$"%$#&''''!($ Endereço Completo )*+,)-.,/0,1+20-).,$%!,3024).,506.,7.)-8.240,9:,30;,<''!#''(''$! Telefone(s) 7*+8&/-+-++.0-&75+8/3..++.0- Responsável 9:;<#&=$%!>&'':>$?&@#'': E-mail Responsável "#$%&''()*+,-+.&)*&''+# Serviço de Manutenção e Suporte Técnico Part Quant. Preço Unitário Preço Total 2 anos Descrição Number (a) Anual (b) (2 x a x b) =E02Z1LL HCL Portal Server, S&S Renewal 1.050 R$ 202,32 R$ 424.872,00 E026GLL HCL Web Content Manager, S&S Renewal 1.050 R$ 142,87 R$ 300.027,00 HCL Connections For Intranet & Extranet, E0E0ZLL 1.000 R$ 837,55 R$ 1.675.100,00 S&S Renewal Valor Total para 2 anos (c) R$ 2.399.999,00 Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional Descrição Preço Serviço (d) Serviço de Atualização do Portal Server R$ 50.001,00 Valor Global 2 Contrato (c + d) R$ 2.450.000,00 "#$%&$!''$()!*''+, #! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
annex_source_unit('doc_ocs_017_2026',2,'page_39',[39],'O Licitante IDEALE TECH LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.450.000,00(dois milhões quatrocentos e cinquenta mil reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara também que pertence ao quadro de parceiros ou distribuidores do fabricante para prestação do Serviço de Suporte Técnico e Atualização objeto desta proposta. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante IDEALE TECH LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. Belo Horizonte,30 de dezembro de 2025. JORGE SALIM TOMAZ NETO CPF: 104.876.607-14 RG: 11698378-4 JORGE SALIM Assinado de forma DIRETOR DE TI digital por JORGE TOMAZ SALIM TOMAZ NETO:104876 NETO:10487660714 Dados: 2026.01.05 60714 13:38:12 -03''00'' "#$%&$!''$()!*''+, $! -.%!-/0!#$!1%2$/304!567!8!9$2:30! ;$&0!<03/=02:$!8!>?4!@A7BA8A57 ''$&C!DEE!@7!F!6767!75A6 9GH1C!@7I65FI@@AJAAA78AK )::LMCJJNNNI/#$%&$I:$()').
annex_document_status('contrato_ocs_017_2026',3,'contract_annex_document').
annex_source_unit('doc_ocs_017_2026',3,'page_40',[40],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura dos Serviço de Manutenção e Diligência pela Atraso na execução do Suporte Técnico, Contratada na objeto contratual por aplicação de Contratada execução culpa da Contratada. penalidades e contratual. contingenciamento do suporte por equipe interna do BNDES. Período sem cobertura dos Fatos retardadores ou serviços de suporte e impeditivos da execução atualização, do Contrato próprios do Planejamento aplicação de Contratada risco ordinário da empresarial. penalidades e atividade empresarial ou contingenciamento do da execução. suporte por equipe interna do BNDES. Período sem Cumprimento pelo cobertura dos BNDES das Atraso na execução do serviços de suporte e atividades objeto contratual por atualização e BNDES necessárias a culpa do BNDES. contingenciamento regular execução Risco Atinente Ao do suporte por equipe contratual. Tempo da interna do BNDES. Execução Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo do ou de força maior, bem produto e/ou do Revisão de preço. BNDES como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou Planejamento mudança da atividade diminuição do lucro Contratada tributário. empresarial, bem como da Contratada. Risco da por erro da Contratada Atividade na avaliação da hipótese Empresarial de incidência tributária. Aumento ou diminuição do custo Previsão de Variação da inflação BNDES do produto e/ou do reajuste. serviço.').
annex_source_unit('doc_ocs_017_2026',3,'page_41',[41],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Impossibilidade instalação de atualização Mapeamento de e/ou correção fornecida customizações e nos termos dos serviços Problemas na planejamento na de suporte, em operação do BNDES implementação de decorrência de software. melhorias do customização realizada software. Risco Técnico pelo BNDES e/ou e/ou Operacional terceiro a seu serviço Período sem Comunicação com cobertura dos antecedência serviços de suporte e mínima estipulada atualização nas Especificações Descontinuidade de associados à(s) Técnicas do Edital. serviço de atualização e ferramenta(s) Supressão de valor suporte pelo fabricante afetada(s), de cobrança ao Contratada para determinada(s) contingenciamento do BNDES referente ferramenta(s). suporte por equipe aos serviços de interna do BNDES, e atualização e cobrança indevida ao suporte associados BNDES por serviços à(s) ferramenta(s) não realizados. afetada(s). Geração de Ressarcimento, custos Responsabilização do pela Contratada, trabalhistas e/ou BNDES por verbas ou retenção de previdenciários trabalhistas e pagamento e Riscos para o BNDES, previdenciárias dos compensação Trabalhista e além de Contratada profissionais da com valores a Previdenciário eventuais Contratada alocados esta devidos, da honorários na execução do quantia advocatícios, objeto contratual. despendido pelo multas e verbas BNDES. sucumbenciais. Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de em valor menor ou Débito ou pagamento e Risco Tributário maior que o crédito tributário compensação e Fiscal (não Contratada necessário, ou ainda ou fiscal (não com valores a tributário). de ausência de tributário). esta devidos, da recolhimento, quando quantia devido, sem que haja despendido pelo culpa do BNDES. BNDES.').
annex_document_status('contrato_ocs_017_2026',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_017_2026',4,'page_42',[42],'ANEXO IV – TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS IDEALE TECH LTDA., com sede na Rua Rio de Janeiro, nº 471 – Bairro Centro – Belo Horizonte - MG, CEP 30160-041, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 31.749.330/0001-08, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 017/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 42').
annex_source_unit('doc_ocs_017_2026',4,'page_43',[43],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 017/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 017/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 017/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 43').
annex_source_unit('doc_ocs_017_2026',4,'page_44',[44],'compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 017/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, 44').
annex_source_unit('doc_ocs_017_2026',4,'page_45',[45],'opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 017/2026. DE ACORDO, RESPONSÁVEL 45').
annex_document_status('contrato_ocs_017_2026',5,'template_only').
annex_source_unit('doc_ocs_017_2026',5,'page_46',[46],'ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 017/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 46').
annex_source_unit('doc_ocs_017_2026',5,'page_47',[47],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 017/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 017/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 017/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 47').
annex_source_unit('doc_ocs_017_2026',5,'page_48',[48],'de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 017/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 48').
annex_source_unit('doc_ocs_017_2026',5,'page_49',[49],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 017/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 49').
document_unit_parent('c017_2026_norm_0001','c017_2026_main_00004').
contract_provenance('c017_2026_norm_0001','doc_ocs_017_2026',paragraphs([4])).
contract_provenance_page('c017_2026_norm_0001','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Manutenção e Suporte Técnico dos Produtos da HCLTech que Compõem a Plataforma de Portais do BNDES e do Serviço de Atualização de Versão dos produtos HCLTech utilizados no Site Institucional, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 035/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c017_2026_norm_0001','contrato_ocs_017_2026').
contract_legal_relation('c017_2026_norm_0001','duty_to_act','c017_2026_provider','perform_contracted_service','none','general').
contract_action_target('c017_2026_norm_0001','perform_contracted_service','hcl_portal_maintenance_support_and_institutional_site_version_update').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c017_2026_lm_0001','duty_to_act').
instance_of('c017_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0001','c017_2026_norm_0001').
legal_moment_bearer('c017_2026_lm_0001','c017_2026_provider').
legal_moment_action('c017_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c017_2026_lm_0001','none').
legal_moment_part_of_agreement('c017_2026_lm_0001','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0001','duty_to_act','c017_2026_provider','perform_contracted_service').
document_unit_parent('c017_2026_norm_0002','c017_2026_main_00152').
contract_provenance('c017_2026_norm_0002','doc_ocs_017_2026',paragraphs([152])).
contract_provenance_page('c017_2026_norm_0002','doc_ocs_017_2026',pages([16])).
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador da equipe de plataforma de aplicações da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c017_2026_norm_0002','contrato_ocs_017_2026').
contract_legal_relation('c017_2026_norm_0002','right_to_action','c017_2026_customer','audit_contract_execution','none','general').
contract_action_target('c017_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c017_2026_lm_0002','right_to_action').
instance_of('c017_2026_lm_0002','sc_entitlement').
legal_moment_source('c017_2026_lm_0002','c017_2026_norm_0002').
legal_moment_bearer('c017_2026_lm_0002','c017_2026_customer').
legal_moment_action('c017_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c017_2026_lm_0002','none').
legal_moment_part_of_agreement('c017_2026_lm_0002','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0002','right_to_action','c017_2026_customer','audit_contract_execution').
document_unit_parent('c017_2026_norm_0003','c017_2026_main_00127').
contract_provenance('c017_2026_norm_0003','doc_ocs_017_2026',paragraphs([127])).
contract_provenance_page('c017_2026_norm_0003','doc_ocs_017_2026',pages([13])).
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c017_2026_norm_0003','contrato_ocs_017_2026').
contract_legal_relation('c017_2026_norm_0003','duty_to_act','c017_2026_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c017_2026_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c017_2026_lm_0003','duty_to_act').
instance_of('c017_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0003','c017_2026_norm_0003').
legal_moment_bearer('c017_2026_lm_0003','c017_2026_provider').
legal_moment_action('c017_2026_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c017_2026_lm_0003','none').
legal_moment_part_of_agreement('c017_2026_lm_0003','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0003','duty_to_act','c017_2026_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c017_2026_norm_0004','c017_2026_main_00004').
contract_provenance('c017_2026_norm_0004','doc_ocs_017_2026',paragraphs([4])).
contract_provenance_page('c017_2026_norm_0004','doc_ocs_017_2026',pages([1])).
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Manutenção e Suporte Técnico dos Produtos da HCLTech que Compõem a Plataforma de Portais do BNDES e do Serviço de Atualização de Versão dos produtos HCLTech utilizados no Site Institucional, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 035/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c017_2026_norm_0004','contrato_ocs_017_2026').
contract_legal_relation('c017_2026_norm_0004','duty_to_act','c017_2026_provider','provide_technical_support','none','general').
contract_action_target('c017_2026_norm_0004','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c017_2026_lm_0004','duty_to_act').
instance_of('c017_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0004','c017_2026_norm_0004').
legal_moment_bearer('c017_2026_lm_0004','c017_2026_provider').
legal_moment_action('c017_2026_lm_0004','provide_technical_support').
legal_moment_condition('c017_2026_lm_0004','none').
legal_moment_part_of_agreement('c017_2026_lm_0004','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0004','duty_to_act','c017_2026_provider','provide_technical_support').
document_unit_parent('c017_2026_norm_0005','c017_2026_et_00024').
et_provenance('c017_2026_norm_0005','et_ocs_017_2026',paragraphs([24])).
et_provenance_page('c017_2026_norm_0005','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_norm_0005','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0005','ET 3.1.1','3.1.1. O Serviço de Manutenção e Suporte Técnico envolverá todas as atividades neces- sárias para garantir a operação contínua dos produtos descritos pelo Item 1.1.1, durante a vigência do contrato. A constar como exemplos:').
clause_of('c017_2026_norm_0005','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0005','duty_to_act','c017_2026_provider','provide_technical_support','none','general').
et_action_target('c017_2026_norm_0005','provide_technical_support','customer_systems').
instance_of('c017_2026_lm_0005','duty_to_act').
instance_of('c017_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0005','c017_2026_norm_0005').
legal_moment_bearer('c017_2026_lm_0005','c017_2026_provider').
legal_moment_action('c017_2026_lm_0005','provide_technical_support').
legal_moment_condition('c017_2026_lm_0005','none').
legal_moment_part_of_agreement('c017_2026_lm_0005','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0005','duty_to_act','c017_2026_provider','provide_technical_support').
document_unit_parent('c017_2026_norm_0006','c017_2026_et_00026').
et_provenance('c017_2026_norm_0006','et_ocs_017_2026',paragraphs([26])).
et_provenance_page('c017_2026_norm_0006','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_norm_0006','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0006','ET 3.1.1.2','3.1.1.2. Resolução de problemas de desempenho da solução;').
clause_of('c017_2026_norm_0006','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0006','duty_to_act','c017_2026_provider','resolve_platform_performance_problems','none','general').
et_action_target('c017_2026_norm_0006','resolve_platform_performance_problems','customer_portal_platform').
action_type('resolve_platform_performance_problems').
action_label('resolve_platform_performance_problems','resolve platform performance problems').
instance_of('c017_2026_lm_0006','duty_to_act').
instance_of('c017_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0006','c017_2026_norm_0006').
legal_moment_bearer('c017_2026_lm_0006','c017_2026_provider').
legal_moment_action('c017_2026_lm_0006','resolve_platform_performance_problems').
legal_moment_condition('c017_2026_lm_0006','none').
legal_moment_part_of_agreement('c017_2026_lm_0006','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0006','duty_to_act','c017_2026_provider','resolve_platform_performance_problems').
document_unit_parent('c017_2026_norm_0007','c017_2026_et_00029').
et_provenance('c017_2026_norm_0007','et_ocs_017_2026',paragraphs([29])).
et_provenance_page('c017_2026_norm_0007','et_ocs_017_2026',pages([24])).
et_clause_scope('c017_2026_norm_0007','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0007','ET 3.1.1.5','3.1.1.5. Acesso às novas versões, atualizações e correções dos produtos HCLTech da solução, assim como suporte na implantação, caso solicitado.').
clause_of('c017_2026_norm_0007','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0007','duty_to_act','c017_2026_provider','provide_software_updates_and_support','none','general').
et_action_target('c017_2026_norm_0007','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c017_2026_lm_0007','duty_to_act').
instance_of('c017_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0007','c017_2026_norm_0007').
legal_moment_bearer('c017_2026_lm_0007','c017_2026_provider').
legal_moment_action('c017_2026_lm_0007','provide_software_updates_and_support').
legal_moment_condition('c017_2026_lm_0007','none').
legal_moment_part_of_agreement('c017_2026_lm_0007','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0007','duty_to_act','c017_2026_provider','provide_software_updates_and_support').
document_unit_parent('c017_2026_norm_0008','c017_2026_et_00051').
et_provenance('c017_2026_norm_0008','et_ocs_017_2026',paragraphs([51])).
et_provenance_page('c017_2026_norm_0008','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_norm_0008','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0008','ET 3.1.12','3.1.12. Durante a vigência contratual todos os eventuais erros ou falhas identificadas como decorrentes do funcionamento dos produtos listados no Item 1.1.1 deverão ser cor- rigidos pela CONTRATADA, sem ônus adicionais para o BNDES.').
clause_of('c017_2026_norm_0008','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0008','duty_to_act','c017_2026_provider','correct_hcl_product_errors','none','general').
et_action_target('c017_2026_norm_0008','correct_hcl_product_errors','customer_portal_platform').
action_type('correct_hcl_product_errors').
action_label('correct_hcl_product_errors','correct hcl product errors').
instance_of('c017_2026_lm_0008','duty_to_act').
instance_of('c017_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0008','c017_2026_norm_0008').
legal_moment_bearer('c017_2026_lm_0008','c017_2026_provider').
legal_moment_action('c017_2026_lm_0008','correct_hcl_product_errors').
legal_moment_condition('c017_2026_lm_0008','none').
legal_moment_part_of_agreement('c017_2026_lm_0008','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0008','duty_to_act','c017_2026_provider','correct_hcl_product_errors').
document_unit_parent('c017_2026_norm_0009','c017_2026_et_00052').
et_provenance('c017_2026_norm_0009','et_ocs_017_2026',paragraphs([52])).
et_provenance_page('c017_2026_norm_0009','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_norm_0009','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0009','ET 3.1.13','3.1.13. Durante a vigência contratual, o BNDES terá direito a aplicar todas as atualizações de versão e release que forem lançadas nos softwares componentes dos produtos listados no Item 1.1.1, bem como a todo patch e hot fix que forem lançados.').
clause_of('c017_2026_norm_0009','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0009','right_to_action','c017_2026_customer','apply_product_updates_and_patches','none','general').
et_action_target('c017_2026_norm_0009','apply_product_updates_and_patches','customer_portal_platform').
action_type('apply_product_updates_and_patches').
action_label('apply_product_updates_and_patches','apply product updates and patches').
instance_of('c017_2026_lm_0009','right_to_action').
instance_of('c017_2026_lm_0009','sc_entitlement').
legal_moment_source('c017_2026_lm_0009','c017_2026_norm_0009').
legal_moment_bearer('c017_2026_lm_0009','c017_2026_customer').
legal_moment_action('c017_2026_lm_0009','apply_product_updates_and_patches').
legal_moment_condition('c017_2026_lm_0009','none').
legal_moment_part_of_agreement('c017_2026_lm_0009','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0009','right_to_action','c017_2026_customer','apply_product_updates_and_patches').
document_unit_parent('c017_2026_norm_0010','c017_2026_et_00055').
et_provenance('c017_2026_norm_0010','et_ocs_017_2026',paragraphs([55])).
et_provenance_page('c017_2026_norm_0010','et_ocs_017_2026',pages([26])).
et_clause_scope('c017_2026_norm_0010','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0010','ET 3.2.1','3.2.1. O Serviço de Atualização de Versão dos produtos HCLTech utilizados pelo Site Institucional do BNDES constitui-se de todas as atividades relacionadas à atualiza- ção de versão das instâncias de HCL Portal Server e HCL Web Content Manager (e de quaisquer subcomponentes dos produtos) que compõem o Portal Institucional do BNDES1, desde o planejamento inicial das atividades até a sua completa imple- mentação e validação.').
clause_of('c017_2026_norm_0010','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0010','duty_to_act','c017_2026_provider','implement_hcl_portal_version_upgrade','none','general').
et_action_target('c017_2026_norm_0010','implement_hcl_portal_version_upgrade','customer_portal_platform').
action_type('implement_hcl_portal_version_upgrade').
action_label('implement_hcl_portal_version_upgrade','implement hcl portal version upgrade').
instance_of('c017_2026_lm_0010','duty_to_act').
instance_of('c017_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0010','c017_2026_norm_0010').
legal_moment_bearer('c017_2026_lm_0010','c017_2026_provider').
legal_moment_action('c017_2026_lm_0010','implement_hcl_portal_version_upgrade').
legal_moment_condition('c017_2026_lm_0010','none').
legal_moment_part_of_agreement('c017_2026_lm_0010','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0010','duty_to_act','c017_2026_provider','implement_hcl_portal_version_upgrade').
document_unit_parent('c017_2026_norm_0011','c017_2026_et_00059').
et_provenance('c017_2026_norm_0011','et_ocs_017_2026',paragraphs([59])).
et_provenance_page('c017_2026_norm_0011','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_norm_0011','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0011','ET 3.2.2.1','3.2.2.1. Caso a CONTRATADA opte por prestar os serviços de forma remota deverá atender a todos os regulamentos de segurança e políticas de acesso remoto ao ambiente interno do BNDES;').
clause_of('c017_2026_norm_0011','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0011','duty_to_act','c017_2026_provider','comply_with_customer_remote_access_policy','if_remote_service_chosen','general').
et_action_target('c017_2026_norm_0011','comply_with_customer_remote_access_policy','customer_internal_environment').
action_type('comply_with_customer_remote_access_policy').
action_label('comply_with_customer_remote_access_policy','comply with customer remote access policy').
instance_of('c017_2026_lm_0011','duty_to_act').
instance_of('c017_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0011','c017_2026_norm_0011').
legal_moment_bearer('c017_2026_lm_0011','c017_2026_provider').
legal_moment_action('c017_2026_lm_0011','comply_with_customer_remote_access_policy').
legal_moment_condition('c017_2026_lm_0011','if_remote_service_chosen').
legal_moment_part_of_agreement('c017_2026_lm_0011','contrato_ocs_017_2026').
document_unit_parent('c017_2026_norm_0012','c017_2026_et_00060').
et_provenance('c017_2026_norm_0012','et_ocs_017_2026',paragraphs([60])).
et_provenance_page('c017_2026_norm_0012','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_norm_0012','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0012','ET 3.2.2.2','3.2.2.2. Caso seja identificada a necessidade, pela natureza de alguma atividade relaci- onada aos serviços prestados, ou verificado algum impacto negativo importante na prestação desses serviços, unicamente por estarem sendo prestados de ma- neira remota, o BNDES poderá solicitar que essas atividades sejam executadas presencialmente.').
clause_of('c017_2026_norm_0012','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0012','duty_to_act','c017_2026_provider','perform_on_site_service','if_requested_due_to_activity_or_negative_remote_impact','general').
et_action_target('c017_2026_norm_0012','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c017_2026_lm_0012','duty_to_act').
instance_of('c017_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0012','c017_2026_norm_0012').
legal_moment_bearer('c017_2026_lm_0012','c017_2026_provider').
legal_moment_action('c017_2026_lm_0012','perform_on_site_service').
legal_moment_condition('c017_2026_lm_0012','if_requested_due_to_activity_or_negative_remote_impact').
legal_moment_part_of_agreement('c017_2026_lm_0012','contrato_ocs_017_2026').
document_unit_parent('c017_2026_norm_0013','c017_2026_et_00064').
et_provenance('c017_2026_norm_0013','et_ocs_017_2026',paragraphs([64])).
et_provenance_page('c017_2026_norm_0013','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_norm_0013','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0013','ET 3.2.4.2','3.2.4.2. Atualização de todos os componentes da solução atualmente disponíveis nas instâncias do HCL Portal Server e HCL Web Content Manager do BNDES para as versões mais recentes disponibilizadas pela fabricante;').
clause_of('c017_2026_norm_0013','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0013','duty_to_act','c017_2026_provider','update_all_hcl_portal_and_wcm_components','none','general').
et_action_target('c017_2026_norm_0013','update_all_hcl_portal_and_wcm_components','customer_portal_platform').
action_type('update_all_hcl_portal_and_wcm_components').
action_label('update_all_hcl_portal_and_wcm_components','update all hcl portal and wcm components').
instance_of('c017_2026_lm_0013','duty_to_act').
instance_of('c017_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0013','c017_2026_norm_0013').
legal_moment_bearer('c017_2026_lm_0013','c017_2026_provider').
legal_moment_action('c017_2026_lm_0013','update_all_hcl_portal_and_wcm_components').
legal_moment_condition('c017_2026_lm_0013','none').
legal_moment_part_of_agreement('c017_2026_lm_0013','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0013','duty_to_act','c017_2026_provider','update_all_hcl_portal_and_wcm_components').
document_unit_parent('c017_2026_norm_0014','c017_2026_et_00067').
et_provenance('c017_2026_norm_0014','et_ocs_017_2026',paragraphs([67])).
et_provenance_page('c017_2026_norm_0014','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_norm_0014','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0014','ET 3.2.4.3.2','3.2.4.3.2. O BNDES realizará a atualização do sistema operacional, conforme requisi- tos do produto, a ser indicado pela CONTRATADA;').
clause_of('c017_2026_norm_0014','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0014','duty_to_act','c017_2026_customer','update_operating_system','none','general').
et_action_target('c017_2026_norm_0014','update_operating_system','customer_operating_systems').
action_type('update_operating_system').
action_label('update_operating_system','update operating system').
instance_of('c017_2026_lm_0014','duty_to_act').
instance_of('c017_2026_lm_0014','sc_burden_or_lack').
legal_moment_source('c017_2026_lm_0014','c017_2026_norm_0014').
legal_moment_bearer('c017_2026_lm_0014','c017_2026_customer').
legal_moment_action('c017_2026_lm_0014','update_operating_system').
legal_moment_condition('c017_2026_lm_0014','none').
legal_moment_part_of_agreement('c017_2026_lm_0014','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0014','duty_to_act','c017_2026_customer','update_operating_system').
document_unit_parent('c017_2026_norm_0015','c017_2026_et_00070').
et_provenance('c017_2026_norm_0015','et_ocs_017_2026',paragraphs([70])).
et_provenance_page('c017_2026_norm_0015','et_ocs_017_2026',pages([27])).
et_clause_scope('c017_2026_norm_0015','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0015','ET 3.2.4.4.1','3.2.4.4.1. O código fonte de todas as aplicações está sob controle do BNDES, que auxiliará nessas atividades;').
clause_of('c017_2026_norm_0015','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0015','duty_to_act','c017_2026_customer','support_compatibility_adjustments','if_version_incompatibility','general').
et_action_target('c017_2026_norm_0015','support_compatibility_adjustments','customer_portal_applications').
action_type('support_compatibility_adjustments').
action_label('support_compatibility_adjustments','support compatibility adjustments').
instance_of('c017_2026_lm_0015','duty_to_act').
instance_of('c017_2026_lm_0015','sc_burden_or_lack').
legal_moment_source('c017_2026_lm_0015','c017_2026_norm_0015').
legal_moment_bearer('c017_2026_lm_0015','c017_2026_customer').
legal_moment_action('c017_2026_lm_0015','support_compatibility_adjustments').
legal_moment_condition('c017_2026_lm_0015','if_version_incompatibility').
legal_moment_part_of_agreement('c017_2026_lm_0015','contrato_ocs_017_2026').
document_unit_parent('c017_2026_norm_0016','c017_2026_et_00080').
et_provenance('c017_2026_norm_0016','et_ocs_017_2026',paragraphs([80])).
et_provenance_page('c017_2026_norm_0016','et_ocs_017_2026',pages([28])).
et_clause_scope('c017_2026_norm_0016','general').
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0016','ET 3.2.9','3.2.9. A CONTRATADA deverá apresentar, em até 20 dias úteis, contados a partir da Reunião de Abertura do Projeto, um Plano de Atualização contendo o cronograma com todas as etapas e prazos.').
clause_of('c017_2026_norm_0016','contrato_ocs_017_2026').
et_legal_relation('c017_2026_norm_0016','duty_to_act','c017_2026_provider','deliver_version_upgrade_plan','none','general').
et_action_target('c017_2026_norm_0016','deliver_version_upgrade_plan','customer_portal_upgrade_project').
action_type('deliver_version_upgrade_plan').
action_label('deliver_version_upgrade_plan','deliver version upgrade plan').
instance_of('c017_2026_lm_0016','duty_to_act').
instance_of('c017_2026_lm_0016','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0016','c017_2026_norm_0016').
legal_moment_bearer('c017_2026_lm_0016','c017_2026_provider').
legal_moment_action('c017_2026_lm_0016','deliver_version_upgrade_plan').
legal_moment_condition('c017_2026_lm_0016','none').
legal_moment_part_of_agreement('c017_2026_lm_0016','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0016','duty_to_act','c017_2026_provider','deliver_version_upgrade_plan').
document_unit_parent('c017_2026_norm_0017','c017_2026_main_00168').
contract_provenance('c017_2026_norm_0017','doc_ocs_017_2026',paragraphs([168])).
contract_provenance_page('c017_2026_norm_0017','doc_ocs_017_2026',pages([17])).
contract_clause('contrato_ocs_017_2026','c017_2026_norm_0017','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c017_2026_norm_0017','contrato_ocs_017_2026').
contract_legal_relation('c017_2026_norm_0017','duty_to_omit','c017_2026_provider','subcontract_contracted_services','none','general').
contract_action_target('c017_2026_norm_0017','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c017_2026_lm_0017','duty_to_omit').
instance_of('c017_2026_lm_0017','hsp_burden_or_lack').
legal_moment_source('c017_2026_lm_0017','c017_2026_norm_0017').
legal_moment_bearer('c017_2026_lm_0017','c017_2026_provider').
legal_moment_action('c017_2026_lm_0017','subcontract_contracted_services').
legal_moment_condition('c017_2026_lm_0017','none').
legal_moment_part_of_agreement('c017_2026_lm_0017','contrato_ocs_017_2026').
legal_relation_instance('c017_2026_norm_0017','duty_to_omit','c017_2026_provider','subcontract_contracted_services').
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos Serviço de Manutenção e Suporte Técnico, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Diligência pela Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_017_2026_001','doc_ocs_017_2026',40,107).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e atualização, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_017_2026_002','doc_ocs_017_2026',40,108).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura dos serviços de suporte e atualização e contingenciamento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_017_2026_003','doc_ocs_017_2026',40,115).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_017_2026_004','doc_ocs_017_2026',40,123).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_017_2026_005','doc_ocs_017_2026',40,126).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_006','Risco da Atividade Empresarial','Variação da inflação','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste.','BNDES').
contract_risk_allocation_source('risk_017_2026_006','doc_ocs_017_2026',40,130).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_007','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software.','Mapeamento de customizações e planejamento na implementação de melhorias do software.','BNDES').
contract_risk_allocation_source('risk_017_2026_007','doc_ocs_017_2026',41,101).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_008','Risco Técnico e/ou Operacional','Descontinuidade de serviço de atualização e suporte pelo fabricante para determinada(s) ferramenta(s).','Período sem cobertura dos serviços de suporte e atualização associados à(s) ferramenta(s) afetada(s), contingenciamento do suporte por equipe interna do BNDES, e cobrança indevida ao BNDES por serviços não realizados.','Comunicação com antecedência mínima estipulada nas Especificações Técnicas do Edital. Supressão de valor de cobrança ao BNDES referente aos serviços de atualização e suporte associados à(s) ferramenta(s) afetada(s).','Contratada').
contract_risk_allocation_source('risk_017_2026_008','doc_ocs_017_2026',41,104).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendido pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_017_2026_009','doc_ocs_017_2026',41,111).
contract_risk_allocation('contrato_ocs_017_2026','risk_017_2026_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendido pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_017_2026_010','doc_ocs_017_2026',41,116).
