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

% === ABox: OCS 174/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_174_2022','Contrato_OCS_174_2022.pdf','f1a3bc015d48946c373af9cfd38b90f3248b3450bbe8b09c4ad285c099ca841a',76).
fkm_document_for_contract('doc_ocs_174_2022','contrato_ocs_174_2022').
source_page('doc_ocs_174_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 0174/2022 CONTRATO SAP Nº 4400005105 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 022/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 15/2022, de 31/05/2022, conforme previsão orçamentária sob rubricas n° 3101700020 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviço de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 022/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. 1 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 172.420,00 (cento e setenta e dois mil, quatrocentos e vinte reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 2 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. 3 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; 4 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; 5 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 23/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 6 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. 7 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; 8 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 9 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XIII. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado. XIV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. XV. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido; XVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XVII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; 10 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: 11 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; 12 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de 13 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo 14 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto da Gestora do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; 15 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VII a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. 16 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 17 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 18 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; 19 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Anexo VII – Declarações Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. 20 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma digital por DIOGO MORENO LAVRADO:00486757 LAVRADO:00486757765 PEREIRA PEREIRA 765 Dados: 2022.08.04 GOMES:09278449 GOMES:09278449741 Dados: 2022.08.04 14:31:40 20:48:22 -03''00'' 741 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES MARCOS Assinado de forma Assinado de forma ROBERTO digital por digital por MARCOS ROBERTO JEANKARLO LOPES DE LOPES DE RODRIGUES DA OLIVEIRA:0976 OLIVEIRA:0976740 CUNHA:04739992698 7402659 2659 _____________________________________________________________________ ALGAR TELECOM S/A Testemunhas: Dados: 2022.08.05 Assinado Digitalmente Por Felipe Mello 2022.07.28 12:08:28 Assinado digitalmente por Leonardo de Barros C. Neves 11:44:02 -03''00'' -03''00'' _________________________________ _________________________________ 21 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO Contratação de uma Solução de Central de Atendimento, fornecida como serviço em nuvem (SaaS), com uso de tecnologia VoIP (Voice over IP), incluindo os serviços de treinamento, e implantação, conforme especificações descritas neste documento. 2. CARACTERÍSTICAS GERAIS 2.1. O objeto deve incluir todos os componentes, softwares, licenças e sistemas de comunicação baseados em telefonia IP necessários para a prestação do serviço de Central de Atendimento em nuvem. 2.2. Também fazem parte do objeto desta licitação, os subsistemas de tarifação e bilhetagem, subsistemas de monitoração e gerenciamento da solução, gateways e conectores necessários. 2.3. Por se tratar de uma solução fornecida como um serviço em nuvem, a manutenção e o suporte técnico dos componentes e subsistemas que a compõem, ficará a cargo da CONTRATADA. 2.4. Deve ser permitido ao BNDES executar algumas funções administrativas e de gestão do serviço (inclusão/exclusão de usuários, monitorar a qualidade de chamadas, links e registros, extrair relatórios, configurar parâmetros da central de atendimento, entre outras), as quais devem ser disponibilizadas pela solução em portal web, de acordo com permissões específicas a usuários cadastrados. 2.5. Além da prestação do serviço mensal de operação, manutenção e suporte técnico da Solução de Central de Atendimento, ficará a cargo da CONTRATADA a elaboração do plano de instalação, configuração e testes dos componentes e subsistemas da solução, bem como a realização de treinamento para as equipes envolvidas com o uso e administração do serviço. 2.6. As atualizações de versões de todos os equipamentos, softwares e firmwares da solução deverão estar disponíveis pelo fabricante dos produtos e serem implementadas pela CONTRATADA durante todo o período contratual, sem ônus adicional para o BNDES. 2.7. Todos os componentes da solução em nuvem devem estar hospedados em datacenter localizado em território nacional, com as devidas redundâncias e proteções de dados, possuindo a certificação TIA 942 Rated-3 ou a Certificação Tier III. Caso o datacenter não possua uma das certificações acima mencionadas, será aceito comprovação da disponibilidade mínima de 99,982% do datacenter nos últimos 12 meses. 2.8. A CONTRATADA deve ser parceira credenciada do fabricante e a Solução de Central de Atendimento, hospedada em nuvem, estar homologada pelo fabricante da solução. 2.9. A CONTRATADA deverá prover uma Solução de Central de Atendimento em nuvem na qual os usuários possam utilizar terminais tanto conectados na rede interna do BNDES em seus escritórios, como remotamente conectados via Internet, a partir de seus computadores, conforme perfis de usuários especificados neste documento. 2.10. Os serviços devem estar disponíveis 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana, inclusive feriados, devendo a CONTRATADA notificar o BNDES sobre quaisquer manutenções programadas ou emergenciais que sejam necessárias. 22 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3. CARACTERÍSTICAS DE SEGURANÇA DA SOLUÇÂO EM NUVEM 3.1. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados. 3.2. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes da CONTRATADA. 3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança. 3.4. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA. 3.5. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA a fim de permitir a migração para outros prestadores de serviço. 3.6. A CONTRATADA deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento. 3.7. A CONTRATADA deve dispor de procedimentos para realização, retenção e verificação de conteúdo de cópia de segurança (backup) e recuperação de dados no âmbito da prestação dos serviços contratados. 3.8. A CONTRATADA deve viabilizar o acesso aos serviços da plataforma por meio de HTTP sobre Transport Layer Security (TLS) versão 1.2 ou superior (HTTPS). 3.9. A CONTRATADA deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet navegadores na Internet. 3.10. A CONTRATADA deve dispor, na plataforma, de controle para mitigar a realização de ataques automatizados de força-bruta ou adivinhação de senhas, como por exemplo utilizar CAPTCHA (Completely Automated Public Turing test to tell Computers and Humans Apart). 3.11. A CONTRATADA deve permitir, na plataforma, a utilização de múltiplos fatores de autenticação (multi-factor authentication) para acesso à plataforma. 3.12. A CONTRATADA deve permitir, na plataforma, a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect. 3.13. A CONTRATADA deve identificar automaticamente indícios do comprometimento e do uso indevido de credenciais de acesso à plataforma. 23 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.14. A CONTRATADA deve permitir a extração estruturada e automatizada de relatório contendo os usuários com acesso à plataforma e seus respectivos privilégios no sistema. 3.15. A CONTRATADA deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado. 3.16. A fabricante pode, por questões de privacidade dos usuários, manter registros de endereços IP externos ao BNDES de forma mascarada, isto é, com alguma parte do endereço IP suprimida. 3.17. A CONTRATADA deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo. 3.18. A CONTRATADA deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP). 3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados. 3.20. A CONTRATADA deve permitir, para todos os serviços da plataforma que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados. 3.21. A CONTRATADA deve permitir, minimamente, a definição de regras de acordo com atributos organizacionais (tais como natureza do vínculo com o BNDES, lotação, função executiva e demais atributos diretamente associados às identidades corporativas dos usuários dos serviços). 3.22. A CONTRATADA deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações. 3.23. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder da CONTRATADA; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019). 3.24. A CONTRATADA deve dispor de processos de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados. 24 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.25. A CONTRATADA deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES. 4. QUANTIDADES E TIPOS DE USUÁRIOS 4.1. A solução deve prover um serviço de Central de atendimento para um quantitativo de até 130 usuários. 4.2. Os tipos de licenciamento dos usuários devem ser enquadrados nas seguintes categorias: i. Tipo I – agente de atendimento: até 110 licenças de usuários; ii. Tipo II – supervisor/Gestor de atendimento: até 20 licenças de usuários; 4.3. Cada usuário deverá ser devidamente cadastrado na plataforma da Solução, sendo atribuído a ele um perfil que poderá ser de Agente ou Supervisor/Gestor. 4.4. A quantidade de licenças em uso para cada tipo de usuário poderá variar ao longo dos meses de prestação do serviço, mantendo-se dentro dos limites definidos para cada tipo de usuário. 5. CARACTERÍSTICAS DA COMUNICAÇÃO VoIP 5.1. Entroncamentos com o BNDES 5.1.1. Será de responsabilidade da CONTRATADA a conexão em nuvem da sua central de atendimento com: 5.1.1.1. O serviço de voz STFC 0800; 5.1.1.2. A central telefônica dos ramais administrativos do BNDES no Microsoft Teams ; 5.1.1.3. As estações de trabalho dos agentes e supervisores. 5.1.2. Os entroncamentos de voz na nuvem que não envolverem a plataforma do Microsoft Teams deverão ser criptografados, sinalização e mídia, utilizando respectivamente os protocolos SIP e RTP sobre TLS. 5.1.3. A CONTRATADA deverá configurar a conexão com a central telefônica do BNDES diretamente via Microsoft Teams, utilizando um dos equipamentos de borda homologados (SBC), certificados e listados oficialmente no site da Microsoft para as funções de Direct Routing1. 5.1.3.1. O BNDES poderá, a seu critério, demandar que essa conexão seja feita via SIP sobre TLS, com sinalização e mídia criptografados, para os IPs e portas indicados pelo BNDES. 5.1.4. A contratada deverá disponibilizar uma conexão com o STFC (telefonia) capaz de suportar, pelo menos, 120 canais digitais bidirecionais simultâneos para conexão ao sistema da Central de Atendimento. Além disso, ela deve possuir conexão de internet com capacidade para, no mínimo, 130 canais bidirecionais de voz e dados (CTI) para suportar a totalidade das posições de atendimento e supervisão. 1 https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers 25 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.1.5. Essa conexão entre a CONTRATADA e a internet deverá apresentar valores máximos instantâneos de latência, jitter e perda de pacotes, respectivamente, de 100 ms, 20 ms e 0,5%, medidos com o programa e/ou applet da Entidade de Aferição de Qualidade (EAQ).2 3. 5.2. Compatibilidade com padrões e normas 5.2.1. Deve prover o uso de pelo menos os seguintes CODECs de áudio: i. Codificação G.711, a-law e μ-law; ii. Codificação OPUS. iii. Codificação G.729 (e suas variantes, como: G729a, G.729b, G.729ab). 5.2.2. Suportar, no mínimo, os seguintes protocolos e padrões: i. RFC 1889: RTP: A Transport Protocol for Real-Time Applications; ii. RFC 2246: Sinalização criptografada através do protocolo TLS; iii. RFC 2406: Sinalização criptografada através do protocolo IPSEC; iv. RFC 2327: Session Description Protocol (SDP); v. RFC 2460: IPv6 Specification; vi. RFC 2543: Session Initiation Protocol v2 vii. RFC 2833: RTP Payload for DTMF Digits, Telephony Tones and Telephony Signals; viii. RFC 3261: SIP: Session Initiation Protocol; ix. RFC 3262: Reliability of Provisional Responses in SIP; x. RFC 3263: Session Initiation Protocol (SIP): Locating SIP Servers; xi. RFC 3264: SDP Offer/Answer Model; xii. RFC 3265: SIP-specific Event Notification; xiii. RFC 3311: SIP UPDATE Method; xiv. RFC 3323: SIP Privacy Mechanism; xv. RFC 3515: SIP REFER Method; xvi. RFC 3550: RTP A Transport Protocol for Real-Time Applications; xvii. RFC 3551: RTP Profile for Áudio and Video Conferences with Minimal Control; xviii. RFC 3581: An Extension to SIP for Symmetric Response Routing; xix. RFC 3711: The Secure Real-time Transport Protocol (SRTP); xx. RFC 3840: Indicating User Agent Capabilities in SIP; xxi. RFC 3841: Caller Preferences for SIP; xxii. RFC 3842: SIP Message Waiting; xxiii. RFC 3960: Early Media and Ringing Tone Generation in SIP; xxiv. RFC 3966: The tel URI for Telephone Numbers;RFC 4028: Session Timers in SIP; xxv. RFC 4028: Session Timers in the Session Initiation Protocol (SIP) xxvi. RFC 4566: Session Description Protocol (SDP); xxvii. RFC 4568: SDP Security Descriptions for Media Streams (SDES); 2 https://www.brasilbandalarga.com.br/bbl 3 Portaria Anatel1526, de 19/11/2019 26 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 xxviii. RFC 4733: Telephone Events (DTMF). 5.3. Tarifação e bilhetagem 5.3.1. A CONTRATADA deve garantir a emissão dos bilhetes de registro detalhado das chamadas telefônicas (CDR’s), tanto receptivas quanto ativas, e o seu envio para armazenamento em repositório externo, dentro do ambiente on-premises do BNDES. 5.3.2. A CONTRATADA deverá fornecer um sistema de tarifação para os bilhetes gerados pelas chamadas da Central de Atendimento, registrando dados das ligações tais como: i. identificador do número e nome do originador (callerid); ii. identificador do número de destino; iii. data e hora de início; iv. data e hora de atendimento; v. data e hora de fim; vi. duração; vii. Status (atendimento, não atendimento, número ocupado). 81.2 5.3.3. A CONTRATADA deverá cadastrar e atualizar as informações referentes à operadora de STFC utilizada pelo BNDES e o respectivo contrato de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada; 5.3.4. O sistema deverá possibilitar a busca por quaisquer ligações envolvendo um determinado número telefônico, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número; 5.3.5. A tarifação deverá levar em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas. 5.3.6. A tarifação deverá possibilitar a conciliação de contas da operadora do serviço STFC 0800 contratada pelo BNDES, importando-as em formato .xls ou .csv, com layout FEBRABAN V3 já pré-definido, permitindo também a criação de layouts personalizados de importação. 5.3.7.Caberá à CONTRATADA a identificação de eventuais inconsistências de contas telefônicas da operadora nos processos de auditoria e conciliação. 5.3.8. Caberá à CONTRATADA a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 5.3.9.A CONTRATADA deverá realizar, a partir de solicitação do BNDES, a remoção definitiva e a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA, conforme já previsto pelos itens 3.4 e 3.5. 5.4. Facilidades comuns a agentes e supervisores (Tipo I e II) 5.4.1. Chamadas internas: realização de chamadas entre usuários registrados na central sem custos adicionais. 27 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.4.2. Chamadas externas: realização de chamadas com destinos externos à central, segundo as regras de discagem configuradas na solução. 5.4.3. Chamada em espera: possibilidade de colocar uma chamada em espera, para efetuar outra atividade ou ligação e, ainda, o usuário poder realizar o pêndulo entre duas chamadas simultâneas alternando entre as chamadas. 5.4.4. Conferência: possibilidade do próprio usuário realizar áudio-conferências com até 3 participantes durante o atendimento. 5.4.5. Transferência de chamadas: possibilidade de transferir chamadas para outros destinos, com ou sem anúncio. 5.4.6. Chamada de retorno: permitir o registro de um cliente em uma lista de call-back para retorno programado e automático da ligação. 5.5. Facilidades exclusivas de supervisores 5.5.1. Intercalação de chamada (barge-in):: permite escutar uma chamada em curso sem que as pessoas envolvidas na chamada saibam, permitindo ainda a interação do supervisor com o agente (sussurrar). 5.5.2. Monitoria on line: permite entrar e participar conjuntamente da chamada. 5.5.3. Logoff forçado: permite forçar a desconexão (logoff) de um agente. 5.5.4. Contatos: dispor de agenda interna de contatos para armazenamento de usuários/telefones com visualização na interface do usuário 6. SERVIÇO DE CENTRAL DE ATENDIMENTO EM NUVEM 6.1. Características gerais 6.1.1. Deve permitir que agentes e supervisores operem o sistema através de interface web (https). 6.1.2. Os agentes deverão ter as seguintes opções de status: logged-in, logged-out, disponível, indisponível e pós-atendimento. 6.1.3. Permitir a indicação do motivo da ausência do agente na posição de atendimento (pausas contempladas pela NR17: Intervalo, Descanso, Banheiro, Médica, etc.). 6.1.4. Possuir suporte a voz e dados via Interação de Funções Computador-Telefonia (CTI). 6.1.5. Apresentação de informações sobre a chamada encaminhada para o agente: i. número do chamador; ii. número chamado ou nome; iii. mensagem de sussurro. 6.1.6. Associação de calendário, como exemplo: feriados e fim de semana, para tratamento diferenciado; 6.1.7. Definição de horário de atendimento com tratamento específico para chamadas fora do horário de atendimento. Deverá ser configurável tanto de forma programada como de forma manual; 28 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.1.8. Deverá prover códigos de finalização de atendimento com sua respectiva descrição. 6.1.9. A disponibilidade mensal mínima da plataforma e dos recursos da central de atendimento deverá ser de em 99,60% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador). 6.2. Ferramenta de acesso 6.2.1. A solução deve prover acesso ao serviço de Central de atendimento através de ferramenta web própria, integrada à plataforma, devendo suportar todas as funcionalidades especificadas neste documento. 6.2.2. A permissão de uso dessa ferramenta deve estar plenamente incluída no licenciamento do usuário, em quantidade e condições previstas nessas especificações. 6.2.3. A solução deve realizar o provisionamento automático das posições de atendimento no momento de login/registro do usuário através da ferramenta. 6.2.4. A ferramenta deve possuir no mínimo as seguintes especificações: 6.2.4.1. Possuir suporte aos navegadores Microsoft Edge, Google Chrome e Firefox; 6.2.4.2. Possuir criptografia de sinalização através de TLS v1.2 ou superior; 6.2.4.3. Possuir função de redução de ruído ambiente; 6.2.4.4. Suportar headsets conectados via USB. 6.2.5. A ferramenta de acesso deve possuir suporte a WebRTC, de forma que a própria interface web do agente implemente o atendimento das chamadas, não necessitando softphone ou telefone IP externo para tal fim. 6.2.6. A interface do agente deve permitir que se faça login/logout no sistema, envie os comandos para a plataforma, entre e saia de pausa, além de exibir os dados dos clientes e das interações. 6.3. Gravação de Chamadas 6.3.1. O sistema deve possuir capacidade para gravação de todas as chamadas recebidas e realizadas, para todos os ramais dos usuários Tipo I e II, com possibilidade de acesso às gravações, via web, após autenticação do usuário autorizado. 6.3.2. O sistema deve possuir integração de modo que o agente, ao fazer login ou logoff no sistema da Central de Atendimento, também efetue automaticamente login ou logoff no sistema de gravação digital, garantindo a interoperabilidade da operação e uma única tarefa de registro. 6.3.3. O sistema deve realizar a gravação de chamada simultaneamente com a gravação da tela do agente que estiver atendendo a chamada, relacionando os dois arquivos (voz e tela) de maneira a permitir a busca e recuperação conjunta dessas gravações. 6.3.4. Devem ser disponibilizados perfis de acesso aos arquivos de gravações para somente escuta das gravações e perfis para escuta e download das gravações. 6.3.5. Estas gravações devem ficar armazenadas em formato de mídia padrão de mercado (mp3, mp4, ou wav) e formato de nome dos arquivos personalizável. 29 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.3.6. Os arquivos das gravações devem ficar disponíveis para consulta através de ferramenta de busca própria da solução com interface web. A consulta das gravações deve permitir o uso dos seguintes filtros de busca: Usuário; Data; Hora; Número de Origem; Número de Destino; Grupo de Atendimento. 6.3.7. Deverá possuir player de áudio nativo na interface web com contador de tempo e controles para tocar, pausar, adiantar, retroceder, controle de volume e mudo. 6.3.8. O player deverá permitir navegar diretamente para um determinado ponto da gravação. 6.3.9. A CONTRATADA deve manter as gravações no seu ambiente em nuvem por pelo menos 3 (três) meses, permitindo ao BNDES o download desses arquivos para armazenamento no ambiente do BNDES após esse prazo. 6.4. Integração com sistemas do BNDES 6.4.1. A solução deve permitir a integração dos serviços da Central de Atendimento com sistemas internos ao BNDES (CRM, Banco de Dados, etc.). 6.4.2. Deve disponibilizar interface API (Application Programming Interface) para integração com softwares de terceiros. 6.4.3. Deve disponibilizar o Kit de desenvolvimento de Software (SDK) da solução, para permitir a integração com aplicativos existentes ou o desenvolvimento de aplicativos personalizados. 6.4.4. Deve suportar click-to-dial, permitindo a integração com aplicações web para realização de chamadas ativas por agentes da central de atendimento. 6.4.5. Deve possuir integração com aplicação de CRM Open Source (SuiteCRM®) utilizada pelo BNDES. 6.4.6. Deve possuir integração com os Bancos de Dados SQL e Oracle, existentes atualmente no BNDES. 6.4.7. Deve atender a, no mínimo, os seguintes requisitos: 6.4.7.1. A partir do número de telefone de origem e parâmetros digitados pelo cliente, possibilitar a busca de dados (internos ou externos à plataforma) para informar ao agente sobre o cliente. 6.4.7.2. Possibilitar ao cliente do BNDES, quando atendido pela URA, teclar dígitos para efetuar ações como reprodução de novas frases, tomadas de decisões e consultas em banco de dados. 6.4.7.3. Permitir o fornecimento do número de protocolo para todas as ligações atendidas pela URA, de forma integrada com o sistema do BNDES. 6.4.7.4. Possibilitar ao usuário reiterar ou reabrir, através da URA, uma solicitação mediante digitação do protocolo, registrada por meio do sistema do BNDES. 6.4.7.5. Permitir à URA compatibilidade e capacidade de interagir via TCP-IP Socket, Web Service e com banco de dados relacional através de consultas SQL. 30 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.5. URA (Unidade de Resposta Audível): 6.5.1. Deve ser baseada em software e permitir a criação de atendimentos automáticos, divulgando informações aos clientes, sem a necessidade de intervenção humana. Também deverá apresentar editor em modo gráfico. 6.5.2. Deve possuir capacidade para atendimento digital de cada tronco SIP de entrada associado à Central de Atendimento, através de mensagens digitais gravadas, com o encaminhamento das ligações às filas de atendimento, conforme as seleções de menu e respostas realizadas pelos clientes. 6.5.3. Deve permitir que cada linha ou tronco telefônico seja atendido de forma totalmente independente um do outro, permitindo a execução simultânea de aplicações diferentes para cada um. 6.5.4. Deve possuir capacidade para reprodução de, no mínimo, 20 (vinte) tipos de gravações diferentes, com duração superior a 60 (sessenta) segundos cada gravação. 6.5.5. Deve armazenar mensagens digitalizadas em formato de alta qualidade, como ADPCM, PCM, WAV ou MP3. 6.5.6. Deve suportar mensagens de áudio de boas-vindas customizáveis: i. Deverá ser possível carregar estas mensagens pelo portal de administração; ii. Mensagens de boas-vindas devem ter opção de configuração para serem sempre aplicadas, mesmo quando há agentes disponíveis. 6.5.7. A solução deve ser capaz de iniciar a reprodução de mensagens gravadas aos usuários, sem intervenção humana, quando identificada uma condição como as abaixo: i. Quando todos os agentes estiverem ocupados; ii. Fora do horário de atendimento (estipulado pelo BNDES); iii. Qualquer outra situação definida pelo BNDES. 6.5.8. A URA deverá ter compatibilidade com banco de dados Oracle e SQL, bem como enviar e receber dados via rede utilizando acesso TCP/IP. 6.5.9. Através de interface gráfica (telas) um supervisor ou administrador do sistema poderá modificar a árvore de menus, ativar ou desativar opções, modificar horário de atendimento, marcar datas de feriado e/ou fins de semana. Tudo sem a necessidade de reinicializar ou parar o sistema da URA. 6.5.10. Deve possuir recurso para etapas de Desenvolvimento, Homologação e Produção da URA. 6.5.11. Deve ser possível visualizar e controlar a URA a partir de qualquer microcomputador com acesso à internet, após a devida autenticação do usuário no sistema. 6.5.12. A CONTRATADA deverá prestar, durante a vigência do contrato, atendimento técnico para customização e configuração das URAs, para substituição das mensagens de voz e alterações na árvore de menus, bem como, para ajustes nas integrações e consultas a aplicações e bancos de dados do BNDES, sem custos adicionais para o BNDES. 6.5.13. O atendimento eletrônico das chamadas e envio de mensagens deve possuir total compatibilidade com o Distribuidor Automático de Chamadas (DAC). Deve ser dotado de recursos de reconhecimento de dígitos (DTMF), proveniente de qualquer aparelho de rede pública de telefonia. 31 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.5.14. Deve permitir transferir chamadas entre aplicações na própria URA, para o atendimento humano, de volta do atendimento humano e da URA para qualquer rota externa ou ramal administrativo do BNDES. 6.5.15. Deve possuir característica “Cut Through”, ou seja, na condição do cliente teclar um dígito durante a verbalização da URA, fazer com que o prompt pare imediatamente e processe o passo seguinte, agilizando o processo e permitindo uma navegação mais objetiva através de menus e sub-menus. 6.5.16. Deve apresentar mensagens síncronas, ou seja, toda mensagem deve ser apresentada ao usuário a partir do seu início, com exceção da música para chamadas em espera ou estacionadas. 6.5.17. Deve dispor do recurso de “Force-play”, onde o cliente é obrigado a ouvir toda a mensagem até o seu final; 6.5.18. Deve possuir a função de Pesquisa de Satisfação, ativada a critério do BNDES, quando ao final de cada atendimento os usuários serão direcionados, automaticamente, sem intervenção do agente ou supervisor, para a qualificação do atendimento recebido. i. Deverá possuir ferramenta para criação de árvores para pesquisa de satisfação; ii. Deverá permitir a criação de mais de uma pesquisa de satisfação, sendo possível ter diferentes pesquisas para públicos diferentes; iii. Deve permitir criar e editar pesquisas de satisfação via URA com no mínimo três níveis de avaliação. iv. Todos os dados obtidos através da pesquisa de satisfação deverão ser acessados através de relatórios específicos. 6.6. DAC (Distribuidor Automático de Chamadas): 6.6.1. Distribuição de chamadas por escalas para os agentes, com relatórios de nível de serviço, por operação e por agente. 6.6.2. Deve receber as chamadas automaticamente e distribuí-las conforme critérios pré- estabelecidos pelo BNDES. 6.6.3. Deve implementar telemarketing ativo, realizando chamadas para lista de números cadastrados e encaminhando as chamadas atendidas para as respectivas filas de atendimento da central. Deve também registrar o resultado das chamadas, indicando se o número atendeu, estava ocupado ou foi desconectado. 6.6.4. O sistema também deve possuir capacidade para exportação de dados do DAC para arquivos em formato Excel ou similar (arquivos de extensão .xls, .xlsx, .csv ou compatíveis). 6.7. Filas de Atendimento: 6.7.1. Deve suportar os seguintes algoritmos de distribuição de chamadas: i. Agente com menor tempo de atendimento; ii. Agente com menor número de atendimentos; iii. Agente com maior tempo disponível; iv. Sequencial; v. Aleatório; 6.7.2. Deve suportar roteamento baseado em habilidades (skills), em que os agentes são associados a diferentes filas, com diferentes prioridades de distribuição; 6.7.3. Permitir a priorização de filas; 32 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.7.4. Permitir a priorização de quais chamadas serão entregues para os agentes; 6.7.5. Permitir a repriorização de chamadas não atendidas que retornam para a fila; 6.7.6. Permitir opções de roteamento, quando o agente não atende a chamada; 6.7.7. Realizar transbordo para filas; 6.7.8. Permitir definição do tamanho máximo da fila; 6.7.9. Permitir definição do tempo máximo de espera na fila; 6.7.10. Configuração de tratamento para chamadas em fila, quando não há agentes disponíveis: sem tratamento, ocupado, transferência para um destino específico, fora do horário de serviço, aplicação de tom de controle de chamada ou aplicação de um anúncio; 6.7.11. Deve suportar a aplicação de mensagens de tempo de espera estimado; 6.7.12. Deve suportar música quando a parte é colocada em espera; 6.7.13. Deve suportar mensagens de conforto. Estas devem ser aplicadas periodicamente enquanto a chamada estiver na fila; 6.7.14. Deverá permitir que o agente possa transferir a chamada com um único clique; 6.7.15. Deverá permitir o gerenciamento das chamadas nas filas: atender chamada que está na fila, promover chamadas e transferir chamadas. 6.8. Do Gerenciamento da Central de Atendimento 6.8.1. O sistema deve apresentar supervisão online, em tempo real, com a visualização de status dos agentes e gerenciamento das filas de atendimento, demonstrando em tela, o tempo e motivo das pausas no atendimento, o status de cada fila de atendimento, a quantidade de chamadas em espera nas filas, a quantidade de agentes em fila, a quantidade de chamadas atendidas e abandonadas, e a criação de novas filas de atendimento. 6.8.2. Possuir um dashboard web que apresente, em tempo real, informações sobre as principais situações das filas e dos agentes, como: horário de login, horário de logout, as filas associadas a cada agente, status corrente, porcentagem do tempo que ficou disponível, tempo médio de atendimento, tempo médio de pós-atendimento, status de pausas, etc; 6.8.3. Permitir o gerenciamento dos agentes com a troca de status e monitoramento das chamadas dos agentes. O supervisor poderá escutar qualquer ligação em curso pelo agente no intuito de orientar, monitorar e supervisionar, antes, depois ou durante uma ligação. Este recurso deve permitir a supervisão através de escuta silenciosa e escuta com fala (conferência). 6.8.4. O sistema de gerenciamento será o software que os supervisores utilizarão em suas posições para monitorar os agentes, as características gerais do sistema de Contact Center (fila, abandonos...) e emitir relatórios. O sistema de gerenciamento deverá possuir as seguintes características: i. Rodar na plataforma Windows 10 ou ser operado via web; ii. Possuir interface gráfica e fácil leitura; 33 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 iii. Possuir gráficos e dados em tempo real. Entende-se “Tempo real” o tempo de atualização de no máximo 3 segundos, não sendo admitido outro intervalo superior. 6.8.5. Os seguintes estados devem ser monitorados: i. Atendendo chamada externa; ii. Atendendo chamada interna; iii. Pausa; iv. Fazendo chamada. 6.8.6. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número do chamador; 6.8.7. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número de chamadas abandonadas bem como o número do chamador que abandonou; 6.8.8. O sistema deverá mostrar, em tempo real, para os grupos de atendimento e para os agentes (onde se aplicarem os campos) os seguintes campos: i. Quantidade de chamadas em fila; ii. Quantidade de chamadas abandonadas; iii. Tempo da chamada há mais tempo na fila de espera; iv. Quantidade de chamadas; v. Estado dos agentes; vi. Tempo em que o agente se encontra neste estado; vii. Número do chamador; viii. Gráficos em tempo real; ix. Quantidade de Agentes em cada estado instantâneo; x. Quantidade de Agentes em cada estado sumarizado; xi. Quantidade chamada realizadas; xii. Grau de serviço dos grupos e do sistema. 6.8.9. O sistema deverá permitir ao(s) supervisor(s) as seguintes facilidades: i. Logoff de um agente; ii. Colocar o agente em pausa; iii. Iniciar monitoração sobre um agente; iv. Passar o sistema para o modo “Fora do horário de atendimento” v. Montar logicamente “times”, que são a aglutinação de vários grupos de atendimento e/ou de subgrupos de grupos de atendimento de forma a facilitar a monitoração dos supervisores e a emissão de relatórios. 6.8.10. O sistema deverá permitir o cadastramento dos “Códigos de Pausa” que são utilizados durante uma chamada para que sejam contabilizados e visualizados (nomes) nos relatórios estatísticos; 6.8.11. O sistema deverá permitir o cadastramento de, no mínimo, 10 (dez) tipos de pausas. Deverá ser possível a emissão de relatórios estatísticos destas pausas com seus nomes e quantidades; 6.8.12. Os relatórios devem ser emitidos de acordo com a necessidade do supervisor, podendo ser solicitados, no mínimo, os seguintes tipos de relatório: i. Taxa de abandono (perda) de ligações, ii. Medidas de desempenho dos agentes, iii. Chamadas atendidas e perdidas por período (5s, 10s, 20s, 30s e acima de 30s), iv. Nível de serviço, 34 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 v. Tempo Médio de Atendimento (TMA) individual, vi. Tempo Médio de Atendimento (TMA) por grupo, vii. Tempo Médio de Atendimento (TMA) total, viii. Tempo Médio em Espera (TME), ix. Detalhamento das chamadas atendidas e perdidas. 6.8.13. Estes relatórios, quando não explícitos, devem ser emitidos entre parâmetros definidos por períodos de data e hora. 6.8.14. Sistema deverá permitir a emissão dos seguintes campos em relatórios para grupos de atendimento, temporizadores (timers) e subgrupos: i. Quantidade de chamadas; ii. Quantidade de chamadas atendidas; iii. Quantidade de chamadas abandonadas; iv. Tempo Médio de Espera; v. Maior Tempo de Espera; vi. Quantidade de Chamadas em Fila; vii. Tempo Médio de Fila; viii. Tempo Médio de Atendimento; ix. Quantidades e Tempos em cada Estado; x. Quantidade de Chamadas de Saída; xi. Tempo Médio de Chamadas de Saída; xii. Disponibilidade dos Agentes; xiii. Não disponibilidade dos Agentes; xiv. Quantidade e duração dos “Códigos de Pausa” xv. Produtividade dos Agentes; xvi. Grau de Serviço; xvii. Quantidade de chamadas atendidas, abandonadas, tempo médio de conversação, indisponibilidade dos agentes e tempo médio de espera. 6.8.15. O sistema deverá permitir a emissão dos seguintes campos em relatórios para Agentes: i. Quantidade de chamadas atendidas; ii. Quantidade de chamadas abandonadas no toque; iii. Quantidade, tempo e descrição das pausas; iv. Quantidade e tempo das pausas, por descrição; v. Disponibilidade do Agente; vi. Indisponibilidade do Agente; vii. Tempo Médio de Conversação; viii. Maior Tempo de Conversação; ix. Eventos passo-a-passo (log) das atividades do agente; x. Quantidade e tempo de chamadas de saída; xi. Agente x Chamador (ANI). 6.8.16. O sistema de gerenciamento deverá permitir, no mínimo, a emissão de relatórios estatísticos em formato html, xls e pdf; 6.8.17. O sistema de gerenciamento deverá permitir a criação de agendas para a emissão de relatórios, que devem ser enviados para um diretório padrão ou email cadastrado. 6.8.18. O sistema de gerenciamento deverá permitir que os supervisores utilizem ferramenta de “Chat” incluída no sistema para se comunicarem. 6.8.19. O sistema deverá estar protegido por níveis de perfis e senha que garantam que os supervisores somente poderão ver aquilo que lhes é permitido, inclusive para a emissão de relatórios. Estes perfis e senhas serão atribuídos a cada um dos 35 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 supervisores pelo administrador do sistema que tem permissão para criar, alterar ou apagar qualquer senha ou perfil. 7. TREINAMENTO 7.1. A CONTRATADA deverá realizar treinamentos destinados tanto aos empregados do BNDES quanto à equipe de agentes e supervisores da central de atendimento, visando capacitá-los no gerenciamento e utilização da Solução Integrada de Central de Atendimento em Nuvem. 7.2. Ao final do treinamento, os usuários treinados devem estar aptos a administrar e usar as funcionalidades da solução e ter condições de atuarem como multiplicadores do conhecimento obtido, dando suporte aos demais usuários no uso dos recursos da Solução de Central de Atendimento em Nuvem. 7.3. Os treinamentos serão realizados no Edifício Sede do BNDES no Rio de Janeiro, ou de maneira remota, a critério do BNDES, em data e horário previamente definidos. A critério do BNDES, os treinamentos poderão ser realizados em laboratórios externos ou em outros locais apropriados, indicados pela CONTRATADA. As instalações e recursos audiovisuais serão providos pelo BNDES, caso o treinamento seja ministrado nas suas dependências. 7.4. Os treinamentos deverão ocorrer em horário comercial (9:00 às 18:00), a serem realizados em, no máximo, 04 (quatro) horas por dia, com uma carga horária mínima de 8h para cada turma. 7.5. O treinamento será dividido em 2 (duas) turmas, conforme abaixo: 7.6. Uma turma (até 10 pessoas) para os colaboradores do BNDES que serão os administradores e gestores internos da solução, cujo conteúdo deve abordar toda a solução e a infraestrutura do serviço prestado, seus componentes, subsistemas de tarifação, gravação e controle de qualidade, funcionalidades e os procedimentos de gestão e administração ao nível do BNDES; 7.7. Uma turma (até 20 pessoas) para a equipe de agentes e supervisores da central de atendimento, cujo conteúdo deve abordar as funcionalidades e a operação diária da central de atendimento; 7.8. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada. 7.9. O serviço de treinamento será avaliado em cada turma pelos seus participantes com base em uma nota de 0 a 10. 7.10. Caso a qualidade do treinamento em alguma turma seja considerada insatisfatória pela maioria simples dos alunos (média das avaliações inferior a 7), o BNDES poderá exigir que a respectiva turma seja refeita, sem ônus, no prazo máximo de até 10 dias úteis; 7.11. Na ocorrência mencionada no subitem anterior, o BNDES poderá exigir que o novo treinamento seja ministrado por outro(s) instrutor(es); 7.12. Enquanto o treinamento for considerado insatisfatório, conforme parâmetros de avaliação estabelecidos anteriormente, o BNDES poderá suspender o pagamento relativo ao valor da turma até que o treinamento seja refeito e o resultado seja considerado satisfatório pelos participantes. 7.13. Como parte do serviço de treinamento, a CONTRATADA deve elaborar e fornecer ao BNDES, em formato digital editável, os seguintes guias de usuário: 36 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.14. Guia do Usuário Gestor do Serviço, explicando os procedimentos de administração, controle e monitoração da qualidade do serviço, extração de relatórios gerenciais, etc; 7.15. Guia do Usuário Agente da Central de Atendimento, explicando os procedimentos diários de login, logout, atendimento, filas e etc; 7.16. Guia do Usuário Supervisor da Central de Atendimento, explicando os procedimentos de gestão dos agentes, das filas de atendimento, relatórios e etc; 7.17. Todo o material de treinamento entregue, disponibilizado e utilizado pela Contratada para a execução dos serviços de treinamento, incluindo o material de apoio, como apresentações, apostilas, manuais, vídeos de demonstração, dentre outros correlatos, serão concedidos com direito de uso e de reprodução ao BNDES, de forma irrestrita, para sua aplicação e uso em treinamentos internos futuros para funcionários do BNDES. 7.18. É permitido à CONTRATADA subcontratar o serviço de treinamento. 7.19. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço. 8. IMPLANTAÇÃO DOS SERVIÇOS 8.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação do serviço em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; esta operação engloba, entre outras atividades: configuração das conexões de rede solicitadas; instalações e atualizações de softwares recomendadas; realização de testes operacionais; elaboração de levantamentos de informações da infraestrutura de telefonia do BNDES para configurações na nova plataforma em nuvem, etc. 8.2. A Contratada deverá se reunir com a equipe técnica do BNDES e elaborar Plano de Instalação, contendo detalhamento das etapas, modelos, arquiteturas, funcionalidades e configurações envolvidas na implantação do sistema. 8.3. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes. Etapa 1: Instalação Primária 8.4. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Instalação Primária: 8.5. Configurar: 8.5.1. os entroncamentos com STFC do 0800 e com a central de telefonia do BNDES, ambas na nuvem; 8.5.2.o registro dos agentes e supervisores no sistema; 8.5.3.os planos de discagem e do roteamento conforme os critérios de seleção definidos no projeto; 37 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.5.4.a emissão dos bilhetes CDR’s pela solução em nuvem; 8.5.5.o gerenciamento e monitoração da solução em nuvem; 8.5.6.as estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc, conforme os critérios definidos no projeto; 8.6. Realizar testes: 8.6.1.Envolvendo toda a infraestrutura básica do serviço e das funcionalidades dos usuários de teste. 8.6.2.Envolvendo alguns agentes e supervisores, em paralelo com o serviço atual da Central de Atendimento do BNDES, para validar as configurações executadas nesta etapa; 8.7. Fazer o levantamento de toda a estrutura de configurações, parâmetros e integrações da atual Central de Atendimento do BNDES para migrar a sua operação para a nova solução em nuvem; 8.8. Cadastrar todos os agentes e supervisores da central de atendimento, associando seus perfis e filas de atendimento; 8.9. Todo o ambiente relacionado ao escopo da instalação primária deverá estar em condições de entrar efetivamente em produção ao término desta etapa da instalação. Etapa 2: Migração da Central de Atendimento 8.10. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Migração da Central de Atendimento: 8.10.1. Realizar as configurações finais das estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc; 8.10.2. Provisionar e ativar os componentes e aplicações web necessários nas estações de trabalho dos agentes e supervisores; 8.10.3. Realizar a transição completa do serviço da Central de Atendimento do BNDES para a nova solução em nuvem; 8.10.4. Entregar documentação completa da solução, incluindo arquitetura instalada, roteiros de implantação e configuração dos principais serviços e funcionalidades que compõem a solução; 8.10.4.1. A entrega da documentação acima é obrigatória para a emissão do Termo de Recebimento Definitivo. 8.11. Após a conclusão da etapa de migração será emitido o “Termo de Recebimento Definitivo”. 9. PRAZOS e CONDIÇÕES DE ENTREGA 9.1. A Contratada deverá cumprir em até 10 (dez) dias corridos, contados a partir da assinatura do contrato, os seguintes itens: 38 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 9.1.1.Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, presencialmente no Rio de Janeiro ou via vídeo conferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto; 9.1.2.Indicar o profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da Contratada, durante as etapas de entrega, treinamento e implantação do serviço, até a emissão do “Termo de Recebimento Definitivo”. 9.1.3.Indicar o profissional que será o Gerente Técnico, responsável pelo treinamento e implantação do serviço, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada; 9.1.4.Apresentar os Termos de Confidencialidade assinados pelos representantes legais da Contratada, subcontratada se houver, e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Anexo VI ao Edital; 9.2. A Contratada poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 10.1.2 e 10.1.3. 9.3. A Contratada deverá concluir a execução do serviço de Treinamento, conforme previsto no item 12 destas especificações, em até 40 (quarenta) dias corridos, contados a partir da data de assinatura do contrato. 9.4. A Contratada deverá concluir a execução completa de todas as etapas do serviço de Implantação, conforme previsto no item 13 destas especificações, em até 90 (noventa) dias corridos, contados a partir da data de assinatura do contrato. 9.4.1.A primeira etapa, denominada Instalação Primária é exigência para continuidade da próxima etapas da implantação, após os testes e validações realizadas pela equipe técnica do BNDES. Ela envolve a instalação de todos os componentes centrais da solução e a configuração das conexões com o STFC 0800, o sistema de telefonia do BNDES e as estações de trabalho dos agentes e supervisores, além de um quantitativo inicial de usuários de teste para que a implantação da solução seja validada. A Contratada deverá concluir todo o escopo da Instalação Primária em até 60 (sessenta) dias corridos, contados a partir da assinatura do contrato. 9.4.2.A segunda etapa, denominada Migração da Central de Atendimento, envolve a configuração final de todos os componentes da Central de Atendimento do BNDES, a migração do serviço atual e ativação do novo serviço em produção. A Contratada deverá concluir todo o escopo da segunda etapa da implantação em até 90 (noventa) dias corridos, contados a partir da assinatura do contrato. 9.5. A Contratada deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com os treinamentos e etapas da implantação, por outro profissional, por motivo de ausência de qualquer natureza, sem ônus para o BNDES. As eventuais substituições não serão consideradas como justificativa para qualquer adiamento dos prazos estabelecidos para implantação do serviço. 9.6. O cronograma de atividades e eventos está representado no item 21. 39 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10. PROPOSTA DE PREÇOS: 10.1. A licitante deverá cotar, em valores unitários e globais, os serviços especificados como objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena da solução, de acordo com as exigências do edital e seus anexos. 10.2. O valor global da proposta comercial corresponderá ao somatório dos preços relacionados aos serviços mensais, pelo prazo de vigência do contrato, em conjunto com o preço dos serviços de treinamento e instalação, conforme modelo da “Planilha de Formação de Preços” contida no Anexo II ao Edital. 10.3. Os preços deverão ser preenchidos conforme o modelo da “Planilha de Formação de Preços”, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante. 10.4. As Licitantes não poderão alterar a estrutura da “Planilha de Formação de Preços”. 10.5. As descrições constantes da “Planilhas de Formação de Preços”, estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços envolvidos. 10.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 10.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 10.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 10.9. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 10.9.1. Planilha de preços, conforme modelo de planilha constante no Anexo II ao Edital; 10.9.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações (Anexo V). 10.9.3. Declaração da licitante de não registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa, conforme disposto no artigo 2º, IV, da Resolução CGPAR 29. 11. REQUISITOS PARA HABILITAÇÃO: Serão exigidos, para habilitação, os seguintes documentos: 11.1. Atestado de Capacidade Técnica, conforme modelo do Anexo V ao Edital emitido por pessoa jurídica de direito público ou privado, que comprove que o Licitante executou ou executa, satisfatoriamente, objeto da mesma natureza ou similar ao da presente licitação; 40 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 11.2. Considera-se objeto da mesma natureza ou similar ao da presente licitação a implementação e suporte técnico de Central de Atendimento em nuvem, para pelo menos 50 agentes de atendimento; 11.3. Não restará comprovada a qualificação técnica do Licitante se o objeto ou parcela dele tiver sido executada por sociedade(s) subcontratada(s); 11.4. As informações mínimas que não estejam expressamente indicadas no atestado apresentado pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao atestado; 11.5. Não serão aceitos somatórios de atestados, já que o escopo exigido no atestado é o mínimo necessário para demonstrar aptidão técnica da licitante no objeto. 12. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO 12.1. Após a conclusão da etapa descrita no item 9.3 (Treinamento), com base na avaliação da Comissão de Recebimento, será emitido o “Termo de Recebimento do Treinamento”, em até 10 (dez) dias corridos, item necessário para o pagamento do valor total do treinamento (item B1 da Planilha de Formação de Preços). 12.2. Após a conclusão da etapa descrita no item 10.4.1 (Instalação Primária), a Comissão de Recebimento realizará os testes das funcionalidades implementadas com a configuração dos equipamentos e entroncamentos SIP e Teams, devendo os testes serem concluídos em até 10 (dez) dias corridos. Uma vez aprovados pela Comissão de Recebimento, será emitido o “Termo de Recebimento da Instalação Primária”. 12.3. A Contratada deverá solucionar, obrigatoriamente, em até 3 (três) dias corridos, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento, referentes ao funcionamento e às funcionalidades implementadas com a configuração da solução, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES. 12.4. Após a conclusão da etapa descrita no item 10.4.2 (Migração da Central de Atendimento), será emitido o “Termo de Recebimento Definitivo”, em até 10 (dez) dias corridos, e terá início o período em que a Contratada fará jus ao recebimento do valor mensal pela prestação do serviço de Central de Atendimento em nuvem, de acordo com os usuários ativos na plataforma. 12.5. Também após a emissão do “Termo de Recebimento Definitivo”, a Contratada deverá iniciar a prestação do serviço de suporte técnico e manutenção do ambiente, respeitando os níveis de serviços estabelecidos nestas especificações, detalhados no item 14. 12.6. Serão observados os seguintes procedimentos relativos ao pagamento mensal pela prestação do serviço de Central de Atendimento: 12.6.1. O início efetivo da prestação mensal do serviço contratado, com o correspondente suporte técnico e manutenção da solução e, consequentemente, o início dos pagamentos mensais correspondentes, coincidirá com a data de emissão do ”Termo de Recebimento Definitivo”; 12.6.2. A vigência do contrato corresponde a 12 (doze) meses, contados a partir da assinatura do contrato, podendo ser prorrogado até 60 meses; 41 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 12.6.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore); 12.6.4. A fatura mensal referente ao serviço contratado de Central de atendimento deve corresponder à soma dos valores mensais devidos pelo quantitativo de usuários efetivamente licenciados para usar a solução em nuvem. 12.6.5. O pagamento referente aos serviços de suporte e atualização está incluído nos valores mensais da subscrição das licenças dos usuários da Central de Atendimento. 12.6.6. O pagamento ocorrerá observados os limites e condições previstos no contrato e o desempenho apurado de acordo com os níveis de serviço fixados. Tal pagamento será realizado no mês subsequente à prestação do serviço, mediante ateste da fatura mensal dos serviços pelo Gestor do Contrato. 12.6.7. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada. 12.6.8. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada. 13. SERVIÇO DE SUPORTE TÉCNICO 13.1. A CONTRATADA deverá fornecer suporte técnico e manutenção corretiva durante a vigência do contrato, para todos os componentes, subsistemas e equipamentos integrantes da solução ofertada, a contar da data de emissão do Termo de Recebimento Definitivo, consistindo na administração, operação e manutenção, com cobertura para eventuais falhas e/ou problemas, defeitos de fabricação, mão de obra, programação e quaisquer outros problemas que venham a interferir no perfeito funcionamento da solução ofertada em nuvem. 13.2. A prestação do Serviço de Suporte Técnico deverá fazer parte da solução contratada e não caberá cobrança adicional por qualquer serviço dessa natureza. 13.3. O suporte técnico e a manutenção corretiva deverão ser realizados em período integral, 24 horas por dia, 7 dias por semana, inclusive feriados, para garantir o efetivo funcionamento da solução em nuvem e adequada prestação do serviço contratado. 13.4. São obrigações da CONTRATADA: 13.4.1. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento; 13.4.2. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos em algum componente; 13.4.3. Realizar as atualizações de versões e aplicação de correções de segurança recomendadas pelos fabricantes para todos os componentes fornecidos como parte da solução contratada; 13.4.4. Atender os chamados técnicos dentro dos prazos estabelecidos nos Níveis Mínimos de Serviço, consoante à tabela disposta no item 14.4; 42 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 13.4.5. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas de segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES; 13.4.6. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente; 13.5. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. A CONTRATADA terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela fabricante para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e deverá conter o planejamento e ações para mitigar ou eliminar a vulnerabilidade. A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento. 13.6. A CONTRATADA deverá garantir e manter, em pleno funcionamento, o monitoramento da solução ofertada, 24 horas por dia, 7 dias por semana, inclusive feriados, de modo a identificar possíveis falhas de forma preventiva, para que sejam adotadas medidas proativas para reparo das falhas que vierem a ser identificadas, tais como lentidão de sistema, consumo do link de dados redundante, paralisação do serviço, falha de energia elétrica, etc. 13.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, seja por email, número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico. 13.8. O primeiro atendimento deverá ser feito em língua portuguesa. 13.9. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA devendo fornecer uma numeração única e sequencial para cada registro, data e hora de abertura e fechamento do chamado e, ainda, permitir o cancelamento e consulta dos chamados. 13.10. A CONTRATADA deverá disponibilizar, mensalmente, uma planilha contendo a relação de chamados técnicos abertos no período com, no mínimo as seguintes informações: i. Data e hora de abertura; ii. Identificação do solicitante; iii. Descrição do chamado; iv. Data e hora de fechamento; v. Identificação do responsável pela conclusão. 14. NÍVEIS MÍNIMOS DE SERVIÇO (NMS) 14.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana. 14.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço, com os respectivos descontos para os casos de inconformidade no tratamento dos chamados relacionados a estes serviços conforme descrito no subitem 14.4. 14.3. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 14.4 implicará aplicação dos ajustes de pagamento citados no subitem 15.1. 43 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 14.4. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo Máximo de Prioridade Tipo de demanda Resolução Solicitações de recuperação de falhas graves, relacionadas à interrupção total ou parcial do serviço prestado. Nível 0 Até 3 (três) horas corridas Inclui qualquer tipo de falha sistêmica relacionada ao funcionamento da central de atendimento ou da comunicação VoIP. Solicitações de recuperação de falhas menores, não relacionadas a interrupções do serviço, mas à Até 24 (vinte e quatro) Nível 1 degradação de qualidade ou funcionalidades do horas corridas. serviço. Solicitações para mudança nas configurações da central de atendimento (filas, URAS, Relatórios, etc), não relacionadas a falhas. Até 48 (quarenta e oito) Nível 2 horas corridas Alterações em parâmetros e campos dos bilhetes CDR gerados para tarifação. Solicitações para mudanças na infraestrutura de Nível 3 entroncamento, conexão à internet e roteamento de Até 7 (sete) dias corridos chamadas. Criação ou adequação de integrações da central com sistemas e bancos de dados internos do BNDES. Geração de relatórios e demais levantamentos Até 14 (quatorze) dias Nível 4 históricos de informações sobre a prestação do corridos serviço; Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima. 14.5. Os níveis de prioridade relacionados na tabela apresentada no subitem 14.4 foram definidos segundo prioridades que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de tempo de resolução. Quanto menor o nível de prioridade, menor será o tempo máximo aceitável de resolução. 14.6. A CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar os tempos de resolução elencados. 14.7. Mensalmente a CONTRATADA deverá prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços. 14.8. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3. 14.9. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado. 14.10. Não serão considerados os eventos de paradas programadas, isto é, paradas previamente acordadas com o BNDES, com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução, oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional. 44 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 14.11. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) falha em algum equipamento de propriedade do BNDES; b) falha decorrente de procedimentos operacionais do BNDES; c) falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES. 14.12. A contagem dos prazos especificados no subitem 14.4 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES. 14.13. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará: a) Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico; e b) Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada. c) A CONTRATADA não estará autorizada a encerrar quaisquer chamados sem a anuência do BNDES. 14.14. Os prazos máximos estipulados no subitem 14.4 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário. 15. AJUSTES DE PAGAMENTO 15.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 9.3 e 9.4, ficam fixadas as seguintes regras de ajustes nos pagamentos: Período de descumprimento Ajuste no pagamento do serviço de treinamento, subitem 9.3 De 1(um) até 30 (trinta) dias Redução de 1% (um por cento) do pagamento referente ao corridos de atraso valor do treinamento por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente ao Superior a 30 (trinta) dias corridos valor do treinamento, relativamente aos 30 primeiros dias de de atraso atraso, e sujeição de aplicação das penalidades previstas no item 16. Período de descumprimento Ajuste no pagamento do serviço de instalação, subitem 9.4 De 1(um) até 30 (trinta) dias Redução de 1,0% (um por cento) do pagamento referente ao corridos de atraso valor da respectiva instalação por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente Superior a 30 (trinta) dias corridos ao valor da respectiva instalação, relativamente aos 30 de atraso primeiros dias de atraso, e sujeição de aplicação das penalidades previstas no item 16. 45 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.2. No caso de não atingimento do indicador de disponibilidade mensal previsto no item 6.1.9, o percentual de desconto será equivalente a um chamado de prioridade nível 0. 15.3. Os ajustes estabelecidos no item 15.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura. 15.4. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados técnicos citados no subitem 14.4, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 1,00% (um por cento) Nível 1 0,50% (meio por cento) Nível 2 0,50% (meio por cento) Nível 3 1,00% (um por cento) Nível 4 3,00% (três por cento) 15.5. Caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Níveis 0 a 2 permaneçam sem solução; e a cada dia excedente em que chamados de Níveis 3 a 4 permaneçam sem solução. 15.6. O somatório dos percentuais de ajuste de pagamentos estará limitado a 30% do valor da fatura mensal. Caso o somatório dos percentuais de ajuste ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas no subitem 16.1, de acordo com a avaliação do Gestor do Contrato, considerando os seguintes fatores, individualmente ou em grupo: a) O prejuízo causado ao BNDES tenha superado a esfera potencial; b) A CONTRATADA venha durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 15.7. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 16. PENALIDADES 16.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência; 46 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 b) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de quaisquer obrigações contratuais previstas. c) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 16.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato. 17. EQUILÍBRIO ECONÔMICO-FINANCEIRO 17.1. Os valores contratuais poderão ser atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice o Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada. 17.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES. 18. GARANTIA CONTRATUAL 18.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação em razão do valor. 19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 19.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 19.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 19.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 19.4. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 19.5. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 19.6. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado. 19.7. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 47 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 19.8. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeta CONTRATADA. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada; 20. VALOR ESTIMADO DA CONTRATAÇÃO 20.1. A tabela a seguir apresenta o valor máximo estimado, sendo observados os valores máximos unitários por serviço (Assinatura mensal, Treinamento e Instalação): VALOR A. Serviços de Unidad VALOR VALOR Qtde. POR assinatura mensal e MENSAL TOTAL UNIDADE Licenças de usuário Tipo I R$ Até 110 UN R$ 225,15 R$ 297.198,00 (agente) 24.766,50 Licenças de usuário Tipo II R$ Até 20 UN R$ 245,15 R$ 58.836,00 (supervisor e gestor) 4.903,00 TOTAL R$ 356.034,00 B. Serviços Complementares Qtde. VALOR TOTAL Serviço de Treinamento (2 turmas) 2 turmas R$ 11.950,00 Serviço de Instalação Primária da Central 1 R$ 26.881,95 de Atendimento TOTAL R$ 38.831,95 TOTAL GLOBAL R$ 394.865,95 21. CRONOGRAMA DE ATIVIDADES Prazo(dias) 10 20 30 40 50 60 70 80 90 100 Assinatura do contrato > Entrega e preliminares Treinamento TR do Treinamento Instalação Primária TR da Instalação Primária Migração da Central de Atendimento TR Definitivo 48 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II - PROPOSTA (...) 49 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',50,'PREGÃO ELETRÔNICO Nº 022/2022 ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',51,'PREGÃO ELETRÔNICO Nº 022/2022 Onde estamos: Tecnologia de ponta e plataformas sofisticadas de gerenciamento. A Algar Telecom é Full Service Provider nas áreas de Telecomunicações e TI. Pioneiros no uso do Next Generation Network. Mais de 80 mil quilômetros de rede óptica. Mais de 65 anos de mercado atuando de forma sustentável. Mais de 94% de clientes corporativos satisfeitos. Mais de 1,4 milhões de clientes, com atendimento próximo e ágil. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',52,'PREGÃO ELETRÔNICO Nº 022/2022 Nossa qualidade é reconhecida ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',53,'PREGÃO ELETRÔNICO Nº 022/2022 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',54,'PREGÃO ELETRÔNICO Nº 022/2022 PREGÃO ELETRÔNICO Nº 022/2022 - BNDES ANEXO II –PROPOSTA Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL LICITANTE: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 ENDEREÇO: Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG TELEFONE: 0800 941 2822 (24 x 7). E-MAIL: editais@algartelecom.com.br REPRESENTANTE LEGAL: JeanKarlo Rodrigues da Cunha NACIONALIDADE: Brasileiro ESTADO CIVIL: Casado PROFISSÃO: Gerente de Negócio FUNÇÃO NA SOCIEDADE: representante legal RG: 9.043.997 CPF: 047.399.926-98 REPRESENTANTE LEGAL: Marcos Roberto Lopes de Oliveira NACIONALIDADE: Brasileiro ESTADO CIVIL: Casado PROFISSÃO: Consultor Vendas Governo FUNÇÃO NA SOCIEDADE: representante legal RG: 16.291.850 CPF: 097.674.026-59 Prezados Senhores, A empresa ALGAR TELECOM S/A, inscrita no CNPJ sob o número 71.208.516/0001-74, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, representado pela Sr. Marcos Roberto Lopes de Oliveira, portador do RG nº 16.291.850 SSP MG e inscrito no CPF nº 097.674.026- 59, nos termos do presente Pregão e de acordo com as características descritas no Termo de Referência, apresenta a seguinte proposta conforme abaixo: ESPECIFICAÇÃO DO OBJETO: O presente Pregão visa à contratação de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, por menor preço global e modo de disputa aberto e fechado, conforme as especificações deste Edital e de seus Anexos. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',55,'PREGÃO ELETRÔNICO Nº 022/2022 PLANILHAS DE FORMAÇÃO DE PREÇOS A. Serviços de assinatura mensal Qtde. Unidade Custo UNITÁRIO Custo TOTAL A1 Licenças de usuário Tipo I (agente) Até 110 UN R$ 107,00 R$ 11.770,00 A2 Licenças de usuário Tipo II (supervisor) Até 20 UN R$ 107,00 R$ 2.140,00 Valor total mensal da solução (VM) R$ 13.910,00 Valor total dos serviços mensais (VT1 = 12 x VM) R$ 166.920,00 B. Serviços Complementares Qtde. Unidade Custo UNITÁRIO Custo TOTAL B1 Serviço de Treinamento (2 turmas) 2 Turma R$ 2.000,00 R$ 4.000,00 B2 Serviço de Implantação 1 UN R$ 1.500,00 R$ 1.500,00 Valor total dos serviços complementares (VT2) R$ 5.500,00 Valor Total do Contrato (VT1+VT2) R$ 172.420,00 VALOR TOTAL: R$ 172.420,00 ( Cento e setenta e dois mil, quatrocentos e vinte reais) DECLARAÇÕES O Licitante Algar Telecom S/A declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de : R$ 172.420,00 ( Cento e setenta e dois mil, quatrocentos e vinte reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Algar Telecom S/A informa que a validade da presente proposta é de 60 (sessenta) dias. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',56,'PREGÃO ELETRÔNICO Nº 022/2022 DADOS COMPLETOS DA EMPRESA E REPRESENTANTES Dados completos da empresa: Razão Social: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 Inscrição Estadual: 702.980.945.00-10 Inscrição Municipal: 111.608.00 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil S/A Nº do Banco: 001 Agência: 1893-7 Conta corrente: 207.001-4 Praça de Pagamento: São Paulo/SP Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro Jose dos Santos - CONSULTOR DE VENDAS DIRETAS V - CRRJO Telefone: (21) 98030-1533 E-mail: evandrojds@algartelecom.com.br SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',57,'PREGÃO ELETRÔNICO Nº 022/2022 Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Coordenação de Vendas Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG Contatos: Nome: Karlla Christina Ferreira Martins / Bárbara Costa Araújo Telefone: (34) 99643-0013 / (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Contato Representante Legal: Nome: Marcos Roberto Lopes de Oliveira Telefone: (16) 98103-0020 E-mail: marcosrlo@algartelecom.com.br Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma LOPES DE digital por MARCOS OLIVEIRA:0976740265 ROBERTO LOPES DE 9 OLIVEIRA:09767402659 _____________________________________________________ Marcos Roberto Lopes de Oliveira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',58,'PREGÃO ELETRÔNICO Nº 022/2022 MODELO A DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 022/2022 – BNDES ALGAR TELECOM S/A , CNPJ nº 71.208.516/0001-74, sediada sede à Rua José Alves Garcia, nº 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG, por intermédio de seu Representante Legal, o Sr. Marcos Roberto Lopes de Oliveira, portador(a) da Carteira de Identidade nº 16291850 e do CPF nº 097.674.026-59; DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público1; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',59,'PREGÃO ELETRÔNICO Nº 022/2022 (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES)2, declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020)3, declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. III) Declara, por fim, que: IV) (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma LOPES DE digital por MARCOS OLIVEIRA:09767402 ROBERTO LOPES DE OLIVEIRA:09767402659 659 _____________________________________________________ Marcos Roberto Lopes de Oliveira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',60,'PREGÃO ELETRÔNICO Nº 022/2022 MODELO C DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: Pregão Eletrônico nº 022/2022 Data: 23 /06/2022 Empresa: Algar Telecom S/A Declaro, na qualidade de representante legal da empresa Algar Telecom S/A, que a proposta comercial referente ao pregão 22/2022 atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto. Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma digital por MARCOS LOPES DE ROBERTO LOPES DE OLIVEIRA:0976740 OLIVEIRA:09767402 2659 659 _____________________________________________________ Marcos Roberto Lopes de Oliveira Tel: (16) 98103-0020 E-mail: marcosrlo@algartelecom.com.br ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_174_2022',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de parte dos serviços Diligência da Atraso na execução da plataforma, empresa do objeto contratual aplicação de contratada na Contratada por culpa da penalidades e execução Contratada. contingenciamento contratual. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Fatos retardadores ou e atualização de Risco Atinente impeditivos da parte dos serviços ao Tempo da execução do Contrato da plataforma, Planejamento Execução próprios do risco aplicação de Contratada empresarial. ordinário da atividade penalidades e empresarial ou da contingenciamento execução. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Cumprimento e atualização de pelo BNDES Atraso na execução parte dos serviços das atividades do objeto contratual da plataforma e necessárias a BNDES por culpa do BNDES. contingenciamento regular do suporte por execução equipe interna do contratual. BNDES. 61 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que Aumento do custo Revisão de comprovadamente BNDES. do serviço. preço. repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade Aumento ou Planejamento empresarial, bem diminuição do lucro Contratada. tributário. como por erro da da Contratada. Contratada na avaliação da hipótese Risco da de incidência Atividade tributária. Empresarial Aumento ou Previsão de Variação da inflação. diminuição do custo reajuste Contratada. do serviço. anual. Aumento ou Instrumentos Variação da taxa de diminuição do custo financeiros de proteção Contratada. câmbio. do produto e/ou do cambial serviço. (hedge). 62 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Problemas ou Abertura de Indisponibilidade total impossibilidade de chamados de ou parcial do serviço uso do serviço suporte e aplicação de Contratada. na infraestrutura da impactando os penalidades contratada processos de previstas em trabalho do BNDES. contrato Monitoração Problemas ou da Indisponibilidade total impossibilidade de infraestrutura ou parcial do serviço uso do serviço e serviços usados para BNDES. na infraestrutura do impactando os BNDES processos de acesso à Risco solução trabalho do BNDES. contratada Técnico e/ou Comunicação com Operaciona antecedência l Possibilidade de mínima período sem estipulada cobertura, cobrança nas de valores indevidos Especificaçõe Descontinuidade s Técnicas do ao BNDES definitiva total ou Edital. Contratada. parcial do serviço (descontinuidade Supressão de parcial) e valor de contratação de cobrança ao serviço e migração BNDES de dados. referente aos serviços descontinuad os. Ressarciment o, pela Responsabilização do Geração de custos Contratada, BNDES por verbas trabalhistas e/ou ou retenção Riscos trabalhistas e previdenciários para de pagamento Trabalhista e previdenciárias dos o BNDES, além de e Contratada Previdenciári profissionais da eventuais honorários compensação o Contratada alocados advocatícios, multas com valores a na execução do e verbas esta devidos, objeto contratual. sucumbenciais da quantia despendida pelo BNDES. Ressarciment Responsabilização do o, pelo BNDES por Contratado, recolhimento indevido ou retenção Risco em valor menor ou Débito ou de pagamento Tributário e maior que o crédito tributário e Contratada Fiscal (não necessário, ou ainda ou fiscal (não compensação tributário). de ausência de tributário). com valores a recolhimento, quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 63 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',64,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Risco alíquotas dos tributos incidentes sobre a Aumento do valor Reequilíbrio BNDES. Tributário e prestação dos total do contrato. contratual. Fiscal serviços objeto do contrato. 64 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',65,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 65 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',66,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0174/2022 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0174/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 66 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',67,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0174/2022. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. Assinado de Assinado de forma MARCOS forma digital digital por ROBERTO por MARCOS JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE CUNHA:047399926 OLIVEIRA:0976 767402659 7402659 98 _______________________________________ RESPONSÁVEL 67 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',68,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 68 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',69,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0174/2022 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 69 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',70,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 0174/2022, e abrangem as informações presentes e futuras. DE ACORDO, Local ________________, ___ de __________ de _____. Assinado de Assinado de MARCOS forma digital forma digital ROBERTO por MARCOS por JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE OLIVEIRA:0976 CUNHA:047399 767402659 7402659 92698 __________________________________________________ RESPONSÁVEL 70 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',71,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ___________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALGAR TELECOM S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 0174/2022 (SRM 4400005105) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; 71 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',72,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0174/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0174/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou 72 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',73,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALGAR TELECOM S/A e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0174/2022. De Acordo, Local _____________, ___ de __________ de _____. __________________________________________________ RESPONSÁVEL Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 73 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',74,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VII –DECLARAÇÃO Ref.: Pregão Eletrônico nº 022/2022 - BNDES ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, por intermédio de seu representante legal, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público1; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado 1 Este inciso alcança todas as sanções de impedimento de licitar e contratar previstas nos demais dispositivos legais, tais como as decorrentes da Lei nº 8.429/1992, da Lei nº 9.605/1998, da Lei nº 9.504/1997 e as decorrentes de práticas lesivas à Administração Pública nos termos da Lei nº 12.846/2013. 74 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',75,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES)2, declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020)3, declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos 2 As hipóteses descritas nos itens i e ii da Seção II desta Declaração correspondem às hipóteses previstas no artigo 3º, incisos IV a VII c/c artigo 14 da Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (disponível em www.bndes.gov.br/relações com investidores/governança corporativa/regulamentos/ estatutos, código e políticas/política para transações com partes relacionadas). 3 (disponível em www.bndes.gov.br/desenvolvimento-sustentavel/o-que-nos-orienta/outras-politicas-e-regulamentos/politica-genero- diversidade). 75 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_174_2022',76,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Rio de Janeiro, 25 de julho de 2022. Assinado de Assinado de MARCOS forma digital forma digital por ROBERTO por MARCOS JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE CUNHA:04739992 767402659 OLIVEIRA:097 698 67402659 _______________________________________ RESPONSÁVEL 76 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
instance_of('contrato_ocs_174_2022','legal_service_agreement').
instance_of('c174_2022_provider','agent').
instance_of('c174_2022_customer','agent').
contract('contrato_ocs_174_2022').
plays_role('c174_2022_provider','hired_service_provider_role','contrato_ocs_174_2022').
plays_role('c174_2022_customer','service_customer_role','contrato_ocs_174_2022').
contract_metadata('contrato_ocs_174_2022','numero_ocs','174/2022').
contract_metadata_source('contrato_ocs_174_2022','numero_ocs','doc_ocs_174_2022',1).
contract_metadata('contrato_ocs_174_2022','numero_sap','4400005105').
contract_metadata_source('contrato_ocs_174_2022','numero_sap','doc_ocs_174_2022',1).
contract_metadata('contrato_ocs_174_2022','contratado','ALGAR TELECOM S/A').
contract_metadata_source('contrato_ocs_174_2022','contratado','doc_ocs_174_2022',1).
contract_metadata('contrato_ocs_174_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_174_2022','contratante','doc_ocs_174_2022',1).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005105').
clause_of('c174_2022_main_00001','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',1,'Preambulo','CONTRATO SAP Nº 4400005105').
contract_source_location('doc_ocs_174_2022',1,pages([1])).
contract_provenance('c174_2022_main_00001','doc_ocs_174_2022',paragraphs([1])).
contract_provenance_page('c174_2022_main_00001','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO:').
clause_of('c174_2022_main_00002','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_174_2022',2,pages([1])).
contract_provenance('c174_2022_main_00002','doc_ocs_174_2022',paragraphs([2])).
contract_provenance_page('c174_2022_main_00002','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 022/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 15/2022, de 31/05/2022, conforme previsão orçamentária sob rubricas n° 3101700020 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c174_2022_main_00003','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 022/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 15/2022, de 31/05/2022, conforme previsão orçamentária sob rubricas n° 3101700020 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_174_2022',3,pages([1])).
contract_provenance('c174_2022_main_00003','doc_ocs_174_2022',paragraphs([3])).
contract_provenance_page('c174_2022_main_00003','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 022/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c174_2022_main_00004','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 022/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_174_2022',4,pages([1])).
contract_provenance('c174_2022_main_00004','doc_ocs_174_2022',paragraphs([4])).
contract_provenance_page('c174_2022_main_00004','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
clause_of('c174_2022_main_00005','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_174_2022',5,pages([1])).
contract_provenance('c174_2022_main_00005','doc_ocs_174_2022',paragraphs([5])).
contract_provenance_page('c174_2022_main_00005','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c174_2022_main_00006','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_174_2022',6,pages([1])).
contract_provenance('c174_2022_main_00006','doc_ocs_174_2022',paragraphs([6])).
contract_provenance_page('c174_2022_main_00006','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c174_2022_main_00007','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_174_2022',7,pages([2])).
contract_provenance('c174_2022_main_00007','doc_ocs_174_2022',paragraphs([7])).
contract_provenance_page('c174_2022_main_00007','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
clause_of('c174_2022_main_00008','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_174_2022',8,pages([2])).
contract_provenance('c174_2022_main_00008','doc_ocs_174_2022',paragraphs([8])).
contract_provenance_page('c174_2022_main_00008','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c174_2022_main_00009','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_174_2022',9,pages([2])).
contract_provenance('c174_2022_main_00009','doc_ocs_174_2022',paragraphs([9])).
contract_provenance_page('c174_2022_main_00009','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c174_2022_main_00010','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_174_2022',10,pages([2])).
contract_provenance('c174_2022_main_00010','doc_ocs_174_2022',paragraphs([10])).
contract_provenance_page('c174_2022_main_00010','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c174_2022_main_00011','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_174_2022',11,pages([2])).
contract_provenance('c174_2022_main_00011','doc_ocs_174_2022',paragraphs([11])).
contract_provenance_page('c174_2022_main_00011','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c174_2022_main_00012','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_174_2022',12,pages([2])).
contract_provenance('c174_2022_main_00012','doc_ocs_174_2022',paragraphs([12])).
contract_provenance_page('c174_2022_main_00012','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c174_2022_main_00013','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_174_2022',13,pages([2])).
contract_provenance('c174_2022_main_00013','doc_ocs_174_2022',paragraphs([13])).
contract_provenance_page('c174_2022_main_00013','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 172.420,00 (cento e setenta e dois mil, quatrocentos e vinte reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c174_2022_main_00014','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 172.420,00 (cento e setenta e dois mil, quatrocentos e vinte reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_174_2022',14,pages([2])).
contract_provenance('c174_2022_main_00014','doc_ocs_174_2022',paragraphs([14])).
contract_provenance_page('c174_2022_main_00014','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c174_2022_main_00015','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_174_2022',15,pages([2])).
contract_provenance('c174_2022_main_00015','doc_ocs_174_2022',paragraphs([15])).
contract_provenance_page('c174_2022_main_00015','doc_ocs_174_2022',pages([2])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c174_2022_main_00016','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_174_2022',16,pages([3])).
contract_provenance('c174_2022_main_00016','doc_ocs_174_2022',paragraphs([16])).
contract_provenance_page('c174_2022_main_00016','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c174_2022_main_00017','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_174_2022',17,pages([3])).
contract_provenance('c174_2022_main_00017','doc_ocs_174_2022',paragraphs([17])).
contract_provenance_page('c174_2022_main_00017','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c174_2022_main_00018','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_174_2022',18,pages([3])).
contract_provenance('c174_2022_main_00018','doc_ocs_174_2022',paragraphs([18])).
contract_provenance_page('c174_2022_main_00018','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c174_2022_main_00019','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_174_2022',19,pages([3])).
contract_provenance('c174_2022_main_00019','doc_ocs_174_2022',paragraphs([19])).
contract_provenance_page('c174_2022_main_00019','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c174_2022_main_00020','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_174_2022',20,pages([3])).
contract_provenance('c174_2022_main_00020','doc_ocs_174_2022',paragraphs([20])).
contract_provenance_page('c174_2022_main_00020','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c174_2022_main_00021','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_174_2022',21,pages([3])).
contract_provenance('c174_2022_main_00021','doc_ocs_174_2022',paragraphs([21])).
contract_provenance_page('c174_2022_main_00021','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c174_2022_main_00022','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_174_2022',22,pages([3])).
contract_provenance('c174_2022_main_00022','doc_ocs_174_2022',paragraphs([22])).
contract_provenance_page('c174_2022_main_00022','doc_ocs_174_2022',pages([3])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c174_2022_main_00023','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_174_2022',23,pages([4])).
contract_provenance('c174_2022_main_00023','doc_ocs_174_2022',paragraphs([23])).
contract_provenance_page('c174_2022_main_00023','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c174_2022_main_00024','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_174_2022',24,pages([4])).
contract_provenance('c174_2022_main_00024','doc_ocs_174_2022',paragraphs([24])).
contract_provenance_page('c174_2022_main_00024','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c174_2022_main_00025','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_174_2022',25,pages([4])).
contract_provenance('c174_2022_main_00025','doc_ocs_174_2022',paragraphs([25])).
contract_provenance_page('c174_2022_main_00025','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c174_2022_main_00026','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_174_2022',26,pages([4])).
contract_provenance('c174_2022_main_00026','doc_ocs_174_2022',paragraphs([26])).
contract_provenance_page('c174_2022_main_00026','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c174_2022_main_00027','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_174_2022',27,pages([4])).
contract_provenance('c174_2022_main_00027','doc_ocs_174_2022',paragraphs([27])).
contract_provenance_page('c174_2022_main_00027','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c174_2022_main_00028','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_174_2022',28,pages([4])).
contract_provenance('c174_2022_main_00028','doc_ocs_174_2022',paragraphs([28])).
contract_provenance_page('c174_2022_main_00028','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c174_2022_main_00029','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_174_2022',29,pages([4])).
contract_provenance('c174_2022_main_00029','doc_ocs_174_2022',paragraphs([29])).
contract_provenance_page('c174_2022_main_00029','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c174_2022_main_00030','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_174_2022',30,pages([4])).
contract_provenance('c174_2022_main_00030','doc_ocs_174_2022',paragraphs([30])).
contract_provenance_page('c174_2022_main_00030','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c174_2022_main_00031','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_174_2022',31,pages([4])).
contract_provenance('c174_2022_main_00031','doc_ocs_174_2022',paragraphs([31])).
contract_provenance_page('c174_2022_main_00031','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c174_2022_main_00032','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_174_2022',32,pages([4])).
contract_provenance('c174_2022_main_00032','doc_ocs_174_2022',paragraphs([32])).
contract_provenance_page('c174_2022_main_00032','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c174_2022_main_00033','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_174_2022',33,pages([4])).
contract_provenance('c174_2022_main_00033','doc_ocs_174_2022',paragraphs([33])).
contract_provenance_page('c174_2022_main_00033','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c174_2022_main_00034','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_174_2022',34,pages([4])).
contract_provenance('c174_2022_main_00034','doc_ocs_174_2022',paragraphs([34])).
contract_provenance_page('c174_2022_main_00034','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c174_2022_main_00035','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_174_2022',35,pages([4])).
contract_provenance('c174_2022_main_00035','doc_ocs_174_2022',paragraphs([35])).
contract_provenance_page('c174_2022_main_00035','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c174_2022_main_00036','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_174_2022',36,pages([4])).
contract_provenance('c174_2022_main_00036','doc_ocs_174_2022',paragraphs([36])).
contract_provenance_page('c174_2022_main_00036','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c174_2022_main_00037','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_174_2022',37,pages([4])).
contract_provenance('c174_2022_main_00037','doc_ocs_174_2022',paragraphs([37])).
contract_provenance_page('c174_2022_main_00037','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c174_2022_main_00038','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_174_2022',38,pages([4])).
contract_provenance('c174_2022_main_00038','doc_ocs_174_2022',paragraphs([38])).
contract_provenance_page('c174_2022_main_00038','doc_ocs_174_2022',pages([4])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c174_2022_main_00039','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_174_2022',39,pages([5])).
contract_provenance('c174_2022_main_00039','doc_ocs_174_2022',paragraphs([39])).
contract_provenance_page('c174_2022_main_00039','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c174_2022_main_00040','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_174_2022',40,pages([5])).
contract_provenance('c174_2022_main_00040','doc_ocs_174_2022',paragraphs([40])).
contract_provenance_page('c174_2022_main_00040','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c174_2022_main_00041','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_174_2022',41,pages([5])).
contract_provenance('c174_2022_main_00041','doc_ocs_174_2022',paragraphs([41])).
contract_provenance_page('c174_2022_main_00041','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c174_2022_main_00042','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_174_2022',42,pages([5])).
contract_provenance('c174_2022_main_00042','doc_ocs_174_2022',paragraphs([42])).
contract_provenance_page('c174_2022_main_00042','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c174_2022_main_00043','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_174_2022',43,pages([5])).
contract_provenance('c174_2022_main_00043','doc_ocs_174_2022',paragraphs([43])).
contract_provenance_page('c174_2022_main_00043','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c174_2022_main_00044','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_174_2022',44,pages([5])).
contract_provenance('c174_2022_main_00044','doc_ocs_174_2022',paragraphs([44])).
contract_provenance_page('c174_2022_main_00044','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c174_2022_main_00045','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_174_2022',45,pages([5])).
contract_provenance('c174_2022_main_00045','doc_ocs_174_2022',paragraphs([45])).
contract_provenance_page('c174_2022_main_00045','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c174_2022_main_00046','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_174_2022',46,pages([5])).
contract_provenance('c174_2022_main_00046','doc_ocs_174_2022',paragraphs([46])).
contract_provenance_page('c174_2022_main_00046','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c174_2022_main_00047','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_174_2022',47,pages([5])).
contract_provenance('c174_2022_main_00047','doc_ocs_174_2022',paragraphs([47])).
contract_provenance_page('c174_2022_main_00047','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c174_2022_main_00048','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_174_2022',48,pages([5])).
contract_provenance('c174_2022_main_00048','doc_ocs_174_2022',paragraphs([48])).
contract_provenance_page('c174_2022_main_00048','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c174_2022_main_00049','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_174_2022',49,pages([5])).
contract_provenance('c174_2022_main_00049','doc_ocs_174_2022',paragraphs([49])).
contract_provenance_page('c174_2022_main_00049','doc_ocs_174_2022',pages([5])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c174_2022_main_00050','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_174_2022',50,pages([6])).
contract_provenance('c174_2022_main_00050','doc_ocs_174_2022',paragraphs([50])).
contract_provenance_page('c174_2022_main_00050','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c174_2022_main_00051','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_174_2022',51,pages([6])).
contract_provenance('c174_2022_main_00051','doc_ocs_174_2022',paragraphs([51])).
contract_provenance_page('c174_2022_main_00051','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c174_2022_main_00052','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_174_2022',52,pages([6])).
contract_provenance('c174_2022_main_00052','doc_ocs_174_2022',paragraphs([52])).
contract_provenance_page('c174_2022_main_00052','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c174_2022_main_00053','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_174_2022',53,pages([6])).
contract_provenance('c174_2022_main_00053','doc_ocs_174_2022',paragraphs([53])).
contract_provenance_page('c174_2022_main_00053','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c174_2022_main_00054','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_174_2022',54,pages([6])).
contract_provenance('c174_2022_main_00054','doc_ocs_174_2022',paragraphs([54])).
contract_provenance_page('c174_2022_main_00054','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 23/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada, ou outro índice que vier a substituí-lo, sobre o preço referido na').
clause_of('c174_2022_main_00055','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 23/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada, ou outro índice que vier a substituí-lo, sobre o preço referido na').
contract_source_location('doc_ocs_174_2022',55,pages([6])).
contract_provenance('c174_2022_main_00055','doc_ocs_174_2022',paragraphs([55])).
contract_provenance_page('c174_2022_main_00055','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00056','Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c174_2022_main_00056','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',56,'Cláusula de Preço deste Instrumento.','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_174_2022',56,pages([6])).
contract_provenance('c174_2022_main_00056','doc_ocs_174_2022',paragraphs([56])).
contract_provenance_page('c174_2022_main_00056','doc_ocs_174_2022',pages([6])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00057','Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c174_2022_main_00057','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',57,'Cláusula de Preço deste Instrumento.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_174_2022',57,pages([7])).
contract_provenance('c174_2022_main_00057','doc_ocs_174_2022',paragraphs([57])).
contract_provenance_page('c174_2022_main_00057','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00058','Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c174_2022_main_00058','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',58,'Cláusula de Preço deste Instrumento.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_174_2022',58,pages([7])).
contract_provenance('c174_2022_main_00058','doc_ocs_174_2022',paragraphs([58])).
contract_provenance_page('c174_2022_main_00058','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00059','Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c174_2022_main_00059','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',59,'Cláusula de Preço deste Instrumento.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_174_2022',59,pages([7])).
contract_provenance('c174_2022_main_00059','doc_ocs_174_2022',paragraphs([59])).
contract_provenance_page('c174_2022_main_00059','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00060','Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c174_2022_main_00060','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',60,'Cláusula de Preço deste Instrumento.','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_174_2022',60,pages([7])).
contract_provenance('c174_2022_main_00060','doc_ocs_174_2022',paragraphs([60])).
contract_provenance_page('c174_2022_main_00060','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00061','Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c174_2022_main_00061','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',61,'Cláusula de Preço deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_174_2022',61,pages([7])).
contract_provenance('c174_2022_main_00061','doc_ocs_174_2022',paragraphs([61])).
contract_provenance_page('c174_2022_main_00061','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00062','Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c174_2022_main_00062','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',62,'Cláusula de Preço deste Instrumento.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_174_2022',62,pages([7])).
contract_provenance('c174_2022_main_00062','doc_ocs_174_2022',paragraphs([62])).
contract_provenance_page('c174_2022_main_00062','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00063','Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c174_2022_main_00063','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',63,'Cláusula de Preço deste Instrumento.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_174_2022',63,pages([7])).
contract_provenance('c174_2022_main_00063','doc_ocs_174_2022',paragraphs([63])).
contract_provenance_page('c174_2022_main_00063','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00064','Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c174_2022_main_00064','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',64,'Cláusula de Preço deste Instrumento.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_174_2022',64,pages([7])).
contract_provenance('c174_2022_main_00064','doc_ocs_174_2022',paragraphs([64])).
contract_provenance_page('c174_2022_main_00064','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00065','Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c174_2022_main_00065','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',65,'Cláusula de Preço deste Instrumento.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_174_2022',65,pages([7])).
contract_provenance('c174_2022_main_00065','doc_ocs_174_2022',paragraphs([65])).
contract_provenance_page('c174_2022_main_00065','doc_ocs_174_2022',pages([7])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00066','Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c174_2022_main_00066','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',66,'Cláusula de Preço deste Instrumento.','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_174_2022',66,pages([8])).
contract_provenance('c174_2022_main_00066','doc_ocs_174_2022',paragraphs([66])).
contract_provenance_page('c174_2022_main_00066','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00067','Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c174_2022_main_00067','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',67,'Cláusula de Preço deste Instrumento.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_174_2022',67,pages([8])).
contract_provenance('c174_2022_main_00067','doc_ocs_174_2022',paragraphs([67])).
contract_provenance_page('c174_2022_main_00067','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00068','Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c174_2022_main_00068','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',68,'Cláusula de Preço deste Instrumento.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_174_2022',68,pages([8])).
contract_provenance('c174_2022_main_00068','doc_ocs_174_2022',paragraphs([68])).
contract_provenance_page('c174_2022_main_00068','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00069','Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c174_2022_main_00069','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',69,'Cláusula de Preço deste Instrumento.','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_174_2022',69,pages([8])).
contract_provenance('c174_2022_main_00069','doc_ocs_174_2022',paragraphs([69])).
contract_provenance_page('c174_2022_main_00069','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c174_2022_main_00070','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_174_2022',70,pages([8])).
contract_provenance('c174_2022_main_00070','doc_ocs_174_2022',paragraphs([70])).
contract_provenance_page('c174_2022_main_00070','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c174_2022_main_00071','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_174_2022',71,pages([8])).
contract_provenance('c174_2022_main_00071','doc_ocs_174_2022',paragraphs([71])).
contract_provenance_page('c174_2022_main_00071','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c174_2022_main_00072','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_174_2022',72,pages([8])).
contract_provenance('c174_2022_main_00072','doc_ocs_174_2022',paragraphs([72])).
contract_provenance_page('c174_2022_main_00072','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00073','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c174_2022_main_00073','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',73,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_174_2022',73,pages([8])).
contract_provenance('c174_2022_main_00073','doc_ocs_174_2022',paragraphs([73])).
contract_provenance_page('c174_2022_main_00073','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00074','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c174_2022_main_00074','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',74,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_174_2022',74,pages([8])).
contract_provenance('c174_2022_main_00074','doc_ocs_174_2022',paragraphs([74])).
contract_provenance_page('c174_2022_main_00074','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c174_2022_main_00075','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_174_2022',75,pages([8])).
contract_provenance('c174_2022_main_00075','doc_ocs_174_2022',paragraphs([75])).
contract_provenance_page('c174_2022_main_00075','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c174_2022_main_00076','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_174_2022',76,pages([8])).
contract_provenance('c174_2022_main_00076','doc_ocs_174_2022',paragraphs([76])).
contract_provenance_page('c174_2022_main_00076','doc_ocs_174_2022',pages([8])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c174_2022_main_00077','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_174_2022',77,pages([9])).
contract_provenance('c174_2022_main_00077','doc_ocs_174_2022',paragraphs([77])).
contract_provenance_page('c174_2022_main_00077','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c174_2022_main_00078','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_174_2022',78,pages([9])).
contract_provenance('c174_2022_main_00078','doc_ocs_174_2022',paragraphs([78])).
contract_provenance_page('c174_2022_main_00078','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c174_2022_main_00079','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_174_2022',79,pages([9])).
contract_provenance('c174_2022_main_00079','doc_ocs_174_2022',paragraphs([79])).
contract_provenance_page('c174_2022_main_00079','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c174_2022_main_00080','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_174_2022',80,pages([9])).
contract_provenance('c174_2022_main_00080','doc_ocs_174_2022',paragraphs([80])).
contract_provenance_page('c174_2022_main_00080','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c174_2022_main_00081','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_174_2022',81,pages([9])).
contract_provenance('c174_2022_main_00081','doc_ocs_174_2022',paragraphs([81])).
contract_provenance_page('c174_2022_main_00081','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c174_2022_main_00082','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_174_2022',82,pages([9])).
contract_provenance('c174_2022_main_00082','doc_ocs_174_2022',paragraphs([82])).
contract_provenance_page('c174_2022_main_00082','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c174_2022_main_00083','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_174_2022',83,pages([9])).
contract_provenance('c174_2022_main_00083','doc_ocs_174_2022',paragraphs([83])).
contract_provenance_page('c174_2022_main_00083','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c174_2022_main_00084','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_174_2022',84,pages([9])).
contract_provenance('c174_2022_main_00084','doc_ocs_174_2022',paragraphs([84])).
contract_provenance_page('c174_2022_main_00084','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c174_2022_main_00085','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_174_2022',85,pages([9])).
contract_provenance('c174_2022_main_00085','doc_ocs_174_2022',paragraphs([85])).
contract_provenance_page('c174_2022_main_00085','doc_ocs_174_2022',pages([9])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado.').
clause_of('c174_2022_main_00086','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado.').
contract_source_location('doc_ocs_174_2022',86,pages([10])).
contract_provenance('c174_2022_main_00086','doc_ocs_174_2022',paragraphs([86])).
contract_provenance_page('c174_2022_main_00086','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c174_2022_main_00087','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_source_location('doc_ocs_174_2022',87,pages([10])).
contract_provenance('c174_2022_main_00087','doc_ocs_174_2022',paragraphs([87])).
contract_provenance_page('c174_2022_main_00087','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
clause_of('c174_2022_main_00088','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
contract_source_location('doc_ocs_174_2022',88,pages([10])).
contract_provenance('c174_2022_main_00088','doc_ocs_174_2022',paragraphs([88])).
contract_provenance_page('c174_2022_main_00088','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c174_2022_main_00089','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_174_2022',89,pages([10])).
contract_provenance('c174_2022_main_00089','doc_ocs_174_2022',paragraphs([89])).
contract_provenance_page('c174_2022_main_00089','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c174_2022_main_00090','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_174_2022',90,pages([10])).
contract_provenance('c174_2022_main_00090','doc_ocs_174_2022',paragraphs([90])).
contract_provenance_page('c174_2022_main_00090','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00091','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c174_2022_main_00091','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',91,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_174_2022',91,pages([10])).
contract_provenance('c174_2022_main_00091','doc_ocs_174_2022',paragraphs([91])).
contract_provenance_page('c174_2022_main_00091','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c174_2022_main_00092','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_174_2022',92,pages([10])).
contract_provenance('c174_2022_main_00092','doc_ocs_174_2022',paragraphs([92])).
contract_provenance_page('c174_2022_main_00092','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c174_2022_main_00093','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_174_2022',93,pages([10])).
contract_provenance('c174_2022_main_00093','doc_ocs_174_2022',paragraphs([93])).
contract_provenance_page('c174_2022_main_00093','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c174_2022_main_00094','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_174_2022',94,pages([10])).
contract_provenance('c174_2022_main_00094','doc_ocs_174_2022',paragraphs([94])).
contract_provenance_page('c174_2022_main_00094','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c174_2022_main_00095','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_174_2022',95,pages([10])).
contract_provenance('c174_2022_main_00095','doc_ocs_174_2022',paragraphs([95])).
contract_provenance_page('c174_2022_main_00095','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c174_2022_main_00096','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_174_2022',96,pages([10])).
contract_provenance('c174_2022_main_00096','doc_ocs_174_2022',paragraphs([96])).
contract_provenance_page('c174_2022_main_00096','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c174_2022_main_00097','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_174_2022',97,pages([11])).
contract_provenance('c174_2022_main_00097','doc_ocs_174_2022',paragraphs([97])).
contract_provenance_page('c174_2022_main_00097','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c174_2022_main_00098','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_174_2022',98,pages([11])).
contract_provenance('c174_2022_main_00098','doc_ocs_174_2022',paragraphs([98])).
contract_provenance_page('c174_2022_main_00098','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c174_2022_main_00099','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_174_2022',99,pages([11])).
contract_provenance('c174_2022_main_00099','doc_ocs_174_2022',paragraphs([99])).
contract_provenance_page('c174_2022_main_00099','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c174_2022_main_00100','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_174_2022',100,pages([11])).
contract_provenance('c174_2022_main_00100','doc_ocs_174_2022',paragraphs([100])).
contract_provenance_page('c174_2022_main_00100','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c174_2022_main_00101','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_174_2022',101,pages([11])).
contract_provenance('c174_2022_main_00101','doc_ocs_174_2022',paragraphs([101])).
contract_provenance_page('c174_2022_main_00101','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c174_2022_main_00102','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_174_2022',102,pages([11])).
contract_provenance('c174_2022_main_00102','doc_ocs_174_2022',paragraphs([102])).
contract_provenance_page('c174_2022_main_00102','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00103','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c174_2022_main_00103','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',103,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_174_2022',103,pages([11])).
contract_provenance('c174_2022_main_00103','doc_ocs_174_2022',paragraphs([103])).
contract_provenance_page('c174_2022_main_00103','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c174_2022_main_00104','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_174_2022',104,pages([11])).
contract_provenance('c174_2022_main_00104','doc_ocs_174_2022',paragraphs([104])).
contract_provenance_page('c174_2022_main_00104','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00105','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c174_2022_main_00105','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',105,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_174_2022',105,pages([11])).
contract_provenance('c174_2022_main_00105','doc_ocs_174_2022',paragraphs([105])).
contract_provenance_page('c174_2022_main_00105','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c174_2022_main_00106','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_174_2022',106,pages([11])).
contract_provenance('c174_2022_main_00106','doc_ocs_174_2022',paragraphs([106])).
contract_provenance_page('c174_2022_main_00106','doc_ocs_174_2022',pages([11])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c174_2022_main_00107','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_174_2022',107,pages([12])).
contract_provenance('c174_2022_main_00107','doc_ocs_174_2022',paragraphs([107])).
contract_provenance_page('c174_2022_main_00107','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c174_2022_main_00108','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_174_2022',108,pages([12])).
contract_provenance('c174_2022_main_00108','doc_ocs_174_2022',paragraphs([108])).
contract_provenance_page('c174_2022_main_00108','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00109','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c174_2022_main_00109','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',109,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_174_2022',109,pages([12])).
contract_provenance('c174_2022_main_00109','doc_ocs_174_2022',paragraphs([109])).
contract_provenance_page('c174_2022_main_00109','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00110','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c174_2022_main_00110','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',110,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_174_2022',110,pages([12])).
contract_provenance('c174_2022_main_00110','doc_ocs_174_2022',paragraphs([110])).
contract_provenance_page('c174_2022_main_00110','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00111','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c174_2022_main_00111','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',111,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_174_2022',111,pages([12])).
contract_provenance('c174_2022_main_00111','doc_ocs_174_2022',paragraphs([111])).
contract_provenance_page('c174_2022_main_00111','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00112','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c174_2022_main_00112','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',112,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_174_2022',112,pages([12])).
contract_provenance('c174_2022_main_00112','doc_ocs_174_2022',paragraphs([112])).
contract_provenance_page('c174_2022_main_00112','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c174_2022_main_00113','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_174_2022',113,pages([12])).
contract_provenance('c174_2022_main_00113','doc_ocs_174_2022',paragraphs([113])).
contract_provenance_page('c174_2022_main_00113','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c174_2022_main_00114','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_174_2022',114,pages([13])).
contract_provenance('c174_2022_main_00114','doc_ocs_174_2022',paragraphs([114])).
contract_provenance_page('c174_2022_main_00114','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00115','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c174_2022_main_00115','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',115,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_174_2022',115,pages([13])).
contract_provenance('c174_2022_main_00115','doc_ocs_174_2022',paragraphs([115])).
contract_provenance_page('c174_2022_main_00115','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c174_2022_main_00116','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_174_2022',116,pages([13])).
contract_provenance('c174_2022_main_00116','doc_ocs_174_2022',paragraphs([116])).
contract_provenance_page('c174_2022_main_00116','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c174_2022_main_00117','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_174_2022',117,pages([13])).
contract_provenance('c174_2022_main_00117','doc_ocs_174_2022',paragraphs([117])).
contract_provenance_page('c174_2022_main_00117','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c174_2022_main_00118','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_174_2022',118,pages([13])).
contract_provenance('c174_2022_main_00118','doc_ocs_174_2022',paragraphs([118])).
contract_provenance_page('c174_2022_main_00118','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c174_2022_main_00119','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_174_2022',119,pages([13])).
contract_provenance('c174_2022_main_00119','doc_ocs_174_2022',paragraphs([119])).
contract_provenance_page('c174_2022_main_00119','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00120','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c174_2022_main_00120','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',120,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_174_2022',120,pages([13])).
contract_provenance('c174_2022_main_00120','doc_ocs_174_2022',paragraphs([120])).
contract_provenance_page('c174_2022_main_00120','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00121','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c174_2022_main_00121','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',121,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_174_2022',121,pages([13])).
contract_provenance('c174_2022_main_00121','doc_ocs_174_2022',paragraphs([121])).
contract_provenance_page('c174_2022_main_00121','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00122','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c174_2022_main_00122','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',122,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_174_2022',122,pages([13])).
contract_provenance('c174_2022_main_00122','doc_ocs_174_2022',paragraphs([122])).
contract_provenance_page('c174_2022_main_00122','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00123','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c174_2022_main_00123','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',123,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_174_2022',123,pages([13])).
contract_provenance('c174_2022_main_00123','doc_ocs_174_2022',paragraphs([123])).
contract_provenance_page('c174_2022_main_00123','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00124','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de').
clause_of('c174_2022_main_00124','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',124,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de').
contract_source_location('doc_ocs_174_2022',124,pages([13])).
contract_provenance('c174_2022_main_00124','doc_ocs_174_2022',paragraphs([124])).
contract_provenance_page('c174_2022_main_00124','doc_ocs_174_2022',pages([13])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00125','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c174_2022_main_00125','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',125,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_174_2022',125,pages([14])).
contract_provenance('c174_2022_main_00125','doc_ocs_174_2022',paragraphs([125])).
contract_provenance_page('c174_2022_main_00125','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c174_2022_main_00126','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_174_2022',126,pages([14])).
contract_provenance('c174_2022_main_00126','doc_ocs_174_2022',paragraphs([126])).
contract_provenance_page('c174_2022_main_00126','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c174_2022_main_00127','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_174_2022',127,pages([14])).
contract_provenance('c174_2022_main_00127','doc_ocs_174_2022',paragraphs([127])).
contract_provenance_page('c174_2022_main_00127','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c174_2022_main_00128','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_174_2022',128,pages([14])).
contract_provenance('c174_2022_main_00128','doc_ocs_174_2022',paragraphs([128])).
contract_provenance_page('c174_2022_main_00128','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c174_2022_main_00129','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_174_2022',129,pages([14])).
contract_provenance('c174_2022_main_00129','doc_ocs_174_2022',paragraphs([129])).
contract_provenance_page('c174_2022_main_00129','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c174_2022_main_00130','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_174_2022',130,pages([14])).
contract_provenance('c174_2022_main_00130','doc_ocs_174_2022',paragraphs([130])).
contract_provenance_page('c174_2022_main_00130','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo').
clause_of('c174_2022_main_00131','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo').
contract_source_location('doc_ocs_174_2022',131,pages([14])).
contract_provenance('c174_2022_main_00131','doc_ocs_174_2022',paragraphs([131])).
contract_provenance_page('c174_2022_main_00131','doc_ocs_174_2022',pages([14])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c174_2022_main_00132','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_174_2022',132,pages([15])).
contract_provenance('c174_2022_main_00132','doc_ocs_174_2022',paragraphs([132])).
contract_provenance_page('c174_2022_main_00132','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00133','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c174_2022_main_00133','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',133,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_174_2022',133,pages([15])).
contract_provenance('c174_2022_main_00133','doc_ocs_174_2022',paragraphs([133])).
contract_provenance_page('c174_2022_main_00133','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00134','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c174_2022_main_00134','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',134,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_174_2022',134,pages([15])).
contract_provenance('c174_2022_main_00134','doc_ocs_174_2022',paragraphs([134])).
contract_provenance_page('c174_2022_main_00134','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00135','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c174_2022_main_00135','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',135,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_174_2022',135,pages([15])).
contract_provenance('c174_2022_main_00135','doc_ocs_174_2022',paragraphs([135])).
contract_provenance_page('c174_2022_main_00135','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00136','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c174_2022_main_00136','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',136,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_174_2022',136,pages([15])).
contract_provenance('c174_2022_main_00136','doc_ocs_174_2022',paragraphs([136])).
contract_provenance_page('c174_2022_main_00136','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00137','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c174_2022_main_00137','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',137,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_174_2022',137,pages([15])).
contract_provenance('c174_2022_main_00137','doc_ocs_174_2022',paragraphs([137])).
contract_provenance_page('c174_2022_main_00137','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00138','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto da Gestora do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função;').
clause_of('c174_2022_main_00138','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',138,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto da Gestora do Contrato, para atuar em sua eventual ausência, quem a estiver substituindo na função;').
contract_source_location('doc_ocs_174_2022',138,pages([15])).
contract_provenance('c174_2022_main_00138','doc_ocs_174_2022',paragraphs([138])).
contract_provenance_page('c174_2022_main_00138','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00139','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c174_2022_main_00139','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',139,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_174_2022',139,pages([15])).
contract_provenance('c174_2022_main_00139','doc_ocs_174_2022',paragraphs([139])).
contract_provenance_page('c174_2022_main_00139','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c174_2022_main_00140','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_174_2022',140,pages([15])).
contract_provenance('c174_2022_main_00140','doc_ocs_174_2022',paragraphs([140])).
contract_provenance_page('c174_2022_main_00140','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c174_2022_main_00141','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_174_2022',141,pages([15])).
contract_provenance('c174_2022_main_00141','doc_ocs_174_2022',paragraphs([141])).
contract_provenance_page('c174_2022_main_00141','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c174_2022_main_00142','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_174_2022',142,pages([15])).
contract_provenance('c174_2022_main_00142','doc_ocs_174_2022',paragraphs([142])).
contract_provenance_page('c174_2022_main_00142','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00143','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c174_2022_main_00143','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',143,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_174_2022',143,pages([15])).
contract_provenance('c174_2022_main_00143','doc_ocs_174_2022',paragraphs([143])).
contract_provenance_page('c174_2022_main_00143','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00144','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c174_2022_main_00144','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',144,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_174_2022',144,pages([16])).
contract_provenance('c174_2022_main_00144','doc_ocs_174_2022',paragraphs([144])).
contract_provenance_page('c174_2022_main_00144','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00145','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c174_2022_main_00145','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',145,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_174_2022',145,pages([16])).
contract_provenance('c174_2022_main_00145','doc_ocs_174_2022',paragraphs([145])).
contract_provenance_page('c174_2022_main_00145','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00146','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c174_2022_main_00146','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',146,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_174_2022',146,pages([16])).
contract_provenance('c174_2022_main_00146','doc_ocs_174_2022',paragraphs([146])).
contract_provenance_page('c174_2022_main_00146','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00147','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VII a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c174_2022_main_00147','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',147,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VII a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_174_2022',147,pages([16])).
contract_provenance('c174_2022_main_00147','doc_ocs_174_2022',paragraphs([147])).
contract_provenance_page('c174_2022_main_00147','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00148','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c174_2022_main_00148','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',148,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_174_2022',148,pages([16])).
contract_provenance('c174_2022_main_00148','doc_ocs_174_2022',paragraphs([148])).
contract_provenance_page('c174_2022_main_00148','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00149','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c174_2022_main_00149','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',149,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_174_2022',149,pages([16])).
contract_provenance('c174_2022_main_00149','doc_ocs_174_2022',paragraphs([149])).
contract_provenance_page('c174_2022_main_00149','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00150','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c174_2022_main_00150','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',150,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_174_2022',150,pages([16])).
contract_provenance('c174_2022_main_00150','doc_ocs_174_2022',paragraphs([150])).
contract_provenance_page('c174_2022_main_00150','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00151','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c174_2022_main_00151','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',151,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_174_2022',151,pages([16])).
contract_provenance('c174_2022_main_00151','doc_ocs_174_2022',paragraphs([151])).
contract_provenance_page('c174_2022_main_00151','doc_ocs_174_2022',pages([16])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00152','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c174_2022_main_00152','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',152,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_174_2022',152,pages([17])).
contract_provenance('c174_2022_main_00152','doc_ocs_174_2022',paragraphs([152])).
contract_provenance_page('c174_2022_main_00152','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00153','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
clause_of('c174_2022_main_00153','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',153,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_174_2022',153,pages([17])).
contract_provenance('c174_2022_main_00153','doc_ocs_174_2022',paragraphs([153])).
contract_provenance_page('c174_2022_main_00153','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00154','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c174_2022_main_00154','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',154,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_174_2022',154,pages([17])).
contract_provenance('c174_2022_main_00154','doc_ocs_174_2022',paragraphs([154])).
contract_provenance_page('c174_2022_main_00154','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00155','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c174_2022_main_00155','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',155,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_174_2022',155,pages([17])).
contract_provenance('c174_2022_main_00155','doc_ocs_174_2022',paragraphs([155])).
contract_provenance_page('c174_2022_main_00155','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c174_2022_main_00156','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_174_2022',156,pages([17])).
contract_provenance('c174_2022_main_00156','doc_ocs_174_2022',paragraphs([156])).
contract_provenance_page('c174_2022_main_00156','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00157','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c174_2022_main_00157','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',157,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_174_2022',157,pages([17])).
contract_provenance('c174_2022_main_00157','doc_ocs_174_2022',paragraphs([157])).
contract_provenance_page('c174_2022_main_00157','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00158','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c174_2022_main_00158','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',158,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_174_2022',158,pages([17])).
contract_provenance('c174_2022_main_00158','doc_ocs_174_2022',paragraphs([158])).
contract_provenance_page('c174_2022_main_00158','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00159','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c174_2022_main_00159','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',159,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_174_2022',159,pages([17])).
contract_provenance('c174_2022_main_00159','doc_ocs_174_2022',paragraphs([159])).
contract_provenance_page('c174_2022_main_00159','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00160','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c174_2022_main_00160','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',160,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_174_2022',160,pages([17])).
contract_provenance('c174_2022_main_00160','doc_ocs_174_2022',paragraphs([160])).
contract_provenance_page('c174_2022_main_00160','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00161','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c174_2022_main_00161','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',161,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_174_2022',161,pages([17])).
contract_provenance('c174_2022_main_00161','doc_ocs_174_2022',paragraphs([161])).
contract_provenance_page('c174_2022_main_00161','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c174_2022_main_00162','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_174_2022',162,pages([17])).
contract_provenance('c174_2022_main_00162','doc_ocs_174_2022',paragraphs([162])).
contract_provenance_page('c174_2022_main_00162','doc_ocs_174_2022',pages([17])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c174_2022_main_00163','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_174_2022',163,pages([18])).
contract_provenance('c174_2022_main_00163','doc_ocs_174_2022',paragraphs([163])).
contract_provenance_page('c174_2022_main_00163','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c174_2022_main_00164','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_174_2022',164,pages([18])).
contract_provenance('c174_2022_main_00164','doc_ocs_174_2022',paragraphs([164])).
contract_provenance_page('c174_2022_main_00164','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c174_2022_main_00165','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_174_2022',165,pages([18])).
contract_provenance('c174_2022_main_00165','doc_ocs_174_2022',paragraphs([165])).
contract_provenance_page('c174_2022_main_00165','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c174_2022_main_00166','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_174_2022',166,pages([18])).
contract_provenance('c174_2022_main_00166','doc_ocs_174_2022',paragraphs([166])).
contract_provenance_page('c174_2022_main_00166','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c174_2022_main_00167','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_174_2022',167,pages([18])).
contract_provenance('c174_2022_main_00167','doc_ocs_174_2022',paragraphs([167])).
contract_provenance_page('c174_2022_main_00167','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c174_2022_main_00168','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_174_2022',168,pages([18])).
contract_provenance('c174_2022_main_00168','doc_ocs_174_2022',paragraphs([168])).
contract_provenance_page('c174_2022_main_00168','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c174_2022_main_00169','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_174_2022',169,pages([18])).
contract_provenance('c174_2022_main_00169','doc_ocs_174_2022',paragraphs([169])).
contract_provenance_page('c174_2022_main_00169','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c174_2022_main_00170','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_174_2022',170,pages([18])).
contract_provenance('c174_2022_main_00170','doc_ocs_174_2022',paragraphs([170])).
contract_provenance_page('c174_2022_main_00170','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c174_2022_main_00171','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_174_2022',171,pages([18])).
contract_provenance('c174_2022_main_00171','doc_ocs_174_2022',paragraphs([171])).
contract_provenance_page('c174_2022_main_00171','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00172','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c174_2022_main_00172','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',172,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_174_2022',172,pages([18])).
contract_provenance('c174_2022_main_00172','doc_ocs_174_2022',paragraphs([172])).
contract_provenance_page('c174_2022_main_00172','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00173','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c174_2022_main_00173','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',173,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_174_2022',173,pages([18])).
contract_provenance('c174_2022_main_00173','doc_ocs_174_2022',paragraphs([173])).
contract_provenance_page('c174_2022_main_00173','doc_ocs_174_2022',pages([18])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00174','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c174_2022_main_00174','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',174,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_174_2022',174,pages([19])).
contract_provenance('c174_2022_main_00174','doc_ocs_174_2022',paragraphs([174])).
contract_provenance_page('c174_2022_main_00174','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00175','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c174_2022_main_00175','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',175,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_174_2022',175,pages([19])).
contract_provenance('c174_2022_main_00175','doc_ocs_174_2022',paragraphs([175])).
contract_provenance_page('c174_2022_main_00175','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00176','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c174_2022_main_00176','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',176,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_174_2022',176,pages([19])).
contract_provenance('c174_2022_main_00176','doc_ocs_174_2022',paragraphs([176])).
contract_provenance_page('c174_2022_main_00176','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00177','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c174_2022_main_00177','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',177,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_174_2022',177,pages([19])).
contract_provenance('c174_2022_main_00177','doc_ocs_174_2022',paragraphs([177])).
contract_provenance_page('c174_2022_main_00177','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00178','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c174_2022_main_00178','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',178,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_174_2022',178,pages([19])).
contract_provenance('c174_2022_main_00178','doc_ocs_174_2022',paragraphs([178])).
contract_provenance_page('c174_2022_main_00178','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00179','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c174_2022_main_00179','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',179,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_174_2022',179,pages([19])).
contract_provenance('c174_2022_main_00179','doc_ocs_174_2022',paragraphs([179])).
contract_provenance_page('c174_2022_main_00179','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00180','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c174_2022_main_00180','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',180,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_174_2022',180,pages([19])).
contract_provenance('c174_2022_main_00180','doc_ocs_174_2022',paragraphs([180])).
contract_provenance_page('c174_2022_main_00180','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00181','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c174_2022_main_00181','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',181,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_174_2022',181,pages([19])).
contract_provenance('c174_2022_main_00181','doc_ocs_174_2022',paragraphs([181])).
contract_provenance_page('c174_2022_main_00181','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c174_2022_main_00182','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_174_2022',182,pages([19])).
contract_provenance('c174_2022_main_00182','doc_ocs_174_2022',paragraphs([182])).
contract_provenance_page('c174_2022_main_00182','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c174_2022_main_00183','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_174_2022',183,pages([19])).
contract_provenance('c174_2022_main_00183','doc_ocs_174_2022',paragraphs([183])).
contract_provenance_page('c174_2022_main_00183','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c174_2022_main_00184','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_174_2022',184,pages([19])).
contract_provenance('c174_2022_main_00184','doc_ocs_174_2022',paragraphs([184])).
contract_provenance_page('c174_2022_main_00184','doc_ocs_174_2022',pages([19])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c174_2022_main_00185','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_174_2022',185,pages([20])).
contract_provenance('c174_2022_main_00185','doc_ocs_174_2022',paragraphs([185])).
contract_provenance_page('c174_2022_main_00185','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c174_2022_main_00186','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_174_2022',186,pages([20])).
contract_provenance('c174_2022_main_00186','doc_ocs_174_2022',paragraphs([186])).
contract_provenance_page('c174_2022_main_00186','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c174_2022_main_00187','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_174_2022',187,pages([20])).
contract_provenance('c174_2022_main_00187','doc_ocs_174_2022',paragraphs([187])).
contract_provenance_page('c174_2022_main_00187','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c174_2022_main_00188','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_174_2022',188,pages([20])).
contract_provenance('c174_2022_main_00188','doc_ocs_174_2022',paragraphs([188])).
contract_provenance_page('c174_2022_main_00188','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c174_2022_main_00189','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_174_2022',189,pages([20])).
contract_provenance('c174_2022_main_00189','doc_ocs_174_2022',paragraphs([189])).
contract_provenance_page('c174_2022_main_00189','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c174_2022_main_00190','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_174_2022',190,pages([20])).
contract_provenance('c174_2022_main_00190','doc_ocs_174_2022',paragraphs([190])).
contract_provenance_page('c174_2022_main_00190','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c174_2022_main_00191','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_174_2022',191,pages([20])).
contract_provenance('c174_2022_main_00191','doc_ocs_174_2022',paragraphs([191])).
contract_provenance_page('c174_2022_main_00191','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c174_2022_main_00192','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_174_2022',192,pages([20])).
contract_provenance('c174_2022_main_00192','doc_ocs_174_2022',paragraphs([192])).
contract_provenance_page('c174_2022_main_00192','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c174_2022_main_00193','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_174_2022',193,pages([20])).
contract_provenance('c174_2022_main_00193','doc_ocs_174_2022',paragraphs([193])).
contract_provenance_page('c174_2022_main_00193','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00194','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c174_2022_main_00194','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',194,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_174_2022',194,pages([20])).
contract_provenance('c174_2022_main_00194','doc_ocs_174_2022',paragraphs([194])).
contract_provenance_page('c174_2022_main_00194','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00195','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c174_2022_main_00195','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',195,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_174_2022',195,pages([20])).
contract_provenance('c174_2022_main_00195','doc_ocs_174_2022',paragraphs([195])).
contract_provenance_page('c174_2022_main_00195','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00196','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Anexo VII – Declarações').
clause_of('c174_2022_main_00196','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',196,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Anexo VII – Declarações').
contract_source_location('doc_ocs_174_2022',196,pages([20])).
contract_provenance('c174_2022_main_00196','doc_ocs_174_2022',paragraphs([196])).
contract_provenance_page('c174_2022_main_00196','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00197','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c174_2022_main_00197','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',197,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_174_2022',197,pages([20])).
contract_provenance('c174_2022_main_00197','doc_ocs_174_2022',paragraphs([197])).
contract_provenance_page('c174_2022_main_00197','doc_ocs_174_2022',pages([20])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00198','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c174_2022_main_00198','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',198,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_174_2022',198,pages([21])).
contract_provenance('c174_2022_main_00198','doc_ocs_174_2022',paragraphs([198])).
contract_provenance_page('c174_2022_main_00198','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00199','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c174_2022_main_00199','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',199,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_174_2022',199,pages([21])).
contract_provenance('c174_2022_main_00199','doc_ocs_174_2022',paragraphs([199])).
contract_provenance_page('c174_2022_main_00199','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c174_2022_main_00200','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',200,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_174_2022',200,pages([21])).
contract_provenance('c174_2022_main_00200','doc_ocs_174_2022',paragraphs([200])).
contract_provenance_page('c174_2022_main_00200','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00201','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
clause_of('c174_2022_main_00201','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',201,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
contract_source_location('doc_ocs_174_2022',201,pages([21])).
contract_provenance('c174_2022_main_00201','doc_ocs_174_2022',paragraphs([201])).
contract_provenance_page('c174_2022_main_00201','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00202','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma digital por DIOGO MORENO LAVRADO:00486757 LAVRADO:00486757765 PEREIRA PEREIRA').
clause_of('c174_2022_main_00202','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',202,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma digital por DIOGO MORENO LAVRADO:00486757 LAVRADO:00486757765 PEREIRA PEREIRA').
contract_source_location('doc_ocs_174_2022',202,pages([21])).
contract_provenance('c174_2022_main_00202','doc_ocs_174_2022',paragraphs([202])).
contract_provenance_page('c174_2022_main_00202','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00203','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','765 Dados: 2022.08.04 GOMES:09278449 GOMES:09278449741 Dados: 2022.08.04 14:31:40 20:48:22 -03''00'' 741 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c174_2022_main_00203','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',203,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','765 Dados: 2022.08.04 GOMES:09278449 GOMES:09278449741 Dados: 2022.08.04 14:31:40 20:48:22 -03''00'' 741 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_174_2022',203,pages([21])).
contract_provenance('c174_2022_main_00203','doc_ocs_174_2022',paragraphs([203])).
contract_provenance_page('c174_2022_main_00203','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','MARCOS Assinado de forma Assinado de forma ROBERTO digital por digital por MARCOS ROBERTO JEANKARLO LOPES DE LOPES DE RODRIGUES DA OLIVEIRA:0976 OLIVEIRA:0976740 CUNHA:04739992698 7402659 2659 _____________________________________________________________________ ALGAR TELECOM S/A').
clause_of('c174_2022_main_00204','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','MARCOS Assinado de forma Assinado de forma ROBERTO digital por digital por MARCOS ROBERTO JEANKARLO LOPES DE LOPES DE RODRIGUES DA OLIVEIRA:0976 OLIVEIRA:0976740 CUNHA:04739992698 7402659 2659 _____________________________________________________________________ ALGAR TELECOM S/A').
contract_source_location('doc_ocs_174_2022',204,pages([21])).
contract_provenance('c174_2022_main_00204','doc_ocs_174_2022',paragraphs([204])).
contract_provenance_page('c174_2022_main_00204','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c174_2022_main_00205','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_174_2022',205,pages([21])).
contract_provenance('c174_2022_main_00205','doc_ocs_174_2022',paragraphs([205])).
contract_provenance_page('c174_2022_main_00205','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Dados: 2022.08.05 Assinado Digitalmente Por Felipe Mello 2022.07.28 12:08:28 Assinado digitalmente por Leonardo de Barros C. Neves 11:44:02 -03''00'' -03''00'' _________________________________ _________________________________').
clause_of('c174_2022_main_00206','contrato_ocs_174_2022').
contract_source_unit('doc_ocs_174_2022',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Dados: 2022.08.05 Assinado Digitalmente Por Felipe Mello 2022.07.28 12:08:28 Assinado digitalmente por Leonardo de Barros C. Neves 11:44:02 -03''00'' -03''00'' _________________________________ _________________________________').
contract_source_location('doc_ocs_174_2022',206,pages([21])).
contract_provenance('c174_2022_main_00206','doc_ocs_174_2022',paragraphs([206])).
contract_provenance_page('c174_2022_main_00206','doc_ocs_174_2022',pages([21])).
contract_clause('contrato_ocs_174_2022','c174_2022_et_00001','Preambulo','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c174_2022_et_00001','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',1,'ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_174_2022',1,'pagina_22').
et_source_location('et_ocs_174_2022',1,pages([22])).
et_specification('et_ocs_174_2022',1,'cloud_contact_center','documented_item','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c174_2022_et_00001','et_ocs_174_2022',paragraphs([1])).
et_provenance_page('c174_2022_et_00001','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00001','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00002','ET 1','1. OBJETO Contratação de uma Solução de Central de Atendimento, fornecida como serviço em nuvem (SaaS), com uso de tecnologia VoIP (Voice over IP), incluindo os serviços de treinamento, e implantação, conforme especificações descritas neste documento.').
clause_of('c174_2022_et_00002','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',2,'1. OBJETO Contratação de uma Solução de Central de Atendimento, fornecida como serviço em nuvem (SaaS), com uso de tecnologia VoIP (Voice over IP), incluindo os serviços de treinamento, e implantação, conforme especificações descritas neste documento.').
et_source_item('et_ocs_174_2022',2,'1').
et_source_location('et_ocs_174_2022',2,pages([22])).
et_specification('et_ocs_174_2022',2,'cloud_contact_center','documented_item','1. OBJETO Contratação de uma Solução de Central de Atendimento, fornecida como serviço em nuvem (SaaS), com uso de tecnologia VoIP (Voice over IP), incluindo os serviços de treinamento, e implantação, conforme especificações descritas neste documento.').
et_provenance('c174_2022_et_00002','et_ocs_174_2022',paragraphs([2])).
et_provenance_page('c174_2022_et_00002','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00002','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00003','ET 2','2. CARACTERÍSTICAS GERAIS').
clause_of('c174_2022_et_00003','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',3,'2. CARACTERÍSTICAS GERAIS').
et_source_item('et_ocs_174_2022',3,'2').
et_source_location('et_ocs_174_2022',3,pages([22])).
et_specification('et_ocs_174_2022',3,'cloud_contact_center','documented_item','2. CARACTERÍSTICAS GERAIS').
et_provenance('c174_2022_et_00003','et_ocs_174_2022',paragraphs([3])).
et_provenance_page('c174_2022_et_00003','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00003','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00004','ET 2.1','2.1. O objeto deve incluir todos os componentes, softwares, licenças e sistemas de comunicação baseados em telefonia IP necessários para a prestação do serviço de Central de Atendimento em nuvem.').
clause_of('c174_2022_et_00004','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',4,'2.1. O objeto deve incluir todos os componentes, softwares, licenças e sistemas de comunicação baseados em telefonia IP necessários para a prestação do serviço de Central de Atendimento em nuvem.').
et_source_item('et_ocs_174_2022',4,'2.1').
et_source_location('et_ocs_174_2022',4,pages([22])).
et_specification('et_ocs_174_2022',4,'cloud_contact_center','documented_item','2.1. O objeto deve incluir todos os componentes, softwares, licenças e sistemas de comunicação baseados em telefonia IP necessários para a prestação do serviço de Central de Atendimento em nuvem.').
et_provenance('c174_2022_et_00004','et_ocs_174_2022',paragraphs([4])).
et_provenance_page('c174_2022_et_00004','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00004','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00005','ET 2.2','2.2. Também fazem parte do objeto desta licitação, os subsistemas de tarifação e bilhetagem, subsistemas de monitoração e gerenciamento da solução, gateways e conectores necessários.').
clause_of('c174_2022_et_00005','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',5,'2.2. Também fazem parte do objeto desta licitação, os subsistemas de tarifação e bilhetagem, subsistemas de monitoração e gerenciamento da solução, gateways e conectores necessários.').
et_source_item('et_ocs_174_2022',5,'2.2').
et_source_location('et_ocs_174_2022',5,pages([22])).
et_specification('et_ocs_174_2022',5,'cloud_contact_center','documented_item','2.2. Também fazem parte do objeto desta licitação, os subsistemas de tarifação e bilhetagem, subsistemas de monitoração e gerenciamento da solução, gateways e conectores necessários.').
et_provenance('c174_2022_et_00005','et_ocs_174_2022',paragraphs([5])).
et_provenance_page('c174_2022_et_00005','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00005','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00006','ET 2.3','2.3. Por se tratar de uma solução fornecida como um serviço em nuvem, a manutenção e o suporte técnico dos componentes e subsistemas que a compõem, ficará a cargo da CONTRATADA.').
clause_of('c174_2022_et_00006','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',6,'2.3. Por se tratar de uma solução fornecida como um serviço em nuvem, a manutenção e o suporte técnico dos componentes e subsistemas que a compõem, ficará a cargo da CONTRATADA.').
et_source_item('et_ocs_174_2022',6,'2.3').
et_source_location('et_ocs_174_2022',6,pages([22])).
et_specification('et_ocs_174_2022',6,'cloud_contact_center','documented_item','2.3. Por se tratar de uma solução fornecida como um serviço em nuvem, a manutenção e o suporte técnico dos componentes e subsistemas que a compõem, ficará a cargo da CONTRATADA.').
et_provenance('c174_2022_et_00006','et_ocs_174_2022',paragraphs([6])).
et_provenance_page('c174_2022_et_00006','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00006','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00007','ET 2.4','2.4. Deve ser permitido ao BNDES executar algumas funções administrativas e de gestão do serviço (inclusão/exclusão de usuários, monitorar a qualidade de chamadas, links e registros, extrair relatórios, configurar parâmetros da central de atendimento, entre outras), as quais devem ser disponibilizadas pela solução em portal web, de acordo com permissões específicas a usuários cadastrados.').
clause_of('c174_2022_et_00007','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',7,'2.4. Deve ser permitido ao BNDES executar algumas funções administrativas e de gestão do serviço (inclusão/exclusão de usuários, monitorar a qualidade de chamadas, links e registros, extrair relatórios, configurar parâmetros da central de atendimento, entre outras), as quais devem ser disponibilizadas pela solução em portal web, de acordo com permissões específicas a usuários cadastrados.').
et_source_item('et_ocs_174_2022',7,'2.4').
et_source_location('et_ocs_174_2022',7,pages([22])).
et_specification('et_ocs_174_2022',7,'cloud_contact_center','documented_item','2.4. Deve ser permitido ao BNDES executar algumas funções administrativas e de gestão do serviço (inclusão/exclusão de usuários, monitorar a qualidade de chamadas, links e registros, extrair relatórios, configurar parâmetros da central de atendimento, entre outras), as quais devem ser disponibilizadas pela solução em portal web, de acordo com permissões específicas a usuários cadastrados.').
et_provenance('c174_2022_et_00007','et_ocs_174_2022',paragraphs([7])).
et_provenance_page('c174_2022_et_00007','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00007','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00008','ET 2.5','2.5. Além da prestação do serviço mensal de operação, manutenção e suporte técnico da Solução de Central de Atendimento, ficará a cargo da CONTRATADA a elaboração do plano de instalação, configuração e testes dos componentes e subsistemas da solução, bem como a realização de treinamento para as equipes envolvidas com o uso e administração do serviço.').
clause_of('c174_2022_et_00008','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',8,'2.5. Além da prestação do serviço mensal de operação, manutenção e suporte técnico da Solução de Central de Atendimento, ficará a cargo da CONTRATADA a elaboração do plano de instalação, configuração e testes dos componentes e subsistemas da solução, bem como a realização de treinamento para as equipes envolvidas com o uso e administração do serviço.').
et_source_item('et_ocs_174_2022',8,'2.5').
et_source_location('et_ocs_174_2022',8,pages([22])).
et_specification('et_ocs_174_2022',8,'cloud_contact_center','documented_item','2.5. Além da prestação do serviço mensal de operação, manutenção e suporte técnico da Solução de Central de Atendimento, ficará a cargo da CONTRATADA a elaboração do plano de instalação, configuração e testes dos componentes e subsistemas da solução, bem como a realização de treinamento para as equipes envolvidas com o uso e administração do serviço.').
et_provenance('c174_2022_et_00008','et_ocs_174_2022',paragraphs([8])).
et_provenance_page('c174_2022_et_00008','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00008','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00009','ET 2.6','2.6. As atualizações de versões de todos os equipamentos, softwares e firmwares da solução deverão estar disponíveis pelo fabricante dos produtos e serem implementadas pela CONTRATADA durante todo o período contratual, sem ônus adicional para o BNDES.').
clause_of('c174_2022_et_00009','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',9,'2.6. As atualizações de versões de todos os equipamentos, softwares e firmwares da solução deverão estar disponíveis pelo fabricante dos produtos e serem implementadas pela CONTRATADA durante todo o período contratual, sem ônus adicional para o BNDES.').
et_source_item('et_ocs_174_2022',9,'2.6').
et_source_location('et_ocs_174_2022',9,pages([22])).
et_specification('et_ocs_174_2022',9,'cloud_contact_center','documented_item','2.6. As atualizações de versões de todos os equipamentos, softwares e firmwares da solução deverão estar disponíveis pelo fabricante dos produtos e serem implementadas pela CONTRATADA durante todo o período contratual, sem ônus adicional para o BNDES.').
et_provenance('c174_2022_et_00009','et_ocs_174_2022',paragraphs([9])).
et_provenance_page('c174_2022_et_00009','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00009','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00010','ET 2.7','2.7. Todos os componentes da solução em nuvem devem estar hospedados em datacenter localizado em território nacional, com as devidas redundâncias e proteções de dados, possuindo a certificação TIA 942 Rated-3 ou a Certificação Tier III. Caso o datacenter não possua uma das certificações acima mencionadas, será aceito comprovação da disponibilidade mínima de 99,982% do datacenter nos últimos 12 meses.').
clause_of('c174_2022_et_00010','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',10,'2.7. Todos os componentes da solução em nuvem devem estar hospedados em datacenter localizado em território nacional, com as devidas redundâncias e proteções de dados, possuindo a certificação TIA 942 Rated-3 ou a Certificação Tier III. Caso o datacenter não possua uma das certificações acima mencionadas, será aceito comprovação da disponibilidade mínima de 99,982% do datacenter nos últimos 12 meses.').
et_source_item('et_ocs_174_2022',10,'2.7').
et_source_location('et_ocs_174_2022',10,pages([22])).
et_specification('et_ocs_174_2022',10,'cloud_contact_center','documented_item','2.7. Todos os componentes da solução em nuvem devem estar hospedados em datacenter localizado em território nacional, com as devidas redundâncias e proteções de dados, possuindo a certificação TIA 942 Rated-3 ou a Certificação Tier III. Caso o datacenter não possua uma das certificações acima mencionadas, será aceito comprovação da disponibilidade mínima de 99,982% do datacenter nos últimos 12 meses.').
et_provenance('c174_2022_et_00010','et_ocs_174_2022',paragraphs([10])).
et_provenance_page('c174_2022_et_00010','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00010','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00011','ET 2.8','2.8. A CONTRATADA deve ser parceira credenciada do fabricante e a Solução de Central de Atendimento, hospedada em nuvem, estar homologada pelo fabricante da solução.').
clause_of('c174_2022_et_00011','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',11,'2.8. A CONTRATADA deve ser parceira credenciada do fabricante e a Solução de Central de Atendimento, hospedada em nuvem, estar homologada pelo fabricante da solução.').
et_source_item('et_ocs_174_2022',11,'2.8').
et_source_location('et_ocs_174_2022',11,pages([22])).
et_specification('et_ocs_174_2022',11,'cloud_contact_center','documented_item','2.8. A CONTRATADA deve ser parceira credenciada do fabricante e a Solução de Central de Atendimento, hospedada em nuvem, estar homologada pelo fabricante da solução.').
et_provenance('c174_2022_et_00011','et_ocs_174_2022',paragraphs([11])).
et_provenance_page('c174_2022_et_00011','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00011','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00012','ET 2.9','2.9. A CONTRATADA deverá prover uma Solução de Central de Atendimento em nuvem na qual os usuários possam utilizar terminais tanto conectados na rede interna do BNDES em seus escritórios, como remotamente conectados via Internet, a partir de seus computadores, conforme perfis de usuários especificados neste documento.').
clause_of('c174_2022_et_00012','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',12,'2.9. A CONTRATADA deverá prover uma Solução de Central de Atendimento em nuvem na qual os usuários possam utilizar terminais tanto conectados na rede interna do BNDES em seus escritórios, como remotamente conectados via Internet, a partir de seus computadores, conforme perfis de usuários especificados neste documento.').
et_source_item('et_ocs_174_2022',12,'2.9').
et_source_location('et_ocs_174_2022',12,pages([22])).
et_specification('et_ocs_174_2022',12,'cloud_contact_center','documented_item','2.9. A CONTRATADA deverá prover uma Solução de Central de Atendimento em nuvem na qual os usuários possam utilizar terminais tanto conectados na rede interna do BNDES em seus escritórios, como remotamente conectados via Internet, a partir de seus computadores, conforme perfis de usuários especificados neste documento.').
et_provenance('c174_2022_et_00012','et_ocs_174_2022',paragraphs([12])).
et_provenance_page('c174_2022_et_00012','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00012','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00013','ET 2.10','2.10. Os serviços devem estar disponíveis 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana, inclusive feriados, devendo a CONTRATADA notificar o BNDES sobre quaisquer manutenções programadas ou emergenciais que sejam necessárias.').
clause_of('c174_2022_et_00013','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',13,'2.10. Os serviços devem estar disponíveis 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana, inclusive feriados, devendo a CONTRATADA notificar o BNDES sobre quaisquer manutenções programadas ou emergenciais que sejam necessárias.').
et_source_item('et_ocs_174_2022',13,'2.10').
et_source_location('et_ocs_174_2022',13,pages([22])).
et_specification('et_ocs_174_2022',13,'cloud_contact_center','documented_item','2.10. Os serviços devem estar disponíveis 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana, inclusive feriados, devendo a CONTRATADA notificar o BNDES sobre quaisquer manutenções programadas ou emergenciais que sejam necessárias.').
et_provenance('c174_2022_et_00013','et_ocs_174_2022',paragraphs([13])).
et_provenance_page('c174_2022_et_00013','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_et_00013','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00014','ET 3','3. CARACTERÍSTICAS DE SEGURANÇA DA SOLUÇÂO EM NUVEM').
clause_of('c174_2022_et_00014','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',14,'3. CARACTERÍSTICAS DE SEGURANÇA DA SOLUÇÂO EM NUVEM').
et_source_item('et_ocs_174_2022',14,'3').
et_source_location('et_ocs_174_2022',14,pages([23])).
et_specification('et_ocs_174_2022',14,'cloud_contact_center','documented_item','3. CARACTERÍSTICAS DE SEGURANÇA DA SOLUÇÂO EM NUVEM').
et_provenance('c174_2022_et_00014','et_ocs_174_2022',paragraphs([14])).
et_provenance_page('c174_2022_et_00014','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00014','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00015','ET 3.1','3.1. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
clause_of('c174_2022_et_00015','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',15,'3.1. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
et_source_item('et_ocs_174_2022',15,'3.1').
et_source_location('et_ocs_174_2022',15,pages([23])).
et_specification('et_ocs_174_2022',15,'cloud_contact_center','documented_item','3.1. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilidade das informações do BNDES manejadas no âmbito da prestação dos serviços contratados.').
et_provenance('c174_2022_et_00015','et_ocs_174_2022',paragraphs([15])).
et_provenance_page('c174_2022_et_00015','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00015','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00016','ET 3.2','3.2. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes da CONTRATADA.').
clause_of('c174_2022_et_00016','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',16,'3.2. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes da CONTRATADA.').
et_source_item('et_ocs_174_2022',16,'3.2').
et_source_location('et_ocs_174_2022',16,pages([23])).
et_specification('et_ocs_174_2022',16,'cloud_contact_center','documented_item','3.2. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados na prestação dos serviços para o BNDES a fim de evitar o acesso indevido ou impacto à disponibilidade por ação de outros clientes da CONTRATADA.').
et_provenance('c174_2022_et_00016','et_ocs_174_2022',paragraphs([16])).
et_provenance_page('c174_2022_et_00016','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00016','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00017','ET 3.3','3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
clause_of('c174_2022_et_00017','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',17,'3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
et_source_item('et_ocs_174_2022',17,'3.3').
et_source_location('et_ocs_174_2022',17,pages([23])).
et_specification('et_ocs_174_2022',17,'cloud_contact_center','documented_item','3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
et_provenance('c174_2022_et_00017','et_ocs_174_2022',paragraphs([17])).
et_provenance_page('c174_2022_et_00017','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00017','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00018','ET 3.4','3.4. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA.').
clause_of('c174_2022_et_00018','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',18,'3.4. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA.').
et_source_item('et_ocs_174_2022',18,'3.4').
et_source_location('et_ocs_174_2022',18,pages([23])).
et_specification('et_ocs_174_2022',18,'cloud_contact_center','documented_item','3.4. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA.').
et_provenance('c174_2022_et_00018','et_ocs_174_2022',paragraphs([18])).
et_provenance_page('c174_2022_et_00018','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00018','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00019','ET 3.5','3.5. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA a fim de permitir a migração para outros prestadores de serviço.').
clause_of('c174_2022_et_00019','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',19,'3.5. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA a fim de permitir a migração para outros prestadores de serviço.').
et_source_item('et_ocs_174_2022',19,'3.5').
et_source_location('et_ocs_174_2022',19,pages([23])).
et_specification('et_ocs_174_2022',19,'cloud_contact_center','documented_item','3.5. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA a fim de permitir a migração para outros prestadores de serviço.').
et_provenance('c174_2022_et_00019','et_ocs_174_2022',paragraphs([19])).
et_provenance_page('c174_2022_et_00019','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00019','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00020','ET 3.6','3.6. A CONTRATADA deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
clause_of('c174_2022_et_00020','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',20,'3.6. A CONTRATADA deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
et_source_item('et_ocs_174_2022',20,'3.6').
et_source_location('et_ocs_174_2022',20,pages([23])).
et_specification('et_ocs_174_2022',20,'cloud_contact_center','documented_item','3.6. A CONTRATADA deve disponibilizar os contatos (números de telefones e endereços de correio eletrônico) que podem ser acionados pelo BNDES em caso de incidentes de Segurança da Informação, bem como indicar procedimentos que eventualmente precisarão ser observados pelo BNDES ao realizar esse acionamento.').
et_provenance('c174_2022_et_00020','et_ocs_174_2022',paragraphs([20])).
et_provenance_page('c174_2022_et_00020','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00020','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00021','ET 3.7','3.7. A CONTRATADA deve dispor de procedimentos para realização, retenção e verificação de conteúdo de cópia de segurança (backup) e recuperação de dados no âmbito da prestação dos serviços contratados.').
clause_of('c174_2022_et_00021','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',21,'3.7. A CONTRATADA deve dispor de procedimentos para realização, retenção e verificação de conteúdo de cópia de segurança (backup) e recuperação de dados no âmbito da prestação dos serviços contratados.').
et_source_item('et_ocs_174_2022',21,'3.7').
et_source_location('et_ocs_174_2022',21,pages([23])).
et_specification('et_ocs_174_2022',21,'cloud_contact_center','documented_item','3.7. A CONTRATADA deve dispor de procedimentos para realização, retenção e verificação de conteúdo de cópia de segurança (backup) e recuperação de dados no âmbito da prestação dos serviços contratados.').
et_provenance('c174_2022_et_00021','et_ocs_174_2022',paragraphs([21])).
et_provenance_page('c174_2022_et_00021','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00021','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00022','ET 3.8','3.8. A CONTRATADA deve viabilizar o acesso aos serviços da plataforma por meio de HTTP sobre Transport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
clause_of('c174_2022_et_00022','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',22,'3.8. A CONTRATADA deve viabilizar o acesso aos serviços da plataforma por meio de HTTP sobre Transport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
et_source_item('et_ocs_174_2022',22,'3.8').
et_source_location('et_ocs_174_2022',22,pages([23])).
et_specification('et_ocs_174_2022',22,'cloud_contact_center','documented_item','3.8. A CONTRATADA deve viabilizar o acesso aos serviços da plataforma por meio de HTTP sobre Transport Layer Security (TLS) versão 1.2 ou superior (HTTPS).').
et_provenance('c174_2022_et_00022','et_ocs_174_2022',paragraphs([22])).
et_provenance_page('c174_2022_et_00022','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00022','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00023','ET 3.9','3.9. A CONTRATADA deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet navegadores na Internet.').
clause_of('c174_2022_et_00023','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',23,'3.9. A CONTRATADA deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet navegadores na Internet.').
et_source_item('et_ocs_174_2022',23,'3.9').
et_source_location('et_ocs_174_2022',23,pages([23])).
et_specification('et_ocs_174_2022',23,'cloud_contact_center','documented_item','3.9. A CONTRATADA deve dispor de certificado digital (SSL), emitido por Autoridade Certificadora (AC) nativamente reconhecida como confiável pelos principais navegadores na Internet navegadores na Internet.').
et_provenance('c174_2022_et_00023','et_ocs_174_2022',paragraphs([23])).
et_provenance_page('c174_2022_et_00023','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00023','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00024','ET 3.10','3.10. A CONTRATADA deve dispor, na plataforma, de controle para mitigar a realização de ataques automatizados de força-bruta ou adivinhação de senhas, como por exemplo utilizar CAPTCHA (Completely Automated Public Turing test to tell Computers and Humans Apart).').
clause_of('c174_2022_et_00024','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',24,'3.10. A CONTRATADA deve dispor, na plataforma, de controle para mitigar a realização de ataques automatizados de força-bruta ou adivinhação de senhas, como por exemplo utilizar CAPTCHA (Completely Automated Public Turing test to tell Computers and Humans Apart).').
et_source_item('et_ocs_174_2022',24,'3.10').
et_source_location('et_ocs_174_2022',24,pages([23])).
et_specification('et_ocs_174_2022',24,'cloud_contact_center','documented_item','3.10. A CONTRATADA deve dispor, na plataforma, de controle para mitigar a realização de ataques automatizados de força-bruta ou adivinhação de senhas, como por exemplo utilizar CAPTCHA (Completely Automated Public Turing test to tell Computers and Humans Apart).').
et_provenance('c174_2022_et_00024','et_ocs_174_2022',paragraphs([24])).
et_provenance_page('c174_2022_et_00024','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00024','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00025','ET 3.11','3.11. A CONTRATADA deve permitir, na plataforma, a utilização de múltiplos fatores de autenticação (multi-factor authentication) para acesso à plataforma.').
clause_of('c174_2022_et_00025','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',25,'3.11. A CONTRATADA deve permitir, na plataforma, a utilização de múltiplos fatores de autenticação (multi-factor authentication) para acesso à plataforma.').
et_source_item('et_ocs_174_2022',25,'3.11').
et_source_location('et_ocs_174_2022',25,pages([23])).
et_specification('et_ocs_174_2022',25,'cloud_contact_center','documented_item','3.11. A CONTRATADA deve permitir, na plataforma, a utilização de múltiplos fatores de autenticação (multi-factor authentication) para acesso à plataforma.').
et_provenance('c174_2022_et_00025','et_ocs_174_2022',paragraphs([25])).
et_provenance_page('c174_2022_et_00025','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00025','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00026','ET 3.12','3.12. A CONTRATADA deve permitir, na plataforma, a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
clause_of('c174_2022_et_00026','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',26,'3.12. A CONTRATADA deve permitir, na plataforma, a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
et_source_item('et_ocs_174_2022',26,'3.12').
et_source_location('et_ocs_174_2022',26,pages([23])).
et_specification('et_ocs_174_2022',26,'cloud_contact_center','documented_item','3.12. A CONTRATADA deve permitir, na plataforma, a utilização de autenticação e autorização federadas, integradas com o repositório corporativo de credenciais de acesso do BNDES (Active Directory) por meio de protocolos abertos como SAML ou OAuth2 com OpenID Connect.').
et_provenance('c174_2022_et_00026','et_ocs_174_2022',paragraphs([26])).
et_provenance_page('c174_2022_et_00026','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00026','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00027','ET 3.13','3.13. A CONTRATADA deve identificar automaticamente indícios do comprometimento e do uso indevido de credenciais de acesso à plataforma.').
clause_of('c174_2022_et_00027','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',27,'3.13. A CONTRATADA deve identificar automaticamente indícios do comprometimento e do uso indevido de credenciais de acesso à plataforma.').
et_source_item('et_ocs_174_2022',27,'3.13').
et_source_location('et_ocs_174_2022',27,pages([23])).
et_specification('et_ocs_174_2022',27,'cloud_contact_center','documented_item','3.13. A CONTRATADA deve identificar automaticamente indícios do comprometimento e do uso indevido de credenciais de acesso à plataforma.').
et_provenance('c174_2022_et_00027','et_ocs_174_2022',paragraphs([27])).
et_provenance_page('c174_2022_et_00027','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_et_00027','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00028','ET 3.14','3.14. A CONTRATADA deve permitir a extração estruturada e automatizada de relatório contendo os usuários com acesso à plataforma e seus respectivos privilégios no sistema.').
clause_of('c174_2022_et_00028','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',28,'3.14. A CONTRATADA deve permitir a extração estruturada e automatizada de relatório contendo os usuários com acesso à plataforma e seus respectivos privilégios no sistema.').
et_source_item('et_ocs_174_2022',28,'3.14').
et_source_location('et_ocs_174_2022',28,pages([24])).
et_specification('et_ocs_174_2022',28,'cloud_contact_center','documented_item','3.14. A CONTRATADA deve permitir a extração estruturada e automatizada de relatório contendo os usuários com acesso à plataforma e seus respectivos privilégios no sistema.').
et_provenance('c174_2022_et_00028','et_ocs_174_2022',paragraphs([28])).
et_provenance_page('c174_2022_et_00028','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00028','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00029','ET 3.15','3.15. A CONTRATADA deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
clause_of('c174_2022_et_00029','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',29,'3.15. A CONTRATADA deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
et_source_item('et_ocs_174_2022',29,'3.15').
et_source_location('et_ocs_174_2022',29,pages([24])).
et_specification('et_ocs_174_2022',29,'cloud_contact_center','documented_item','3.15. A CONTRATADA deve permitir o registro e a preservação dos registros de todos os acessos à plataforma, incluindo a identificação de cada usuário (“quem”), as ações realizadas por cada usuário (“o que”) durante o acesso, a indicação da data e da hora nos quais cada ação foi realizada (“quando”) e a origem (endereço IP) a partir da qual o acesso foi realizado.').
et_provenance('c174_2022_et_00029','et_ocs_174_2022',paragraphs([29])).
et_provenance_page('c174_2022_et_00029','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00029','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00030','ET 3.16','3.16. A fabricante pode, por questões de privacidade dos usuários, manter registros de endereços IP externos ao BNDES de forma mascarada, isto é, com alguma parte do endereço IP suprimida.').
clause_of('c174_2022_et_00030','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',30,'3.16. A fabricante pode, por questões de privacidade dos usuários, manter registros de endereços IP externos ao BNDES de forma mascarada, isto é, com alguma parte do endereço IP suprimida.').
et_source_item('et_ocs_174_2022',30,'3.16').
et_source_location('et_ocs_174_2022',30,pages([24])).
et_specification('et_ocs_174_2022',30,'cloud_contact_center','documented_item','3.16. A fabricante pode, por questões de privacidade dos usuários, manter registros de endereços IP externos ao BNDES de forma mascarada, isto é, com alguma parte do endereço IP suprimida.').
et_provenance('c174_2022_et_00030','et_ocs_174_2022',paragraphs([30])).
et_provenance_page('c174_2022_et_00030','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00030','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00031','ET 3.17','3.17. A CONTRATADA deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
clause_of('c174_2022_et_00031','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',31,'3.17. A CONTRATADA deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
et_source_item('et_ocs_174_2022',31,'3.17').
et_source_location('et_ocs_174_2022',31,pages([24])).
et_specification('et_ocs_174_2022',31,'cloud_contact_center','documented_item','3.17. A CONTRATADA deve assegurar que a indicação da data e da hora nos quais cada ação foi realizada (“quando”) seja realizada por padrão no fuso Universal Time Coordinated (UTC) e esteja sincronizada com fontes confiáveis de tempo.').
et_provenance('c174_2022_et_00031','et_ocs_174_2022',paragraphs([31])).
et_provenance_page('c174_2022_et_00031','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00031','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00032','ET 3.18','3.18. A CONTRATADA deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
clause_of('c174_2022_et_00032','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',32,'3.18. A CONTRATADA deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
et_source_item('et_ocs_174_2022',32,'3.18').
et_source_location('et_ocs_174_2022',32,pages([24])).
et_specification('et_ocs_174_2022',32,'cloud_contact_center','documented_item','3.18. A CONTRATADA deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
et_provenance('c174_2022_et_00032','et_ocs_174_2022',paragraphs([32])).
et_provenance_page('c174_2022_et_00032','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00032','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00033','ET 3.19','3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
clause_of('c174_2022_et_00033','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',33,'3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
et_source_item('et_ocs_174_2022',33,'3.19').
et_source_location('et_ocs_174_2022',33,pages([24])).
et_specification('et_ocs_174_2022',33,'cloud_contact_center','documented_item','3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
et_provenance('c174_2022_et_00033','et_ocs_174_2022',paragraphs([33])).
et_provenance_page('c174_2022_et_00033','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00033','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00034','ET 3.20','3.20. A CONTRATADA deve permitir, para todos os serviços da plataforma que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
clause_of('c174_2022_et_00034','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',34,'3.20. A CONTRATADA deve permitir, para todos os serviços da plataforma que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
et_source_item('et_ocs_174_2022',34,'3.20').
et_source_location('et_ocs_174_2022',34,pages([24])).
et_specification('et_ocs_174_2022',34,'cloud_contact_center','documented_item','3.20. A CONTRATADA deve permitir, para todos os serviços da plataforma que permitam a transmissão de arquivos, a definição de regras para registrar e bloquear tentativas de transmissão para destinatários não-autorizados.').
et_provenance('c174_2022_et_00034','et_ocs_174_2022',paragraphs([34])).
et_provenance_page('c174_2022_et_00034','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00034','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00035','ET 3.21','3.21. A CONTRATADA deve permitir, minimamente, a definição de regras de acordo com atributos organizacionais (tais como natureza do vínculo com o BNDES, lotação, função executiva e demais atributos diretamente associados às identidades corporativas dos usuários dos serviços).').
clause_of('c174_2022_et_00035','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',35,'3.21. A CONTRATADA deve permitir, minimamente, a definição de regras de acordo com atributos organizacionais (tais como natureza do vínculo com o BNDES, lotação, função executiva e demais atributos diretamente associados às identidades corporativas dos usuários dos serviços).').
et_source_item('et_ocs_174_2022',35,'3.21').
et_source_location('et_ocs_174_2022',35,pages([24])).
et_specification('et_ocs_174_2022',35,'cloud_contact_center','documented_item','3.21. A CONTRATADA deve permitir, minimamente, a definição de regras de acordo com atributos organizacionais (tais como natureza do vínculo com o BNDES, lotação, função executiva e demais atributos diretamente associados às identidades corporativas dos usuários dos serviços).').
et_provenance('c174_2022_et_00035','et_ocs_174_2022',paragraphs([35])).
et_provenance_page('c174_2022_et_00035','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00035','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00036','ET 3.22','3.22. A CONTRATADA deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
clause_of('c174_2022_et_00036','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',36,'3.22. A CONTRATADA deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_source_item('et_ocs_174_2022',36,'3.22').
et_source_location('et_ocs_174_2022',36,pages([24])).
et_specification('et_ocs_174_2022',36,'cloud_contact_center','documented_item','3.22. A CONTRATADA deve facultar ao Banco Central do Brasil o acesso aos contratos e aos acordos firmados com o BNDES para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre o seu processamento, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_provenance('c174_2022_et_00036','et_ocs_174_2022',paragraphs([36])).
et_provenance_page('c174_2022_et_00036','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00036','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00037','ET 3.23','3.23. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder da CONTRATADA; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
clause_of('c174_2022_et_00037','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',37,'3.23. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder da CONTRATADA; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
et_source_item('et_ocs_174_2022',37,'3.23').
et_source_location('et_ocs_174_2022',37,pages([24])).
et_specification('et_ocs_174_2022',37,'cloud_contact_center','documented_item','3.23. Em caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve conceder acesso pleno e irrestrito do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em poder da CONTRATADA; além de observar os demais requisitos aplicáveis e dispostos na regulamentação do Banco Central do Brasil que trata da contratação de serviços de processamento e armazenamento de dados e de computação em nuvem em vigor (atualmente a Resolução nº 4.658 publicada pelo Banco Central do Brasil em 26 de abril de 2018 com alteração subsequente dada pela Resolução nº 4.752 de 26 de setembro de 2019).').
et_provenance('c174_2022_et_00037','et_ocs_174_2022',paragraphs([37])).
et_provenance_page('c174_2022_et_00037','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00037','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00038','ET 3.24','3.24. A CONTRATADA deve dispor de processos de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
clause_of('c174_2022_et_00038','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',38,'3.24. A CONTRATADA deve dispor de processos de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
et_source_item('et_ocs_174_2022',38,'3.24').
et_source_location('et_ocs_174_2022',38,pages([24])).
et_specification('et_ocs_174_2022',38,'cloud_contact_center','documented_item','3.24. A CONTRATADA deve dispor de processos de gestão de mudança, sobretudo no tocante à implantação, atualização e manutenção dos recursos utilizados na prestação dos serviços para o BNDES, a fim de evitar impacto à disponibilidade dos serviços contratados.').
et_provenance('c174_2022_et_00038','et_ocs_174_2022',paragraphs([38])).
et_provenance_page('c174_2022_et_00038','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_et_00038','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00039','ET 3.25','3.25. A CONTRATADA deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
clause_of('c174_2022_et_00039','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',39,'3.25. A CONTRATADA deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
et_source_item('et_ocs_174_2022',39,'3.25').
et_source_location('et_ocs_174_2022',39,pages([25])).
et_specification('et_ocs_174_2022',39,'cloud_contact_center','documented_item','3.25. A CONTRATADA deve oferecer ao BNDES capacitação suficiente para permitir a compreensão e a utilização eficaz dos recursos (controles) disponibilizados na plataforma que são necessários para atender requisitos de Segurança da Informação do BNDES.').
et_provenance('c174_2022_et_00039','et_ocs_174_2022',paragraphs([39])).
et_provenance_page('c174_2022_et_00039','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00039','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00040','ET 4','4. QUANTIDADES E TIPOS DE USUÁRIOS').
clause_of('c174_2022_et_00040','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',40,'4. QUANTIDADES E TIPOS DE USUÁRIOS').
et_source_item('et_ocs_174_2022',40,'4').
et_source_location('et_ocs_174_2022',40,pages([25])).
et_specification('et_ocs_174_2022',40,'cloud_contact_center','documented_item','4. QUANTIDADES E TIPOS DE USUÁRIOS').
et_provenance('c174_2022_et_00040','et_ocs_174_2022',paragraphs([40])).
et_provenance_page('c174_2022_et_00040','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00040','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00041','ET 4.1','4.1. A solução deve prover um serviço de Central de atendimento para um quantitativo de até 130 usuários.').
clause_of('c174_2022_et_00041','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',41,'4.1. A solução deve prover um serviço de Central de atendimento para um quantitativo de até 130 usuários.').
et_source_item('et_ocs_174_2022',41,'4.1').
et_source_location('et_ocs_174_2022',41,pages([25])).
et_specification('et_ocs_174_2022',41,'cloud_contact_center','documented_item','4.1. A solução deve prover um serviço de Central de atendimento para um quantitativo de até 130 usuários.').
et_provenance('c174_2022_et_00041','et_ocs_174_2022',paragraphs([41])).
et_provenance_page('c174_2022_et_00041','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00041','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00042','ET 4.2','4.2. Os tipos de licenciamento dos usuários devem ser enquadrados nas seguintes categorias: i. Tipo I – agente de atendimento: até 110 licenças de usuários; ii. Tipo II – supervisor/Gestor de atendimento: até 20 licenças de usuários;').
clause_of('c174_2022_et_00042','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',42,'4.2. Os tipos de licenciamento dos usuários devem ser enquadrados nas seguintes categorias: i. Tipo I – agente de atendimento: até 110 licenças de usuários; ii. Tipo II – supervisor/Gestor de atendimento: até 20 licenças de usuários;').
et_source_item('et_ocs_174_2022',42,'4.2').
et_source_location('et_ocs_174_2022',42,pages([25])).
et_specification('et_ocs_174_2022',42,'cloud_contact_center','documented_item','4.2. Os tipos de licenciamento dos usuários devem ser enquadrados nas seguintes categorias: i. Tipo I – agente de atendimento: até 110 licenças de usuários; ii. Tipo II – supervisor/Gestor de atendimento: até 20 licenças de usuários;').
et_provenance('c174_2022_et_00042','et_ocs_174_2022',paragraphs([42])).
et_provenance_page('c174_2022_et_00042','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00042','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00043','ET 4.3','4.3. Cada usuário deverá ser devidamente cadastrado na plataforma da Solução, sendo atribuído a ele um perfil que poderá ser de Agente ou Supervisor/Gestor.').
clause_of('c174_2022_et_00043','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',43,'4.3. Cada usuário deverá ser devidamente cadastrado na plataforma da Solução, sendo atribuído a ele um perfil que poderá ser de Agente ou Supervisor/Gestor.').
et_source_item('et_ocs_174_2022',43,'4.3').
et_source_location('et_ocs_174_2022',43,pages([25])).
et_specification('et_ocs_174_2022',43,'cloud_contact_center','documented_item','4.3. Cada usuário deverá ser devidamente cadastrado na plataforma da Solução, sendo atribuído a ele um perfil que poderá ser de Agente ou Supervisor/Gestor.').
et_provenance('c174_2022_et_00043','et_ocs_174_2022',paragraphs([43])).
et_provenance_page('c174_2022_et_00043','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00043','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00044','ET 4.4','4.4. A quantidade de licenças em uso para cada tipo de usuário poderá variar ao longo dos meses de prestação do serviço, mantendo-se dentro dos limites definidos para cada tipo de usuário.').
clause_of('c174_2022_et_00044','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',44,'4.4. A quantidade de licenças em uso para cada tipo de usuário poderá variar ao longo dos meses de prestação do serviço, mantendo-se dentro dos limites definidos para cada tipo de usuário.').
et_source_item('et_ocs_174_2022',44,'4.4').
et_source_location('et_ocs_174_2022',44,pages([25])).
et_specification('et_ocs_174_2022',44,'cloud_contact_center','documented_item','4.4. A quantidade de licenças em uso para cada tipo de usuário poderá variar ao longo dos meses de prestação do serviço, mantendo-se dentro dos limites definidos para cada tipo de usuário.').
et_provenance('c174_2022_et_00044','et_ocs_174_2022',paragraphs([44])).
et_provenance_page('c174_2022_et_00044','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00044','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00045','ET 5','5. CARACTERÍSTICAS DA COMUNICAÇÃO VoIP').
clause_of('c174_2022_et_00045','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',45,'5. CARACTERÍSTICAS DA COMUNICAÇÃO VoIP').
et_source_item('et_ocs_174_2022',45,'5').
et_source_location('et_ocs_174_2022',45,pages([25])).
et_specification('et_ocs_174_2022',45,'cloud_contact_center','documented_item','5. CARACTERÍSTICAS DA COMUNICAÇÃO VoIP').
et_provenance('c174_2022_et_00045','et_ocs_174_2022',paragraphs([45])).
et_provenance_page('c174_2022_et_00045','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00045','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00046','ET 5.1','5.1. Entroncamentos com o BNDES').
clause_of('c174_2022_et_00046','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',46,'5.1. Entroncamentos com o BNDES').
et_source_item('et_ocs_174_2022',46,'5.1').
et_source_location('et_ocs_174_2022',46,pages([25])).
et_specification('et_ocs_174_2022',46,'cloud_contact_center','documented_item','5.1. Entroncamentos com o BNDES').
et_provenance('c174_2022_et_00046','et_ocs_174_2022',paragraphs([46])).
et_provenance_page('c174_2022_et_00046','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00046','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00047','ET 5.1.1','5.1.1. Será de responsabilidade da CONTRATADA a conexão em nuvem da sua central de atendimento com:').
clause_of('c174_2022_et_00047','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',47,'5.1.1. Será de responsabilidade da CONTRATADA a conexão em nuvem da sua central de atendimento com:').
et_source_item('et_ocs_174_2022',47,'5.1.1').
et_source_location('et_ocs_174_2022',47,pages([25])).
et_specification('et_ocs_174_2022',47,'cloud_contact_center','documented_item','5.1.1. Será de responsabilidade da CONTRATADA a conexão em nuvem da sua central de atendimento com:').
et_provenance('c174_2022_et_00047','et_ocs_174_2022',paragraphs([47])).
et_provenance_page('c174_2022_et_00047','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00047','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00048','ET 5.1.1.1','5.1.1.1. O serviço de voz STFC 0800;').
clause_of('c174_2022_et_00048','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',48,'5.1.1.1. O serviço de voz STFC 0800;').
et_source_item('et_ocs_174_2022',48,'5.1.1.1').
et_source_location('et_ocs_174_2022',48,pages([25])).
et_specification('et_ocs_174_2022',48,'cloud_contact_center','documented_item','5.1.1.1. O serviço de voz STFC 0800;').
et_provenance('c174_2022_et_00048','et_ocs_174_2022',paragraphs([48])).
et_provenance_page('c174_2022_et_00048','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00048','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00049','ET 5.1.1.2','5.1.1.2. A central telefônica dos ramais administrativos do BNDES no Microsoft Teams ;').
clause_of('c174_2022_et_00049','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',49,'5.1.1.2. A central telefônica dos ramais administrativos do BNDES no Microsoft Teams ;').
et_source_item('et_ocs_174_2022',49,'5.1.1.2').
et_source_location('et_ocs_174_2022',49,pages([25])).
et_specification('et_ocs_174_2022',49,'cloud_contact_center','documented_item','5.1.1.2. A central telefônica dos ramais administrativos do BNDES no Microsoft Teams ;').
et_provenance('c174_2022_et_00049','et_ocs_174_2022',paragraphs([49])).
et_provenance_page('c174_2022_et_00049','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00049','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00050','ET 5.1.1.3','5.1.1.3. As estações de trabalho dos agentes e supervisores.').
clause_of('c174_2022_et_00050','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',50,'5.1.1.3. As estações de trabalho dos agentes e supervisores.').
et_source_item('et_ocs_174_2022',50,'5.1.1.3').
et_source_location('et_ocs_174_2022',50,pages([25])).
et_specification('et_ocs_174_2022',50,'cloud_contact_center','documented_item','5.1.1.3. As estações de trabalho dos agentes e supervisores.').
et_provenance('c174_2022_et_00050','et_ocs_174_2022',paragraphs([50])).
et_provenance_page('c174_2022_et_00050','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00050','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00051','ET 5.1.2','5.1.2. Os entroncamentos de voz na nuvem que não envolverem a plataforma do Microsoft Teams deverão ser criptografados, sinalização e mídia, utilizando respectivamente os protocolos SIP e RTP sobre TLS.').
clause_of('c174_2022_et_00051','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',51,'5.1.2. Os entroncamentos de voz na nuvem que não envolverem a plataforma do Microsoft Teams deverão ser criptografados, sinalização e mídia, utilizando respectivamente os protocolos SIP e RTP sobre TLS.').
et_source_item('et_ocs_174_2022',51,'5.1.2').
et_source_location('et_ocs_174_2022',51,pages([25])).
et_specification('et_ocs_174_2022',51,'cloud_contact_center','documented_item','5.1.2. Os entroncamentos de voz na nuvem que não envolverem a plataforma do Microsoft Teams deverão ser criptografados, sinalização e mídia, utilizando respectivamente os protocolos SIP e RTP sobre TLS.').
et_provenance('c174_2022_et_00051','et_ocs_174_2022',paragraphs([51])).
et_provenance_page('c174_2022_et_00051','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00051','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00052','ET 5.1.3','5.1.3. A CONTRATADA deverá configurar a conexão com a central telefônica do BNDES diretamente via Microsoft Teams, utilizando um dos equipamentos de borda homologados (SBC), certificados e listados oficialmente no site da Microsoft para as funções de Direct Routing1.').
clause_of('c174_2022_et_00052','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',52,'5.1.3. A CONTRATADA deverá configurar a conexão com a central telefônica do BNDES diretamente via Microsoft Teams, utilizando um dos equipamentos de borda homologados (SBC), certificados e listados oficialmente no site da Microsoft para as funções de Direct Routing1.').
et_source_item('et_ocs_174_2022',52,'5.1.3').
et_source_location('et_ocs_174_2022',52,pages([25])).
et_specification('et_ocs_174_2022',52,'cloud_contact_center','documented_item','5.1.3. A CONTRATADA deverá configurar a conexão com a central telefônica do BNDES diretamente via Microsoft Teams, utilizando um dos equipamentos de borda homologados (SBC), certificados e listados oficialmente no site da Microsoft para as funções de Direct Routing1.').
et_provenance('c174_2022_et_00052','et_ocs_174_2022',paragraphs([52])).
et_provenance_page('c174_2022_et_00052','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00052','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00053','ET 5.1.3.1','5.1.3.1. O BNDES poderá, a seu critério, demandar que essa conexão seja feita via SIP sobre TLS, com sinalização e mídia criptografados, para os IPs e portas indicados pelo BNDES.').
clause_of('c174_2022_et_00053','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',53,'5.1.3.1. O BNDES poderá, a seu critério, demandar que essa conexão seja feita via SIP sobre TLS, com sinalização e mídia criptografados, para os IPs e portas indicados pelo BNDES.').
et_source_item('et_ocs_174_2022',53,'5.1.3.1').
et_source_location('et_ocs_174_2022',53,pages([25])).
et_specification('et_ocs_174_2022',53,'cloud_contact_center','documented_item','5.1.3.1. O BNDES poderá, a seu critério, demandar que essa conexão seja feita via SIP sobre TLS, com sinalização e mídia criptografados, para os IPs e portas indicados pelo BNDES.').
et_provenance('c174_2022_et_00053','et_ocs_174_2022',paragraphs([53])).
et_provenance_page('c174_2022_et_00053','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00053','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00054','ET 5.1.4','5.1.4. A contratada deverá disponibilizar uma conexão com o STFC (telefonia) capaz de suportar, pelo menos, 120 canais digitais bidirecionais simultâneos para conexão ao sistema da Central de Atendimento. Além disso, ela deve possuir conexão de internet com capacidade para, no mínimo, 130 canais bidirecionais de voz e dados (CTI) para suportar a totalidade das posições de atendimento e supervisão. https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers').
clause_of('c174_2022_et_00054','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',54,'5.1.4. A contratada deverá disponibilizar uma conexão com o STFC (telefonia) capaz de suportar, pelo menos, 120 canais digitais bidirecionais simultâneos para conexão ao sistema da Central de Atendimento. Além disso, ela deve possuir conexão de internet com capacidade para, no mínimo, 130 canais bidirecionais de voz e dados (CTI) para suportar a totalidade das posições de atendimento e supervisão. https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers').
et_source_item('et_ocs_174_2022',54,'5.1.4').
et_source_location('et_ocs_174_2022',54,pages([25])).
et_specification('et_ocs_174_2022',54,'cloud_contact_center','documented_item','5.1.4. A contratada deverá disponibilizar uma conexão com o STFC (telefonia) capaz de suportar, pelo menos, 120 canais digitais bidirecionais simultâneos para conexão ao sistema da Central de Atendimento. Além disso, ela deve possuir conexão de internet com capacidade para, no mínimo, 130 canais bidirecionais de voz e dados (CTI) para suportar a totalidade das posições de atendimento e supervisão. https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers').
et_provenance('c174_2022_et_00054','et_ocs_174_2022',paragraphs([54])).
et_provenance_page('c174_2022_et_00054','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_et_00054','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00055','ET 5.1.5','5.1.5. Essa conexão entre a CONTRATADA e a internet deverá apresentar valores máximos instantâneos de latência, jitter e perda de pacotes, respectivamente, de 100 ms, 20 ms e 0,5%, medidos com o programa e/ou applet da Entidade de Aferição de Qualidade (EAQ).2 3.').
clause_of('c174_2022_et_00055','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',55,'5.1.5. Essa conexão entre a CONTRATADA e a internet deverá apresentar valores máximos instantâneos de latência, jitter e perda de pacotes, respectivamente, de 100 ms, 20 ms e 0,5%, medidos com o programa e/ou applet da Entidade de Aferição de Qualidade (EAQ).2 3.').
et_source_item('et_ocs_174_2022',55,'5.1.5').
et_source_location('et_ocs_174_2022',55,pages([26])).
et_specification('et_ocs_174_2022',55,'cloud_contact_center','documented_item','5.1.5. Essa conexão entre a CONTRATADA e a internet deverá apresentar valores máximos instantâneos de latência, jitter e perda de pacotes, respectivamente, de 100 ms, 20 ms e 0,5%, medidos com o programa e/ou applet da Entidade de Aferição de Qualidade (EAQ).2 3.').
et_provenance('c174_2022_et_00055','et_ocs_174_2022',paragraphs([55])).
et_provenance_page('c174_2022_et_00055','et_ocs_174_2022',pages([26])).
et_clause_scope('c174_2022_et_00055','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00056','ET 5.2','5.2. Compatibilidade com padrões e normas').
clause_of('c174_2022_et_00056','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',56,'5.2. Compatibilidade com padrões e normas').
et_source_item('et_ocs_174_2022',56,'5.2').
et_source_location('et_ocs_174_2022',56,pages([26])).
et_specification('et_ocs_174_2022',56,'cloud_contact_center','documented_item','5.2. Compatibilidade com padrões e normas').
et_provenance('c174_2022_et_00056','et_ocs_174_2022',paragraphs([56])).
et_provenance_page('c174_2022_et_00056','et_ocs_174_2022',pages([26])).
et_clause_scope('c174_2022_et_00056','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00057','ET 5.2.1','5.2.1. Deve prover o uso de pelo menos os seguintes CODECs de áudio: i. Codificação G.711, a-law e μ-law; ii. Codificação OPUS. iii. Codificação G.729 (e suas variantes, como: G729a, G.729b, G.729ab).').
clause_of('c174_2022_et_00057','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',57,'5.2.1. Deve prover o uso de pelo menos os seguintes CODECs de áudio: i. Codificação G.711, a-law e μ-law; ii. Codificação OPUS. iii. Codificação G.729 (e suas variantes, como: G729a, G.729b, G.729ab).').
et_source_item('et_ocs_174_2022',57,'5.2.1').
et_source_location('et_ocs_174_2022',57,pages([26])).
et_specification('et_ocs_174_2022',57,'cloud_contact_center','documented_item','5.2.1. Deve prover o uso de pelo menos os seguintes CODECs de áudio: i. Codificação G.711, a-law e μ-law; ii. Codificação OPUS. iii. Codificação G.729 (e suas variantes, como: G729a, G.729b, G.729ab).').
et_provenance('c174_2022_et_00057','et_ocs_174_2022',paragraphs([57])).
et_provenance_page('c174_2022_et_00057','et_ocs_174_2022',pages([26])).
et_clause_scope('c174_2022_et_00057','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00058','ET 5.2.2','5.2.2. Suportar, no mínimo, os seguintes protocolos e padrões: i. RFC 1889: RTP: A Transport Protocol for Real-Time Applications; ii. RFC 2246: Sinalização criptografada através do protocolo TLS; iii. RFC 2406: Sinalização criptografada através do protocolo IPSEC; iv. RFC 2327: Session Description Protocol (SDP); v. RFC 2460: IPv6 Specification; vi. RFC 2543: Session Initiation Protocol v2 vii. RFC 2833: RTP Payload for DTMF Digits, Telephony Tones and Telephony Signals; viii. RFC 3261: SIP: Session Initiation Protocol; ix. RFC 3262: Reliability of Provisional Responses in SIP; x. RFC 3263: Session Initiation Protocol (SIP): Locating SIP Servers; xi. RFC 3264: SDP Offer/Answer Model; xii. RFC 3265: SIP-specific Event Notification; xiii. RFC 3311: SIP UPDATE Method; xiv. RFC 3323: SIP Privacy Mechanism; xv. RFC 3515: SIP REFER Method; xvi. RFC 3550: RTP A Transport Protocol for Real-Time Applications; xvii. RFC 3551: RTP Profile for Áudio and Video Conferences with Minimal Control; xviii. RFC 3581: An Extension to SIP for Symmetric Response Routing; xix. RFC 3711: The Secure Real-time Transport Protocol (SRTP); xx. RFC 3840: Indicating User Agent Capabilities in SIP; xxi. RFC 3841: Caller Preferences for SIP; xxii. RFC 3842: SIP Message Waiting; xxiii. RFC 3960: Early Media and Ringing Tone Generation in SIP; xxiv. RFC 3966: The tel URI for Telephone Numbers;RFC 4028: Session Timers in SIP; xxv. RFC 4028: Session Timers in the Session Initiation Protocol (SIP) xxvi. RFC 4566: Session Description Protocol (SDP); xxvii. RFC 4568: SDP Security Descriptions for Media Streams (SDES); https://www.brasilbandalarga.com.br/bbl Portaria Anatel1526, de 19/11/2019').
clause_of('c174_2022_et_00058','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',58,'5.2.2. Suportar, no mínimo, os seguintes protocolos e padrões: i. RFC 1889: RTP: A Transport Protocol for Real-Time Applications; ii. RFC 2246: Sinalização criptografada através do protocolo TLS; iii. RFC 2406: Sinalização criptografada através do protocolo IPSEC; iv. RFC 2327: Session Description Protocol (SDP); v. RFC 2460: IPv6 Specification; vi. RFC 2543: Session Initiation Protocol v2 vii. RFC 2833: RTP Payload for DTMF Digits, Telephony Tones and Telephony Signals; viii. RFC 3261: SIP: Session Initiation Protocol; ix. RFC 3262: Reliability of Provisional Responses in SIP; x. RFC 3263: Session Initiation Protocol (SIP): Locating SIP Servers; xi. RFC 3264: SDP Offer/Answer Model; xii. RFC 3265: SIP-specific Event Notification; xiii. RFC 3311: SIP UPDATE Method; xiv. RFC 3323: SIP Privacy Mechanism; xv. RFC 3515: SIP REFER Method; xvi. RFC 3550: RTP A Transport Protocol for Real-Time Applications; xvii. RFC 3551: RTP Profile for Áudio and Video Conferences with Minimal Control; xviii. RFC 3581: An Extension to SIP for Symmetric Response Routing; xix. RFC 3711: The Secure Real-time Transport Protocol (SRTP); xx. RFC 3840: Indicating User Agent Capabilities in SIP; xxi. RFC 3841: Caller Preferences for SIP; xxii. RFC 3842: SIP Message Waiting; xxiii. RFC 3960: Early Media and Ringing Tone Generation in SIP; xxiv. RFC 3966: The tel URI for Telephone Numbers;RFC 4028: Session Timers in SIP; xxv. RFC 4028: Session Timers in the Session Initiation Protocol (SIP) xxvi. RFC 4566: Session Description Protocol (SDP); xxvii. RFC 4568: SDP Security Descriptions for Media Streams (SDES); https://www.brasilbandalarga.com.br/bbl Portaria Anatel1526, de 19/11/2019').
et_source_item('et_ocs_174_2022',58,'5.2.2').
et_source_location('et_ocs_174_2022',58,pages([26])).
et_specification('et_ocs_174_2022',58,'cloud_contact_center','documented_item','5.2.2. Suportar, no mínimo, os seguintes protocolos e padrões: i. RFC 1889: RTP: A Transport Protocol for Real-Time Applications; ii. RFC 2246: Sinalização criptografada através do protocolo TLS; iii. RFC 2406: Sinalização criptografada através do protocolo IPSEC; iv. RFC 2327: Session Description Protocol (SDP); v. RFC 2460: IPv6 Specification; vi. RFC 2543: Session Initiation Protocol v2 vii. RFC 2833: RTP Payload for DTMF Digits, Telephony Tones and Telephony Signals; viii. RFC 3261: SIP: Session Initiation Protocol; ix. RFC 3262: Reliability of Provisional Responses in SIP; x. RFC 3263: Session Initiation Protocol (SIP): Locating SIP Servers; xi. RFC 3264: SDP Offer/Answer Model; xii. RFC 3265: SIP-specific Event Notification; xiii. RFC 3311: SIP UPDATE Method; xiv. RFC 3323: SIP Privacy Mechanism; xv. RFC 3515: SIP REFER Method; xvi. RFC 3550: RTP A Transport Protocol for Real-Time Applications; xvii. RFC 3551: RTP Profile for Áudio and Video Conferences with Minimal Control; xviii. RFC 3581: An Extension to SIP for Symmetric Response Routing; xix. RFC 3711: The Secure Real-time Transport Protocol (SRTP); xx. RFC 3840: Indicating User Agent Capabilities in SIP; xxi. RFC 3841: Caller Preferences for SIP; xxii. RFC 3842: SIP Message Waiting; xxiii. RFC 3960: Early Media and Ringing Tone Generation in SIP; xxiv. RFC 3966: The tel URI for Telephone Numbers;RFC 4028: Session Timers in SIP; xxv. RFC 4028: Session Timers in the Session Initiation Protocol (SIP) xxvi. RFC 4566: Session Description Protocol (SDP); xxvii. RFC 4568: SDP Security Descriptions for Media Streams (SDES); https://www.brasilbandalarga.com.br/bbl Portaria Anatel1526, de 19/11/2019').
et_provenance('c174_2022_et_00058','et_ocs_174_2022',paragraphs([58])).
et_provenance_page('c174_2022_et_00058','et_ocs_174_2022',pages([26])).
et_clause_scope('c174_2022_et_00058','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00059','ET 5.2.2','xxviii. RFC 4733: Telephone Events (DTMF).').
clause_of('c174_2022_et_00059','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',59,'xxviii. RFC 4733: Telephone Events (DTMF).').
et_source_item('et_ocs_174_2022',59,'pagina_27').
et_source_location('et_ocs_174_2022',59,pages([27])).
et_specification('et_ocs_174_2022',59,'cloud_contact_center','documented_item','xxviii. RFC 4733: Telephone Events (DTMF).').
et_provenance('c174_2022_et_00059','et_ocs_174_2022',paragraphs([59])).
et_provenance_page('c174_2022_et_00059','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00059','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00060','ET 5.3','5.3. Tarifação e bilhetagem').
clause_of('c174_2022_et_00060','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',60,'5.3. Tarifação e bilhetagem').
et_source_item('et_ocs_174_2022',60,'5.3').
et_source_location('et_ocs_174_2022',60,pages([27])).
et_specification('et_ocs_174_2022',60,'cloud_contact_center','documented_item','5.3. Tarifação e bilhetagem').
et_provenance('c174_2022_et_00060','et_ocs_174_2022',paragraphs([60])).
et_provenance_page('c174_2022_et_00060','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00060','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00061','ET 5.3.1','5.3.1. A CONTRATADA deve garantir a emissão dos bilhetes de registro detalhado das chamadas telefônicas (CDR’s), tanto receptivas quanto ativas, e o seu envio para armazenamento em repositório externo, dentro do ambiente on-premises do BNDES.').
clause_of('c174_2022_et_00061','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',61,'5.3.1. A CONTRATADA deve garantir a emissão dos bilhetes de registro detalhado das chamadas telefônicas (CDR’s), tanto receptivas quanto ativas, e o seu envio para armazenamento em repositório externo, dentro do ambiente on-premises do BNDES.').
et_source_item('et_ocs_174_2022',61,'5.3.1').
et_source_location('et_ocs_174_2022',61,pages([27])).
et_specification('et_ocs_174_2022',61,'cloud_contact_center','documented_item','5.3.1. A CONTRATADA deve garantir a emissão dos bilhetes de registro detalhado das chamadas telefônicas (CDR’s), tanto receptivas quanto ativas, e o seu envio para armazenamento em repositório externo, dentro do ambiente on-premises do BNDES.').
et_provenance('c174_2022_et_00061','et_ocs_174_2022',paragraphs([61])).
et_provenance_page('c174_2022_et_00061','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00061','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00062','ET 5.3.2','5.3.2. A CONTRATADA deverá fornecer um sistema de tarifação para os bilhetes gerados pelas chamadas da Central de Atendimento, registrando dados das ligações tais como: i. identificador do número e nome do originador (callerid); ii. identificador do número de destino; iii. data e hora de início; iv. data e hora de atendimento; v. data e hora de fim; vi. duração; vii. Status (atendimento, não atendimento, número ocupado).').
clause_of('c174_2022_et_00062','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',62,'5.3.2. A CONTRATADA deverá fornecer um sistema de tarifação para os bilhetes gerados pelas chamadas da Central de Atendimento, registrando dados das ligações tais como: i. identificador do número e nome do originador (callerid); ii. identificador do número de destino; iii. data e hora de início; iv. data e hora de atendimento; v. data e hora de fim; vi. duração; vii. Status (atendimento, não atendimento, número ocupado).').
et_source_item('et_ocs_174_2022',62,'5.3.2').
et_source_location('et_ocs_174_2022',62,pages([27])).
et_specification('et_ocs_174_2022',62,'cloud_contact_center','documented_item','5.3.2. A CONTRATADA deverá fornecer um sistema de tarifação para os bilhetes gerados pelas chamadas da Central de Atendimento, registrando dados das ligações tais como: i. identificador do número e nome do originador (callerid); ii. identificador do número de destino; iii. data e hora de início; iv. data e hora de atendimento; v. data e hora de fim; vi. duração; vii. Status (atendimento, não atendimento, número ocupado).').
et_provenance('c174_2022_et_00062','et_ocs_174_2022',paragraphs([62])).
et_provenance_page('c174_2022_et_00062','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00062','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00063','ET 81.2','81.2').
clause_of('c174_2022_et_00063','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',63,'81.2').
et_source_item('et_ocs_174_2022',63,'81.2').
et_source_location('et_ocs_174_2022',63,pages([27])).
et_specification('et_ocs_174_2022',63,'cloud_contact_center','documented_item','81.2').
et_provenance('c174_2022_et_00063','et_ocs_174_2022',paragraphs([63])).
et_provenance_page('c174_2022_et_00063','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00063','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00064','ET 5.3.3','5.3.3. A CONTRATADA deverá cadastrar e atualizar as informações referentes à operadora de STFC utilizada pelo BNDES e o respectivo contrato de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada;').
clause_of('c174_2022_et_00064','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',64,'5.3.3. A CONTRATADA deverá cadastrar e atualizar as informações referentes à operadora de STFC utilizada pelo BNDES e o respectivo contrato de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada;').
et_source_item('et_ocs_174_2022',64,'5.3.3').
et_source_location('et_ocs_174_2022',64,pages([27])).
et_specification('et_ocs_174_2022',64,'cloud_contact_center','documented_item','5.3.3. A CONTRATADA deverá cadastrar e atualizar as informações referentes à operadora de STFC utilizada pelo BNDES e o respectivo contrato de prestação de serviço, bem como as respectivas tarifas empregadas para cada tipo de chamada;').
et_provenance('c174_2022_et_00064','et_ocs_174_2022',paragraphs([64])).
et_provenance_page('c174_2022_et_00064','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00064','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00065','ET 5.3.4','5.3.4. O sistema deverá possibilitar a busca por quaisquer ligações envolvendo um determinado número telefônico, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número;').
clause_of('c174_2022_et_00065','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',65,'5.3.4. O sistema deverá possibilitar a busca por quaisquer ligações envolvendo um determinado número telefônico, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número;').
et_source_item('et_ocs_174_2022',65,'5.3.4').
et_source_location('et_ocs_174_2022',65,pages([27])).
et_specification('et_ocs_174_2022',65,'cloud_contact_center','documented_item','5.3.4. O sistema deverá possibilitar a busca por quaisquer ligações envolvendo um determinado número telefônico, durante um determinado período de tempo, permitindo identificar todas as ligações destinadas ou recebidas daquele número;').
et_provenance('c174_2022_et_00065','et_ocs_174_2022',paragraphs([65])).
et_provenance_page('c174_2022_et_00065','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00065','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00066','ET 5.3.5','5.3.5. A tarifação deverá levar em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
clause_of('c174_2022_et_00066','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',66,'5.3.5. A tarifação deverá levar em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
et_source_item('et_ocs_174_2022',66,'5.3.5').
et_source_location('et_ocs_174_2022',66,pages([27])).
et_specification('et_ocs_174_2022',66,'cloud_contact_center','documented_item','5.3.5. A tarifação deverá levar em conta a rota da chamada e atribuirá os devidos valores a cada bilhete, conforme as tarifas cadastradas.').
et_provenance('c174_2022_et_00066','et_ocs_174_2022',paragraphs([66])).
et_provenance_page('c174_2022_et_00066','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00066','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00067','ET 5.3.6','5.3.6. A tarifação deverá possibilitar a conciliação de contas da operadora do serviço STFC 0800 contratada pelo BNDES, importando-as em formato .xls ou .csv, com layout FEBRABAN V3 já pré-definido, permitindo também a criação de layouts personalizados de importação. 5.3.7.Caberá à CONTRATADA a identificação de eventuais inconsistências de contas telefônicas da operadora nos processos de auditoria e conciliação.').
clause_of('c174_2022_et_00067','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',67,'5.3.6. A tarifação deverá possibilitar a conciliação de contas da operadora do serviço STFC 0800 contratada pelo BNDES, importando-as em formato .xls ou .csv, com layout FEBRABAN V3 já pré-definido, permitindo também a criação de layouts personalizados de importação. 5.3.7.Caberá à CONTRATADA a identificação de eventuais inconsistências de contas telefônicas da operadora nos processos de auditoria e conciliação.').
et_source_item('et_ocs_174_2022',67,'5.3.6').
et_source_location('et_ocs_174_2022',67,pages([27])).
et_specification('et_ocs_174_2022',67,'cloud_contact_center','documented_item','5.3.6. A tarifação deverá possibilitar a conciliação de contas da operadora do serviço STFC 0800 contratada pelo BNDES, importando-as em formato .xls ou .csv, com layout FEBRABAN V3 já pré-definido, permitindo também a criação de layouts personalizados de importação. 5.3.7.Caberá à CONTRATADA a identificação de eventuais inconsistências de contas telefônicas da operadora nos processos de auditoria e conciliação.').
et_provenance('c174_2022_et_00067','et_ocs_174_2022',paragraphs([67])).
et_provenance_page('c174_2022_et_00067','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00067','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00068','ET 5.3.8','5.3.8. Caberá à CONTRATADA a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 5.3.9.A CONTRATADA deverá realizar, a partir de solicitação do BNDES, a remoção definitiva e a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA, conforme já previsto pelos itens 3.4 e 3.5.').
clause_of('c174_2022_et_00068','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',68,'5.3.8. Caberá à CONTRATADA a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 5.3.9.A CONTRATADA deverá realizar, a partir de solicitação do BNDES, a remoção definitiva e a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA, conforme já previsto pelos itens 3.4 e 3.5.').
et_source_item('et_ocs_174_2022',68,'5.3.8').
et_source_location('et_ocs_174_2022',68,pages([27])).
et_specification('et_ocs_174_2022',68,'cloud_contact_center','documented_item','5.3.8. Caberá à CONTRATADA a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 5.3.9.A CONTRATADA deverá realizar, a partir de solicitação do BNDES, a remoção definitiva e a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA, conforme já previsto pelos itens 3.4 e 3.5.').
et_provenance('c174_2022_et_00068','et_ocs_174_2022',paragraphs([68])).
et_provenance_page('c174_2022_et_00068','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00068','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00069','ET 5.4','5.4. Facilidades comuns a agentes e supervisores (Tipo I e II)').
clause_of('c174_2022_et_00069','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',69,'5.4. Facilidades comuns a agentes e supervisores (Tipo I e II)').
et_source_item('et_ocs_174_2022',69,'5.4').
et_source_location('et_ocs_174_2022',69,pages([27])).
et_specification('et_ocs_174_2022',69,'cloud_contact_center','documented_item','5.4. Facilidades comuns a agentes e supervisores (Tipo I e II)').
et_provenance('c174_2022_et_00069','et_ocs_174_2022',paragraphs([69])).
et_provenance_page('c174_2022_et_00069','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00069','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00070','ET 5.4.1','5.4.1. Chamadas internas: realização de chamadas entre usuários registrados na central sem custos adicionais.').
clause_of('c174_2022_et_00070','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',70,'5.4.1. Chamadas internas: realização de chamadas entre usuários registrados na central sem custos adicionais.').
et_source_item('et_ocs_174_2022',70,'5.4.1').
et_source_location('et_ocs_174_2022',70,pages([27])).
et_specification('et_ocs_174_2022',70,'cloud_contact_center','documented_item','5.4.1. Chamadas internas: realização de chamadas entre usuários registrados na central sem custos adicionais.').
et_provenance('c174_2022_et_00070','et_ocs_174_2022',paragraphs([70])).
et_provenance_page('c174_2022_et_00070','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_et_00070','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00071','ET 5.4.2','5.4.2. Chamadas externas: realização de chamadas com destinos externos à central, segundo as regras de discagem configuradas na solução.').
clause_of('c174_2022_et_00071','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',71,'5.4.2. Chamadas externas: realização de chamadas com destinos externos à central, segundo as regras de discagem configuradas na solução.').
et_source_item('et_ocs_174_2022',71,'5.4.2').
et_source_location('et_ocs_174_2022',71,pages([28])).
et_specification('et_ocs_174_2022',71,'cloud_contact_center','documented_item','5.4.2. Chamadas externas: realização de chamadas com destinos externos à central, segundo as regras de discagem configuradas na solução.').
et_provenance('c174_2022_et_00071','et_ocs_174_2022',paragraphs([71])).
et_provenance_page('c174_2022_et_00071','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00071','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00072','ET 5.4.3','5.4.3. Chamada em espera: possibilidade de colocar uma chamada em espera, para efetuar outra atividade ou ligação e, ainda, o usuário poder realizar o pêndulo entre duas chamadas simultâneas alternando entre as chamadas.').
clause_of('c174_2022_et_00072','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',72,'5.4.3. Chamada em espera: possibilidade de colocar uma chamada em espera, para efetuar outra atividade ou ligação e, ainda, o usuário poder realizar o pêndulo entre duas chamadas simultâneas alternando entre as chamadas.').
et_source_item('et_ocs_174_2022',72,'5.4.3').
et_source_location('et_ocs_174_2022',72,pages([28])).
et_specification('et_ocs_174_2022',72,'cloud_contact_center','documented_item','5.4.3. Chamada em espera: possibilidade de colocar uma chamada em espera, para efetuar outra atividade ou ligação e, ainda, o usuário poder realizar o pêndulo entre duas chamadas simultâneas alternando entre as chamadas.').
et_provenance('c174_2022_et_00072','et_ocs_174_2022',paragraphs([72])).
et_provenance_page('c174_2022_et_00072','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00072','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00073','ET 5.4.4','5.4.4. Conferência: possibilidade do próprio usuário realizar áudio-conferências com até 3 participantes durante o atendimento.').
clause_of('c174_2022_et_00073','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',73,'5.4.4. Conferência: possibilidade do próprio usuário realizar áudio-conferências com até 3 participantes durante o atendimento.').
et_source_item('et_ocs_174_2022',73,'5.4.4').
et_source_location('et_ocs_174_2022',73,pages([28])).
et_specification('et_ocs_174_2022',73,'cloud_contact_center','documented_item','5.4.4. Conferência: possibilidade do próprio usuário realizar áudio-conferências com até 3 participantes durante o atendimento.').
et_provenance('c174_2022_et_00073','et_ocs_174_2022',paragraphs([73])).
et_provenance_page('c174_2022_et_00073','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00073','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00074','ET 5.4.5','5.4.5. Transferência de chamadas: possibilidade de transferir chamadas para outros destinos, com ou sem anúncio.').
clause_of('c174_2022_et_00074','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',74,'5.4.5. Transferência de chamadas: possibilidade de transferir chamadas para outros destinos, com ou sem anúncio.').
et_source_item('et_ocs_174_2022',74,'5.4.5').
et_source_location('et_ocs_174_2022',74,pages([28])).
et_specification('et_ocs_174_2022',74,'cloud_contact_center','documented_item','5.4.5. Transferência de chamadas: possibilidade de transferir chamadas para outros destinos, com ou sem anúncio.').
et_provenance('c174_2022_et_00074','et_ocs_174_2022',paragraphs([74])).
et_provenance_page('c174_2022_et_00074','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00074','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00075','ET 5.4.6','5.4.6. Chamada de retorno: permitir o registro de um cliente em uma lista de call-back para retorno programado e automático da ligação.').
clause_of('c174_2022_et_00075','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',75,'5.4.6. Chamada de retorno: permitir o registro de um cliente em uma lista de call-back para retorno programado e automático da ligação.').
et_source_item('et_ocs_174_2022',75,'5.4.6').
et_source_location('et_ocs_174_2022',75,pages([28])).
et_specification('et_ocs_174_2022',75,'cloud_contact_center','documented_item','5.4.6. Chamada de retorno: permitir o registro de um cliente em uma lista de call-back para retorno programado e automático da ligação.').
et_provenance('c174_2022_et_00075','et_ocs_174_2022',paragraphs([75])).
et_provenance_page('c174_2022_et_00075','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00075','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00076','ET 5.5','5.5. Facilidades exclusivas de supervisores').
clause_of('c174_2022_et_00076','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',76,'5.5. Facilidades exclusivas de supervisores').
et_source_item('et_ocs_174_2022',76,'5.5').
et_source_location('et_ocs_174_2022',76,pages([28])).
et_specification('et_ocs_174_2022',76,'cloud_contact_center','documented_item','5.5. Facilidades exclusivas de supervisores').
et_provenance('c174_2022_et_00076','et_ocs_174_2022',paragraphs([76])).
et_provenance_page('c174_2022_et_00076','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00076','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00077','ET 5.5.1','5.5.1. Intercalação de chamada (barge-in):: permite escutar uma chamada em curso sem que as pessoas envolvidas na chamada saibam, permitindo ainda a interação do supervisor com o agente (sussurrar).').
clause_of('c174_2022_et_00077','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',77,'5.5.1. Intercalação de chamada (barge-in):: permite escutar uma chamada em curso sem que as pessoas envolvidas na chamada saibam, permitindo ainda a interação do supervisor com o agente (sussurrar).').
et_source_item('et_ocs_174_2022',77,'5.5.1').
et_source_location('et_ocs_174_2022',77,pages([28])).
et_specification('et_ocs_174_2022',77,'cloud_contact_center','documented_item','5.5.1. Intercalação de chamada (barge-in):: permite escutar uma chamada em curso sem que as pessoas envolvidas na chamada saibam, permitindo ainda a interação do supervisor com o agente (sussurrar).').
et_provenance('c174_2022_et_00077','et_ocs_174_2022',paragraphs([77])).
et_provenance_page('c174_2022_et_00077','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00077','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00078','ET 5.5.2','5.5.2. Monitoria on line: permite entrar e participar conjuntamente da chamada.').
clause_of('c174_2022_et_00078','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',78,'5.5.2. Monitoria on line: permite entrar e participar conjuntamente da chamada.').
et_source_item('et_ocs_174_2022',78,'5.5.2').
et_source_location('et_ocs_174_2022',78,pages([28])).
et_specification('et_ocs_174_2022',78,'cloud_contact_center','documented_item','5.5.2. Monitoria on line: permite entrar e participar conjuntamente da chamada.').
et_provenance('c174_2022_et_00078','et_ocs_174_2022',paragraphs([78])).
et_provenance_page('c174_2022_et_00078','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00078','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00079','ET 5.5.3','5.5.3. Logoff forçado: permite forçar a desconexão (logoff) de um agente.').
clause_of('c174_2022_et_00079','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',79,'5.5.3. Logoff forçado: permite forçar a desconexão (logoff) de um agente.').
et_source_item('et_ocs_174_2022',79,'5.5.3').
et_source_location('et_ocs_174_2022',79,pages([28])).
et_specification('et_ocs_174_2022',79,'cloud_contact_center','documented_item','5.5.3. Logoff forçado: permite forçar a desconexão (logoff) de um agente.').
et_provenance('c174_2022_et_00079','et_ocs_174_2022',paragraphs([79])).
et_provenance_page('c174_2022_et_00079','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00079','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00080','ET 5.5.4','5.5.4. Contatos: dispor de agenda interna de contatos para armazenamento de usuários/telefones com visualização na interface do usuário').
clause_of('c174_2022_et_00080','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',80,'5.5.4. Contatos: dispor de agenda interna de contatos para armazenamento de usuários/telefones com visualização na interface do usuário').
et_source_item('et_ocs_174_2022',80,'5.5.4').
et_source_location('et_ocs_174_2022',80,pages([28])).
et_specification('et_ocs_174_2022',80,'cloud_contact_center','documented_item','5.5.4. Contatos: dispor de agenda interna de contatos para armazenamento de usuários/telefones com visualização na interface do usuário').
et_provenance('c174_2022_et_00080','et_ocs_174_2022',paragraphs([80])).
et_provenance_page('c174_2022_et_00080','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00080','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00081','ET 6','6. SERVIÇO DE CENTRAL DE ATENDIMENTO EM NUVEM').
clause_of('c174_2022_et_00081','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',81,'6. SERVIÇO DE CENTRAL DE ATENDIMENTO EM NUVEM').
et_source_item('et_ocs_174_2022',81,'6').
et_source_location('et_ocs_174_2022',81,pages([28])).
et_specification('et_ocs_174_2022',81,'cloud_contact_center','documented_item','6. SERVIÇO DE CENTRAL DE ATENDIMENTO EM NUVEM').
et_provenance('c174_2022_et_00081','et_ocs_174_2022',paragraphs([81])).
et_provenance_page('c174_2022_et_00081','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00081','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00082','ET 6.1','6.1. Características gerais').
clause_of('c174_2022_et_00082','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',82,'6.1. Características gerais').
et_source_item('et_ocs_174_2022',82,'6.1').
et_source_location('et_ocs_174_2022',82,pages([28])).
et_specification('et_ocs_174_2022',82,'cloud_contact_center','documented_item','6.1. Características gerais').
et_provenance('c174_2022_et_00082','et_ocs_174_2022',paragraphs([82])).
et_provenance_page('c174_2022_et_00082','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00082','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00083','ET 6.1.1','6.1.1. Deve permitir que agentes e supervisores operem o sistema através de interface web (https).').
clause_of('c174_2022_et_00083','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',83,'6.1.1. Deve permitir que agentes e supervisores operem o sistema através de interface web (https).').
et_source_item('et_ocs_174_2022',83,'6.1.1').
et_source_location('et_ocs_174_2022',83,pages([28])).
et_specification('et_ocs_174_2022',83,'cloud_contact_center','documented_item','6.1.1. Deve permitir que agentes e supervisores operem o sistema através de interface web (https).').
et_provenance('c174_2022_et_00083','et_ocs_174_2022',paragraphs([83])).
et_provenance_page('c174_2022_et_00083','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00083','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00084','ET 6.1.2','6.1.2. Os agentes deverão ter as seguintes opções de status: logged-in, logged-out, disponível, indisponível e pós-atendimento.').
clause_of('c174_2022_et_00084','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',84,'6.1.2. Os agentes deverão ter as seguintes opções de status: logged-in, logged-out, disponível, indisponível e pós-atendimento.').
et_source_item('et_ocs_174_2022',84,'6.1.2').
et_source_location('et_ocs_174_2022',84,pages([28])).
et_specification('et_ocs_174_2022',84,'cloud_contact_center','documented_item','6.1.2. Os agentes deverão ter as seguintes opções de status: logged-in, logged-out, disponível, indisponível e pós-atendimento.').
et_provenance('c174_2022_et_00084','et_ocs_174_2022',paragraphs([84])).
et_provenance_page('c174_2022_et_00084','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00084','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00085','ET 6.1.3','6.1.3. Permitir a indicação do motivo da ausência do agente na posição de atendimento (pausas contempladas pela NR17: Intervalo, Descanso, Banheiro, Médica, etc.).').
clause_of('c174_2022_et_00085','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',85,'6.1.3. Permitir a indicação do motivo da ausência do agente na posição de atendimento (pausas contempladas pela NR17: Intervalo, Descanso, Banheiro, Médica, etc.).').
et_source_item('et_ocs_174_2022',85,'6.1.3').
et_source_location('et_ocs_174_2022',85,pages([28])).
et_specification('et_ocs_174_2022',85,'cloud_contact_center','documented_item','6.1.3. Permitir a indicação do motivo da ausência do agente na posição de atendimento (pausas contempladas pela NR17: Intervalo, Descanso, Banheiro, Médica, etc.).').
et_provenance('c174_2022_et_00085','et_ocs_174_2022',paragraphs([85])).
et_provenance_page('c174_2022_et_00085','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00085','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00086','ET 6.1.4','6.1.4. Possuir suporte a voz e dados via Interação de Funções Computador-Telefonia (CTI).').
clause_of('c174_2022_et_00086','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',86,'6.1.4. Possuir suporte a voz e dados via Interação de Funções Computador-Telefonia (CTI).').
et_source_item('et_ocs_174_2022',86,'6.1.4').
et_source_location('et_ocs_174_2022',86,pages([28])).
et_specification('et_ocs_174_2022',86,'cloud_contact_center','documented_item','6.1.4. Possuir suporte a voz e dados via Interação de Funções Computador-Telefonia (CTI).').
et_provenance('c174_2022_et_00086','et_ocs_174_2022',paragraphs([86])).
et_provenance_page('c174_2022_et_00086','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00086','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00087','ET 6.1.5','6.1.5. Apresentação de informações sobre a chamada encaminhada para o agente: i. número do chamador; ii. número chamado ou nome; iii. mensagem de sussurro.').
clause_of('c174_2022_et_00087','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',87,'6.1.5. Apresentação de informações sobre a chamada encaminhada para o agente: i. número do chamador; ii. número chamado ou nome; iii. mensagem de sussurro.').
et_source_item('et_ocs_174_2022',87,'6.1.5').
et_source_location('et_ocs_174_2022',87,pages([28])).
et_specification('et_ocs_174_2022',87,'cloud_contact_center','documented_item','6.1.5. Apresentação de informações sobre a chamada encaminhada para o agente: i. número do chamador; ii. número chamado ou nome; iii. mensagem de sussurro.').
et_provenance('c174_2022_et_00087','et_ocs_174_2022',paragraphs([87])).
et_provenance_page('c174_2022_et_00087','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00087','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00088','ET 6.1.6','6.1.6. Associação de calendário, como exemplo: feriados e fim de semana, para tratamento diferenciado;').
clause_of('c174_2022_et_00088','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',88,'6.1.6. Associação de calendário, como exemplo: feriados e fim de semana, para tratamento diferenciado;').
et_source_item('et_ocs_174_2022',88,'6.1.6').
et_source_location('et_ocs_174_2022',88,pages([28])).
et_specification('et_ocs_174_2022',88,'cloud_contact_center','documented_item','6.1.6. Associação de calendário, como exemplo: feriados e fim de semana, para tratamento diferenciado;').
et_provenance('c174_2022_et_00088','et_ocs_174_2022',paragraphs([88])).
et_provenance_page('c174_2022_et_00088','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00088','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00089','ET 6.1.7','6.1.7. Definição de horário de atendimento com tratamento específico para chamadas fora do horário de atendimento. Deverá ser configurável tanto de forma programada como de forma manual;').
clause_of('c174_2022_et_00089','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',89,'6.1.7. Definição de horário de atendimento com tratamento específico para chamadas fora do horário de atendimento. Deverá ser configurável tanto de forma programada como de forma manual;').
et_source_item('et_ocs_174_2022',89,'6.1.7').
et_source_location('et_ocs_174_2022',89,pages([28])).
et_specification('et_ocs_174_2022',89,'cloud_contact_center','documented_item','6.1.7. Definição de horário de atendimento com tratamento específico para chamadas fora do horário de atendimento. Deverá ser configurável tanto de forma programada como de forma manual;').
et_provenance('c174_2022_et_00089','et_ocs_174_2022',paragraphs([89])).
et_provenance_page('c174_2022_et_00089','et_ocs_174_2022',pages([28])).
et_clause_scope('c174_2022_et_00089','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00090','ET 6.1.8','6.1.8. Deverá prover códigos de finalização de atendimento com sua respectiva descrição.').
clause_of('c174_2022_et_00090','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',90,'6.1.8. Deverá prover códigos de finalização de atendimento com sua respectiva descrição.').
et_source_item('et_ocs_174_2022',90,'6.1.8').
et_source_location('et_ocs_174_2022',90,pages([29])).
et_specification('et_ocs_174_2022',90,'cloud_contact_center','documented_item','6.1.8. Deverá prover códigos de finalização de atendimento com sua respectiva descrição.').
et_provenance('c174_2022_et_00090','et_ocs_174_2022',paragraphs([90])).
et_provenance_page('c174_2022_et_00090','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00090','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00091','ET 6.1.9','6.1.9. A disponibilidade mensal mínima da plataforma e dos recursos da central de atendimento deverá ser de em 99,60% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
clause_of('c174_2022_et_00091','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',91,'6.1.9. A disponibilidade mensal mínima da plataforma e dos recursos da central de atendimento deverá ser de em 99,60% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
et_source_item('et_ocs_174_2022',91,'6.1.9').
et_source_location('et_ocs_174_2022',91,pages([29])).
et_specification('et_ocs_174_2022',91,'cloud_contact_center','documented_item','6.1.9. A disponibilidade mensal mínima da plataforma e dos recursos da central de atendimento deverá ser de em 99,60% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
et_provenance('c174_2022_et_00091','et_ocs_174_2022',paragraphs([91])).
et_provenance_page('c174_2022_et_00091','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00091','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00092','ET 6.2','6.2. Ferramenta de acesso').
clause_of('c174_2022_et_00092','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',92,'6.2. Ferramenta de acesso').
et_source_item('et_ocs_174_2022',92,'6.2').
et_source_location('et_ocs_174_2022',92,pages([29])).
et_specification('et_ocs_174_2022',92,'cloud_contact_center','documented_item','6.2. Ferramenta de acesso').
et_provenance('c174_2022_et_00092','et_ocs_174_2022',paragraphs([92])).
et_provenance_page('c174_2022_et_00092','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00092','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00093','ET 6.2.1','6.2.1. A solução deve prover acesso ao serviço de Central de atendimento através de ferramenta web própria, integrada à plataforma, devendo suportar todas as funcionalidades especificadas neste documento.').
clause_of('c174_2022_et_00093','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',93,'6.2.1. A solução deve prover acesso ao serviço de Central de atendimento através de ferramenta web própria, integrada à plataforma, devendo suportar todas as funcionalidades especificadas neste documento.').
et_source_item('et_ocs_174_2022',93,'6.2.1').
et_source_location('et_ocs_174_2022',93,pages([29])).
et_specification('et_ocs_174_2022',93,'cloud_contact_center','documented_item','6.2.1. A solução deve prover acesso ao serviço de Central de atendimento através de ferramenta web própria, integrada à plataforma, devendo suportar todas as funcionalidades especificadas neste documento.').
et_provenance('c174_2022_et_00093','et_ocs_174_2022',paragraphs([93])).
et_provenance_page('c174_2022_et_00093','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00093','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00094','ET 6.2.2','6.2.2. A permissão de uso dessa ferramenta deve estar plenamente incluída no licenciamento do usuário, em quantidade e condições previstas nessas especificações.').
clause_of('c174_2022_et_00094','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',94,'6.2.2. A permissão de uso dessa ferramenta deve estar plenamente incluída no licenciamento do usuário, em quantidade e condições previstas nessas especificações.').
et_source_item('et_ocs_174_2022',94,'6.2.2').
et_source_location('et_ocs_174_2022',94,pages([29])).
et_specification('et_ocs_174_2022',94,'cloud_contact_center','documented_item','6.2.2. A permissão de uso dessa ferramenta deve estar plenamente incluída no licenciamento do usuário, em quantidade e condições previstas nessas especificações.').
et_provenance('c174_2022_et_00094','et_ocs_174_2022',paragraphs([94])).
et_provenance_page('c174_2022_et_00094','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00094','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00095','ET 6.2.3','6.2.3. A solução deve realizar o provisionamento automático das posições de atendimento no momento de login/registro do usuário através da ferramenta.').
clause_of('c174_2022_et_00095','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',95,'6.2.3. A solução deve realizar o provisionamento automático das posições de atendimento no momento de login/registro do usuário através da ferramenta.').
et_source_item('et_ocs_174_2022',95,'6.2.3').
et_source_location('et_ocs_174_2022',95,pages([29])).
et_specification('et_ocs_174_2022',95,'cloud_contact_center','documented_item','6.2.3. A solução deve realizar o provisionamento automático das posições de atendimento no momento de login/registro do usuário através da ferramenta.').
et_provenance('c174_2022_et_00095','et_ocs_174_2022',paragraphs([95])).
et_provenance_page('c174_2022_et_00095','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00095','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00096','ET 6.2.4','6.2.4. A ferramenta deve possuir no mínimo as seguintes especificações:').
clause_of('c174_2022_et_00096','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',96,'6.2.4. A ferramenta deve possuir no mínimo as seguintes especificações:').
et_source_item('et_ocs_174_2022',96,'6.2.4').
et_source_location('et_ocs_174_2022',96,pages([29])).
et_specification('et_ocs_174_2022',96,'cloud_contact_center','documented_item','6.2.4. A ferramenta deve possuir no mínimo as seguintes especificações:').
et_provenance('c174_2022_et_00096','et_ocs_174_2022',paragraphs([96])).
et_provenance_page('c174_2022_et_00096','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00096','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00097','ET 6.2.4.1','6.2.4.1. Possuir suporte aos navegadores Microsoft Edge, Google Chrome e Firefox;').
clause_of('c174_2022_et_00097','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',97,'6.2.4.1. Possuir suporte aos navegadores Microsoft Edge, Google Chrome e Firefox;').
et_source_item('et_ocs_174_2022',97,'6.2.4.1').
et_source_location('et_ocs_174_2022',97,pages([29])).
et_specification('et_ocs_174_2022',97,'cloud_contact_center','documented_item','6.2.4.1. Possuir suporte aos navegadores Microsoft Edge, Google Chrome e Firefox;').
et_provenance('c174_2022_et_00097','et_ocs_174_2022',paragraphs([97])).
et_provenance_page('c174_2022_et_00097','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00097','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00098','ET 6.2.4.2','6.2.4.2. Possuir criptografia de sinalização através de TLS v1.2 ou superior;').
clause_of('c174_2022_et_00098','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',98,'6.2.4.2. Possuir criptografia de sinalização através de TLS v1.2 ou superior;').
et_source_item('et_ocs_174_2022',98,'6.2.4.2').
et_source_location('et_ocs_174_2022',98,pages([29])).
et_specification('et_ocs_174_2022',98,'cloud_contact_center','documented_item','6.2.4.2. Possuir criptografia de sinalização através de TLS v1.2 ou superior;').
et_provenance('c174_2022_et_00098','et_ocs_174_2022',paragraphs([98])).
et_provenance_page('c174_2022_et_00098','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00098','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00099','ET 6.2.4.3','6.2.4.3. Possuir função de redução de ruído ambiente;').
clause_of('c174_2022_et_00099','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',99,'6.2.4.3. Possuir função de redução de ruído ambiente;').
et_source_item('et_ocs_174_2022',99,'6.2.4.3').
et_source_location('et_ocs_174_2022',99,pages([29])).
et_specification('et_ocs_174_2022',99,'cloud_contact_center','documented_item','6.2.4.3. Possuir função de redução de ruído ambiente;').
et_provenance('c174_2022_et_00099','et_ocs_174_2022',paragraphs([99])).
et_provenance_page('c174_2022_et_00099','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00099','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00100','ET 6.2.4.4','6.2.4.4. Suportar headsets conectados via USB.').
clause_of('c174_2022_et_00100','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',100,'6.2.4.4. Suportar headsets conectados via USB.').
et_source_item('et_ocs_174_2022',100,'6.2.4.4').
et_source_location('et_ocs_174_2022',100,pages([29])).
et_specification('et_ocs_174_2022',100,'cloud_contact_center','documented_item','6.2.4.4. Suportar headsets conectados via USB.').
et_provenance('c174_2022_et_00100','et_ocs_174_2022',paragraphs([100])).
et_provenance_page('c174_2022_et_00100','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00100','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00101','ET 6.2.5','6.2.5. A ferramenta de acesso deve possuir suporte a WebRTC, de forma que a própria interface web do agente implemente o atendimento das chamadas, não necessitando softphone ou telefone IP externo para tal fim.').
clause_of('c174_2022_et_00101','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',101,'6.2.5. A ferramenta de acesso deve possuir suporte a WebRTC, de forma que a própria interface web do agente implemente o atendimento das chamadas, não necessitando softphone ou telefone IP externo para tal fim.').
et_source_item('et_ocs_174_2022',101,'6.2.5').
et_source_location('et_ocs_174_2022',101,pages([29])).
et_specification('et_ocs_174_2022',101,'cloud_contact_center','documented_item','6.2.5. A ferramenta de acesso deve possuir suporte a WebRTC, de forma que a própria interface web do agente implemente o atendimento das chamadas, não necessitando softphone ou telefone IP externo para tal fim.').
et_provenance('c174_2022_et_00101','et_ocs_174_2022',paragraphs([101])).
et_provenance_page('c174_2022_et_00101','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00101','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00102','ET 6.2.6','6.2.6. A interface do agente deve permitir que se faça login/logout no sistema, envie os comandos para a plataforma, entre e saia de pausa, além de exibir os dados dos clientes e das interações.').
clause_of('c174_2022_et_00102','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',102,'6.2.6. A interface do agente deve permitir que se faça login/logout no sistema, envie os comandos para a plataforma, entre e saia de pausa, além de exibir os dados dos clientes e das interações.').
et_source_item('et_ocs_174_2022',102,'6.2.6').
et_source_location('et_ocs_174_2022',102,pages([29])).
et_specification('et_ocs_174_2022',102,'cloud_contact_center','documented_item','6.2.6. A interface do agente deve permitir que se faça login/logout no sistema, envie os comandos para a plataforma, entre e saia de pausa, além de exibir os dados dos clientes e das interações.').
et_provenance('c174_2022_et_00102','et_ocs_174_2022',paragraphs([102])).
et_provenance_page('c174_2022_et_00102','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00102','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00103','ET 6.3','6.3. Gravação de Chamadas').
clause_of('c174_2022_et_00103','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',103,'6.3. Gravação de Chamadas').
et_source_item('et_ocs_174_2022',103,'6.3').
et_source_location('et_ocs_174_2022',103,pages([29])).
et_specification('et_ocs_174_2022',103,'cloud_contact_center','documented_item','6.3. Gravação de Chamadas').
et_provenance('c174_2022_et_00103','et_ocs_174_2022',paragraphs([103])).
et_provenance_page('c174_2022_et_00103','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00103','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00104','ET 6.3.1','6.3.1. O sistema deve possuir capacidade para gravação de todas as chamadas recebidas e realizadas, para todos os ramais dos usuários Tipo I e II, com possibilidade de acesso às gravações, via web, após autenticação do usuário autorizado.').
clause_of('c174_2022_et_00104','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',104,'6.3.1. O sistema deve possuir capacidade para gravação de todas as chamadas recebidas e realizadas, para todos os ramais dos usuários Tipo I e II, com possibilidade de acesso às gravações, via web, após autenticação do usuário autorizado.').
et_source_item('et_ocs_174_2022',104,'6.3.1').
et_source_location('et_ocs_174_2022',104,pages([29])).
et_specification('et_ocs_174_2022',104,'cloud_contact_center','documented_item','6.3.1. O sistema deve possuir capacidade para gravação de todas as chamadas recebidas e realizadas, para todos os ramais dos usuários Tipo I e II, com possibilidade de acesso às gravações, via web, após autenticação do usuário autorizado.').
et_provenance('c174_2022_et_00104','et_ocs_174_2022',paragraphs([104])).
et_provenance_page('c174_2022_et_00104','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00104','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00105','ET 6.3.2','6.3.2. O sistema deve possuir integração de modo que o agente, ao fazer login ou logoff no sistema da Central de Atendimento, também efetue automaticamente login ou logoff no sistema de gravação digital, garantindo a interoperabilidade da operação e uma única tarefa de registro.').
clause_of('c174_2022_et_00105','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',105,'6.3.2. O sistema deve possuir integração de modo que o agente, ao fazer login ou logoff no sistema da Central de Atendimento, também efetue automaticamente login ou logoff no sistema de gravação digital, garantindo a interoperabilidade da operação e uma única tarefa de registro.').
et_source_item('et_ocs_174_2022',105,'6.3.2').
et_source_location('et_ocs_174_2022',105,pages([29])).
et_specification('et_ocs_174_2022',105,'cloud_contact_center','documented_item','6.3.2. O sistema deve possuir integração de modo que o agente, ao fazer login ou logoff no sistema da Central de Atendimento, também efetue automaticamente login ou logoff no sistema de gravação digital, garantindo a interoperabilidade da operação e uma única tarefa de registro.').
et_provenance('c174_2022_et_00105','et_ocs_174_2022',paragraphs([105])).
et_provenance_page('c174_2022_et_00105','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00105','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00106','ET 6.3.3','6.3.3. O sistema deve realizar a gravação de chamada simultaneamente com a gravação da tela do agente que estiver atendendo a chamada, relacionando os dois arquivos (voz e tela) de maneira a permitir a busca e recuperação conjunta dessas gravações.').
clause_of('c174_2022_et_00106','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',106,'6.3.3. O sistema deve realizar a gravação de chamada simultaneamente com a gravação da tela do agente que estiver atendendo a chamada, relacionando os dois arquivos (voz e tela) de maneira a permitir a busca e recuperação conjunta dessas gravações.').
et_source_item('et_ocs_174_2022',106,'6.3.3').
et_source_location('et_ocs_174_2022',106,pages([29])).
et_specification('et_ocs_174_2022',106,'cloud_contact_center','documented_item','6.3.3. O sistema deve realizar a gravação de chamada simultaneamente com a gravação da tela do agente que estiver atendendo a chamada, relacionando os dois arquivos (voz e tela) de maneira a permitir a busca e recuperação conjunta dessas gravações.').
et_provenance('c174_2022_et_00106','et_ocs_174_2022',paragraphs([106])).
et_provenance_page('c174_2022_et_00106','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00106','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00107','ET 6.3.4','6.3.4. Devem ser disponibilizados perfis de acesso aos arquivos de gravações para somente escuta das gravações e perfis para escuta e download das gravações.').
clause_of('c174_2022_et_00107','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',107,'6.3.4. Devem ser disponibilizados perfis de acesso aos arquivos de gravações para somente escuta das gravações e perfis para escuta e download das gravações.').
et_source_item('et_ocs_174_2022',107,'6.3.4').
et_source_location('et_ocs_174_2022',107,pages([29])).
et_specification('et_ocs_174_2022',107,'cloud_contact_center','documented_item','6.3.4. Devem ser disponibilizados perfis de acesso aos arquivos de gravações para somente escuta das gravações e perfis para escuta e download das gravações.').
et_provenance('c174_2022_et_00107','et_ocs_174_2022',paragraphs([107])).
et_provenance_page('c174_2022_et_00107','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00107','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00108','ET 6.3.5','6.3.5. Estas gravações devem ficar armazenadas em formato de mídia padrão de mercado (mp3, mp4, ou wav) e formato de nome dos arquivos personalizável.').
clause_of('c174_2022_et_00108','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',108,'6.3.5. Estas gravações devem ficar armazenadas em formato de mídia padrão de mercado (mp3, mp4, ou wav) e formato de nome dos arquivos personalizável.').
et_source_item('et_ocs_174_2022',108,'6.3.5').
et_source_location('et_ocs_174_2022',108,pages([29])).
et_specification('et_ocs_174_2022',108,'cloud_contact_center','documented_item','6.3.5. Estas gravações devem ficar armazenadas em formato de mídia padrão de mercado (mp3, mp4, ou wav) e formato de nome dos arquivos personalizável.').
et_provenance('c174_2022_et_00108','et_ocs_174_2022',paragraphs([108])).
et_provenance_page('c174_2022_et_00108','et_ocs_174_2022',pages([29])).
et_clause_scope('c174_2022_et_00108','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00109','ET 6.3.6','6.3.6. Os arquivos das gravações devem ficar disponíveis para consulta através de ferramenta de busca própria da solução com interface web. A consulta das gravações deve permitir o uso dos seguintes filtros de busca: Usuário; Data; Hora; Número de Origem; Número de Destino; Grupo de Atendimento.').
clause_of('c174_2022_et_00109','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',109,'6.3.6. Os arquivos das gravações devem ficar disponíveis para consulta através de ferramenta de busca própria da solução com interface web. A consulta das gravações deve permitir o uso dos seguintes filtros de busca: Usuário; Data; Hora; Número de Origem; Número de Destino; Grupo de Atendimento.').
et_source_item('et_ocs_174_2022',109,'6.3.6').
et_source_location('et_ocs_174_2022',109,pages([30])).
et_specification('et_ocs_174_2022',109,'cloud_contact_center','documented_item','6.3.6. Os arquivos das gravações devem ficar disponíveis para consulta através de ferramenta de busca própria da solução com interface web. A consulta das gravações deve permitir o uso dos seguintes filtros de busca: Usuário; Data; Hora; Número de Origem; Número de Destino; Grupo de Atendimento.').
et_provenance('c174_2022_et_00109','et_ocs_174_2022',paragraphs([109])).
et_provenance_page('c174_2022_et_00109','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00109','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00110','ET 6.3.7','6.3.7. Deverá possuir player de áudio nativo na interface web com contador de tempo e controles para tocar, pausar, adiantar, retroceder, controle de volume e mudo.').
clause_of('c174_2022_et_00110','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',110,'6.3.7. Deverá possuir player de áudio nativo na interface web com contador de tempo e controles para tocar, pausar, adiantar, retroceder, controle de volume e mudo.').
et_source_item('et_ocs_174_2022',110,'6.3.7').
et_source_location('et_ocs_174_2022',110,pages([30])).
et_specification('et_ocs_174_2022',110,'cloud_contact_center','documented_item','6.3.7. Deverá possuir player de áudio nativo na interface web com contador de tempo e controles para tocar, pausar, adiantar, retroceder, controle de volume e mudo.').
et_provenance('c174_2022_et_00110','et_ocs_174_2022',paragraphs([110])).
et_provenance_page('c174_2022_et_00110','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00110','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00111','ET 6.3.8','6.3.8. O player deverá permitir navegar diretamente para um determinado ponto da gravação.').
clause_of('c174_2022_et_00111','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',111,'6.3.8. O player deverá permitir navegar diretamente para um determinado ponto da gravação.').
et_source_item('et_ocs_174_2022',111,'6.3.8').
et_source_location('et_ocs_174_2022',111,pages([30])).
et_specification('et_ocs_174_2022',111,'cloud_contact_center','documented_item','6.3.8. O player deverá permitir navegar diretamente para um determinado ponto da gravação.').
et_provenance('c174_2022_et_00111','et_ocs_174_2022',paragraphs([111])).
et_provenance_page('c174_2022_et_00111','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00111','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00112','ET 6.3.9','6.3.9. A CONTRATADA deve manter as gravações no seu ambiente em nuvem por pelo menos 3 (três) meses, permitindo ao BNDES o download desses arquivos para armazenamento no ambiente do BNDES após esse prazo.').
clause_of('c174_2022_et_00112','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',112,'6.3.9. A CONTRATADA deve manter as gravações no seu ambiente em nuvem por pelo menos 3 (três) meses, permitindo ao BNDES o download desses arquivos para armazenamento no ambiente do BNDES após esse prazo.').
et_source_item('et_ocs_174_2022',112,'6.3.9').
et_source_location('et_ocs_174_2022',112,pages([30])).
et_specification('et_ocs_174_2022',112,'cloud_contact_center','documented_item','6.3.9. A CONTRATADA deve manter as gravações no seu ambiente em nuvem por pelo menos 3 (três) meses, permitindo ao BNDES o download desses arquivos para armazenamento no ambiente do BNDES após esse prazo.').
et_provenance('c174_2022_et_00112','et_ocs_174_2022',paragraphs([112])).
et_provenance_page('c174_2022_et_00112','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00112','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00113','ET 6.4','6.4. Integração com sistemas do BNDES').
clause_of('c174_2022_et_00113','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',113,'6.4. Integração com sistemas do BNDES').
et_source_item('et_ocs_174_2022',113,'6.4').
et_source_location('et_ocs_174_2022',113,pages([30])).
et_specification('et_ocs_174_2022',113,'cloud_contact_center','documented_item','6.4. Integração com sistemas do BNDES').
et_provenance('c174_2022_et_00113','et_ocs_174_2022',paragraphs([113])).
et_provenance_page('c174_2022_et_00113','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00113','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00114','ET 6.4.1','6.4.1. A solução deve permitir a integração dos serviços da Central de Atendimento com sistemas internos ao BNDES (CRM, Banco de Dados, etc.).').
clause_of('c174_2022_et_00114','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',114,'6.4.1. A solução deve permitir a integração dos serviços da Central de Atendimento com sistemas internos ao BNDES (CRM, Banco de Dados, etc.).').
et_source_item('et_ocs_174_2022',114,'6.4.1').
et_source_location('et_ocs_174_2022',114,pages([30])).
et_specification('et_ocs_174_2022',114,'cloud_contact_center','documented_item','6.4.1. A solução deve permitir a integração dos serviços da Central de Atendimento com sistemas internos ao BNDES (CRM, Banco de Dados, etc.).').
et_provenance('c174_2022_et_00114','et_ocs_174_2022',paragraphs([114])).
et_provenance_page('c174_2022_et_00114','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00114','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00115','ET 6.4.2','6.4.2. Deve disponibilizar interface API (Application Programming Interface) para integração com softwares de terceiros.').
clause_of('c174_2022_et_00115','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',115,'6.4.2. Deve disponibilizar interface API (Application Programming Interface) para integração com softwares de terceiros.').
et_source_item('et_ocs_174_2022',115,'6.4.2').
et_source_location('et_ocs_174_2022',115,pages([30])).
et_specification('et_ocs_174_2022',115,'cloud_contact_center','documented_item','6.4.2. Deve disponibilizar interface API (Application Programming Interface) para integração com softwares de terceiros.').
et_provenance('c174_2022_et_00115','et_ocs_174_2022',paragraphs([115])).
et_provenance_page('c174_2022_et_00115','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00115','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00116','ET 6.4.3','6.4.3. Deve disponibilizar o Kit de desenvolvimento de Software (SDK) da solução, para permitir a integração com aplicativos existentes ou o desenvolvimento de aplicativos personalizados.').
clause_of('c174_2022_et_00116','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',116,'6.4.3. Deve disponibilizar o Kit de desenvolvimento de Software (SDK) da solução, para permitir a integração com aplicativos existentes ou o desenvolvimento de aplicativos personalizados.').
et_source_item('et_ocs_174_2022',116,'6.4.3').
et_source_location('et_ocs_174_2022',116,pages([30])).
et_specification('et_ocs_174_2022',116,'cloud_contact_center','documented_item','6.4.3. Deve disponibilizar o Kit de desenvolvimento de Software (SDK) da solução, para permitir a integração com aplicativos existentes ou o desenvolvimento de aplicativos personalizados.').
et_provenance('c174_2022_et_00116','et_ocs_174_2022',paragraphs([116])).
et_provenance_page('c174_2022_et_00116','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00116','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00117','ET 6.4.4','6.4.4. Deve suportar click-to-dial, permitindo a integração com aplicações web para realização de chamadas ativas por agentes da central de atendimento.').
clause_of('c174_2022_et_00117','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',117,'6.4.4. Deve suportar click-to-dial, permitindo a integração com aplicações web para realização de chamadas ativas por agentes da central de atendimento.').
et_source_item('et_ocs_174_2022',117,'6.4.4').
et_source_location('et_ocs_174_2022',117,pages([30])).
et_specification('et_ocs_174_2022',117,'cloud_contact_center','documented_item','6.4.4. Deve suportar click-to-dial, permitindo a integração com aplicações web para realização de chamadas ativas por agentes da central de atendimento.').
et_provenance('c174_2022_et_00117','et_ocs_174_2022',paragraphs([117])).
et_provenance_page('c174_2022_et_00117','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00117','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00118','ET 6.4.5','6.4.5. Deve possuir integração com aplicação de CRM Open Source (SuiteCRM®) utilizada pelo BNDES.').
clause_of('c174_2022_et_00118','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',118,'6.4.5. Deve possuir integração com aplicação de CRM Open Source (SuiteCRM®) utilizada pelo BNDES.').
et_source_item('et_ocs_174_2022',118,'6.4.5').
et_source_location('et_ocs_174_2022',118,pages([30])).
et_specification('et_ocs_174_2022',118,'cloud_contact_center','documented_item','6.4.5. Deve possuir integração com aplicação de CRM Open Source (SuiteCRM®) utilizada pelo BNDES.').
et_provenance('c174_2022_et_00118','et_ocs_174_2022',paragraphs([118])).
et_provenance_page('c174_2022_et_00118','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00118','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00119','ET 6.4.6','6.4.6. Deve possuir integração com os Bancos de Dados SQL e Oracle, existentes atualmente no BNDES.').
clause_of('c174_2022_et_00119','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',119,'6.4.6. Deve possuir integração com os Bancos de Dados SQL e Oracle, existentes atualmente no BNDES.').
et_source_item('et_ocs_174_2022',119,'6.4.6').
et_source_location('et_ocs_174_2022',119,pages([30])).
et_specification('et_ocs_174_2022',119,'cloud_contact_center','documented_item','6.4.6. Deve possuir integração com os Bancos de Dados SQL e Oracle, existentes atualmente no BNDES.').
et_provenance('c174_2022_et_00119','et_ocs_174_2022',paragraphs([119])).
et_provenance_page('c174_2022_et_00119','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00119','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00120','ET 6.4.7','6.4.7. Deve atender a, no mínimo, os seguintes requisitos:').
clause_of('c174_2022_et_00120','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',120,'6.4.7. Deve atender a, no mínimo, os seguintes requisitos:').
et_source_item('et_ocs_174_2022',120,'6.4.7').
et_source_location('et_ocs_174_2022',120,pages([30])).
et_specification('et_ocs_174_2022',120,'cloud_contact_center','documented_item','6.4.7. Deve atender a, no mínimo, os seguintes requisitos:').
et_provenance('c174_2022_et_00120','et_ocs_174_2022',paragraphs([120])).
et_provenance_page('c174_2022_et_00120','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00120','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00121','ET 6.4.7.1','6.4.7.1. A partir do número de telefone de origem e parâmetros digitados pelo cliente, possibilitar a busca de dados (internos ou externos à plataforma) para informar ao agente sobre o cliente.').
clause_of('c174_2022_et_00121','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',121,'6.4.7.1. A partir do número de telefone de origem e parâmetros digitados pelo cliente, possibilitar a busca de dados (internos ou externos à plataforma) para informar ao agente sobre o cliente.').
et_source_item('et_ocs_174_2022',121,'6.4.7.1').
et_source_location('et_ocs_174_2022',121,pages([30])).
et_specification('et_ocs_174_2022',121,'cloud_contact_center','documented_item','6.4.7.1. A partir do número de telefone de origem e parâmetros digitados pelo cliente, possibilitar a busca de dados (internos ou externos à plataforma) para informar ao agente sobre o cliente.').
et_provenance('c174_2022_et_00121','et_ocs_174_2022',paragraphs([121])).
et_provenance_page('c174_2022_et_00121','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00121','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00122','ET 6.4.7.2','6.4.7.2. Possibilitar ao cliente do BNDES, quando atendido pela URA, teclar dígitos para efetuar ações como reprodução de novas frases, tomadas de decisões e consultas em banco de dados.').
clause_of('c174_2022_et_00122','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',122,'6.4.7.2. Possibilitar ao cliente do BNDES, quando atendido pela URA, teclar dígitos para efetuar ações como reprodução de novas frases, tomadas de decisões e consultas em banco de dados.').
et_source_item('et_ocs_174_2022',122,'6.4.7.2').
et_source_location('et_ocs_174_2022',122,pages([30])).
et_specification('et_ocs_174_2022',122,'cloud_contact_center','documented_item','6.4.7.2. Possibilitar ao cliente do BNDES, quando atendido pela URA, teclar dígitos para efetuar ações como reprodução de novas frases, tomadas de decisões e consultas em banco de dados.').
et_provenance('c174_2022_et_00122','et_ocs_174_2022',paragraphs([122])).
et_provenance_page('c174_2022_et_00122','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00122','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00123','ET 6.4.7.3','6.4.7.3. Permitir o fornecimento do número de protocolo para todas as ligações atendidas pela URA, de forma integrada com o sistema do BNDES.').
clause_of('c174_2022_et_00123','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',123,'6.4.7.3. Permitir o fornecimento do número de protocolo para todas as ligações atendidas pela URA, de forma integrada com o sistema do BNDES.').
et_source_item('et_ocs_174_2022',123,'6.4.7.3').
et_source_location('et_ocs_174_2022',123,pages([30])).
et_specification('et_ocs_174_2022',123,'cloud_contact_center','documented_item','6.4.7.3. Permitir o fornecimento do número de protocolo para todas as ligações atendidas pela URA, de forma integrada com o sistema do BNDES.').
et_provenance('c174_2022_et_00123','et_ocs_174_2022',paragraphs([123])).
et_provenance_page('c174_2022_et_00123','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00123','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00124','ET 6.4.7.4','6.4.7.4. Possibilitar ao usuário reiterar ou reabrir, através da URA, uma solicitação mediante digitação do protocolo, registrada por meio do sistema do BNDES.').
clause_of('c174_2022_et_00124','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',124,'6.4.7.4. Possibilitar ao usuário reiterar ou reabrir, através da URA, uma solicitação mediante digitação do protocolo, registrada por meio do sistema do BNDES.').
et_source_item('et_ocs_174_2022',124,'6.4.7.4').
et_source_location('et_ocs_174_2022',124,pages([30])).
et_specification('et_ocs_174_2022',124,'cloud_contact_center','documented_item','6.4.7.4. Possibilitar ao usuário reiterar ou reabrir, através da URA, uma solicitação mediante digitação do protocolo, registrada por meio do sistema do BNDES.').
et_provenance('c174_2022_et_00124','et_ocs_174_2022',paragraphs([124])).
et_provenance_page('c174_2022_et_00124','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00124','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00125','ET 6.4.7.5','6.4.7.5. Permitir à URA compatibilidade e capacidade de interagir via TCP-IP Socket, Web Service e com banco de dados relacional através de consultas SQL.').
clause_of('c174_2022_et_00125','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',125,'6.4.7.5. Permitir à URA compatibilidade e capacidade de interagir via TCP-IP Socket, Web Service e com banco de dados relacional através de consultas SQL.').
et_source_item('et_ocs_174_2022',125,'6.4.7.5').
et_source_location('et_ocs_174_2022',125,pages([30])).
et_specification('et_ocs_174_2022',125,'cloud_contact_center','documented_item','6.4.7.5. Permitir à URA compatibilidade e capacidade de interagir via TCP-IP Socket, Web Service e com banco de dados relacional através de consultas SQL.').
et_provenance('c174_2022_et_00125','et_ocs_174_2022',paragraphs([125])).
et_provenance_page('c174_2022_et_00125','et_ocs_174_2022',pages([30])).
et_clause_scope('c174_2022_et_00125','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00126','ET 6.5','6.5. URA (Unidade de Resposta Audível):').
clause_of('c174_2022_et_00126','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',126,'6.5. URA (Unidade de Resposta Audível):').
et_source_item('et_ocs_174_2022',126,'6.5').
et_source_location('et_ocs_174_2022',126,pages([31])).
et_specification('et_ocs_174_2022',126,'cloud_contact_center','documented_item','6.5. URA (Unidade de Resposta Audível):').
et_provenance('c174_2022_et_00126','et_ocs_174_2022',paragraphs([126])).
et_provenance_page('c174_2022_et_00126','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00126','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00127','ET 6.5.1','6.5.1. Deve ser baseada em software e permitir a criação de atendimentos automáticos, divulgando informações aos clientes, sem a necessidade de intervenção humana. Também deverá apresentar editor em modo gráfico.').
clause_of('c174_2022_et_00127','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',127,'6.5.1. Deve ser baseada em software e permitir a criação de atendimentos automáticos, divulgando informações aos clientes, sem a necessidade de intervenção humana. Também deverá apresentar editor em modo gráfico.').
et_source_item('et_ocs_174_2022',127,'6.5.1').
et_source_location('et_ocs_174_2022',127,pages([31])).
et_specification('et_ocs_174_2022',127,'cloud_contact_center','documented_item','6.5.1. Deve ser baseada em software e permitir a criação de atendimentos automáticos, divulgando informações aos clientes, sem a necessidade de intervenção humana. Também deverá apresentar editor em modo gráfico.').
et_provenance('c174_2022_et_00127','et_ocs_174_2022',paragraphs([127])).
et_provenance_page('c174_2022_et_00127','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00127','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00128','ET 6.5.2','6.5.2. Deve possuir capacidade para atendimento digital de cada tronco SIP de entrada associado à Central de Atendimento, através de mensagens digitais gravadas, com o encaminhamento das ligações às filas de atendimento, conforme as seleções de menu e respostas realizadas pelos clientes.').
clause_of('c174_2022_et_00128','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',128,'6.5.2. Deve possuir capacidade para atendimento digital de cada tronco SIP de entrada associado à Central de Atendimento, através de mensagens digitais gravadas, com o encaminhamento das ligações às filas de atendimento, conforme as seleções de menu e respostas realizadas pelos clientes.').
et_source_item('et_ocs_174_2022',128,'6.5.2').
et_source_location('et_ocs_174_2022',128,pages([31])).
et_specification('et_ocs_174_2022',128,'cloud_contact_center','documented_item','6.5.2. Deve possuir capacidade para atendimento digital de cada tronco SIP de entrada associado à Central de Atendimento, através de mensagens digitais gravadas, com o encaminhamento das ligações às filas de atendimento, conforme as seleções de menu e respostas realizadas pelos clientes.').
et_provenance('c174_2022_et_00128','et_ocs_174_2022',paragraphs([128])).
et_provenance_page('c174_2022_et_00128','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00128','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00129','ET 6.5.3','6.5.3. Deve permitir que cada linha ou tronco telefônico seja atendido de forma totalmente independente um do outro, permitindo a execução simultânea de aplicações diferentes para cada um.').
clause_of('c174_2022_et_00129','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',129,'6.5.3. Deve permitir que cada linha ou tronco telefônico seja atendido de forma totalmente independente um do outro, permitindo a execução simultânea de aplicações diferentes para cada um.').
et_source_item('et_ocs_174_2022',129,'6.5.3').
et_source_location('et_ocs_174_2022',129,pages([31])).
et_specification('et_ocs_174_2022',129,'cloud_contact_center','documented_item','6.5.3. Deve permitir que cada linha ou tronco telefônico seja atendido de forma totalmente independente um do outro, permitindo a execução simultânea de aplicações diferentes para cada um.').
et_provenance('c174_2022_et_00129','et_ocs_174_2022',paragraphs([129])).
et_provenance_page('c174_2022_et_00129','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00129','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00130','ET 6.5.4','6.5.4. Deve possuir capacidade para reprodução de, no mínimo, 20 (vinte) tipos de gravações diferentes, com duração superior a 60 (sessenta) segundos cada gravação.').
clause_of('c174_2022_et_00130','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',130,'6.5.4. Deve possuir capacidade para reprodução de, no mínimo, 20 (vinte) tipos de gravações diferentes, com duração superior a 60 (sessenta) segundos cada gravação.').
et_source_item('et_ocs_174_2022',130,'6.5.4').
et_source_location('et_ocs_174_2022',130,pages([31])).
et_specification('et_ocs_174_2022',130,'cloud_contact_center','documented_item','6.5.4. Deve possuir capacidade para reprodução de, no mínimo, 20 (vinte) tipos de gravações diferentes, com duração superior a 60 (sessenta) segundos cada gravação.').
et_provenance('c174_2022_et_00130','et_ocs_174_2022',paragraphs([130])).
et_provenance_page('c174_2022_et_00130','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00130','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00131','ET 6.5.5','6.5.5. Deve armazenar mensagens digitalizadas em formato de alta qualidade, como ADPCM, PCM, WAV ou MP3.').
clause_of('c174_2022_et_00131','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',131,'6.5.5. Deve armazenar mensagens digitalizadas em formato de alta qualidade, como ADPCM, PCM, WAV ou MP3.').
et_source_item('et_ocs_174_2022',131,'6.5.5').
et_source_location('et_ocs_174_2022',131,pages([31])).
et_specification('et_ocs_174_2022',131,'cloud_contact_center','documented_item','6.5.5. Deve armazenar mensagens digitalizadas em formato de alta qualidade, como ADPCM, PCM, WAV ou MP3.').
et_provenance('c174_2022_et_00131','et_ocs_174_2022',paragraphs([131])).
et_provenance_page('c174_2022_et_00131','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00131','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00132','ET 6.5.6','6.5.6. Deve suportar mensagens de áudio de boas-vindas customizáveis: i. Deverá ser possível carregar estas mensagens pelo portal de administração; ii. Mensagens de boas-vindas devem ter opção de configuração para serem sempre aplicadas, mesmo quando há agentes disponíveis.').
clause_of('c174_2022_et_00132','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',132,'6.5.6. Deve suportar mensagens de áudio de boas-vindas customizáveis: i. Deverá ser possível carregar estas mensagens pelo portal de administração; ii. Mensagens de boas-vindas devem ter opção de configuração para serem sempre aplicadas, mesmo quando há agentes disponíveis.').
et_source_item('et_ocs_174_2022',132,'6.5.6').
et_source_location('et_ocs_174_2022',132,pages([31])).
et_specification('et_ocs_174_2022',132,'cloud_contact_center','documented_item','6.5.6. Deve suportar mensagens de áudio de boas-vindas customizáveis: i. Deverá ser possível carregar estas mensagens pelo portal de administração; ii. Mensagens de boas-vindas devem ter opção de configuração para serem sempre aplicadas, mesmo quando há agentes disponíveis.').
et_provenance('c174_2022_et_00132','et_ocs_174_2022',paragraphs([132])).
et_provenance_page('c174_2022_et_00132','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00132','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00133','ET 6.5.7','6.5.7. A solução deve ser capaz de iniciar a reprodução de mensagens gravadas aos usuários, sem intervenção humana, quando identificada uma condição como as abaixo: i. Quando todos os agentes estiverem ocupados; ii. Fora do horário de atendimento (estipulado pelo BNDES); iii. Qualquer outra situação definida pelo BNDES.').
clause_of('c174_2022_et_00133','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',133,'6.5.7. A solução deve ser capaz de iniciar a reprodução de mensagens gravadas aos usuários, sem intervenção humana, quando identificada uma condição como as abaixo: i. Quando todos os agentes estiverem ocupados; ii. Fora do horário de atendimento (estipulado pelo BNDES); iii. Qualquer outra situação definida pelo BNDES.').
et_source_item('et_ocs_174_2022',133,'6.5.7').
et_source_location('et_ocs_174_2022',133,pages([31])).
et_specification('et_ocs_174_2022',133,'cloud_contact_center','documented_item','6.5.7. A solução deve ser capaz de iniciar a reprodução de mensagens gravadas aos usuários, sem intervenção humana, quando identificada uma condição como as abaixo: i. Quando todos os agentes estiverem ocupados; ii. Fora do horário de atendimento (estipulado pelo BNDES); iii. Qualquer outra situação definida pelo BNDES.').
et_provenance('c174_2022_et_00133','et_ocs_174_2022',paragraphs([133])).
et_provenance_page('c174_2022_et_00133','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00133','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00134','ET 6.5.8','6.5.8. A URA deverá ter compatibilidade com banco de dados Oracle e SQL, bem como enviar e receber dados via rede utilizando acesso TCP/IP.').
clause_of('c174_2022_et_00134','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',134,'6.5.8. A URA deverá ter compatibilidade com banco de dados Oracle e SQL, bem como enviar e receber dados via rede utilizando acesso TCP/IP.').
et_source_item('et_ocs_174_2022',134,'6.5.8').
et_source_location('et_ocs_174_2022',134,pages([31])).
et_specification('et_ocs_174_2022',134,'cloud_contact_center','documented_item','6.5.8. A URA deverá ter compatibilidade com banco de dados Oracle e SQL, bem como enviar e receber dados via rede utilizando acesso TCP/IP.').
et_provenance('c174_2022_et_00134','et_ocs_174_2022',paragraphs([134])).
et_provenance_page('c174_2022_et_00134','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00134','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00135','ET 6.5.9','6.5.9. Através de interface gráfica (telas) um supervisor ou administrador do sistema poderá modificar a árvore de menus, ativar ou desativar opções, modificar horário de atendimento, marcar datas de feriado e/ou fins de semana. Tudo sem a necessidade de reinicializar ou parar o sistema da URA.').
clause_of('c174_2022_et_00135','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',135,'6.5.9. Através de interface gráfica (telas) um supervisor ou administrador do sistema poderá modificar a árvore de menus, ativar ou desativar opções, modificar horário de atendimento, marcar datas de feriado e/ou fins de semana. Tudo sem a necessidade de reinicializar ou parar o sistema da URA.').
et_source_item('et_ocs_174_2022',135,'6.5.9').
et_source_location('et_ocs_174_2022',135,pages([31])).
et_specification('et_ocs_174_2022',135,'cloud_contact_center','documented_item','6.5.9. Através de interface gráfica (telas) um supervisor ou administrador do sistema poderá modificar a árvore de menus, ativar ou desativar opções, modificar horário de atendimento, marcar datas de feriado e/ou fins de semana. Tudo sem a necessidade de reinicializar ou parar o sistema da URA.').
et_provenance('c174_2022_et_00135','et_ocs_174_2022',paragraphs([135])).
et_provenance_page('c174_2022_et_00135','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00135','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00136','ET 6.5.10','6.5.10. Deve possuir recurso para etapas de Desenvolvimento, Homologação e Produção da URA.').
clause_of('c174_2022_et_00136','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',136,'6.5.10. Deve possuir recurso para etapas de Desenvolvimento, Homologação e Produção da URA.').
et_source_item('et_ocs_174_2022',136,'6.5.10').
et_source_location('et_ocs_174_2022',136,pages([31])).
et_specification('et_ocs_174_2022',136,'cloud_contact_center','documented_item','6.5.10. Deve possuir recurso para etapas de Desenvolvimento, Homologação e Produção da URA.').
et_provenance('c174_2022_et_00136','et_ocs_174_2022',paragraphs([136])).
et_provenance_page('c174_2022_et_00136','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00136','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00137','ET 6.5.11','6.5.11. Deve ser possível visualizar e controlar a URA a partir de qualquer microcomputador com acesso à internet, após a devida autenticação do usuário no sistema.').
clause_of('c174_2022_et_00137','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',137,'6.5.11. Deve ser possível visualizar e controlar a URA a partir de qualquer microcomputador com acesso à internet, após a devida autenticação do usuário no sistema.').
et_source_item('et_ocs_174_2022',137,'6.5.11').
et_source_location('et_ocs_174_2022',137,pages([31])).
et_specification('et_ocs_174_2022',137,'cloud_contact_center','documented_item','6.5.11. Deve ser possível visualizar e controlar a URA a partir de qualquer microcomputador com acesso à internet, após a devida autenticação do usuário no sistema.').
et_provenance('c174_2022_et_00137','et_ocs_174_2022',paragraphs([137])).
et_provenance_page('c174_2022_et_00137','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00137','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00138','ET 6.5.12','6.5.12. A CONTRATADA deverá prestar, durante a vigência do contrato, atendimento técnico para customização e configuração das URAs, para substituição das mensagens de voz e alterações na árvore de menus, bem como, para ajustes nas integrações e consultas a aplicações e bancos de dados do BNDES, sem custos adicionais para o BNDES.').
clause_of('c174_2022_et_00138','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',138,'6.5.12. A CONTRATADA deverá prestar, durante a vigência do contrato, atendimento técnico para customização e configuração das URAs, para substituição das mensagens de voz e alterações na árvore de menus, bem como, para ajustes nas integrações e consultas a aplicações e bancos de dados do BNDES, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_174_2022',138,'6.5.12').
et_source_location('et_ocs_174_2022',138,pages([31])).
et_specification('et_ocs_174_2022',138,'cloud_contact_center','documented_item','6.5.12. A CONTRATADA deverá prestar, durante a vigência do contrato, atendimento técnico para customização e configuração das URAs, para substituição das mensagens de voz e alterações na árvore de menus, bem como, para ajustes nas integrações e consultas a aplicações e bancos de dados do BNDES, sem custos adicionais para o BNDES.').
et_provenance('c174_2022_et_00138','et_ocs_174_2022',paragraphs([138])).
et_provenance_page('c174_2022_et_00138','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00138','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00139','ET 6.5.13','6.5.13. O atendimento eletrônico das chamadas e envio de mensagens deve possuir total compatibilidade com o Distribuidor Automático de Chamadas (DAC). Deve ser dotado de recursos de reconhecimento de dígitos (DTMF), proveniente de qualquer aparelho de rede pública de telefonia.').
clause_of('c174_2022_et_00139','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',139,'6.5.13. O atendimento eletrônico das chamadas e envio de mensagens deve possuir total compatibilidade com o Distribuidor Automático de Chamadas (DAC). Deve ser dotado de recursos de reconhecimento de dígitos (DTMF), proveniente de qualquer aparelho de rede pública de telefonia.').
et_source_item('et_ocs_174_2022',139,'6.5.13').
et_source_location('et_ocs_174_2022',139,pages([31])).
et_specification('et_ocs_174_2022',139,'cloud_contact_center','documented_item','6.5.13. O atendimento eletrônico das chamadas e envio de mensagens deve possuir total compatibilidade com o Distribuidor Automático de Chamadas (DAC). Deve ser dotado de recursos de reconhecimento de dígitos (DTMF), proveniente de qualquer aparelho de rede pública de telefonia.').
et_provenance('c174_2022_et_00139','et_ocs_174_2022',paragraphs([139])).
et_provenance_page('c174_2022_et_00139','et_ocs_174_2022',pages([31])).
et_clause_scope('c174_2022_et_00139','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00140','ET 6.5.14','6.5.14. Deve permitir transferir chamadas entre aplicações na própria URA, para o atendimento humano, de volta do atendimento humano e da URA para qualquer rota externa ou ramal administrativo do BNDES.').
clause_of('c174_2022_et_00140','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',140,'6.5.14. Deve permitir transferir chamadas entre aplicações na própria URA, para o atendimento humano, de volta do atendimento humano e da URA para qualquer rota externa ou ramal administrativo do BNDES.').
et_source_item('et_ocs_174_2022',140,'6.5.14').
et_source_location('et_ocs_174_2022',140,pages([32])).
et_specification('et_ocs_174_2022',140,'cloud_contact_center','documented_item','6.5.14. Deve permitir transferir chamadas entre aplicações na própria URA, para o atendimento humano, de volta do atendimento humano e da URA para qualquer rota externa ou ramal administrativo do BNDES.').
et_provenance('c174_2022_et_00140','et_ocs_174_2022',paragraphs([140])).
et_provenance_page('c174_2022_et_00140','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00140','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00141','ET 6.5.15','6.5.15. Deve possuir característica “Cut Through”, ou seja, na condição do cliente teclar um dígito durante a verbalização da URA, fazer com que o prompt pare imediatamente e processe o passo seguinte, agilizando o processo e permitindo uma navegação mais objetiva através de menus e sub-menus.').
clause_of('c174_2022_et_00141','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',141,'6.5.15. Deve possuir característica “Cut Through”, ou seja, na condição do cliente teclar um dígito durante a verbalização da URA, fazer com que o prompt pare imediatamente e processe o passo seguinte, agilizando o processo e permitindo uma navegação mais objetiva através de menus e sub-menus.').
et_source_item('et_ocs_174_2022',141,'6.5.15').
et_source_location('et_ocs_174_2022',141,pages([32])).
et_specification('et_ocs_174_2022',141,'cloud_contact_center','documented_item','6.5.15. Deve possuir característica “Cut Through”, ou seja, na condição do cliente teclar um dígito durante a verbalização da URA, fazer com que o prompt pare imediatamente e processe o passo seguinte, agilizando o processo e permitindo uma navegação mais objetiva através de menus e sub-menus.').
et_provenance('c174_2022_et_00141','et_ocs_174_2022',paragraphs([141])).
et_provenance_page('c174_2022_et_00141','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00141','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00142','ET 6.5.16','6.5.16. Deve apresentar mensagens síncronas, ou seja, toda mensagem deve ser apresentada ao usuário a partir do seu início, com exceção da música para chamadas em espera ou estacionadas.').
clause_of('c174_2022_et_00142','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',142,'6.5.16. Deve apresentar mensagens síncronas, ou seja, toda mensagem deve ser apresentada ao usuário a partir do seu início, com exceção da música para chamadas em espera ou estacionadas.').
et_source_item('et_ocs_174_2022',142,'6.5.16').
et_source_location('et_ocs_174_2022',142,pages([32])).
et_specification('et_ocs_174_2022',142,'cloud_contact_center','documented_item','6.5.16. Deve apresentar mensagens síncronas, ou seja, toda mensagem deve ser apresentada ao usuário a partir do seu início, com exceção da música para chamadas em espera ou estacionadas.').
et_provenance('c174_2022_et_00142','et_ocs_174_2022',paragraphs([142])).
et_provenance_page('c174_2022_et_00142','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00142','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00143','ET 6.5.17','6.5.17. Deve dispor do recurso de “Force-play”, onde o cliente é obrigado a ouvir toda a mensagem até o seu final;').
clause_of('c174_2022_et_00143','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',143,'6.5.17. Deve dispor do recurso de “Force-play”, onde o cliente é obrigado a ouvir toda a mensagem até o seu final;').
et_source_item('et_ocs_174_2022',143,'6.5.17').
et_source_location('et_ocs_174_2022',143,pages([32])).
et_specification('et_ocs_174_2022',143,'cloud_contact_center','documented_item','6.5.17. Deve dispor do recurso de “Force-play”, onde o cliente é obrigado a ouvir toda a mensagem até o seu final;').
et_provenance('c174_2022_et_00143','et_ocs_174_2022',paragraphs([143])).
et_provenance_page('c174_2022_et_00143','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00143','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00144','ET 6.5.18','6.5.18. Deve possuir a função de Pesquisa de Satisfação, ativada a critério do BNDES, quando ao final de cada atendimento os usuários serão direcionados, automaticamente, sem intervenção do agente ou supervisor, para a qualificação do atendimento recebido. i. Deverá possuir ferramenta para criação de árvores para pesquisa de satisfação; ii. Deverá permitir a criação de mais de uma pesquisa de satisfação, sendo possível ter diferentes pesquisas para públicos diferentes; iii. Deve permitir criar e editar pesquisas de satisfação via URA com no mínimo três níveis de avaliação. iv. Todos os dados obtidos através da pesquisa de satisfação deverão ser acessados através de relatórios específicos.').
clause_of('c174_2022_et_00144','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',144,'6.5.18. Deve possuir a função de Pesquisa de Satisfação, ativada a critério do BNDES, quando ao final de cada atendimento os usuários serão direcionados, automaticamente, sem intervenção do agente ou supervisor, para a qualificação do atendimento recebido. i. Deverá possuir ferramenta para criação de árvores para pesquisa de satisfação; ii. Deverá permitir a criação de mais de uma pesquisa de satisfação, sendo possível ter diferentes pesquisas para públicos diferentes; iii. Deve permitir criar e editar pesquisas de satisfação via URA com no mínimo três níveis de avaliação. iv. Todos os dados obtidos através da pesquisa de satisfação deverão ser acessados através de relatórios específicos.').
et_source_item('et_ocs_174_2022',144,'6.5.18').
et_source_location('et_ocs_174_2022',144,pages([32])).
et_specification('et_ocs_174_2022',144,'cloud_contact_center','documented_item','6.5.18. Deve possuir a função de Pesquisa de Satisfação, ativada a critério do BNDES, quando ao final de cada atendimento os usuários serão direcionados, automaticamente, sem intervenção do agente ou supervisor, para a qualificação do atendimento recebido. i. Deverá possuir ferramenta para criação de árvores para pesquisa de satisfação; ii. Deverá permitir a criação de mais de uma pesquisa de satisfação, sendo possível ter diferentes pesquisas para públicos diferentes; iii. Deve permitir criar e editar pesquisas de satisfação via URA com no mínimo três níveis de avaliação. iv. Todos os dados obtidos através da pesquisa de satisfação deverão ser acessados através de relatórios específicos.').
et_provenance('c174_2022_et_00144','et_ocs_174_2022',paragraphs([144])).
et_provenance_page('c174_2022_et_00144','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00144','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00145','ET 6.6','6.6. DAC (Distribuidor Automático de Chamadas):').
clause_of('c174_2022_et_00145','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',145,'6.6. DAC (Distribuidor Automático de Chamadas):').
et_source_item('et_ocs_174_2022',145,'6.6').
et_source_location('et_ocs_174_2022',145,pages([32])).
et_specification('et_ocs_174_2022',145,'cloud_contact_center','documented_item','6.6. DAC (Distribuidor Automático de Chamadas):').
et_provenance('c174_2022_et_00145','et_ocs_174_2022',paragraphs([145])).
et_provenance_page('c174_2022_et_00145','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00145','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00146','ET 6.6.1','6.6.1. Distribuição de chamadas por escalas para os agentes, com relatórios de nível de serviço, por operação e por agente.').
clause_of('c174_2022_et_00146','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',146,'6.6.1. Distribuição de chamadas por escalas para os agentes, com relatórios de nível de serviço, por operação e por agente.').
et_source_item('et_ocs_174_2022',146,'6.6.1').
et_source_location('et_ocs_174_2022',146,pages([32])).
et_specification('et_ocs_174_2022',146,'cloud_contact_center','documented_item','6.6.1. Distribuição de chamadas por escalas para os agentes, com relatórios de nível de serviço, por operação e por agente.').
et_provenance('c174_2022_et_00146','et_ocs_174_2022',paragraphs([146])).
et_provenance_page('c174_2022_et_00146','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00146','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00147','ET 6.6.2','6.6.2. Deve receber as chamadas automaticamente e distribuí-las conforme critérios pré- estabelecidos pelo BNDES.').
clause_of('c174_2022_et_00147','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',147,'6.6.2. Deve receber as chamadas automaticamente e distribuí-las conforme critérios pré- estabelecidos pelo BNDES.').
et_source_item('et_ocs_174_2022',147,'6.6.2').
et_source_location('et_ocs_174_2022',147,pages([32])).
et_specification('et_ocs_174_2022',147,'cloud_contact_center','documented_item','6.6.2. Deve receber as chamadas automaticamente e distribuí-las conforme critérios pré- estabelecidos pelo BNDES.').
et_provenance('c174_2022_et_00147','et_ocs_174_2022',paragraphs([147])).
et_provenance_page('c174_2022_et_00147','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00147','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00148','ET 6.6.3','6.6.3. Deve implementar telemarketing ativo, realizando chamadas para lista de números cadastrados e encaminhando as chamadas atendidas para as respectivas filas de atendimento da central. Deve também registrar o resultado das chamadas, indicando se o número atendeu, estava ocupado ou foi desconectado.').
clause_of('c174_2022_et_00148','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',148,'6.6.3. Deve implementar telemarketing ativo, realizando chamadas para lista de números cadastrados e encaminhando as chamadas atendidas para as respectivas filas de atendimento da central. Deve também registrar o resultado das chamadas, indicando se o número atendeu, estava ocupado ou foi desconectado.').
et_source_item('et_ocs_174_2022',148,'6.6.3').
et_source_location('et_ocs_174_2022',148,pages([32])).
et_specification('et_ocs_174_2022',148,'cloud_contact_center','documented_item','6.6.3. Deve implementar telemarketing ativo, realizando chamadas para lista de números cadastrados e encaminhando as chamadas atendidas para as respectivas filas de atendimento da central. Deve também registrar o resultado das chamadas, indicando se o número atendeu, estava ocupado ou foi desconectado.').
et_provenance('c174_2022_et_00148','et_ocs_174_2022',paragraphs([148])).
et_provenance_page('c174_2022_et_00148','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00148','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00149','ET 6.6.4','6.6.4. O sistema também deve possuir capacidade para exportação de dados do DAC para arquivos em formato Excel ou similar (arquivos de extensão .xls, .xlsx, .csv ou compatíveis).').
clause_of('c174_2022_et_00149','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',149,'6.6.4. O sistema também deve possuir capacidade para exportação de dados do DAC para arquivos em formato Excel ou similar (arquivos de extensão .xls, .xlsx, .csv ou compatíveis).').
et_source_item('et_ocs_174_2022',149,'6.6.4').
et_source_location('et_ocs_174_2022',149,pages([32])).
et_specification('et_ocs_174_2022',149,'cloud_contact_center','documented_item','6.6.4. O sistema também deve possuir capacidade para exportação de dados do DAC para arquivos em formato Excel ou similar (arquivos de extensão .xls, .xlsx, .csv ou compatíveis).').
et_provenance('c174_2022_et_00149','et_ocs_174_2022',paragraphs([149])).
et_provenance_page('c174_2022_et_00149','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00149','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00150','ET 6.7','6.7. Filas de Atendimento:').
clause_of('c174_2022_et_00150','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',150,'6.7. Filas de Atendimento:').
et_source_item('et_ocs_174_2022',150,'6.7').
et_source_location('et_ocs_174_2022',150,pages([32])).
et_specification('et_ocs_174_2022',150,'cloud_contact_center','documented_item','6.7. Filas de Atendimento:').
et_provenance('c174_2022_et_00150','et_ocs_174_2022',paragraphs([150])).
et_provenance_page('c174_2022_et_00150','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00150','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00151','ET 6.7.1','6.7.1. Deve suportar os seguintes algoritmos de distribuição de chamadas: i. Agente com menor tempo de atendimento; ii. Agente com menor número de atendimentos; iii. Agente com maior tempo disponível; iv. Sequencial; v. Aleatório;').
clause_of('c174_2022_et_00151','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',151,'6.7.1. Deve suportar os seguintes algoritmos de distribuição de chamadas: i. Agente com menor tempo de atendimento; ii. Agente com menor número de atendimentos; iii. Agente com maior tempo disponível; iv. Sequencial; v. Aleatório;').
et_source_item('et_ocs_174_2022',151,'6.7.1').
et_source_location('et_ocs_174_2022',151,pages([32])).
et_specification('et_ocs_174_2022',151,'cloud_contact_center','documented_item','6.7.1. Deve suportar os seguintes algoritmos de distribuição de chamadas: i. Agente com menor tempo de atendimento; ii. Agente com menor número de atendimentos; iii. Agente com maior tempo disponível; iv. Sequencial; v. Aleatório;').
et_provenance('c174_2022_et_00151','et_ocs_174_2022',paragraphs([151])).
et_provenance_page('c174_2022_et_00151','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00151','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00152','ET 6.7.2','6.7.2. Deve suportar roteamento baseado em habilidades (skills), em que os agentes são associados a diferentes filas, com diferentes prioridades de distribuição;').
clause_of('c174_2022_et_00152','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',152,'6.7.2. Deve suportar roteamento baseado em habilidades (skills), em que os agentes são associados a diferentes filas, com diferentes prioridades de distribuição;').
et_source_item('et_ocs_174_2022',152,'6.7.2').
et_source_location('et_ocs_174_2022',152,pages([32])).
et_specification('et_ocs_174_2022',152,'cloud_contact_center','documented_item','6.7.2. Deve suportar roteamento baseado em habilidades (skills), em que os agentes são associados a diferentes filas, com diferentes prioridades de distribuição;').
et_provenance('c174_2022_et_00152','et_ocs_174_2022',paragraphs([152])).
et_provenance_page('c174_2022_et_00152','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00152','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00153','ET 6.7.3','6.7.3. Permitir a priorização de filas;').
clause_of('c174_2022_et_00153','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',153,'6.7.3. Permitir a priorização de filas;').
et_source_item('et_ocs_174_2022',153,'6.7.3').
et_source_location('et_ocs_174_2022',153,pages([32])).
et_specification('et_ocs_174_2022',153,'cloud_contact_center','documented_item','6.7.3. Permitir a priorização de filas;').
et_provenance('c174_2022_et_00153','et_ocs_174_2022',paragraphs([153])).
et_provenance_page('c174_2022_et_00153','et_ocs_174_2022',pages([32])).
et_clause_scope('c174_2022_et_00153','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00154','ET 6.7.4','6.7.4. Permitir a priorização de quais chamadas serão entregues para os agentes;').
clause_of('c174_2022_et_00154','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',154,'6.7.4. Permitir a priorização de quais chamadas serão entregues para os agentes;').
et_source_item('et_ocs_174_2022',154,'6.7.4').
et_source_location('et_ocs_174_2022',154,pages([33])).
et_specification('et_ocs_174_2022',154,'cloud_contact_center','documented_item','6.7.4. Permitir a priorização de quais chamadas serão entregues para os agentes;').
et_provenance('c174_2022_et_00154','et_ocs_174_2022',paragraphs([154])).
et_provenance_page('c174_2022_et_00154','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00154','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00155','ET 6.7.5','6.7.5. Permitir a repriorização de chamadas não atendidas que retornam para a fila;').
clause_of('c174_2022_et_00155','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',155,'6.7.5. Permitir a repriorização de chamadas não atendidas que retornam para a fila;').
et_source_item('et_ocs_174_2022',155,'6.7.5').
et_source_location('et_ocs_174_2022',155,pages([33])).
et_specification('et_ocs_174_2022',155,'cloud_contact_center','documented_item','6.7.5. Permitir a repriorização de chamadas não atendidas que retornam para a fila;').
et_provenance('c174_2022_et_00155','et_ocs_174_2022',paragraphs([155])).
et_provenance_page('c174_2022_et_00155','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00155','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00156','ET 6.7.6','6.7.6. Permitir opções de roteamento, quando o agente não atende a chamada;').
clause_of('c174_2022_et_00156','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',156,'6.7.6. Permitir opções de roteamento, quando o agente não atende a chamada;').
et_source_item('et_ocs_174_2022',156,'6.7.6').
et_source_location('et_ocs_174_2022',156,pages([33])).
et_specification('et_ocs_174_2022',156,'cloud_contact_center','documented_item','6.7.6. Permitir opções de roteamento, quando o agente não atende a chamada;').
et_provenance('c174_2022_et_00156','et_ocs_174_2022',paragraphs([156])).
et_provenance_page('c174_2022_et_00156','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00156','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00157','ET 6.7.7','6.7.7. Realizar transbordo para filas;').
clause_of('c174_2022_et_00157','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',157,'6.7.7. Realizar transbordo para filas;').
et_source_item('et_ocs_174_2022',157,'6.7.7').
et_source_location('et_ocs_174_2022',157,pages([33])).
et_specification('et_ocs_174_2022',157,'cloud_contact_center','documented_item','6.7.7. Realizar transbordo para filas;').
et_provenance('c174_2022_et_00157','et_ocs_174_2022',paragraphs([157])).
et_provenance_page('c174_2022_et_00157','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00157','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00158','ET 6.7.8','6.7.8. Permitir definição do tamanho máximo da fila;').
clause_of('c174_2022_et_00158','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',158,'6.7.8. Permitir definição do tamanho máximo da fila;').
et_source_item('et_ocs_174_2022',158,'6.7.8').
et_source_location('et_ocs_174_2022',158,pages([33])).
et_specification('et_ocs_174_2022',158,'cloud_contact_center','documented_item','6.7.8. Permitir definição do tamanho máximo da fila;').
et_provenance('c174_2022_et_00158','et_ocs_174_2022',paragraphs([158])).
et_provenance_page('c174_2022_et_00158','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00158','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00159','ET 6.7.9','6.7.9. Permitir definição do tempo máximo de espera na fila;').
clause_of('c174_2022_et_00159','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',159,'6.7.9. Permitir definição do tempo máximo de espera na fila;').
et_source_item('et_ocs_174_2022',159,'6.7.9').
et_source_location('et_ocs_174_2022',159,pages([33])).
et_specification('et_ocs_174_2022',159,'cloud_contact_center','documented_item','6.7.9. Permitir definição do tempo máximo de espera na fila;').
et_provenance('c174_2022_et_00159','et_ocs_174_2022',paragraphs([159])).
et_provenance_page('c174_2022_et_00159','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00159','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00160','ET 6.7.10','6.7.10. Configuração de tratamento para chamadas em fila, quando não há agentes disponíveis: sem tratamento, ocupado, transferência para um destino específico, fora do horário de serviço, aplicação de tom de controle de chamada ou aplicação de um anúncio;').
clause_of('c174_2022_et_00160','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',160,'6.7.10. Configuração de tratamento para chamadas em fila, quando não há agentes disponíveis: sem tratamento, ocupado, transferência para um destino específico, fora do horário de serviço, aplicação de tom de controle de chamada ou aplicação de um anúncio;').
et_source_item('et_ocs_174_2022',160,'6.7.10').
et_source_location('et_ocs_174_2022',160,pages([33])).
et_specification('et_ocs_174_2022',160,'cloud_contact_center','documented_item','6.7.10. Configuração de tratamento para chamadas em fila, quando não há agentes disponíveis: sem tratamento, ocupado, transferência para um destino específico, fora do horário de serviço, aplicação de tom de controle de chamada ou aplicação de um anúncio;').
et_provenance('c174_2022_et_00160','et_ocs_174_2022',paragraphs([160])).
et_provenance_page('c174_2022_et_00160','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00160','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00161','ET 6.7.11','6.7.11. Deve suportar a aplicação de mensagens de tempo de espera estimado;').
clause_of('c174_2022_et_00161','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',161,'6.7.11. Deve suportar a aplicação de mensagens de tempo de espera estimado;').
et_source_item('et_ocs_174_2022',161,'6.7.11').
et_source_location('et_ocs_174_2022',161,pages([33])).
et_specification('et_ocs_174_2022',161,'cloud_contact_center','documented_item','6.7.11. Deve suportar a aplicação de mensagens de tempo de espera estimado;').
et_provenance('c174_2022_et_00161','et_ocs_174_2022',paragraphs([161])).
et_provenance_page('c174_2022_et_00161','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00161','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00162','ET 6.7.12','6.7.12. Deve suportar música quando a parte é colocada em espera;').
clause_of('c174_2022_et_00162','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',162,'6.7.12. Deve suportar música quando a parte é colocada em espera;').
et_source_item('et_ocs_174_2022',162,'6.7.12').
et_source_location('et_ocs_174_2022',162,pages([33])).
et_specification('et_ocs_174_2022',162,'cloud_contact_center','documented_item','6.7.12. Deve suportar música quando a parte é colocada em espera;').
et_provenance('c174_2022_et_00162','et_ocs_174_2022',paragraphs([162])).
et_provenance_page('c174_2022_et_00162','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00162','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00163','ET 6.7.13','6.7.13. Deve suportar mensagens de conforto. Estas devem ser aplicadas periodicamente enquanto a chamada estiver na fila;').
clause_of('c174_2022_et_00163','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',163,'6.7.13. Deve suportar mensagens de conforto. Estas devem ser aplicadas periodicamente enquanto a chamada estiver na fila;').
et_source_item('et_ocs_174_2022',163,'6.7.13').
et_source_location('et_ocs_174_2022',163,pages([33])).
et_specification('et_ocs_174_2022',163,'cloud_contact_center','documented_item','6.7.13. Deve suportar mensagens de conforto. Estas devem ser aplicadas periodicamente enquanto a chamada estiver na fila;').
et_provenance('c174_2022_et_00163','et_ocs_174_2022',paragraphs([163])).
et_provenance_page('c174_2022_et_00163','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00163','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00164','ET 6.7.14','6.7.14. Deverá permitir que o agente possa transferir a chamada com um único clique;').
clause_of('c174_2022_et_00164','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',164,'6.7.14. Deverá permitir que o agente possa transferir a chamada com um único clique;').
et_source_item('et_ocs_174_2022',164,'6.7.14').
et_source_location('et_ocs_174_2022',164,pages([33])).
et_specification('et_ocs_174_2022',164,'cloud_contact_center','documented_item','6.7.14. Deverá permitir que o agente possa transferir a chamada com um único clique;').
et_provenance('c174_2022_et_00164','et_ocs_174_2022',paragraphs([164])).
et_provenance_page('c174_2022_et_00164','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00164','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00165','ET 6.7.15','6.7.15. Deverá permitir o gerenciamento das chamadas nas filas: atender chamada que está na fila, promover chamadas e transferir chamadas.').
clause_of('c174_2022_et_00165','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',165,'6.7.15. Deverá permitir o gerenciamento das chamadas nas filas: atender chamada que está na fila, promover chamadas e transferir chamadas.').
et_source_item('et_ocs_174_2022',165,'6.7.15').
et_source_location('et_ocs_174_2022',165,pages([33])).
et_specification('et_ocs_174_2022',165,'cloud_contact_center','documented_item','6.7.15. Deverá permitir o gerenciamento das chamadas nas filas: atender chamada que está na fila, promover chamadas e transferir chamadas.').
et_provenance('c174_2022_et_00165','et_ocs_174_2022',paragraphs([165])).
et_provenance_page('c174_2022_et_00165','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00165','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00166','ET 6.8','6.8. Do Gerenciamento da Central de Atendimento').
clause_of('c174_2022_et_00166','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',166,'6.8. Do Gerenciamento da Central de Atendimento').
et_source_item('et_ocs_174_2022',166,'6.8').
et_source_location('et_ocs_174_2022',166,pages([33])).
et_specification('et_ocs_174_2022',166,'cloud_contact_center','documented_item','6.8. Do Gerenciamento da Central de Atendimento').
et_provenance('c174_2022_et_00166','et_ocs_174_2022',paragraphs([166])).
et_provenance_page('c174_2022_et_00166','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00166','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00167','ET 6.8.1','6.8.1. O sistema deve apresentar supervisão online, em tempo real, com a visualização de status dos agentes e gerenciamento das filas de atendimento, demonstrando em tela, o tempo e motivo das pausas no atendimento, o status de cada fila de atendimento, a quantidade de chamadas em espera nas filas, a quantidade de agentes em fila, a quantidade de chamadas atendidas e abandonadas, e a criação de novas filas de atendimento.').
clause_of('c174_2022_et_00167','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',167,'6.8.1. O sistema deve apresentar supervisão online, em tempo real, com a visualização de status dos agentes e gerenciamento das filas de atendimento, demonstrando em tela, o tempo e motivo das pausas no atendimento, o status de cada fila de atendimento, a quantidade de chamadas em espera nas filas, a quantidade de agentes em fila, a quantidade de chamadas atendidas e abandonadas, e a criação de novas filas de atendimento.').
et_source_item('et_ocs_174_2022',167,'6.8.1').
et_source_location('et_ocs_174_2022',167,pages([33])).
et_specification('et_ocs_174_2022',167,'cloud_contact_center','documented_item','6.8.1. O sistema deve apresentar supervisão online, em tempo real, com a visualização de status dos agentes e gerenciamento das filas de atendimento, demonstrando em tela, o tempo e motivo das pausas no atendimento, o status de cada fila de atendimento, a quantidade de chamadas em espera nas filas, a quantidade de agentes em fila, a quantidade de chamadas atendidas e abandonadas, e a criação de novas filas de atendimento.').
et_provenance('c174_2022_et_00167','et_ocs_174_2022',paragraphs([167])).
et_provenance_page('c174_2022_et_00167','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00167','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00168','ET 6.8.2','6.8.2. Possuir um dashboard web que apresente, em tempo real, informações sobre as principais situações das filas e dos agentes, como: horário de login, horário de logout, as filas associadas a cada agente, status corrente, porcentagem do tempo que ficou disponível, tempo médio de atendimento, tempo médio de pós-atendimento, status de pausas, etc;').
clause_of('c174_2022_et_00168','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',168,'6.8.2. Possuir um dashboard web que apresente, em tempo real, informações sobre as principais situações das filas e dos agentes, como: horário de login, horário de logout, as filas associadas a cada agente, status corrente, porcentagem do tempo que ficou disponível, tempo médio de atendimento, tempo médio de pós-atendimento, status de pausas, etc;').
et_source_item('et_ocs_174_2022',168,'6.8.2').
et_source_location('et_ocs_174_2022',168,pages([33])).
et_specification('et_ocs_174_2022',168,'cloud_contact_center','documented_item','6.8.2. Possuir um dashboard web que apresente, em tempo real, informações sobre as principais situações das filas e dos agentes, como: horário de login, horário de logout, as filas associadas a cada agente, status corrente, porcentagem do tempo que ficou disponível, tempo médio de atendimento, tempo médio de pós-atendimento, status de pausas, etc;').
et_provenance('c174_2022_et_00168','et_ocs_174_2022',paragraphs([168])).
et_provenance_page('c174_2022_et_00168','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00168','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00169','ET 6.8.3','6.8.3. Permitir o gerenciamento dos agentes com a troca de status e monitoramento das chamadas dos agentes. O supervisor poderá escutar qualquer ligação em curso pelo agente no intuito de orientar, monitorar e supervisionar, antes, depois ou durante uma ligação. Este recurso deve permitir a supervisão através de escuta silenciosa e escuta com fala (conferência).').
clause_of('c174_2022_et_00169','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',169,'6.8.3. Permitir o gerenciamento dos agentes com a troca de status e monitoramento das chamadas dos agentes. O supervisor poderá escutar qualquer ligação em curso pelo agente no intuito de orientar, monitorar e supervisionar, antes, depois ou durante uma ligação. Este recurso deve permitir a supervisão através de escuta silenciosa e escuta com fala (conferência).').
et_source_item('et_ocs_174_2022',169,'6.8.3').
et_source_location('et_ocs_174_2022',169,pages([33])).
et_specification('et_ocs_174_2022',169,'cloud_contact_center','documented_item','6.8.3. Permitir o gerenciamento dos agentes com a troca de status e monitoramento das chamadas dos agentes. O supervisor poderá escutar qualquer ligação em curso pelo agente no intuito de orientar, monitorar e supervisionar, antes, depois ou durante uma ligação. Este recurso deve permitir a supervisão através de escuta silenciosa e escuta com fala (conferência).').
et_provenance('c174_2022_et_00169','et_ocs_174_2022',paragraphs([169])).
et_provenance_page('c174_2022_et_00169','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00169','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00170','ET 6.8.4','6.8.4. O sistema de gerenciamento será o software que os supervisores utilizarão em suas posições para monitorar os agentes, as características gerais do sistema de Contact Center (fila, abandonos...) e emitir relatórios. O sistema de gerenciamento deverá possuir as seguintes características: i. Rodar na plataforma Windows 10 ou ser operado via web; ii. Possuir interface gráfica e fácil leitura;').
clause_of('c174_2022_et_00170','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',170,'6.8.4. O sistema de gerenciamento será o software que os supervisores utilizarão em suas posições para monitorar os agentes, as características gerais do sistema de Contact Center (fila, abandonos...) e emitir relatórios. O sistema de gerenciamento deverá possuir as seguintes características: i. Rodar na plataforma Windows 10 ou ser operado via web; ii. Possuir interface gráfica e fácil leitura;').
et_source_item('et_ocs_174_2022',170,'6.8.4').
et_source_location('et_ocs_174_2022',170,pages([33])).
et_specification('et_ocs_174_2022',170,'cloud_contact_center','documented_item','6.8.4. O sistema de gerenciamento será o software que os supervisores utilizarão em suas posições para monitorar os agentes, as características gerais do sistema de Contact Center (fila, abandonos...) e emitir relatórios. O sistema de gerenciamento deverá possuir as seguintes características: i. Rodar na plataforma Windows 10 ou ser operado via web; ii. Possuir interface gráfica e fácil leitura;').
et_provenance('c174_2022_et_00170','et_ocs_174_2022',paragraphs([170])).
et_provenance_page('c174_2022_et_00170','et_ocs_174_2022',pages([33])).
et_clause_scope('c174_2022_et_00170','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00171','ET 6.8.4','iii. Possuir gráficos e dados em tempo real. Entende-se “Tempo real” o tempo de atualização de no máximo 3 segundos, não sendo admitido outro intervalo superior.').
clause_of('c174_2022_et_00171','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',171,'iii. Possuir gráficos e dados em tempo real. Entende-se “Tempo real” o tempo de atualização de no máximo 3 segundos, não sendo admitido outro intervalo superior.').
et_source_item('et_ocs_174_2022',171,'pagina_34').
et_source_location('et_ocs_174_2022',171,pages([34])).
et_specification('et_ocs_174_2022',171,'cloud_contact_center','documented_item','iii. Possuir gráficos e dados em tempo real. Entende-se “Tempo real” o tempo de atualização de no máximo 3 segundos, não sendo admitido outro intervalo superior.').
et_provenance('c174_2022_et_00171','et_ocs_174_2022',paragraphs([171])).
et_provenance_page('c174_2022_et_00171','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00171','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00172','ET 6.8.5','6.8.5. Os seguintes estados devem ser monitorados: i. Atendendo chamada externa; ii. Atendendo chamada interna; iii. Pausa; iv. Fazendo chamada.').
clause_of('c174_2022_et_00172','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',172,'6.8.5. Os seguintes estados devem ser monitorados: i. Atendendo chamada externa; ii. Atendendo chamada interna; iii. Pausa; iv. Fazendo chamada.').
et_source_item('et_ocs_174_2022',172,'6.8.5').
et_source_location('et_ocs_174_2022',172,pages([34])).
et_specification('et_ocs_174_2022',172,'cloud_contact_center','documented_item','6.8.5. Os seguintes estados devem ser monitorados: i. Atendendo chamada externa; ii. Atendendo chamada interna; iii. Pausa; iv. Fazendo chamada.').
et_provenance('c174_2022_et_00172','et_ocs_174_2022',paragraphs([172])).
et_provenance_page('c174_2022_et_00172','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00172','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00173','ET 6.8.6','6.8.6. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número do chamador;').
clause_of('c174_2022_et_00173','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',173,'6.8.6. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número do chamador;').
et_source_item('et_ocs_174_2022',173,'6.8.6').
et_source_location('et_ocs_174_2022',173,pages([34])).
et_specification('et_ocs_174_2022',173,'cloud_contact_center','documented_item','6.8.6. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número do chamador;').
et_provenance('c174_2022_et_00173','et_ocs_174_2022',paragraphs([173])).
et_provenance_page('c174_2022_et_00173','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00173','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00174','ET 6.8.7','6.8.7. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número de chamadas abandonadas bem como o número do chamador que abandonou;').
clause_of('c174_2022_et_00174','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',174,'6.8.7. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número de chamadas abandonadas bem como o número do chamador que abandonou;').
et_source_item('et_ocs_174_2022',174,'6.8.7').
et_source_location('et_ocs_174_2022',174,pages([34])).
et_specification('et_ocs_174_2022',174,'cloud_contact_center','documented_item','6.8.7. O sistema deverá disponibilizar na tela de tempo real e nos relatórios estatísticos o número de chamadas abandonadas bem como o número do chamador que abandonou;').
et_provenance('c174_2022_et_00174','et_ocs_174_2022',paragraphs([174])).
et_provenance_page('c174_2022_et_00174','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00174','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00175','ET 6.8.8','6.8.8. O sistema deverá mostrar, em tempo real, para os grupos de atendimento e para os agentes (onde se aplicarem os campos) os seguintes campos: i. Quantidade de chamadas em fila; ii. Quantidade de chamadas abandonadas; iii. Tempo da chamada há mais tempo na fila de espera; iv. Quantidade de chamadas; v. Estado dos agentes; vi. Tempo em que o agente se encontra neste estado; vii. Número do chamador; viii. Gráficos em tempo real; ix. Quantidade de Agentes em cada estado instantâneo; x. Quantidade de Agentes em cada estado sumarizado; xi. Quantidade chamada realizadas; xii. Grau de serviço dos grupos e do sistema.').
clause_of('c174_2022_et_00175','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',175,'6.8.8. O sistema deverá mostrar, em tempo real, para os grupos de atendimento e para os agentes (onde se aplicarem os campos) os seguintes campos: i. Quantidade de chamadas em fila; ii. Quantidade de chamadas abandonadas; iii. Tempo da chamada há mais tempo na fila de espera; iv. Quantidade de chamadas; v. Estado dos agentes; vi. Tempo em que o agente se encontra neste estado; vii. Número do chamador; viii. Gráficos em tempo real; ix. Quantidade de Agentes em cada estado instantâneo; x. Quantidade de Agentes em cada estado sumarizado; xi. Quantidade chamada realizadas; xii. Grau de serviço dos grupos e do sistema.').
et_source_item('et_ocs_174_2022',175,'6.8.8').
et_source_location('et_ocs_174_2022',175,pages([34])).
et_specification('et_ocs_174_2022',175,'cloud_contact_center','documented_item','6.8.8. O sistema deverá mostrar, em tempo real, para os grupos de atendimento e para os agentes (onde se aplicarem os campos) os seguintes campos: i. Quantidade de chamadas em fila; ii. Quantidade de chamadas abandonadas; iii. Tempo da chamada há mais tempo na fila de espera; iv. Quantidade de chamadas; v. Estado dos agentes; vi. Tempo em que o agente se encontra neste estado; vii. Número do chamador; viii. Gráficos em tempo real; ix. Quantidade de Agentes em cada estado instantâneo; x. Quantidade de Agentes em cada estado sumarizado; xi. Quantidade chamada realizadas; xii. Grau de serviço dos grupos e do sistema.').
et_provenance('c174_2022_et_00175','et_ocs_174_2022',paragraphs([175])).
et_provenance_page('c174_2022_et_00175','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00175','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00176','ET 6.8.9','6.8.9. O sistema deverá permitir ao(s) supervisor(s) as seguintes facilidades: i. Logoff de um agente; ii. Colocar o agente em pausa; iii. Iniciar monitoração sobre um agente; iv. Passar o sistema para o modo “Fora do horário de atendimento” v. Montar logicamente “times”, que são a aglutinação de vários grupos de atendimento e/ou de subgrupos de grupos de atendimento de forma a facilitar a monitoração dos supervisores e a emissão de relatórios.').
clause_of('c174_2022_et_00176','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',176,'6.8.9. O sistema deverá permitir ao(s) supervisor(s) as seguintes facilidades: i. Logoff de um agente; ii. Colocar o agente em pausa; iii. Iniciar monitoração sobre um agente; iv. Passar o sistema para o modo “Fora do horário de atendimento” v. Montar logicamente “times”, que são a aglutinação de vários grupos de atendimento e/ou de subgrupos de grupos de atendimento de forma a facilitar a monitoração dos supervisores e a emissão de relatórios.').
et_source_item('et_ocs_174_2022',176,'6.8.9').
et_source_location('et_ocs_174_2022',176,pages([34])).
et_specification('et_ocs_174_2022',176,'cloud_contact_center','documented_item','6.8.9. O sistema deverá permitir ao(s) supervisor(s) as seguintes facilidades: i. Logoff de um agente; ii. Colocar o agente em pausa; iii. Iniciar monitoração sobre um agente; iv. Passar o sistema para o modo “Fora do horário de atendimento” v. Montar logicamente “times”, que são a aglutinação de vários grupos de atendimento e/ou de subgrupos de grupos de atendimento de forma a facilitar a monitoração dos supervisores e a emissão de relatórios.').
et_provenance('c174_2022_et_00176','et_ocs_174_2022',paragraphs([176])).
et_provenance_page('c174_2022_et_00176','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00176','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00177','ET 6.8.10','6.8.10. O sistema deverá permitir o cadastramento dos “Códigos de Pausa” que são utilizados durante uma chamada para que sejam contabilizados e visualizados (nomes) nos relatórios estatísticos;').
clause_of('c174_2022_et_00177','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',177,'6.8.10. O sistema deverá permitir o cadastramento dos “Códigos de Pausa” que são utilizados durante uma chamada para que sejam contabilizados e visualizados (nomes) nos relatórios estatísticos;').
et_source_item('et_ocs_174_2022',177,'6.8.10').
et_source_location('et_ocs_174_2022',177,pages([34])).
et_specification('et_ocs_174_2022',177,'cloud_contact_center','documented_item','6.8.10. O sistema deverá permitir o cadastramento dos “Códigos de Pausa” que são utilizados durante uma chamada para que sejam contabilizados e visualizados (nomes) nos relatórios estatísticos;').
et_provenance('c174_2022_et_00177','et_ocs_174_2022',paragraphs([177])).
et_provenance_page('c174_2022_et_00177','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00177','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00178','ET 6.8.11','6.8.11. O sistema deverá permitir o cadastramento de, no mínimo, 10 (dez) tipos de pausas. Deverá ser possível a emissão de relatórios estatísticos destas pausas com seus nomes e quantidades;').
clause_of('c174_2022_et_00178','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',178,'6.8.11. O sistema deverá permitir o cadastramento de, no mínimo, 10 (dez) tipos de pausas. Deverá ser possível a emissão de relatórios estatísticos destas pausas com seus nomes e quantidades;').
et_source_item('et_ocs_174_2022',178,'6.8.11').
et_source_location('et_ocs_174_2022',178,pages([34])).
et_specification('et_ocs_174_2022',178,'cloud_contact_center','documented_item','6.8.11. O sistema deverá permitir o cadastramento de, no mínimo, 10 (dez) tipos de pausas. Deverá ser possível a emissão de relatórios estatísticos destas pausas com seus nomes e quantidades;').
et_provenance('c174_2022_et_00178','et_ocs_174_2022',paragraphs([178])).
et_provenance_page('c174_2022_et_00178','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00178','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00179','ET 6.8.12','6.8.12. Os relatórios devem ser emitidos de acordo com a necessidade do supervisor, podendo ser solicitados, no mínimo, os seguintes tipos de relatório: i. Taxa de abandono (perda) de ligações, ii. Medidas de desempenho dos agentes, iii. Chamadas atendidas e perdidas por período (5s, 10s, 20s, 30s e acima de 30s), iv. Nível de serviço,').
clause_of('c174_2022_et_00179','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',179,'6.8.12. Os relatórios devem ser emitidos de acordo com a necessidade do supervisor, podendo ser solicitados, no mínimo, os seguintes tipos de relatório: i. Taxa de abandono (perda) de ligações, ii. Medidas de desempenho dos agentes, iii. Chamadas atendidas e perdidas por período (5s, 10s, 20s, 30s e acima de 30s), iv. Nível de serviço,').
et_source_item('et_ocs_174_2022',179,'6.8.12').
et_source_location('et_ocs_174_2022',179,pages([34])).
et_specification('et_ocs_174_2022',179,'cloud_contact_center','documented_item','6.8.12. Os relatórios devem ser emitidos de acordo com a necessidade do supervisor, podendo ser solicitados, no mínimo, os seguintes tipos de relatório: i. Taxa de abandono (perda) de ligações, ii. Medidas de desempenho dos agentes, iii. Chamadas atendidas e perdidas por período (5s, 10s, 20s, 30s e acima de 30s), iv. Nível de serviço,').
et_provenance('c174_2022_et_00179','et_ocs_174_2022',paragraphs([179])).
et_provenance_page('c174_2022_et_00179','et_ocs_174_2022',pages([34])).
et_clause_scope('c174_2022_et_00179','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00180','ET 6.8.12','v. Tempo Médio de Atendimento (TMA) individual, vi. Tempo Médio de Atendimento (TMA) por grupo, vii. Tempo Médio de Atendimento (TMA) total, viii. Tempo Médio em Espera (TME), ix. Detalhamento das chamadas atendidas e perdidas.').
clause_of('c174_2022_et_00180','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',180,'v. Tempo Médio de Atendimento (TMA) individual, vi. Tempo Médio de Atendimento (TMA) por grupo, vii. Tempo Médio de Atendimento (TMA) total, viii. Tempo Médio em Espera (TME), ix. Detalhamento das chamadas atendidas e perdidas.').
et_source_item('et_ocs_174_2022',180,'pagina_35').
et_source_location('et_ocs_174_2022',180,pages([35])).
et_specification('et_ocs_174_2022',180,'cloud_contact_center','documented_item','v. Tempo Médio de Atendimento (TMA) individual, vi. Tempo Médio de Atendimento (TMA) por grupo, vii. Tempo Médio de Atendimento (TMA) total, viii. Tempo Médio em Espera (TME), ix. Detalhamento das chamadas atendidas e perdidas.').
et_provenance('c174_2022_et_00180','et_ocs_174_2022',paragraphs([180])).
et_provenance_page('c174_2022_et_00180','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00180','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00181','ET 6.8.13','6.8.13. Estes relatórios, quando não explícitos, devem ser emitidos entre parâmetros definidos por períodos de data e hora.').
clause_of('c174_2022_et_00181','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',181,'6.8.13. Estes relatórios, quando não explícitos, devem ser emitidos entre parâmetros definidos por períodos de data e hora.').
et_source_item('et_ocs_174_2022',181,'6.8.13').
et_source_location('et_ocs_174_2022',181,pages([35])).
et_specification('et_ocs_174_2022',181,'cloud_contact_center','documented_item','6.8.13. Estes relatórios, quando não explícitos, devem ser emitidos entre parâmetros definidos por períodos de data e hora.').
et_provenance('c174_2022_et_00181','et_ocs_174_2022',paragraphs([181])).
et_provenance_page('c174_2022_et_00181','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00181','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00182','ET 6.8.14','6.8.14. Sistema deverá permitir a emissão dos seguintes campos em relatórios para grupos de atendimento, temporizadores (timers) e subgrupos: i. Quantidade de chamadas; ii. Quantidade de chamadas atendidas; iii. Quantidade de chamadas abandonadas; iv. Tempo Médio de Espera; v. Maior Tempo de Espera; vi. Quantidade de Chamadas em Fila; vii. Tempo Médio de Fila; viii. Tempo Médio de Atendimento; ix. Quantidades e Tempos em cada Estado; x. Quantidade de Chamadas de Saída; xi. Tempo Médio de Chamadas de Saída; xii. Disponibilidade dos Agentes; xiii. Não disponibilidade dos Agentes; xiv. Quantidade e duração dos “Códigos de Pausa” xv. Produtividade dos Agentes; xvi. Grau de Serviço; xvii. Quantidade de chamadas atendidas, abandonadas, tempo médio de conversação, indisponibilidade dos agentes e tempo médio de espera.').
clause_of('c174_2022_et_00182','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',182,'6.8.14. Sistema deverá permitir a emissão dos seguintes campos em relatórios para grupos de atendimento, temporizadores (timers) e subgrupos: i. Quantidade de chamadas; ii. Quantidade de chamadas atendidas; iii. Quantidade de chamadas abandonadas; iv. Tempo Médio de Espera; v. Maior Tempo de Espera; vi. Quantidade de Chamadas em Fila; vii. Tempo Médio de Fila; viii. Tempo Médio de Atendimento; ix. Quantidades e Tempos em cada Estado; x. Quantidade de Chamadas de Saída; xi. Tempo Médio de Chamadas de Saída; xii. Disponibilidade dos Agentes; xiii. Não disponibilidade dos Agentes; xiv. Quantidade e duração dos “Códigos de Pausa” xv. Produtividade dos Agentes; xvi. Grau de Serviço; xvii. Quantidade de chamadas atendidas, abandonadas, tempo médio de conversação, indisponibilidade dos agentes e tempo médio de espera.').
et_source_item('et_ocs_174_2022',182,'6.8.14').
et_source_location('et_ocs_174_2022',182,pages([35])).
et_specification('et_ocs_174_2022',182,'cloud_contact_center','documented_item','6.8.14. Sistema deverá permitir a emissão dos seguintes campos em relatórios para grupos de atendimento, temporizadores (timers) e subgrupos: i. Quantidade de chamadas; ii. Quantidade de chamadas atendidas; iii. Quantidade de chamadas abandonadas; iv. Tempo Médio de Espera; v. Maior Tempo de Espera; vi. Quantidade de Chamadas em Fila; vii. Tempo Médio de Fila; viii. Tempo Médio de Atendimento; ix. Quantidades e Tempos em cada Estado; x. Quantidade de Chamadas de Saída; xi. Tempo Médio de Chamadas de Saída; xii. Disponibilidade dos Agentes; xiii. Não disponibilidade dos Agentes; xiv. Quantidade e duração dos “Códigos de Pausa” xv. Produtividade dos Agentes; xvi. Grau de Serviço; xvii. Quantidade de chamadas atendidas, abandonadas, tempo médio de conversação, indisponibilidade dos agentes e tempo médio de espera.').
et_provenance('c174_2022_et_00182','et_ocs_174_2022',paragraphs([182])).
et_provenance_page('c174_2022_et_00182','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00182','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00183','ET 6.8.15','6.8.15. O sistema deverá permitir a emissão dos seguintes campos em relatórios para Agentes: i. Quantidade de chamadas atendidas; ii. Quantidade de chamadas abandonadas no toque; iii. Quantidade, tempo e descrição das pausas; iv. Quantidade e tempo das pausas, por descrição; v. Disponibilidade do Agente; vi. Indisponibilidade do Agente; vii. Tempo Médio de Conversação; viii. Maior Tempo de Conversação; ix. Eventos passo-a-passo (log) das atividades do agente; x. Quantidade e tempo de chamadas de saída; xi. Agente x Chamador (ANI).').
clause_of('c174_2022_et_00183','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',183,'6.8.15. O sistema deverá permitir a emissão dos seguintes campos em relatórios para Agentes: i. Quantidade de chamadas atendidas; ii. Quantidade de chamadas abandonadas no toque; iii. Quantidade, tempo e descrição das pausas; iv. Quantidade e tempo das pausas, por descrição; v. Disponibilidade do Agente; vi. Indisponibilidade do Agente; vii. Tempo Médio de Conversação; viii. Maior Tempo de Conversação; ix. Eventos passo-a-passo (log) das atividades do agente; x. Quantidade e tempo de chamadas de saída; xi. Agente x Chamador (ANI).').
et_source_item('et_ocs_174_2022',183,'6.8.15').
et_source_location('et_ocs_174_2022',183,pages([35])).
et_specification('et_ocs_174_2022',183,'cloud_contact_center','documented_item','6.8.15. O sistema deverá permitir a emissão dos seguintes campos em relatórios para Agentes: i. Quantidade de chamadas atendidas; ii. Quantidade de chamadas abandonadas no toque; iii. Quantidade, tempo e descrição das pausas; iv. Quantidade e tempo das pausas, por descrição; v. Disponibilidade do Agente; vi. Indisponibilidade do Agente; vii. Tempo Médio de Conversação; viii. Maior Tempo de Conversação; ix. Eventos passo-a-passo (log) das atividades do agente; x. Quantidade e tempo de chamadas de saída; xi. Agente x Chamador (ANI).').
et_provenance('c174_2022_et_00183','et_ocs_174_2022',paragraphs([183])).
et_provenance_page('c174_2022_et_00183','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00183','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00184','ET 6.8.16','6.8.16. O sistema de gerenciamento deverá permitir, no mínimo, a emissão de relatórios estatísticos em formato html, xls e pdf;').
clause_of('c174_2022_et_00184','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',184,'6.8.16. O sistema de gerenciamento deverá permitir, no mínimo, a emissão de relatórios estatísticos em formato html, xls e pdf;').
et_source_item('et_ocs_174_2022',184,'6.8.16').
et_source_location('et_ocs_174_2022',184,pages([35])).
et_specification('et_ocs_174_2022',184,'cloud_contact_center','documented_item','6.8.16. O sistema de gerenciamento deverá permitir, no mínimo, a emissão de relatórios estatísticos em formato html, xls e pdf;').
et_provenance('c174_2022_et_00184','et_ocs_174_2022',paragraphs([184])).
et_provenance_page('c174_2022_et_00184','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00184','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00185','ET 6.8.17','6.8.17. O sistema de gerenciamento deverá permitir a criação de agendas para a emissão de relatórios, que devem ser enviados para um diretório padrão ou email cadastrado.').
clause_of('c174_2022_et_00185','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',185,'6.8.17. O sistema de gerenciamento deverá permitir a criação de agendas para a emissão de relatórios, que devem ser enviados para um diretório padrão ou email cadastrado.').
et_source_item('et_ocs_174_2022',185,'6.8.17').
et_source_location('et_ocs_174_2022',185,pages([35])).
et_specification('et_ocs_174_2022',185,'cloud_contact_center','documented_item','6.8.17. O sistema de gerenciamento deverá permitir a criação de agendas para a emissão de relatórios, que devem ser enviados para um diretório padrão ou email cadastrado.').
et_provenance('c174_2022_et_00185','et_ocs_174_2022',paragraphs([185])).
et_provenance_page('c174_2022_et_00185','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00185','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00186','ET 6.8.18','6.8.18. O sistema de gerenciamento deverá permitir que os supervisores utilizem ferramenta de “Chat” incluída no sistema para se comunicarem.').
clause_of('c174_2022_et_00186','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',186,'6.8.18. O sistema de gerenciamento deverá permitir que os supervisores utilizem ferramenta de “Chat” incluída no sistema para se comunicarem.').
et_source_item('et_ocs_174_2022',186,'6.8.18').
et_source_location('et_ocs_174_2022',186,pages([35])).
et_specification('et_ocs_174_2022',186,'cloud_contact_center','documented_item','6.8.18. O sistema de gerenciamento deverá permitir que os supervisores utilizem ferramenta de “Chat” incluída no sistema para se comunicarem.').
et_provenance('c174_2022_et_00186','et_ocs_174_2022',paragraphs([186])).
et_provenance_page('c174_2022_et_00186','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00186','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00187','ET 6.8.19','6.8.19. O sistema deverá estar protegido por níveis de perfis e senha que garantam que os supervisores somente poderão ver aquilo que lhes é permitido, inclusive para a emissão de relatórios. Estes perfis e senhas serão atribuídos a cada um dos').
clause_of('c174_2022_et_00187','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',187,'6.8.19. O sistema deverá estar protegido por níveis de perfis e senha que garantam que os supervisores somente poderão ver aquilo que lhes é permitido, inclusive para a emissão de relatórios. Estes perfis e senhas serão atribuídos a cada um dos').
et_source_item('et_ocs_174_2022',187,'6.8.19').
et_source_location('et_ocs_174_2022',187,pages([35])).
et_specification('et_ocs_174_2022',187,'cloud_contact_center','documented_item','6.8.19. O sistema deverá estar protegido por níveis de perfis e senha que garantam que os supervisores somente poderão ver aquilo que lhes é permitido, inclusive para a emissão de relatórios. Estes perfis e senhas serão atribuídos a cada um dos').
et_provenance('c174_2022_et_00187','et_ocs_174_2022',paragraphs([187])).
et_provenance_page('c174_2022_et_00187','et_ocs_174_2022',pages([35])).
et_clause_scope('c174_2022_et_00187','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00188','ET 6.8.19','supervisores pelo administrador do sistema que tem permissão para criar, alterar ou apagar qualquer senha ou perfil.').
clause_of('c174_2022_et_00188','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',188,'supervisores pelo administrador do sistema que tem permissão para criar, alterar ou apagar qualquer senha ou perfil.').
et_source_item('et_ocs_174_2022',188,'pagina_36').
et_source_location('et_ocs_174_2022',188,pages([36])).
et_specification('et_ocs_174_2022',188,'cloud_contact_center','documented_item','supervisores pelo administrador do sistema que tem permissão para criar, alterar ou apagar qualquer senha ou perfil.').
et_provenance('c174_2022_et_00188','et_ocs_174_2022',paragraphs([188])).
et_provenance_page('c174_2022_et_00188','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00188','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00189','ET 7','7. TREINAMENTO').
clause_of('c174_2022_et_00189','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',189,'7. TREINAMENTO').
et_source_item('et_ocs_174_2022',189,'7').
et_source_location('et_ocs_174_2022',189,pages([36])).
et_specification('et_ocs_174_2022',189,'cloud_contact_center','documented_item','7. TREINAMENTO').
et_provenance('c174_2022_et_00189','et_ocs_174_2022',paragraphs([189])).
et_provenance_page('c174_2022_et_00189','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00189','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00190','ET 7.1','7.1. A CONTRATADA deverá realizar treinamentos destinados tanto aos empregados do BNDES quanto à equipe de agentes e supervisores da central de atendimento, visando capacitá-los no gerenciamento e utilização da Solução Integrada de Central de Atendimento em Nuvem.').
clause_of('c174_2022_et_00190','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',190,'7.1. A CONTRATADA deverá realizar treinamentos destinados tanto aos empregados do BNDES quanto à equipe de agentes e supervisores da central de atendimento, visando capacitá-los no gerenciamento e utilização da Solução Integrada de Central de Atendimento em Nuvem.').
et_source_item('et_ocs_174_2022',190,'7.1').
et_source_location('et_ocs_174_2022',190,pages([36])).
et_specification('et_ocs_174_2022',190,'cloud_contact_center','documented_item','7.1. A CONTRATADA deverá realizar treinamentos destinados tanto aos empregados do BNDES quanto à equipe de agentes e supervisores da central de atendimento, visando capacitá-los no gerenciamento e utilização da Solução Integrada de Central de Atendimento em Nuvem.').
et_provenance('c174_2022_et_00190','et_ocs_174_2022',paragraphs([190])).
et_provenance_page('c174_2022_et_00190','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00190','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00191','ET 7.2','7.2. Ao final do treinamento, os usuários treinados devem estar aptos a administrar e usar as funcionalidades da solução e ter condições de atuarem como multiplicadores do conhecimento obtido, dando suporte aos demais usuários no uso dos recursos da Solução de Central de Atendimento em Nuvem.').
clause_of('c174_2022_et_00191','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',191,'7.2. Ao final do treinamento, os usuários treinados devem estar aptos a administrar e usar as funcionalidades da solução e ter condições de atuarem como multiplicadores do conhecimento obtido, dando suporte aos demais usuários no uso dos recursos da Solução de Central de Atendimento em Nuvem.').
et_source_item('et_ocs_174_2022',191,'7.2').
et_source_location('et_ocs_174_2022',191,pages([36])).
et_specification('et_ocs_174_2022',191,'cloud_contact_center','documented_item','7.2. Ao final do treinamento, os usuários treinados devem estar aptos a administrar e usar as funcionalidades da solução e ter condições de atuarem como multiplicadores do conhecimento obtido, dando suporte aos demais usuários no uso dos recursos da Solução de Central de Atendimento em Nuvem.').
et_provenance('c174_2022_et_00191','et_ocs_174_2022',paragraphs([191])).
et_provenance_page('c174_2022_et_00191','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00191','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00192','ET 7.3','7.3. Os treinamentos serão realizados no Edifício Sede do BNDES no Rio de Janeiro, ou de maneira remota, a critério do BNDES, em data e horário previamente definidos. A critério do BNDES, os treinamentos poderão ser realizados em laboratórios externos ou em outros locais apropriados, indicados pela CONTRATADA. As instalações e recursos audiovisuais serão providos pelo BNDES, caso o treinamento seja ministrado nas suas dependências.').
clause_of('c174_2022_et_00192','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',192,'7.3. Os treinamentos serão realizados no Edifício Sede do BNDES no Rio de Janeiro, ou de maneira remota, a critério do BNDES, em data e horário previamente definidos. A critério do BNDES, os treinamentos poderão ser realizados em laboratórios externos ou em outros locais apropriados, indicados pela CONTRATADA. As instalações e recursos audiovisuais serão providos pelo BNDES, caso o treinamento seja ministrado nas suas dependências.').
et_source_item('et_ocs_174_2022',192,'7.3').
et_source_location('et_ocs_174_2022',192,pages([36])).
et_specification('et_ocs_174_2022',192,'cloud_contact_center','documented_item','7.3. Os treinamentos serão realizados no Edifício Sede do BNDES no Rio de Janeiro, ou de maneira remota, a critério do BNDES, em data e horário previamente definidos. A critério do BNDES, os treinamentos poderão ser realizados em laboratórios externos ou em outros locais apropriados, indicados pela CONTRATADA. As instalações e recursos audiovisuais serão providos pelo BNDES, caso o treinamento seja ministrado nas suas dependências.').
et_provenance('c174_2022_et_00192','et_ocs_174_2022',paragraphs([192])).
et_provenance_page('c174_2022_et_00192','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00192','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00193','ET 7.4','7.4. Os treinamentos deverão ocorrer em horário comercial (9:00 às 18:00), a serem realizados em, no máximo, 04 (quatro) horas por dia, com uma carga horária mínima de 8h para cada turma.').
clause_of('c174_2022_et_00193','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',193,'7.4. Os treinamentos deverão ocorrer em horário comercial (9:00 às 18:00), a serem realizados em, no máximo, 04 (quatro) horas por dia, com uma carga horária mínima de 8h para cada turma.').
et_source_item('et_ocs_174_2022',193,'7.4').
et_source_location('et_ocs_174_2022',193,pages([36])).
et_specification('et_ocs_174_2022',193,'cloud_contact_center','documented_item','7.4. Os treinamentos deverão ocorrer em horário comercial (9:00 às 18:00), a serem realizados em, no máximo, 04 (quatro) horas por dia, com uma carga horária mínima de 8h para cada turma.').
et_provenance('c174_2022_et_00193','et_ocs_174_2022',paragraphs([193])).
et_provenance_page('c174_2022_et_00193','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00193','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00194','ET 7.5','7.5. O treinamento será dividido em 2 (duas) turmas, conforme abaixo:').
clause_of('c174_2022_et_00194','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',194,'7.5. O treinamento será dividido em 2 (duas) turmas, conforme abaixo:').
et_source_item('et_ocs_174_2022',194,'7.5').
et_source_location('et_ocs_174_2022',194,pages([36])).
et_specification('et_ocs_174_2022',194,'cloud_contact_center','documented_item','7.5. O treinamento será dividido em 2 (duas) turmas, conforme abaixo:').
et_provenance('c174_2022_et_00194','et_ocs_174_2022',paragraphs([194])).
et_provenance_page('c174_2022_et_00194','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00194','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00195','ET 7.6','7.6. Uma turma (até 10 pessoas) para os colaboradores do BNDES que serão os administradores e gestores internos da solução, cujo conteúdo deve abordar toda a solução e a infraestrutura do serviço prestado, seus componentes, subsistemas de tarifação, gravação e controle de qualidade, funcionalidades e os procedimentos de gestão e administração ao nível do BNDES;').
clause_of('c174_2022_et_00195','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',195,'7.6. Uma turma (até 10 pessoas) para os colaboradores do BNDES que serão os administradores e gestores internos da solução, cujo conteúdo deve abordar toda a solução e a infraestrutura do serviço prestado, seus componentes, subsistemas de tarifação, gravação e controle de qualidade, funcionalidades e os procedimentos de gestão e administração ao nível do BNDES;').
et_source_item('et_ocs_174_2022',195,'7.6').
et_source_location('et_ocs_174_2022',195,pages([36])).
et_specification('et_ocs_174_2022',195,'cloud_contact_center','documented_item','7.6. Uma turma (até 10 pessoas) para os colaboradores do BNDES que serão os administradores e gestores internos da solução, cujo conteúdo deve abordar toda a solução e a infraestrutura do serviço prestado, seus componentes, subsistemas de tarifação, gravação e controle de qualidade, funcionalidades e os procedimentos de gestão e administração ao nível do BNDES;').
et_provenance('c174_2022_et_00195','et_ocs_174_2022',paragraphs([195])).
et_provenance_page('c174_2022_et_00195','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00195','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00196','ET 7.7','7.7. Uma turma (até 20 pessoas) para a equipe de agentes e supervisores da central de atendimento, cujo conteúdo deve abordar as funcionalidades e a operação diária da central de atendimento;').
clause_of('c174_2022_et_00196','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',196,'7.7. Uma turma (até 20 pessoas) para a equipe de agentes e supervisores da central de atendimento, cujo conteúdo deve abordar as funcionalidades e a operação diária da central de atendimento;').
et_source_item('et_ocs_174_2022',196,'7.7').
et_source_location('et_ocs_174_2022',196,pages([36])).
et_specification('et_ocs_174_2022',196,'cloud_contact_center','documented_item','7.7. Uma turma (até 20 pessoas) para a equipe de agentes e supervisores da central de atendimento, cujo conteúdo deve abordar as funcionalidades e a operação diária da central de atendimento;').
et_provenance('c174_2022_et_00196','et_ocs_174_2022',paragraphs([196])).
et_provenance_page('c174_2022_et_00196','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00196','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00197','ET 7.8','7.8. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
clause_of('c174_2022_et_00197','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',197,'7.8. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
et_source_item('et_ocs_174_2022',197,'7.8').
et_source_location('et_ocs_174_2022',197,pages([36])).
et_specification('et_ocs_174_2022',197,'cloud_contact_center','documented_item','7.8. O treinamento deverá ser ministrado por instrutor(es) com comprovação documental de que possui(em) treinamento oficial da solução ofertada.').
et_provenance('c174_2022_et_00197','et_ocs_174_2022',paragraphs([197])).
et_provenance_page('c174_2022_et_00197','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00197','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00198','ET 7.9','7.9. O serviço de treinamento será avaliado em cada turma pelos seus participantes com base em uma nota de 0 a 10.').
clause_of('c174_2022_et_00198','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',198,'7.9. O serviço de treinamento será avaliado em cada turma pelos seus participantes com base em uma nota de 0 a 10.').
et_source_item('et_ocs_174_2022',198,'7.9').
et_source_location('et_ocs_174_2022',198,pages([36])).
et_specification('et_ocs_174_2022',198,'cloud_contact_center','documented_item','7.9. O serviço de treinamento será avaliado em cada turma pelos seus participantes com base em uma nota de 0 a 10.').
et_provenance('c174_2022_et_00198','et_ocs_174_2022',paragraphs([198])).
et_provenance_page('c174_2022_et_00198','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00198','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00199','ET 7.10','7.10. Caso a qualidade do treinamento em alguma turma seja considerada insatisfatória pela maioria simples dos alunos (média das avaliações inferior a 7), o BNDES poderá exigir que a respectiva turma seja refeita, sem ônus, no prazo máximo de até 10 dias úteis;').
clause_of('c174_2022_et_00199','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',199,'7.10. Caso a qualidade do treinamento em alguma turma seja considerada insatisfatória pela maioria simples dos alunos (média das avaliações inferior a 7), o BNDES poderá exigir que a respectiva turma seja refeita, sem ônus, no prazo máximo de até 10 dias úteis;').
et_source_item('et_ocs_174_2022',199,'7.10').
et_source_location('et_ocs_174_2022',199,pages([36])).
et_specification('et_ocs_174_2022',199,'cloud_contact_center','documented_item','7.10. Caso a qualidade do treinamento em alguma turma seja considerada insatisfatória pela maioria simples dos alunos (média das avaliações inferior a 7), o BNDES poderá exigir que a respectiva turma seja refeita, sem ônus, no prazo máximo de até 10 dias úteis;').
et_provenance('c174_2022_et_00199','et_ocs_174_2022',paragraphs([199])).
et_provenance_page('c174_2022_et_00199','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00199','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00200','ET 7.11','7.11. Na ocorrência mencionada no subitem anterior, o BNDES poderá exigir que o novo treinamento seja ministrado por outro(s) instrutor(es);').
clause_of('c174_2022_et_00200','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',200,'7.11. Na ocorrência mencionada no subitem anterior, o BNDES poderá exigir que o novo treinamento seja ministrado por outro(s) instrutor(es);').
et_source_item('et_ocs_174_2022',200,'7.11').
et_source_location('et_ocs_174_2022',200,pages([36])).
et_specification('et_ocs_174_2022',200,'cloud_contact_center','documented_item','7.11. Na ocorrência mencionada no subitem anterior, o BNDES poderá exigir que o novo treinamento seja ministrado por outro(s) instrutor(es);').
et_provenance('c174_2022_et_00200','et_ocs_174_2022',paragraphs([200])).
et_provenance_page('c174_2022_et_00200','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00200','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00201','ET 7.12','7.12. Enquanto o treinamento for considerado insatisfatório, conforme parâmetros de avaliação estabelecidos anteriormente, o BNDES poderá suspender o pagamento relativo ao valor da turma até que o treinamento seja refeito e o resultado seja considerado satisfatório pelos participantes.').
clause_of('c174_2022_et_00201','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',201,'7.12. Enquanto o treinamento for considerado insatisfatório, conforme parâmetros de avaliação estabelecidos anteriormente, o BNDES poderá suspender o pagamento relativo ao valor da turma até que o treinamento seja refeito e o resultado seja considerado satisfatório pelos participantes.').
et_source_item('et_ocs_174_2022',201,'7.12').
et_source_location('et_ocs_174_2022',201,pages([36])).
et_specification('et_ocs_174_2022',201,'cloud_contact_center','documented_item','7.12. Enquanto o treinamento for considerado insatisfatório, conforme parâmetros de avaliação estabelecidos anteriormente, o BNDES poderá suspender o pagamento relativo ao valor da turma até que o treinamento seja refeito e o resultado seja considerado satisfatório pelos participantes.').
et_provenance('c174_2022_et_00201','et_ocs_174_2022',paragraphs([201])).
et_provenance_page('c174_2022_et_00201','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00201','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00202','ET 7.13','7.13. Como parte do serviço de treinamento, a CONTRATADA deve elaborar e fornecer ao BNDES, em formato digital editável, os seguintes guias de usuário:').
clause_of('c174_2022_et_00202','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',202,'7.13. Como parte do serviço de treinamento, a CONTRATADA deve elaborar e fornecer ao BNDES, em formato digital editável, os seguintes guias de usuário:').
et_source_item('et_ocs_174_2022',202,'7.13').
et_source_location('et_ocs_174_2022',202,pages([36])).
et_specification('et_ocs_174_2022',202,'cloud_contact_center','documented_item','7.13. Como parte do serviço de treinamento, a CONTRATADA deve elaborar e fornecer ao BNDES, em formato digital editável, os seguintes guias de usuário:').
et_provenance('c174_2022_et_00202','et_ocs_174_2022',paragraphs([202])).
et_provenance_page('c174_2022_et_00202','et_ocs_174_2022',pages([36])).
et_clause_scope('c174_2022_et_00202','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00203','ET 7.14','7.14. Guia do Usuário Gestor do Serviço, explicando os procedimentos de administração, controle e monitoração da qualidade do serviço, extração de relatórios gerenciais, etc;').
clause_of('c174_2022_et_00203','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',203,'7.14. Guia do Usuário Gestor do Serviço, explicando os procedimentos de administração, controle e monitoração da qualidade do serviço, extração de relatórios gerenciais, etc;').
et_source_item('et_ocs_174_2022',203,'7.14').
et_source_location('et_ocs_174_2022',203,pages([37])).
et_specification('et_ocs_174_2022',203,'cloud_contact_center','documented_item','7.14. Guia do Usuário Gestor do Serviço, explicando os procedimentos de administração, controle e monitoração da qualidade do serviço, extração de relatórios gerenciais, etc;').
et_provenance('c174_2022_et_00203','et_ocs_174_2022',paragraphs([203])).
et_provenance_page('c174_2022_et_00203','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00203','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00204','ET 7.15','7.15. Guia do Usuário Agente da Central de Atendimento, explicando os procedimentos diários de login, logout, atendimento, filas e etc;').
clause_of('c174_2022_et_00204','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',204,'7.15. Guia do Usuário Agente da Central de Atendimento, explicando os procedimentos diários de login, logout, atendimento, filas e etc;').
et_source_item('et_ocs_174_2022',204,'7.15').
et_source_location('et_ocs_174_2022',204,pages([37])).
et_specification('et_ocs_174_2022',204,'cloud_contact_center','documented_item','7.15. Guia do Usuário Agente da Central de Atendimento, explicando os procedimentos diários de login, logout, atendimento, filas e etc;').
et_provenance('c174_2022_et_00204','et_ocs_174_2022',paragraphs([204])).
et_provenance_page('c174_2022_et_00204','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00204','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00205','ET 7.16','7.16. Guia do Usuário Supervisor da Central de Atendimento, explicando os procedimentos de gestão dos agentes, das filas de atendimento, relatórios e etc;').
clause_of('c174_2022_et_00205','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',205,'7.16. Guia do Usuário Supervisor da Central de Atendimento, explicando os procedimentos de gestão dos agentes, das filas de atendimento, relatórios e etc;').
et_source_item('et_ocs_174_2022',205,'7.16').
et_source_location('et_ocs_174_2022',205,pages([37])).
et_specification('et_ocs_174_2022',205,'cloud_contact_center','documented_item','7.16. Guia do Usuário Supervisor da Central de Atendimento, explicando os procedimentos de gestão dos agentes, das filas de atendimento, relatórios e etc;').
et_provenance('c174_2022_et_00205','et_ocs_174_2022',paragraphs([205])).
et_provenance_page('c174_2022_et_00205','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00205','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00206','ET 7.17','7.17. Todo o material de treinamento entregue, disponibilizado e utilizado pela Contratada para a execução dos serviços de treinamento, incluindo o material de apoio, como apresentações, apostilas, manuais, vídeos de demonstração, dentre outros correlatos, serão concedidos com direito de uso e de reprodução ao BNDES, de forma irrestrita, para sua aplicação e uso em treinamentos internos futuros para funcionários do BNDES.').
clause_of('c174_2022_et_00206','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',206,'7.17. Todo o material de treinamento entregue, disponibilizado e utilizado pela Contratada para a execução dos serviços de treinamento, incluindo o material de apoio, como apresentações, apostilas, manuais, vídeos de demonstração, dentre outros correlatos, serão concedidos com direito de uso e de reprodução ao BNDES, de forma irrestrita, para sua aplicação e uso em treinamentos internos futuros para funcionários do BNDES.').
et_source_item('et_ocs_174_2022',206,'7.17').
et_source_location('et_ocs_174_2022',206,pages([37])).
et_specification('et_ocs_174_2022',206,'cloud_contact_center','documented_item','7.17. Todo o material de treinamento entregue, disponibilizado e utilizado pela Contratada para a execução dos serviços de treinamento, incluindo o material de apoio, como apresentações, apostilas, manuais, vídeos de demonstração, dentre outros correlatos, serão concedidos com direito de uso e de reprodução ao BNDES, de forma irrestrita, para sua aplicação e uso em treinamentos internos futuros para funcionários do BNDES.').
et_provenance('c174_2022_et_00206','et_ocs_174_2022',paragraphs([206])).
et_provenance_page('c174_2022_et_00206','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00206','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00207','ET 7.18','7.18. É permitido à CONTRATADA subcontratar o serviço de treinamento.').
clause_of('c174_2022_et_00207','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',207,'7.18. É permitido à CONTRATADA subcontratar o serviço de treinamento.').
et_source_item('et_ocs_174_2022',207,'7.18').
et_source_location('et_ocs_174_2022',207,pages([37])).
et_specification('et_ocs_174_2022',207,'cloud_contact_center','documented_item','7.18. É permitido à CONTRATADA subcontratar o serviço de treinamento.').
et_provenance('c174_2022_et_00207','et_ocs_174_2022',paragraphs([207])).
et_provenance_page('c174_2022_et_00207','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00207','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00208','ET 7.19','7.19. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
clause_of('c174_2022_et_00208','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',208,'7.19. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
et_source_item('et_ocs_174_2022',208,'7.19').
et_source_location('et_ocs_174_2022',208,pages([37])).
et_specification('et_ocs_174_2022',208,'cloud_contact_center','documented_item','7.19. Em caso de subcontratação do serviço de treinamento, o CONTRATADO deverá apresentar declaração, no momento em que o serviço de treinamento for demandado, firmada por seu Representante Legal, informando que haverá subcontratação, contendo nome, CNPJ, endereço e telefone da(s) empresa(s) subcontratada(s) e a parte do serviço que lhe cabe; detalhamento dos serviços a serem subcontratados; e valor total da subcontratação, observado o valor máximo deste serviço.').
et_provenance('c174_2022_et_00208','et_ocs_174_2022',paragraphs([208])).
et_provenance_page('c174_2022_et_00208','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00208','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00209','ET 8','8. IMPLANTAÇÃO DOS SERVIÇOS').
clause_of('c174_2022_et_00209','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',209,'8. IMPLANTAÇÃO DOS SERVIÇOS').
et_source_item('et_ocs_174_2022',209,'8').
et_source_location('et_ocs_174_2022',209,pages([37])).
et_specification('et_ocs_174_2022',209,'cloud_contact_center','documented_item','8. IMPLANTAÇÃO DOS SERVIÇOS').
et_provenance('c174_2022_et_00209','et_ocs_174_2022',paragraphs([209])).
et_provenance_page('c174_2022_et_00209','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00209','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00210','ET 8.1','8.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação do serviço em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; esta operação engloba, entre outras atividades: configuração das conexões de rede solicitadas; instalações e atualizações de softwares recomendadas; realização de testes operacionais; elaboração de levantamentos de informações da infraestrutura de telefonia do BNDES para configurações na nova plataforma em nuvem, etc.').
clause_of('c174_2022_et_00210','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',210,'8.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação do serviço em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; esta operação engloba, entre outras atividades: configuração das conexões de rede solicitadas; instalações e atualizações de softwares recomendadas; realização de testes operacionais; elaboração de levantamentos de informações da infraestrutura de telefonia do BNDES para configurações na nova plataforma em nuvem, etc.').
et_source_item('et_ocs_174_2022',210,'8.1').
et_source_location('et_ocs_174_2022',210,pages([37])).
et_specification('et_ocs_174_2022',210,'cloud_contact_center','documented_item','8.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação do serviço em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES; esta operação engloba, entre outras atividades: configuração das conexões de rede solicitadas; instalações e atualizações de softwares recomendadas; realização de testes operacionais; elaboração de levantamentos de informações da infraestrutura de telefonia do BNDES para configurações na nova plataforma em nuvem, etc.').
et_provenance('c174_2022_et_00210','et_ocs_174_2022',paragraphs([210])).
et_provenance_page('c174_2022_et_00210','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00210','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00211','ET 8.2','8.2. A Contratada deverá se reunir com a equipe técnica do BNDES e elaborar Plano de Instalação, contendo detalhamento das etapas, modelos, arquiteturas, funcionalidades e configurações envolvidas na implantação do sistema.').
clause_of('c174_2022_et_00211','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',211,'8.2. A Contratada deverá se reunir com a equipe técnica do BNDES e elaborar Plano de Instalação, contendo detalhamento das etapas, modelos, arquiteturas, funcionalidades e configurações envolvidas na implantação do sistema.').
et_source_item('et_ocs_174_2022',211,'8.2').
et_source_location('et_ocs_174_2022',211,pages([37])).
et_specification('et_ocs_174_2022',211,'cloud_contact_center','documented_item','8.2. A Contratada deverá se reunir com a equipe técnica do BNDES e elaborar Plano de Instalação, contendo detalhamento das etapas, modelos, arquiteturas, funcionalidades e configurações envolvidas na implantação do sistema.').
et_provenance('c174_2022_et_00211','et_ocs_174_2022',paragraphs([211])).
et_provenance_page('c174_2022_et_00211','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00211','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00212','ET 8.3','8.3. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes. Etapa 1: Instalação Primária').
clause_of('c174_2022_et_00212','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',212,'8.3. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes. Etapa 1: Instalação Primária').
et_source_item('et_ocs_174_2022',212,'8.3').
et_source_location('et_ocs_174_2022',212,pages([37])).
et_specification('et_ocs_174_2022',212,'cloud_contact_center','documented_item','8.3. A Implantação da solução contratada deverá seguir todos os procedimentos internos do BNDES, incluindo os processos de registro de mudanças, liberações e tratamento de incidentes. Etapa 1: Instalação Primária').
et_provenance('c174_2022_et_00212','et_ocs_174_2022',paragraphs([212])).
et_provenance_page('c174_2022_et_00212','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00212','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00213','ET 8.4','8.4. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Instalação Primária:').
clause_of('c174_2022_et_00213','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',213,'8.4. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Instalação Primária:').
et_source_item('et_ocs_174_2022',213,'8.4').
et_source_location('et_ocs_174_2022',213,pages([37])).
et_specification('et_ocs_174_2022',213,'cloud_contact_center','documented_item','8.4. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Instalação Primária:').
et_provenance('c174_2022_et_00213','et_ocs_174_2022',paragraphs([213])).
et_provenance_page('c174_2022_et_00213','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00213','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00214','ET 8.5','8.5. Configurar:').
clause_of('c174_2022_et_00214','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',214,'8.5. Configurar:').
et_source_item('et_ocs_174_2022',214,'8.5').
et_source_location('et_ocs_174_2022',214,pages([37])).
et_specification('et_ocs_174_2022',214,'cloud_contact_center','documented_item','8.5. Configurar:').
et_provenance('c174_2022_et_00214','et_ocs_174_2022',paragraphs([214])).
et_provenance_page('c174_2022_et_00214','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00214','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00215','ET 8.5.1','8.5.1. os entroncamentos com STFC do 0800 e com a central de telefonia do BNDES, ambas na nuvem; 8.5.2.o registro dos agentes e supervisores no sistema; 8.5.3.os planos de discagem e do roteamento conforme os critérios de seleção definidos no projeto;').
clause_of('c174_2022_et_00215','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',215,'8.5.1. os entroncamentos com STFC do 0800 e com a central de telefonia do BNDES, ambas na nuvem; 8.5.2.o registro dos agentes e supervisores no sistema; 8.5.3.os planos de discagem e do roteamento conforme os critérios de seleção definidos no projeto;').
et_source_item('et_ocs_174_2022',215,'8.5.1').
et_source_location('et_ocs_174_2022',215,pages([37])).
et_specification('et_ocs_174_2022',215,'cloud_contact_center','documented_item','8.5.1. os entroncamentos com STFC do 0800 e com a central de telefonia do BNDES, ambas na nuvem; 8.5.2.o registro dos agentes e supervisores no sistema; 8.5.3.os planos de discagem e do roteamento conforme os critérios de seleção definidos no projeto;').
et_provenance('c174_2022_et_00215','et_ocs_174_2022',paragraphs([215])).
et_provenance_page('c174_2022_et_00215','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_et_00215','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00216','ET 8.5.1','8.5.4.a emissão dos bilhetes CDR’s pela solução em nuvem;').
clause_of('c174_2022_et_00216','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',216,'8.5.4.a emissão dos bilhetes CDR’s pela solução em nuvem;').
et_source_item('et_ocs_174_2022',216,'pagina_38').
et_source_location('et_ocs_174_2022',216,pages([38])).
et_specification('et_ocs_174_2022',216,'cloud_contact_center','documented_item','8.5.4.a emissão dos bilhetes CDR’s pela solução em nuvem;').
et_provenance('c174_2022_et_00216','et_ocs_174_2022',paragraphs([216])).
et_provenance_page('c174_2022_et_00216','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00216','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00217','ET 8.5.1','8.5.5.o gerenciamento e monitoração da solução em nuvem;').
clause_of('c174_2022_et_00217','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',217,'8.5.5.o gerenciamento e monitoração da solução em nuvem;').
et_source_item('et_ocs_174_2022',217,'pagina_38').
et_source_location('et_ocs_174_2022',217,pages([38])).
et_specification('et_ocs_174_2022',217,'cloud_contact_center','documented_item','8.5.5.o gerenciamento e monitoração da solução em nuvem;').
et_provenance('c174_2022_et_00217','et_ocs_174_2022',paragraphs([217])).
et_provenance_page('c174_2022_et_00217','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00217','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00218','ET 8.5.1','8.5.6.as estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc, conforme os critérios definidos no projeto;').
clause_of('c174_2022_et_00218','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',218,'8.5.6.as estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc, conforme os critérios definidos no projeto;').
et_source_item('et_ocs_174_2022',218,'pagina_38').
et_source_location('et_ocs_174_2022',218,pages([38])).
et_specification('et_ocs_174_2022',218,'cloud_contact_center','documented_item','8.5.6.as estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc, conforme os critérios definidos no projeto;').
et_provenance('c174_2022_et_00218','et_ocs_174_2022',paragraphs([218])).
et_provenance_page('c174_2022_et_00218','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00218','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00219','ET 8.6','8.6. Realizar testes: 8.6.1.Envolvendo toda a infraestrutura básica do serviço e das funcionalidades dos usuários de teste. 8.6.2.Envolvendo alguns agentes e supervisores, em paralelo com o serviço atual da Central de Atendimento do BNDES, para validar as configurações executadas nesta etapa;').
clause_of('c174_2022_et_00219','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',219,'8.6. Realizar testes: 8.6.1.Envolvendo toda a infraestrutura básica do serviço e das funcionalidades dos usuários de teste. 8.6.2.Envolvendo alguns agentes e supervisores, em paralelo com o serviço atual da Central de Atendimento do BNDES, para validar as configurações executadas nesta etapa;').
et_source_item('et_ocs_174_2022',219,'8.6').
et_source_location('et_ocs_174_2022',219,pages([38])).
et_specification('et_ocs_174_2022',219,'cloud_contact_center','documented_item','8.6. Realizar testes: 8.6.1.Envolvendo toda a infraestrutura básica do serviço e das funcionalidades dos usuários de teste. 8.6.2.Envolvendo alguns agentes e supervisores, em paralelo com o serviço atual da Central de Atendimento do BNDES, para validar as configurações executadas nesta etapa;').
et_provenance('c174_2022_et_00219','et_ocs_174_2022',paragraphs([219])).
et_provenance_page('c174_2022_et_00219','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00219','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00220','ET 8.7','8.7. Fazer o levantamento de toda a estrutura de configurações, parâmetros e integrações da atual Central de Atendimento do BNDES para migrar a sua operação para a nova solução em nuvem;').
clause_of('c174_2022_et_00220','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',220,'8.7. Fazer o levantamento de toda a estrutura de configurações, parâmetros e integrações da atual Central de Atendimento do BNDES para migrar a sua operação para a nova solução em nuvem;').
et_source_item('et_ocs_174_2022',220,'8.7').
et_source_location('et_ocs_174_2022',220,pages([38])).
et_specification('et_ocs_174_2022',220,'cloud_contact_center','documented_item','8.7. Fazer o levantamento de toda a estrutura de configurações, parâmetros e integrações da atual Central de Atendimento do BNDES para migrar a sua operação para a nova solução em nuvem;').
et_provenance('c174_2022_et_00220','et_ocs_174_2022',paragraphs([220])).
et_provenance_page('c174_2022_et_00220','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00220','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00221','ET 8.8','8.8. Cadastrar todos os agentes e supervisores da central de atendimento, associando seus perfis e filas de atendimento;').
clause_of('c174_2022_et_00221','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',221,'8.8. Cadastrar todos os agentes e supervisores da central de atendimento, associando seus perfis e filas de atendimento;').
et_source_item('et_ocs_174_2022',221,'8.8').
et_source_location('et_ocs_174_2022',221,pages([38])).
et_specification('et_ocs_174_2022',221,'cloud_contact_center','documented_item','8.8. Cadastrar todos os agentes e supervisores da central de atendimento, associando seus perfis e filas de atendimento;').
et_provenance('c174_2022_et_00221','et_ocs_174_2022',paragraphs([221])).
et_provenance_page('c174_2022_et_00221','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00221','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00222','ET 8.9','8.9. Todo o ambiente relacionado ao escopo da instalação primária deverá estar em condições de entrar efetivamente em produção ao término desta etapa da instalação. Etapa 2: Migração da Central de Atendimento').
clause_of('c174_2022_et_00222','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',222,'8.9. Todo o ambiente relacionado ao escopo da instalação primária deverá estar em condições de entrar efetivamente em produção ao término desta etapa da instalação. Etapa 2: Migração da Central de Atendimento').
et_source_item('et_ocs_174_2022',222,'8.9').
et_source_location('et_ocs_174_2022',222,pages([38])).
et_specification('et_ocs_174_2022',222,'cloud_contact_center','documented_item','8.9. Todo o ambiente relacionado ao escopo da instalação primária deverá estar em condições de entrar efetivamente em produção ao término desta etapa da instalação. Etapa 2: Migração da Central de Atendimento').
et_provenance('c174_2022_et_00222','et_ocs_174_2022',paragraphs([222])).
et_provenance_page('c174_2022_et_00222','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00222','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00223','ET 8.10','8.10. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Migração da Central de Atendimento:').
clause_of('c174_2022_et_00223','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',223,'8.10. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Migração da Central de Atendimento:').
et_source_item('et_ocs_174_2022',223,'8.10').
et_source_location('et_ocs_174_2022',223,pages([38])).
et_specification('et_ocs_174_2022',223,'cloud_contact_center','documented_item','8.10. A Contratada deverá executar as seguintes atividades para que seja cumprido o escopo da Migração da Central de Atendimento:').
et_provenance('c174_2022_et_00223','et_ocs_174_2022',paragraphs([223])).
et_provenance_page('c174_2022_et_00223','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00223','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00224','ET 8.10.1','8.10.1. Realizar as configurações finais das estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc;').
clause_of('c174_2022_et_00224','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',224,'8.10.1. Realizar as configurações finais das estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc;').
et_source_item('et_ocs_174_2022',224,'8.10.1').
et_source_location('et_ocs_174_2022',224,pages([38])).
et_specification('et_ocs_174_2022',224,'cloud_contact_center','documented_item','8.10.1. Realizar as configurações finais das estruturas de URAs, DAC, filas de atendimento, relatórios, integrações com sistemas e bases de dados do BNDES, etc;').
et_provenance('c174_2022_et_00224','et_ocs_174_2022',paragraphs([224])).
et_provenance_page('c174_2022_et_00224','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00224','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00225','ET 8.10.2','8.10.2. Provisionar e ativar os componentes e aplicações web necessários nas estações de trabalho dos agentes e supervisores;').
clause_of('c174_2022_et_00225','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',225,'8.10.2. Provisionar e ativar os componentes e aplicações web necessários nas estações de trabalho dos agentes e supervisores;').
et_source_item('et_ocs_174_2022',225,'8.10.2').
et_source_location('et_ocs_174_2022',225,pages([38])).
et_specification('et_ocs_174_2022',225,'cloud_contact_center','documented_item','8.10.2. Provisionar e ativar os componentes e aplicações web necessários nas estações de trabalho dos agentes e supervisores;').
et_provenance('c174_2022_et_00225','et_ocs_174_2022',paragraphs([225])).
et_provenance_page('c174_2022_et_00225','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00225','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00226','ET 8.10.3','8.10.3. Realizar a transição completa do serviço da Central de Atendimento do BNDES para a nova solução em nuvem;').
clause_of('c174_2022_et_00226','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',226,'8.10.3. Realizar a transição completa do serviço da Central de Atendimento do BNDES para a nova solução em nuvem;').
et_source_item('et_ocs_174_2022',226,'8.10.3').
et_source_location('et_ocs_174_2022',226,pages([38])).
et_specification('et_ocs_174_2022',226,'cloud_contact_center','documented_item','8.10.3. Realizar a transição completa do serviço da Central de Atendimento do BNDES para a nova solução em nuvem;').
et_provenance('c174_2022_et_00226','et_ocs_174_2022',paragraphs([226])).
et_provenance_page('c174_2022_et_00226','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00226','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00227','ET 8.10.4','8.10.4. Entregar documentação completa da solução, incluindo arquitetura instalada, roteiros de implantação e configuração dos principais serviços e funcionalidades que compõem a solução;').
clause_of('c174_2022_et_00227','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',227,'8.10.4. Entregar documentação completa da solução, incluindo arquitetura instalada, roteiros de implantação e configuração dos principais serviços e funcionalidades que compõem a solução;').
et_source_item('et_ocs_174_2022',227,'8.10.4').
et_source_location('et_ocs_174_2022',227,pages([38])).
et_specification('et_ocs_174_2022',227,'cloud_contact_center','documented_item','8.10.4. Entregar documentação completa da solução, incluindo arquitetura instalada, roteiros de implantação e configuração dos principais serviços e funcionalidades que compõem a solução;').
et_provenance('c174_2022_et_00227','et_ocs_174_2022',paragraphs([227])).
et_provenance_page('c174_2022_et_00227','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00227','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00228','ET 8.10.4.1','8.10.4.1. A entrega da documentação acima é obrigatória para a emissão do Termo de Recebimento Definitivo.').
clause_of('c174_2022_et_00228','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',228,'8.10.4.1. A entrega da documentação acima é obrigatória para a emissão do Termo de Recebimento Definitivo.').
et_source_item('et_ocs_174_2022',228,'8.10.4.1').
et_source_location('et_ocs_174_2022',228,pages([38])).
et_specification('et_ocs_174_2022',228,'cloud_contact_center','documented_item','8.10.4.1. A entrega da documentação acima é obrigatória para a emissão do Termo de Recebimento Definitivo.').
et_provenance('c174_2022_et_00228','et_ocs_174_2022',paragraphs([228])).
et_provenance_page('c174_2022_et_00228','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00228','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00229','ET 8.11','8.11. Após a conclusão da etapa de migração será emitido o “Termo de Recebimento Definitivo”.').
clause_of('c174_2022_et_00229','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',229,'8.11. Após a conclusão da etapa de migração será emitido o “Termo de Recebimento Definitivo”.').
et_source_item('et_ocs_174_2022',229,'8.11').
et_source_location('et_ocs_174_2022',229,pages([38])).
et_specification('et_ocs_174_2022',229,'cloud_contact_center','documented_item','8.11. Após a conclusão da etapa de migração será emitido o “Termo de Recebimento Definitivo”.').
et_provenance('c174_2022_et_00229','et_ocs_174_2022',paragraphs([229])).
et_provenance_page('c174_2022_et_00229','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00229','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00230','ET 9','9. PRAZOS e CONDIÇÕES DE ENTREGA').
clause_of('c174_2022_et_00230','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',230,'9. PRAZOS e CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_174_2022',230,'9').
et_source_location('et_ocs_174_2022',230,pages([38])).
et_specification('et_ocs_174_2022',230,'cloud_contact_center','documented_item','9. PRAZOS e CONDIÇÕES DE ENTREGA').
et_provenance('c174_2022_et_00230','et_ocs_174_2022',paragraphs([230])).
et_provenance_page('c174_2022_et_00230','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00230','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00231','ET 9.1','9.1. A Contratada deverá cumprir em até 10 (dez) dias corridos, contados a partir da assinatura do contrato, os seguintes itens:').
clause_of('c174_2022_et_00231','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',231,'9.1. A Contratada deverá cumprir em até 10 (dez) dias corridos, contados a partir da assinatura do contrato, os seguintes itens:').
et_source_item('et_ocs_174_2022',231,'9.1').
et_source_location('et_ocs_174_2022',231,pages([38])).
et_specification('et_ocs_174_2022',231,'cloud_contact_center','documented_item','9.1. A Contratada deverá cumprir em até 10 (dez) dias corridos, contados a partir da assinatura do contrato, os seguintes itens:').
et_provenance('c174_2022_et_00231','et_ocs_174_2022',paragraphs([231])).
et_provenance_page('c174_2022_et_00231','et_ocs_174_2022',pages([38])).
et_clause_scope('c174_2022_et_00231','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00232','ET 9.1','9.1.1.Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, presencialmente no Rio de Janeiro ou via vídeo conferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
clause_of('c174_2022_et_00232','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',232,'9.1.1.Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, presencialmente no Rio de Janeiro ou via vídeo conferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_source_item('et_ocs_174_2022',232,'pagina_39').
et_source_location('et_ocs_174_2022',232,pages([39])).
et_specification('et_ocs_174_2022',232,'cloud_contact_center','documented_item','9.1.1.Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES, presencialmente no Rio de Janeiro ou via vídeo conferência, onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_provenance('c174_2022_et_00232','et_ocs_174_2022',paragraphs([232])).
et_provenance_page('c174_2022_et_00232','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00232','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00233','ET 9.1','9.1.2.Indicar o profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da Contratada, durante as etapas de entrega, treinamento e implantação do serviço, até a emissão do “Termo de Recebimento Definitivo”.').
clause_of('c174_2022_et_00233','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',233,'9.1.2.Indicar o profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da Contratada, durante as etapas de entrega, treinamento e implantação do serviço, até a emissão do “Termo de Recebimento Definitivo”.').
et_source_item('et_ocs_174_2022',233,'pagina_39').
et_source_location('et_ocs_174_2022',233,pages([39])).
et_specification('et_ocs_174_2022',233,'cloud_contact_center','documented_item','9.1.2.Indicar o profissional Gerente de Projeto que será responsável pelo gerenciamento das atividades do projeto, por parte da Contratada, durante as etapas de entrega, treinamento e implantação do serviço, até a emissão do “Termo de Recebimento Definitivo”.').
et_provenance('c174_2022_et_00233','et_ocs_174_2022',paragraphs([233])).
et_provenance_page('c174_2022_et_00233','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00233','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00234','ET 9.1','9.1.3.Indicar o profissional que será o Gerente Técnico, responsável pelo treinamento e implantação do serviço, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
clause_of('c174_2022_et_00234','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',234,'9.1.3.Indicar o profissional que será o Gerente Técnico, responsável pelo treinamento e implantação do serviço, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
et_source_item('et_ocs_174_2022',234,'pagina_39').
et_source_location('et_ocs_174_2022',234,pages([39])).
et_specification('et_ocs_174_2022',234,'cloud_contact_center','documented_item','9.1.3.Indicar o profissional que será o Gerente Técnico, responsável pelo treinamento e implantação do serviço, com comprovação documental de que possui treinamento oficial do fabricante para a solução ofertada;').
et_provenance('c174_2022_et_00234','et_ocs_174_2022',paragraphs([234])).
et_provenance_page('c174_2022_et_00234','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00234','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00235','ET 9.1','9.1.4.Apresentar os Termos de Confidencialidade assinados pelos representantes legais da Contratada, subcontratada se houver, e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Anexo VI ao Edital;').
clause_of('c174_2022_et_00235','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',235,'9.1.4.Apresentar os Termos de Confidencialidade assinados pelos representantes legais da Contratada, subcontratada se houver, e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Anexo VI ao Edital;').
et_source_item('et_ocs_174_2022',235,'pagina_39').
et_source_location('et_ocs_174_2022',235,pages([39])).
et_specification('et_ocs_174_2022',235,'cloud_contact_center','documented_item','9.1.4.Apresentar os Termos de Confidencialidade assinados pelos representantes legais da Contratada, subcontratada se houver, e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Anexo VI ao Edital;').
et_provenance('c174_2022_et_00235','et_ocs_174_2022',paragraphs([235])).
et_provenance_page('c174_2022_et_00235','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00235','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00236','ET 9.2','9.2. A Contratada poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 10.1.2 e 10.1.3.').
clause_of('c174_2022_et_00236','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',236,'9.2. A Contratada poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 10.1.2 e 10.1.3.').
et_source_item('et_ocs_174_2022',236,'9.2').
et_source_location('et_ocs_174_2022',236,pages([39])).
et_specification('et_ocs_174_2022',236,'cloud_contact_center','documented_item','9.2. A Contratada poderá indicar o mesmo profissional como Gerente de Projeto e Gerente Técnico, desde que tal profissional tenha a qualificação necessária para exercer as atribuições de ambos os perfis, conforme os subitens 10.1.2 e 10.1.3.').
et_provenance('c174_2022_et_00236','et_ocs_174_2022',paragraphs([236])).
et_provenance_page('c174_2022_et_00236','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00236','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00237','ET 9.3','9.3. A Contratada deverá concluir a execução do serviço de Treinamento, conforme previsto no item 12 destas especificações, em até 40 (quarenta) dias corridos, contados a partir da data de assinatura do contrato.').
clause_of('c174_2022_et_00237','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',237,'9.3. A Contratada deverá concluir a execução do serviço de Treinamento, conforme previsto no item 12 destas especificações, em até 40 (quarenta) dias corridos, contados a partir da data de assinatura do contrato.').
et_source_item('et_ocs_174_2022',237,'9.3').
et_source_location('et_ocs_174_2022',237,pages([39])).
et_specification('et_ocs_174_2022',237,'cloud_contact_center','documented_item','9.3. A Contratada deverá concluir a execução do serviço de Treinamento, conforme previsto no item 12 destas especificações, em até 40 (quarenta) dias corridos, contados a partir da data de assinatura do contrato.').
et_provenance('c174_2022_et_00237','et_ocs_174_2022',paragraphs([237])).
et_provenance_page('c174_2022_et_00237','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00237','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00238','ET 9.4','9.4. A Contratada deverá concluir a execução completa de todas as etapas do serviço de Implantação, conforme previsto no item 13 destas especificações, em até 90 (noventa) dias corridos, contados a partir da data de assinatura do contrato. 9.4.1.A primeira etapa, denominada Instalação Primária é exigência para continuidade da próxima etapas da implantação, após os testes e validações realizadas pela equipe técnica do BNDES. Ela envolve a instalação de todos os componentes centrais da solução e a configuração das conexões com o STFC 0800, o sistema de telefonia do BNDES e as estações de trabalho dos agentes e supervisores, além de um quantitativo inicial de usuários de teste para que a implantação da solução seja validada. A Contratada deverá concluir todo o escopo da Instalação Primária em até 60 (sessenta) dias corridos, contados a partir da assinatura do contrato. 9.4.2.A segunda etapa, denominada Migração da Central de Atendimento, envolve a configuração final de todos os componentes da Central de Atendimento do BNDES, a migração do serviço atual e ativação do novo serviço em produção. A Contratada deverá concluir todo o escopo da segunda etapa da implantação em até 90 (noventa) dias corridos, contados a partir da assinatura do contrato.').
clause_of('c174_2022_et_00238','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',238,'9.4. A Contratada deverá concluir a execução completa de todas as etapas do serviço de Implantação, conforme previsto no item 13 destas especificações, em até 90 (noventa) dias corridos, contados a partir da data de assinatura do contrato. 9.4.1.A primeira etapa, denominada Instalação Primária é exigência para continuidade da próxima etapas da implantação, após os testes e validações realizadas pela equipe técnica do BNDES. Ela envolve a instalação de todos os componentes centrais da solução e a configuração das conexões com o STFC 0800, o sistema de telefonia do BNDES e as estações de trabalho dos agentes e supervisores, além de um quantitativo inicial de usuários de teste para que a implantação da solução seja validada. A Contratada deverá concluir todo o escopo da Instalação Primária em até 60 (sessenta) dias corridos, contados a partir da assinatura do contrato. 9.4.2.A segunda etapa, denominada Migração da Central de Atendimento, envolve a configuração final de todos os componentes da Central de Atendimento do BNDES, a migração do serviço atual e ativação do novo serviço em produção. A Contratada deverá concluir todo o escopo da segunda etapa da implantação em até 90 (noventa) dias corridos, contados a partir da assinatura do contrato.').
et_source_item('et_ocs_174_2022',238,'9.4').
et_source_location('et_ocs_174_2022',238,pages([39])).
et_specification('et_ocs_174_2022',238,'cloud_contact_center','documented_item','9.4. A Contratada deverá concluir a execução completa de todas as etapas do serviço de Implantação, conforme previsto no item 13 destas especificações, em até 90 (noventa) dias corridos, contados a partir da data de assinatura do contrato. 9.4.1.A primeira etapa, denominada Instalação Primária é exigência para continuidade da próxima etapas da implantação, após os testes e validações realizadas pela equipe técnica do BNDES. Ela envolve a instalação de todos os componentes centrais da solução e a configuração das conexões com o STFC 0800, o sistema de telefonia do BNDES e as estações de trabalho dos agentes e supervisores, além de um quantitativo inicial de usuários de teste para que a implantação da solução seja validada. A Contratada deverá concluir todo o escopo da Instalação Primária em até 60 (sessenta) dias corridos, contados a partir da assinatura do contrato. 9.4.2.A segunda etapa, denominada Migração da Central de Atendimento, envolve a configuração final de todos os componentes da Central de Atendimento do BNDES, a migração do serviço atual e ativação do novo serviço em produção. A Contratada deverá concluir todo o escopo da segunda etapa da implantação em até 90 (noventa) dias corridos, contados a partir da assinatura do contrato.').
et_provenance('c174_2022_et_00238','et_ocs_174_2022',paragraphs([238])).
et_provenance_page('c174_2022_et_00238','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00238','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00239','ET 9.5','9.5. A Contratada deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com os treinamentos e etapas da implantação, por outro profissional, por motivo de ausência de qualquer natureza, sem ônus para o BNDES. As eventuais substituições não serão consideradas como justificativa para qualquer adiamento dos prazos estabelecidos para implantação do serviço.').
clause_of('c174_2022_et_00239','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',239,'9.5. A Contratada deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com os treinamentos e etapas da implantação, por outro profissional, por motivo de ausência de qualquer natureza, sem ônus para o BNDES. As eventuais substituições não serão consideradas como justificativa para qualquer adiamento dos prazos estabelecidos para implantação do serviço.').
et_source_item('et_ocs_174_2022',239,'9.5').
et_source_location('et_ocs_174_2022',239,pages([39])).
et_specification('et_ocs_174_2022',239,'cloud_contact_center','documented_item','9.5. A Contratada deverá providenciar a substituição proativa de qualquer um dos profissionais envolvidos com os treinamentos e etapas da implantação, por outro profissional, por motivo de ausência de qualquer natureza, sem ônus para o BNDES. As eventuais substituições não serão consideradas como justificativa para qualquer adiamento dos prazos estabelecidos para implantação do serviço.').
et_provenance('c174_2022_et_00239','et_ocs_174_2022',paragraphs([239])).
et_provenance_page('c174_2022_et_00239','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00239','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00240','ET 9.6','9.6. O cronograma de atividades e eventos está representado no item 21.').
clause_of('c174_2022_et_00240','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',240,'9.6. O cronograma de atividades e eventos está representado no item 21.').
et_source_item('et_ocs_174_2022',240,'9.6').
et_source_location('et_ocs_174_2022',240,pages([39])).
et_specification('et_ocs_174_2022',240,'cloud_contact_center','documented_item','9.6. O cronograma de atividades e eventos está representado no item 21.').
et_provenance('c174_2022_et_00240','et_ocs_174_2022',paragraphs([240])).
et_provenance_page('c174_2022_et_00240','et_ocs_174_2022',pages([39])).
et_clause_scope('c174_2022_et_00240','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00241','ET 10','10. PROPOSTA DE PREÇOS:').
clause_of('c174_2022_et_00241','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',241,'10. PROPOSTA DE PREÇOS:').
et_source_item('et_ocs_174_2022',241,'10').
et_source_location('et_ocs_174_2022',241,pages([40])).
et_specification('et_ocs_174_2022',241,'cloud_contact_center','documented_item','10. PROPOSTA DE PREÇOS:').
et_provenance('c174_2022_et_00241','et_ocs_174_2022',paragraphs([241])).
et_provenance_page('c174_2022_et_00241','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00241','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00242','ET 10.1','10.1. A licitante deverá cotar, em valores unitários e globais, os serviços especificados como objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena da solução, de acordo com as exigências do edital e seus anexos.').
clause_of('c174_2022_et_00242','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',242,'10.1. A licitante deverá cotar, em valores unitários e globais, os serviços especificados como objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena da solução, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_174_2022',242,'10.1').
et_source_location('et_ocs_174_2022',242,pages([40])).
et_specification('et_ocs_174_2022',242,'cloud_contact_center','documented_item','10.1. A licitante deverá cotar, em valores unitários e globais, os serviços especificados como objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena da solução, de acordo com as exigências do edital e seus anexos.').
et_provenance('c174_2022_et_00242','et_ocs_174_2022',paragraphs([242])).
et_provenance_page('c174_2022_et_00242','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00242','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00243','ET 10.2','10.2. O valor global da proposta comercial corresponderá ao somatório dos preços relacionados aos serviços mensais, pelo prazo de vigência do contrato, em conjunto com o preço dos serviços de treinamento e instalação, conforme modelo da “Planilha de Formação de Preços” contida no Anexo II ao Edital.').
clause_of('c174_2022_et_00243','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',243,'10.2. O valor global da proposta comercial corresponderá ao somatório dos preços relacionados aos serviços mensais, pelo prazo de vigência do contrato, em conjunto com o preço dos serviços de treinamento e instalação, conforme modelo da “Planilha de Formação de Preços” contida no Anexo II ao Edital.').
et_source_item('et_ocs_174_2022',243,'10.2').
et_source_location('et_ocs_174_2022',243,pages([40])).
et_specification('et_ocs_174_2022',243,'cloud_contact_center','documented_item','10.2. O valor global da proposta comercial corresponderá ao somatório dos preços relacionados aos serviços mensais, pelo prazo de vigência do contrato, em conjunto com o preço dos serviços de treinamento e instalação, conforme modelo da “Planilha de Formação de Preços” contida no Anexo II ao Edital.').
et_provenance('c174_2022_et_00243','et_ocs_174_2022',paragraphs([243])).
et_provenance_page('c174_2022_et_00243','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00243','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00244','ET 10.3','10.3. Os preços deverão ser preenchidos conforme o modelo da “Planilha de Formação de Preços”, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
clause_of('c174_2022_et_00244','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',244,'10.3. Os preços deverão ser preenchidos conforme o modelo da “Planilha de Formação de Preços”, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
et_source_item('et_ocs_174_2022',244,'10.3').
et_source_location('et_ocs_174_2022',244,pages([40])).
et_specification('et_ocs_174_2022',244,'cloud_contact_center','documented_item','10.3. Os preços deverão ser preenchidos conforme o modelo da “Planilha de Formação de Preços”, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
et_provenance('c174_2022_et_00244','et_ocs_174_2022',paragraphs([244])).
et_provenance_page('c174_2022_et_00244','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00244','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00245','ET 10.4','10.4. As Licitantes não poderão alterar a estrutura da “Planilha de Formação de Preços”.').
clause_of('c174_2022_et_00245','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',245,'10.4. As Licitantes não poderão alterar a estrutura da “Planilha de Formação de Preços”.').
et_source_item('et_ocs_174_2022',245,'10.4').
et_source_location('et_ocs_174_2022',245,pages([40])).
et_specification('et_ocs_174_2022',245,'cloud_contact_center','documented_item','10.4. As Licitantes não poderão alterar a estrutura da “Planilha de Formação de Preços”.').
et_provenance('c174_2022_et_00245','et_ocs_174_2022',paragraphs([245])).
et_provenance_page('c174_2022_et_00245','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00245','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00246','ET 10.5','10.5. As descrições constantes da “Planilhas de Formação de Preços”, estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços envolvidos.').
clause_of('c174_2022_et_00246','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',246,'10.5. As descrições constantes da “Planilhas de Formação de Preços”, estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços envolvidos.').
et_source_item('et_ocs_174_2022',246,'10.5').
et_source_location('et_ocs_174_2022',246,pages([40])).
et_specification('et_ocs_174_2022',246,'cloud_contact_center','documented_item','10.5. As descrições constantes da “Planilhas de Formação de Preços”, estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços envolvidos.').
et_provenance('c174_2022_et_00246','et_ocs_174_2022',paragraphs([246])).
et_provenance_page('c174_2022_et_00246','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00246','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00247','ET 10.6','10.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c174_2022_et_00247','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',247,'10.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_174_2022',247,'10.6').
et_source_location('et_ocs_174_2022',247,pages([40])).
et_specification('et_ocs_174_2022',247,'cloud_contact_center','documented_item','10.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c174_2022_et_00247','et_ocs_174_2022',paragraphs([247])).
et_provenance_page('c174_2022_et_00247','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00247','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00248','ET 10.7','10.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c174_2022_et_00248','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',248,'10.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_174_2022',248,'10.7').
et_source_location('et_ocs_174_2022',248,pages([40])).
et_specification('et_ocs_174_2022',248,'cloud_contact_center','documented_item','10.7. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c174_2022_et_00248','et_ocs_174_2022',paragraphs([248])).
et_provenance_page('c174_2022_et_00248','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00248','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00249','ET 10.8','10.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c174_2022_et_00249','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',249,'10.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_174_2022',249,'10.8').
et_source_location('et_ocs_174_2022',249,pages([40])).
et_specification('et_ocs_174_2022',249,'cloud_contact_center','documented_item','10.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c174_2022_et_00249','et_ocs_174_2022',paragraphs([249])).
et_provenance_page('c174_2022_et_00249','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00249','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00250','ET 10.9','10.9. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c174_2022_et_00250','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',250,'10.9. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_174_2022',250,'10.9').
et_source_location('et_ocs_174_2022',250,pages([40])).
et_specification('et_ocs_174_2022',250,'cloud_contact_center','documented_item','10.9. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c174_2022_et_00250','et_ocs_174_2022',paragraphs([250])).
et_provenance_page('c174_2022_et_00250','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00250','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00251','ET 10.9.1','10.9.1. Planilha de preços, conforme modelo de planilha constante no Anexo II ao Edital;').
clause_of('c174_2022_et_00251','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',251,'10.9.1. Planilha de preços, conforme modelo de planilha constante no Anexo II ao Edital;').
et_source_item('et_ocs_174_2022',251,'10.9.1').
et_source_location('et_ocs_174_2022',251,pages([40])).
et_specification('et_ocs_174_2022',251,'cloud_contact_center','documented_item','10.9.1. Planilha de preços, conforme modelo de planilha constante no Anexo II ao Edital;').
et_provenance('c174_2022_et_00251','et_ocs_174_2022',paragraphs([251])).
et_provenance_page('c174_2022_et_00251','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00251','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00252','ET 10.9.2','10.9.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações (Anexo V).').
clause_of('c174_2022_et_00252','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',252,'10.9.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações (Anexo V).').
et_source_item('et_ocs_174_2022',252,'10.9.2').
et_source_location('et_ocs_174_2022',252,pages([40])).
et_specification('et_ocs_174_2022',252,'cloud_contact_center','documented_item','10.9.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações (Anexo V).').
et_provenance('c174_2022_et_00252','et_ocs_174_2022',paragraphs([252])).
et_provenance_page('c174_2022_et_00252','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00252','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00253','ET 10.9.3','10.9.3. Declaração da licitante de não registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa, conforme disposto no artigo 2º, IV, da Resolução CGPAR 29.').
clause_of('c174_2022_et_00253','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',253,'10.9.3. Declaração da licitante de não registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa, conforme disposto no artigo 2º, IV, da Resolução CGPAR 29.').
et_source_item('et_ocs_174_2022',253,'10.9.3').
et_source_location('et_ocs_174_2022',253,pages([40])).
et_specification('et_ocs_174_2022',253,'cloud_contact_center','documented_item','10.9.3. Declaração da licitante de não registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa, conforme disposto no artigo 2º, IV, da Resolução CGPAR 29.').
et_provenance('c174_2022_et_00253','et_ocs_174_2022',paragraphs([253])).
et_provenance_page('c174_2022_et_00253','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00253','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00254','ET 11','11. REQUISITOS PARA HABILITAÇÃO: Serão exigidos, para habilitação, os seguintes documentos:').
clause_of('c174_2022_et_00254','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',254,'11. REQUISITOS PARA HABILITAÇÃO: Serão exigidos, para habilitação, os seguintes documentos:').
et_source_item('et_ocs_174_2022',254,'11').
et_source_location('et_ocs_174_2022',254,pages([40])).
et_specification('et_ocs_174_2022',254,'cloud_contact_center','documented_item','11. REQUISITOS PARA HABILITAÇÃO: Serão exigidos, para habilitação, os seguintes documentos:').
et_provenance('c174_2022_et_00254','et_ocs_174_2022',paragraphs([254])).
et_provenance_page('c174_2022_et_00254','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00254','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00255','ET 11.1','11.1. Atestado de Capacidade Técnica, conforme modelo do Anexo V ao Edital emitido por pessoa jurídica de direito público ou privado, que comprove que o Licitante executou ou executa, satisfatoriamente, objeto da mesma natureza ou similar ao da presente licitação;').
clause_of('c174_2022_et_00255','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',255,'11.1. Atestado de Capacidade Técnica, conforme modelo do Anexo V ao Edital emitido por pessoa jurídica de direito público ou privado, que comprove que o Licitante executou ou executa, satisfatoriamente, objeto da mesma natureza ou similar ao da presente licitação;').
et_source_item('et_ocs_174_2022',255,'11.1').
et_source_location('et_ocs_174_2022',255,pages([40])).
et_specification('et_ocs_174_2022',255,'cloud_contact_center','documented_item','11.1. Atestado de Capacidade Técnica, conforme modelo do Anexo V ao Edital emitido por pessoa jurídica de direito público ou privado, que comprove que o Licitante executou ou executa, satisfatoriamente, objeto da mesma natureza ou similar ao da presente licitação;').
et_provenance('c174_2022_et_00255','et_ocs_174_2022',paragraphs([255])).
et_provenance_page('c174_2022_et_00255','et_ocs_174_2022',pages([40])).
et_clause_scope('c174_2022_et_00255','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00256','ET 11.2','11.2. Considera-se objeto da mesma natureza ou similar ao da presente licitação a implementação e suporte técnico de Central de Atendimento em nuvem, para pelo menos 50 agentes de atendimento;').
clause_of('c174_2022_et_00256','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',256,'11.2. Considera-se objeto da mesma natureza ou similar ao da presente licitação a implementação e suporte técnico de Central de Atendimento em nuvem, para pelo menos 50 agentes de atendimento;').
et_source_item('et_ocs_174_2022',256,'11.2').
et_source_location('et_ocs_174_2022',256,pages([41])).
et_specification('et_ocs_174_2022',256,'cloud_contact_center','documented_item','11.2. Considera-se objeto da mesma natureza ou similar ao da presente licitação a implementação e suporte técnico de Central de Atendimento em nuvem, para pelo menos 50 agentes de atendimento;').
et_provenance('c174_2022_et_00256','et_ocs_174_2022',paragraphs([256])).
et_provenance_page('c174_2022_et_00256','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00256','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00257','ET 11.3','11.3. Não restará comprovada a qualificação técnica do Licitante se o objeto ou parcela dele tiver sido executada por sociedade(s) subcontratada(s);').
clause_of('c174_2022_et_00257','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',257,'11.3. Não restará comprovada a qualificação técnica do Licitante se o objeto ou parcela dele tiver sido executada por sociedade(s) subcontratada(s);').
et_source_item('et_ocs_174_2022',257,'11.3').
et_source_location('et_ocs_174_2022',257,pages([41])).
et_specification('et_ocs_174_2022',257,'cloud_contact_center','documented_item','11.3. Não restará comprovada a qualificação técnica do Licitante se o objeto ou parcela dele tiver sido executada por sociedade(s) subcontratada(s);').
et_provenance('c174_2022_et_00257','et_ocs_174_2022',paragraphs([257])).
et_provenance_page('c174_2022_et_00257','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00257','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00258','ET 11.4','11.4. As informações mínimas que não estejam expressamente indicadas no atestado apresentado pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao atestado;').
clause_of('c174_2022_et_00258','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',258,'11.4. As informações mínimas que não estejam expressamente indicadas no atestado apresentado pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao atestado;').
et_source_item('et_ocs_174_2022',258,'11.4').
et_source_location('et_ocs_174_2022',258,pages([41])).
et_specification('et_ocs_174_2022',258,'cloud_contact_center','documented_item','11.4. As informações mínimas que não estejam expressamente indicadas no atestado apresentado pelo Licitante deverão ser comprovadas por meio de documentação complementar anexada ao atestado;').
et_provenance('c174_2022_et_00258','et_ocs_174_2022',paragraphs([258])).
et_provenance_page('c174_2022_et_00258','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00258','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00259','ET 11.5','11.5. Não serão aceitos somatórios de atestados, já que o escopo exigido no atestado é o mínimo necessário para demonstrar aptidão técnica da licitante no objeto.').
clause_of('c174_2022_et_00259','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',259,'11.5. Não serão aceitos somatórios de atestados, já que o escopo exigido no atestado é o mínimo necessário para demonstrar aptidão técnica da licitante no objeto.').
et_source_item('et_ocs_174_2022',259,'11.5').
et_source_location('et_ocs_174_2022',259,pages([41])).
et_specification('et_ocs_174_2022',259,'cloud_contact_center','documented_item','11.5. Não serão aceitos somatórios de atestados, já que o escopo exigido no atestado é o mínimo necessário para demonstrar aptidão técnica da licitante no objeto.').
et_provenance('c174_2022_et_00259','et_ocs_174_2022',paragraphs([259])).
et_provenance_page('c174_2022_et_00259','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00259','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00260','ET 12','12. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
clause_of('c174_2022_et_00260','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',260,'12. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
et_source_item('et_ocs_174_2022',260,'12').
et_source_location('et_ocs_174_2022',260,pages([41])).
et_specification('et_ocs_174_2022',260,'cloud_contact_center','documented_item','12. CONDIÇÕES DE RECEBIMENTO E PAGAMENTO').
et_provenance('c174_2022_et_00260','et_ocs_174_2022',paragraphs([260])).
et_provenance_page('c174_2022_et_00260','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00260','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00261','ET 12.1','12.1. Após a conclusão da etapa descrita no item 9.3 (Treinamento), com base na avaliação da Comissão de Recebimento, será emitido o “Termo de Recebimento do Treinamento”, em até 10 (dez) dias corridos, item necessário para o pagamento do valor total do treinamento (item B1 da Planilha de Formação de Preços).').
clause_of('c174_2022_et_00261','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',261,'12.1. Após a conclusão da etapa descrita no item 9.3 (Treinamento), com base na avaliação da Comissão de Recebimento, será emitido o “Termo de Recebimento do Treinamento”, em até 10 (dez) dias corridos, item necessário para o pagamento do valor total do treinamento (item B1 da Planilha de Formação de Preços).').
et_source_item('et_ocs_174_2022',261,'12.1').
et_source_location('et_ocs_174_2022',261,pages([41])).
et_specification('et_ocs_174_2022',261,'cloud_contact_center','documented_item','12.1. Após a conclusão da etapa descrita no item 9.3 (Treinamento), com base na avaliação da Comissão de Recebimento, será emitido o “Termo de Recebimento do Treinamento”, em até 10 (dez) dias corridos, item necessário para o pagamento do valor total do treinamento (item B1 da Planilha de Formação de Preços).').
et_provenance('c174_2022_et_00261','et_ocs_174_2022',paragraphs([261])).
et_provenance_page('c174_2022_et_00261','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00261','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00262','ET 12.2','12.2. Após a conclusão da etapa descrita no item 10.4.1 (Instalação Primária), a Comissão de Recebimento realizará os testes das funcionalidades implementadas com a configuração dos equipamentos e entroncamentos SIP e Teams, devendo os testes serem concluídos em até 10 (dez) dias corridos. Uma vez aprovados pela Comissão de Recebimento, será emitido o “Termo de Recebimento da Instalação Primária”.').
clause_of('c174_2022_et_00262','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',262,'12.2. Após a conclusão da etapa descrita no item 10.4.1 (Instalação Primária), a Comissão de Recebimento realizará os testes das funcionalidades implementadas com a configuração dos equipamentos e entroncamentos SIP e Teams, devendo os testes serem concluídos em até 10 (dez) dias corridos. Uma vez aprovados pela Comissão de Recebimento, será emitido o “Termo de Recebimento da Instalação Primária”.').
et_source_item('et_ocs_174_2022',262,'12.2').
et_source_location('et_ocs_174_2022',262,pages([41])).
et_specification('et_ocs_174_2022',262,'cloud_contact_center','documented_item','12.2. Após a conclusão da etapa descrita no item 10.4.1 (Instalação Primária), a Comissão de Recebimento realizará os testes das funcionalidades implementadas com a configuração dos equipamentos e entroncamentos SIP e Teams, devendo os testes serem concluídos em até 10 (dez) dias corridos. Uma vez aprovados pela Comissão de Recebimento, será emitido o “Termo de Recebimento da Instalação Primária”.').
et_provenance('c174_2022_et_00262','et_ocs_174_2022',paragraphs([262])).
et_provenance_page('c174_2022_et_00262','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00262','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00263','ET 12.3','12.3. A Contratada deverá solucionar, obrigatoriamente, em até 3 (três) dias corridos, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento, referentes ao funcionamento e às funcionalidades implementadas com a configuração da solução, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c174_2022_et_00263','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',263,'12.3. A Contratada deverá solucionar, obrigatoriamente, em até 3 (três) dias corridos, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento, referentes ao funcionamento e às funcionalidades implementadas com a configuração da solução, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_174_2022',263,'12.3').
et_source_location('et_ocs_174_2022',263,pages([41])).
et_specification('et_ocs_174_2022',263,'cloud_contact_center','documented_item','12.3. A Contratada deverá solucionar, obrigatoriamente, em até 3 (três) dias corridos, a partir da comunicação formal do BNDES, quaisquer problemas detectados pela Comissão de Recebimento, referentes ao funcionamento e às funcionalidades implementadas com a configuração da solução, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos e alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c174_2022_et_00263','et_ocs_174_2022',paragraphs([263])).
et_provenance_page('c174_2022_et_00263','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00263','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00264','ET 12.4','12.4. Após a conclusão da etapa descrita no item 10.4.2 (Migração da Central de Atendimento), será emitido o “Termo de Recebimento Definitivo”, em até 10 (dez) dias corridos, e terá início o período em que a Contratada fará jus ao recebimento do valor mensal pela prestação do serviço de Central de Atendimento em nuvem, de acordo com os usuários ativos na plataforma.').
clause_of('c174_2022_et_00264','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',264,'12.4. Após a conclusão da etapa descrita no item 10.4.2 (Migração da Central de Atendimento), será emitido o “Termo de Recebimento Definitivo”, em até 10 (dez) dias corridos, e terá início o período em que a Contratada fará jus ao recebimento do valor mensal pela prestação do serviço de Central de Atendimento em nuvem, de acordo com os usuários ativos na plataforma.').
et_source_item('et_ocs_174_2022',264,'12.4').
et_source_location('et_ocs_174_2022',264,pages([41])).
et_specification('et_ocs_174_2022',264,'cloud_contact_center','documented_item','12.4. Após a conclusão da etapa descrita no item 10.4.2 (Migração da Central de Atendimento), será emitido o “Termo de Recebimento Definitivo”, em até 10 (dez) dias corridos, e terá início o período em que a Contratada fará jus ao recebimento do valor mensal pela prestação do serviço de Central de Atendimento em nuvem, de acordo com os usuários ativos na plataforma.').
et_provenance('c174_2022_et_00264','et_ocs_174_2022',paragraphs([264])).
et_provenance_page('c174_2022_et_00264','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00264','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00265','ET 12.5','12.5. Também após a emissão do “Termo de Recebimento Definitivo”, a Contratada deverá iniciar a prestação do serviço de suporte técnico e manutenção do ambiente, respeitando os níveis de serviços estabelecidos nestas especificações, detalhados no item 14.').
clause_of('c174_2022_et_00265','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',265,'12.5. Também após a emissão do “Termo de Recebimento Definitivo”, a Contratada deverá iniciar a prestação do serviço de suporte técnico e manutenção do ambiente, respeitando os níveis de serviços estabelecidos nestas especificações, detalhados no item 14.').
et_source_item('et_ocs_174_2022',265,'12.5').
et_source_location('et_ocs_174_2022',265,pages([41])).
et_specification('et_ocs_174_2022',265,'cloud_contact_center','documented_item','12.5. Também após a emissão do “Termo de Recebimento Definitivo”, a Contratada deverá iniciar a prestação do serviço de suporte técnico e manutenção do ambiente, respeitando os níveis de serviços estabelecidos nestas especificações, detalhados no item 14.').
et_provenance('c174_2022_et_00265','et_ocs_174_2022',paragraphs([265])).
et_provenance_page('c174_2022_et_00265','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00265','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00266','ET 12.6','12.6. Serão observados os seguintes procedimentos relativos ao pagamento mensal pela prestação do serviço de Central de Atendimento:').
clause_of('c174_2022_et_00266','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',266,'12.6. Serão observados os seguintes procedimentos relativos ao pagamento mensal pela prestação do serviço de Central de Atendimento:').
et_source_item('et_ocs_174_2022',266,'12.6').
et_source_location('et_ocs_174_2022',266,pages([41])).
et_specification('et_ocs_174_2022',266,'cloud_contact_center','documented_item','12.6. Serão observados os seguintes procedimentos relativos ao pagamento mensal pela prestação do serviço de Central de Atendimento:').
et_provenance('c174_2022_et_00266','et_ocs_174_2022',paragraphs([266])).
et_provenance_page('c174_2022_et_00266','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00266','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00267','ET 12.6.1','12.6.1. O início efetivo da prestação mensal do serviço contratado, com o correspondente suporte técnico e manutenção da solução e, consequentemente, o início dos pagamentos mensais correspondentes, coincidirá com a data de emissão do ”Termo de Recebimento Definitivo”;').
clause_of('c174_2022_et_00267','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',267,'12.6.1. O início efetivo da prestação mensal do serviço contratado, com o correspondente suporte técnico e manutenção da solução e, consequentemente, o início dos pagamentos mensais correspondentes, coincidirá com a data de emissão do ”Termo de Recebimento Definitivo”;').
et_source_item('et_ocs_174_2022',267,'12.6.1').
et_source_location('et_ocs_174_2022',267,pages([41])).
et_specification('et_ocs_174_2022',267,'cloud_contact_center','documented_item','12.6.1. O início efetivo da prestação mensal do serviço contratado, com o correspondente suporte técnico e manutenção da solução e, consequentemente, o início dos pagamentos mensais correspondentes, coincidirá com a data de emissão do ”Termo de Recebimento Definitivo”;').
et_provenance('c174_2022_et_00267','et_ocs_174_2022',paragraphs([267])).
et_provenance_page('c174_2022_et_00267','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00267','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00268','ET 12.6.2','12.6.2. A vigência do contrato corresponde a 12 (doze) meses, contados a partir da assinatura do contrato, podendo ser prorrogado até 60 meses;').
clause_of('c174_2022_et_00268','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',268,'12.6.2. A vigência do contrato corresponde a 12 (doze) meses, contados a partir da assinatura do contrato, podendo ser prorrogado até 60 meses;').
et_source_item('et_ocs_174_2022',268,'12.6.2').
et_source_location('et_ocs_174_2022',268,pages([41])).
et_specification('et_ocs_174_2022',268,'cloud_contact_center','documented_item','12.6.2. A vigência do contrato corresponde a 12 (doze) meses, contados a partir da assinatura do contrato, podendo ser prorrogado até 60 meses;').
et_provenance('c174_2022_et_00268','et_ocs_174_2022',paragraphs([268])).
et_provenance_page('c174_2022_et_00268','et_ocs_174_2022',pages([41])).
et_clause_scope('c174_2022_et_00268','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00269','ET 12.6.3','12.6.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
clause_of('c174_2022_et_00269','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',269,'12.6.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
et_source_item('et_ocs_174_2022',269,'12.6.3').
et_source_location('et_ocs_174_2022',269,pages([42])).
et_specification('et_ocs_174_2022',269,'cloud_contact_center','documented_item','12.6.3. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo o valor da primeira e da última fatura mensal proporcional aos dias de serviço efetivamente prestados (pro rata tempore);').
et_provenance('c174_2022_et_00269','et_ocs_174_2022',paragraphs([269])).
et_provenance_page('c174_2022_et_00269','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00269','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00270','ET 12.6.4','12.6.4. A fatura mensal referente ao serviço contratado de Central de atendimento deve corresponder à soma dos valores mensais devidos pelo quantitativo de usuários efetivamente licenciados para usar a solução em nuvem.').
clause_of('c174_2022_et_00270','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',270,'12.6.4. A fatura mensal referente ao serviço contratado de Central de atendimento deve corresponder à soma dos valores mensais devidos pelo quantitativo de usuários efetivamente licenciados para usar a solução em nuvem.').
et_source_item('et_ocs_174_2022',270,'12.6.4').
et_source_location('et_ocs_174_2022',270,pages([42])).
et_specification('et_ocs_174_2022',270,'cloud_contact_center','documented_item','12.6.4. A fatura mensal referente ao serviço contratado de Central de atendimento deve corresponder à soma dos valores mensais devidos pelo quantitativo de usuários efetivamente licenciados para usar a solução em nuvem.').
et_provenance('c174_2022_et_00270','et_ocs_174_2022',paragraphs([270])).
et_provenance_page('c174_2022_et_00270','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00270','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00271','ET 12.6.5','12.6.5. O pagamento referente aos serviços de suporte e atualização está incluído nos valores mensais da subscrição das licenças dos usuários da Central de Atendimento.').
clause_of('c174_2022_et_00271','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',271,'12.6.5. O pagamento referente aos serviços de suporte e atualização está incluído nos valores mensais da subscrição das licenças dos usuários da Central de Atendimento.').
et_source_item('et_ocs_174_2022',271,'12.6.5').
et_source_location('et_ocs_174_2022',271,pages([42])).
et_specification('et_ocs_174_2022',271,'cloud_contact_center','documented_item','12.6.5. O pagamento referente aos serviços de suporte e atualização está incluído nos valores mensais da subscrição das licenças dos usuários da Central de Atendimento.').
et_provenance('c174_2022_et_00271','et_ocs_174_2022',paragraphs([271])).
et_provenance_page('c174_2022_et_00271','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00271','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00272','ET 12.6.6','12.6.6. O pagamento ocorrerá observados os limites e condições previstos no contrato e o desempenho apurado de acordo com os níveis de serviço fixados. Tal pagamento será realizado no mês subsequente à prestação do serviço, mediante ateste da fatura mensal dos serviços pelo Gestor do Contrato.').
clause_of('c174_2022_et_00272','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',272,'12.6.6. O pagamento ocorrerá observados os limites e condições previstos no contrato e o desempenho apurado de acordo com os níveis de serviço fixados. Tal pagamento será realizado no mês subsequente à prestação do serviço, mediante ateste da fatura mensal dos serviços pelo Gestor do Contrato.').
et_source_item('et_ocs_174_2022',272,'12.6.6').
et_source_location('et_ocs_174_2022',272,pages([42])).
et_specification('et_ocs_174_2022',272,'cloud_contact_center','documented_item','12.6.6. O pagamento ocorrerá observados os limites e condições previstos no contrato e o desempenho apurado de acordo com os níveis de serviço fixados. Tal pagamento será realizado no mês subsequente à prestação do serviço, mediante ateste da fatura mensal dos serviços pelo Gestor do Contrato.').
et_provenance('c174_2022_et_00272','et_ocs_174_2022',paragraphs([272])).
et_provenance_page('c174_2022_et_00272','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00272','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00273','ET 12.6.7','12.6.7. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
clause_of('c174_2022_et_00273','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',273,'12.6.7. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
et_source_item('et_ocs_174_2022',273,'12.6.7').
et_source_location('et_ocs_174_2022',273,pages([42])).
et_specification('et_ocs_174_2022',273,'cloud_contact_center','documented_item','12.6.7. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
et_provenance('c174_2022_et_00273','et_ocs_174_2022',paragraphs([273])).
et_provenance_page('c174_2022_et_00273','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00273','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00274','ET 12.6.8','12.6.8. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
clause_of('c174_2022_et_00274','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',274,'12.6.8. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_source_item('et_ocs_174_2022',274,'12.6.8').
et_source_location('et_ocs_174_2022',274,pages([42])).
et_specification('et_ocs_174_2022',274,'cloud_contact_center','documented_item','12.6.8. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_provenance('c174_2022_et_00274','et_ocs_174_2022',paragraphs([274])).
et_provenance_page('c174_2022_et_00274','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00274','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00275','ET 13','13. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c174_2022_et_00275','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',275,'13. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_174_2022',275,'13').
et_source_location('et_ocs_174_2022',275,pages([42])).
et_specification('et_ocs_174_2022',275,'cloud_contact_center','documented_item','13. SERVIÇO DE SUPORTE TÉCNICO').
et_provenance('c174_2022_et_00275','et_ocs_174_2022',paragraphs([275])).
et_provenance_page('c174_2022_et_00275','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00275','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00276','ET 13.1','13.1. A CONTRATADA deverá fornecer suporte técnico e manutenção corretiva durante a vigência do contrato, para todos os componentes, subsistemas e equipamentos integrantes da solução ofertada, a contar da data de emissão do Termo de Recebimento Definitivo, consistindo na administração, operação e manutenção, com cobertura para eventuais falhas e/ou problemas, defeitos de fabricação, mão de obra, programação e quaisquer outros problemas que venham a interferir no perfeito funcionamento da solução ofertada em nuvem.').
clause_of('c174_2022_et_00276','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',276,'13.1. A CONTRATADA deverá fornecer suporte técnico e manutenção corretiva durante a vigência do contrato, para todos os componentes, subsistemas e equipamentos integrantes da solução ofertada, a contar da data de emissão do Termo de Recebimento Definitivo, consistindo na administração, operação e manutenção, com cobertura para eventuais falhas e/ou problemas, defeitos de fabricação, mão de obra, programação e quaisquer outros problemas que venham a interferir no perfeito funcionamento da solução ofertada em nuvem.').
et_source_item('et_ocs_174_2022',276,'13.1').
et_source_location('et_ocs_174_2022',276,pages([42])).
et_specification('et_ocs_174_2022',276,'cloud_contact_center','documented_item','13.1. A CONTRATADA deverá fornecer suporte técnico e manutenção corretiva durante a vigência do contrato, para todos os componentes, subsistemas e equipamentos integrantes da solução ofertada, a contar da data de emissão do Termo de Recebimento Definitivo, consistindo na administração, operação e manutenção, com cobertura para eventuais falhas e/ou problemas, defeitos de fabricação, mão de obra, programação e quaisquer outros problemas que venham a interferir no perfeito funcionamento da solução ofertada em nuvem.').
et_provenance('c174_2022_et_00276','et_ocs_174_2022',paragraphs([276])).
et_provenance_page('c174_2022_et_00276','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00276','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00277','ET 13.2','13.2. A prestação do Serviço de Suporte Técnico deverá fazer parte da solução contratada e não caberá cobrança adicional por qualquer serviço dessa natureza.').
clause_of('c174_2022_et_00277','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',277,'13.2. A prestação do Serviço de Suporte Técnico deverá fazer parte da solução contratada e não caberá cobrança adicional por qualquer serviço dessa natureza.').
et_source_item('et_ocs_174_2022',277,'13.2').
et_source_location('et_ocs_174_2022',277,pages([42])).
et_specification('et_ocs_174_2022',277,'cloud_contact_center','documented_item','13.2. A prestação do Serviço de Suporte Técnico deverá fazer parte da solução contratada e não caberá cobrança adicional por qualquer serviço dessa natureza.').
et_provenance('c174_2022_et_00277','et_ocs_174_2022',paragraphs([277])).
et_provenance_page('c174_2022_et_00277','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00277','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00278','ET 13.3','13.3. O suporte técnico e a manutenção corretiva deverão ser realizados em período integral, 24 horas por dia, 7 dias por semana, inclusive feriados, para garantir o efetivo funcionamento da solução em nuvem e adequada prestação do serviço contratado.').
clause_of('c174_2022_et_00278','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',278,'13.3. O suporte técnico e a manutenção corretiva deverão ser realizados em período integral, 24 horas por dia, 7 dias por semana, inclusive feriados, para garantir o efetivo funcionamento da solução em nuvem e adequada prestação do serviço contratado.').
et_source_item('et_ocs_174_2022',278,'13.3').
et_source_location('et_ocs_174_2022',278,pages([42])).
et_specification('et_ocs_174_2022',278,'cloud_contact_center','documented_item','13.3. O suporte técnico e a manutenção corretiva deverão ser realizados em período integral, 24 horas por dia, 7 dias por semana, inclusive feriados, para garantir o efetivo funcionamento da solução em nuvem e adequada prestação do serviço contratado.').
et_provenance('c174_2022_et_00278','et_ocs_174_2022',paragraphs([278])).
et_provenance_page('c174_2022_et_00278','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00278','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00279','ET 13.4','13.4. São obrigações da CONTRATADA:').
clause_of('c174_2022_et_00279','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',279,'13.4. São obrigações da CONTRATADA:').
et_source_item('et_ocs_174_2022',279,'13.4').
et_source_location('et_ocs_174_2022',279,pages([42])).
et_specification('et_ocs_174_2022',279,'cloud_contact_center','documented_item','13.4. São obrigações da CONTRATADA:').
et_provenance('c174_2022_et_00279','et_ocs_174_2022',paragraphs([279])).
et_provenance_page('c174_2022_et_00279','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00279','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00280','ET 13.4.1','13.4.1. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento;').
clause_of('c174_2022_et_00280','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',280,'13.4.1. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento;').
et_source_item('et_ocs_174_2022',280,'13.4.1').
et_source_location('et_ocs_174_2022',280,pages([42])).
et_specification('et_ocs_174_2022',280,'cloud_contact_center','documented_item','13.4.1. Resolver quaisquer problemas na solução contratada que limitem ou impeçam o seu funcionamento;').
et_provenance('c174_2022_et_00280','et_ocs_174_2022',paragraphs([280])).
et_provenance_page('c174_2022_et_00280','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00280','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00281','ET 13.4.2','13.4.2. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos em algum componente;').
clause_of('c174_2022_et_00281','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',281,'13.4.2. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos em algum componente;').
et_source_item('et_ocs_174_2022',281,'13.4.2').
et_source_location('et_ocs_174_2022',281,pages([42])).
et_specification('et_ocs_174_2022',281,'cloud_contact_center','documented_item','13.4.2. Configurar, atualizar e/ou substituir funcionalidades da solução contratada quando da constatação de falhas ou defeitos em algum componente;').
et_provenance('c174_2022_et_00281','et_ocs_174_2022',paragraphs([281])).
et_provenance_page('c174_2022_et_00281','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00281','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00282','ET 13.4.3','13.4.3. Realizar as atualizações de versões e aplicação de correções de segurança recomendadas pelos fabricantes para todos os componentes fornecidos como parte da solução contratada;').
clause_of('c174_2022_et_00282','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',282,'13.4.3. Realizar as atualizações de versões e aplicação de correções de segurança recomendadas pelos fabricantes para todos os componentes fornecidos como parte da solução contratada;').
et_source_item('et_ocs_174_2022',282,'13.4.3').
et_source_location('et_ocs_174_2022',282,pages([42])).
et_specification('et_ocs_174_2022',282,'cloud_contact_center','documented_item','13.4.3. Realizar as atualizações de versões e aplicação de correções de segurança recomendadas pelos fabricantes para todos os componentes fornecidos como parte da solução contratada;').
et_provenance('c174_2022_et_00282','et_ocs_174_2022',paragraphs([282])).
et_provenance_page('c174_2022_et_00282','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00282','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00283','ET 13.4.4','13.4.4. Atender os chamados técnicos dentro dos prazos estabelecidos nos Níveis Mínimos de Serviço, consoante à tabela disposta no item 14.4;').
clause_of('c174_2022_et_00283','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',283,'13.4.4. Atender os chamados técnicos dentro dos prazos estabelecidos nos Níveis Mínimos de Serviço, consoante à tabela disposta no item 14.4;').
et_source_item('et_ocs_174_2022',283,'13.4.4').
et_source_location('et_ocs_174_2022',283,pages([42])).
et_specification('et_ocs_174_2022',283,'cloud_contact_center','documented_item','13.4.4. Atender os chamados técnicos dentro dos prazos estabelecidos nos Níveis Mínimos de Serviço, consoante à tabela disposta no item 14.4;').
et_provenance('c174_2022_et_00283','et_ocs_174_2022',paragraphs([283])).
et_provenance_page('c174_2022_et_00283','et_ocs_174_2022',pages([42])).
et_clause_scope('c174_2022_et_00283','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00284','ET 13.4.5','13.4.5. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas de segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES;').
clause_of('c174_2022_et_00284','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',284,'13.4.5. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas de segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES;').
et_source_item('et_ocs_174_2022',284,'13.4.5').
et_source_location('et_ocs_174_2022',284,pages([43])).
et_specification('et_ocs_174_2022',284,'cloud_contact_center','documented_item','13.4.5. Comunicar ao BNDES a descoberta de problemas, bugs, limitações e falhas de segurança, em qualquer componente da solução contratada e em tempos adequados à gravidade, segurança e disponibilidade dos serviços e das informações do BNDES;').
et_provenance('c174_2022_et_00284','et_ocs_174_2022',paragraphs([284])).
et_provenance_page('c174_2022_et_00284','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00284','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00285','ET 13.4.6','13.4.6. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente;').
clause_of('c174_2022_et_00285','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',285,'13.4.6. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente;').
et_source_item('et_ocs_174_2022',285,'13.4.6').
et_source_location('et_ocs_174_2022',285,pages([43])).
et_specification('et_ocs_174_2022',285,'cloud_contact_center','documented_item','13.4.6. Responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades e serviços do ambiente;').
et_provenance('c174_2022_et_00285','et_ocs_174_2022',paragraphs([285])).
et_provenance_page('c174_2022_et_00285','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00285','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00286','ET 13.5','13.5. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. A CONTRATADA terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela fabricante para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e deverá conter o planejamento e ações para mitigar ou eliminar a vulnerabilidade. A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
clause_of('c174_2022_et_00286','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',286,'13.5. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. A CONTRATADA terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela fabricante para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e deverá conter o planejamento e ações para mitigar ou eliminar a vulnerabilidade. A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
et_source_item('et_ocs_174_2022',286,'13.5').
et_source_location('et_ocs_174_2022',286,pages([43])).
et_specification('et_ocs_174_2022',286,'cloud_contact_center','documented_item','13.5. O BNDES deverá ser comunicado de todas as vulnerabilidades de segurança que venham a ser descobertas na solução contratada. A CONTRATADA terá até 2 dias úteis a partir da data de anúncio da vulnerabilidade pela fabricante para realizar a comunicação. A comunicação se dará através de e-mail (ou ligação telefônica nos casos mais graves) para o Gestor do contrato e deverá conter o planejamento e ações para mitigar ou eliminar a vulnerabilidade. A comunicação deverá ocorrer no mesmo dia nos casos de falha de segurança grave e exploração em andamento.').
et_provenance('c174_2022_et_00286','et_ocs_174_2022',paragraphs([286])).
et_provenance_page('c174_2022_et_00286','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00286','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00287','ET 13.6','13.6. A CONTRATADA deverá garantir e manter, em pleno funcionamento, o monitoramento da solução ofertada, 24 horas por dia, 7 dias por semana, inclusive feriados, de modo a identificar possíveis falhas de forma preventiva, para que sejam adotadas medidas proativas para reparo das falhas que vierem a ser identificadas, tais como lentidão de sistema, consumo do link de dados redundante, paralisação do serviço, falha de energia elétrica, etc.').
clause_of('c174_2022_et_00287','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',287,'13.6. A CONTRATADA deverá garantir e manter, em pleno funcionamento, o monitoramento da solução ofertada, 24 horas por dia, 7 dias por semana, inclusive feriados, de modo a identificar possíveis falhas de forma preventiva, para que sejam adotadas medidas proativas para reparo das falhas que vierem a ser identificadas, tais como lentidão de sistema, consumo do link de dados redundante, paralisação do serviço, falha de energia elétrica, etc.').
et_source_item('et_ocs_174_2022',287,'13.6').
et_source_location('et_ocs_174_2022',287,pages([43])).
et_specification('et_ocs_174_2022',287,'cloud_contact_center','documented_item','13.6. A CONTRATADA deverá garantir e manter, em pleno funcionamento, o monitoramento da solução ofertada, 24 horas por dia, 7 dias por semana, inclusive feriados, de modo a identificar possíveis falhas de forma preventiva, para que sejam adotadas medidas proativas para reparo das falhas que vierem a ser identificadas, tais como lentidão de sistema, consumo do link de dados redundante, paralisação do serviço, falha de energia elétrica, etc.').
et_provenance('c174_2022_et_00287','et_ocs_174_2022',paragraphs([287])).
et_provenance_page('c174_2022_et_00287','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00287','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00288','ET 13.7','13.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, seja por email, número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
clause_of('c174_2022_et_00288','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',288,'13.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, seja por email, número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
et_source_item('et_ocs_174_2022',288,'13.7').
et_source_location('et_ocs_174_2022',288,pages([43])).
et_specification('et_ocs_174_2022',288,'cloud_contact_center','documented_item','13.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, seja por email, número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
et_provenance('c174_2022_et_00288','et_ocs_174_2022',paragraphs([288])).
et_provenance_page('c174_2022_et_00288','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00288','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00289','ET 13.8','13.8. O primeiro atendimento deverá ser feito em língua portuguesa.').
clause_of('c174_2022_et_00289','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',289,'13.8. O primeiro atendimento deverá ser feito em língua portuguesa.').
et_source_item('et_ocs_174_2022',289,'13.8').
et_source_location('et_ocs_174_2022',289,pages([43])).
et_specification('et_ocs_174_2022',289,'cloud_contact_center','documented_item','13.8. O primeiro atendimento deverá ser feito em língua portuguesa.').
et_provenance('c174_2022_et_00289','et_ocs_174_2022',paragraphs([289])).
et_provenance_page('c174_2022_et_00289','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00289','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00290','ET 13.9','13.9. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA devendo fornecer uma numeração única e sequencial para cada registro, data e hora de abertura e fechamento do chamado e, ainda, permitir o cancelamento e consulta dos chamados.').
clause_of('c174_2022_et_00290','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',290,'13.9. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA devendo fornecer uma numeração única e sequencial para cada registro, data e hora de abertura e fechamento do chamado e, ainda, permitir o cancelamento e consulta dos chamados.').
et_source_item('et_ocs_174_2022',290,'13.9').
et_source_location('et_ocs_174_2022',290,pages([43])).
et_specification('et_ocs_174_2022',290,'cloud_contact_center','documented_item','13.9. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA devendo fornecer uma numeração única e sequencial para cada registro, data e hora de abertura e fechamento do chamado e, ainda, permitir o cancelamento e consulta dos chamados.').
et_provenance('c174_2022_et_00290','et_ocs_174_2022',paragraphs([290])).
et_provenance_page('c174_2022_et_00290','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00290','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00291','ET 13.10','13.10. A CONTRATADA deverá disponibilizar, mensalmente, uma planilha contendo a relação de chamados técnicos abertos no período com, no mínimo as seguintes informações: i. Data e hora de abertura; ii. Identificação do solicitante; iii. Descrição do chamado; iv. Data e hora de fechamento; v. Identificação do responsável pela conclusão.').
clause_of('c174_2022_et_00291','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',291,'13.10. A CONTRATADA deverá disponibilizar, mensalmente, uma planilha contendo a relação de chamados técnicos abertos no período com, no mínimo as seguintes informações: i. Data e hora de abertura; ii. Identificação do solicitante; iii. Descrição do chamado; iv. Data e hora de fechamento; v. Identificação do responsável pela conclusão.').
et_source_item('et_ocs_174_2022',291,'13.10').
et_source_location('et_ocs_174_2022',291,pages([43])).
et_specification('et_ocs_174_2022',291,'cloud_contact_center','documented_item','13.10. A CONTRATADA deverá disponibilizar, mensalmente, uma planilha contendo a relação de chamados técnicos abertos no período com, no mínimo as seguintes informações: i. Data e hora de abertura; ii. Identificação do solicitante; iii. Descrição do chamado; iv. Data e hora de fechamento; v. Identificação do responsável pela conclusão.').
et_provenance('c174_2022_et_00291','et_ocs_174_2022',paragraphs([291])).
et_provenance_page('c174_2022_et_00291','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00291','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00292','ET 14','14. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
clause_of('c174_2022_et_00292','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',292,'14. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
et_source_item('et_ocs_174_2022',292,'14').
et_source_location('et_ocs_174_2022',292,pages([43])).
et_specification('et_ocs_174_2022',292,'cloud_contact_center','documented_item','14. NÍVEIS MÍNIMOS DE SERVIÇO (NMS)').
et_provenance('c174_2022_et_00292','et_ocs_174_2022',paragraphs([292])).
et_provenance_page('c174_2022_et_00292','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00292','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00293','ET 14.1','14.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana.').
clause_of('c174_2022_et_00293','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',293,'14.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana.').
et_source_item('et_ocs_174_2022',293,'14.1').
et_source_location('et_ocs_174_2022',293,pages([43])).
et_specification('et_ocs_174_2022',293,'cloud_contact_center','documented_item','14.1. Ao abrir um chamado de suporte técnico, o BNDES poderá classificá-lo nos níveis de severidade indicados na tabela abaixo, junto com os respectivos prazos máximos de resolução. A abertura de chamado deve estar disponível 24 horas por dia, 7 dias por semana.').
et_provenance('c174_2022_et_00293','et_ocs_174_2022',paragraphs([293])).
et_provenance_page('c174_2022_et_00293','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00293','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00294','ET 14.2','14.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço, com os respectivos descontos para os casos de inconformidade no tratamento dos chamados relacionados a estes serviços conforme descrito no subitem 14.4.').
clause_of('c174_2022_et_00294','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',294,'14.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço, com os respectivos descontos para os casos de inconformidade no tratamento dos chamados relacionados a estes serviços conforme descrito no subitem 14.4.').
et_source_item('et_ocs_174_2022',294,'14.2').
et_source_location('et_ocs_174_2022',294,pages([43])).
et_specification('et_ocs_174_2022',294,'cloud_contact_center','documented_item','14.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço, com os respectivos descontos para os casos de inconformidade no tratamento dos chamados relacionados a estes serviços conforme descrito no subitem 14.4.').
et_provenance('c174_2022_et_00294','et_ocs_174_2022',paragraphs([294])).
et_provenance_page('c174_2022_et_00294','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00294','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00295','ET 14.3','14.3. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 14.4 implicará aplicação dos ajustes de pagamento citados no subitem 15.1.').
clause_of('c174_2022_et_00295','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',295,'14.3. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 14.4 implicará aplicação dos ajustes de pagamento citados no subitem 15.1.').
et_source_item('et_ocs_174_2022',295,'14.3').
et_source_location('et_ocs_174_2022',295,pages([43])).
et_specification('et_ocs_174_2022',295,'cloud_contact_center','documented_item','14.3. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 14.4 implicará aplicação dos ajustes de pagamento citados no subitem 15.1.').
et_provenance('c174_2022_et_00295','et_ocs_174_2022',paragraphs([295])).
et_provenance_page('c174_2022_et_00295','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_et_00295','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00296','ET 14.4','14.4. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo Máximo de Prioridade Tipo de demanda Resolução Solicitações de recuperação de falhas graves, relacionadas à interrupção total ou parcial do serviço prestado. Nível 0 Até 3 (três) horas corridas Inclui qualquer tipo de falha sistêmica relacionada ao funcionamento da central de atendimento ou da comunicação VoIP. Solicitações de recuperação de falhas menores, não relacionadas a interrupções do serviço, mas à Até 24 (vinte e quatro) Nível 1 degradação de qualidade ou funcionalidades do horas corridas. serviço. Solicitações para mudança nas configurações da central de atendimento (filas, URAS, Relatórios, etc), não relacionadas a falhas. Até 48 (quarenta e oito) Nível 2 horas corridas Alterações em parâmetros e campos dos bilhetes CDR gerados para tarifação. Solicitações para mudanças na infraestrutura de Nível 3 entroncamento, conexão à internet e roteamento de Até 7 (sete) dias corridos chamadas. Criação ou adequação de integrações da central com sistemas e bancos de dados internos do BNDES. Geração de relatórios e demais levantamentos Até 14 (quatorze) dias Nível 4 históricos de informações sobre a prestação do corridos serviço; Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
clause_of('c174_2022_et_00296','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',296,'14.4. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo Máximo de Prioridade Tipo de demanda Resolução Solicitações de recuperação de falhas graves, relacionadas à interrupção total ou parcial do serviço prestado. Nível 0 Até 3 (três) horas corridas Inclui qualquer tipo de falha sistêmica relacionada ao funcionamento da central de atendimento ou da comunicação VoIP. Solicitações de recuperação de falhas menores, não relacionadas a interrupções do serviço, mas à Até 24 (vinte e quatro) Nível 1 degradação de qualidade ou funcionalidades do horas corridas. serviço. Solicitações para mudança nas configurações da central de atendimento (filas, URAS, Relatórios, etc), não relacionadas a falhas. Até 48 (quarenta e oito) Nível 2 horas corridas Alterações em parâmetros e campos dos bilhetes CDR gerados para tarifação. Solicitações para mudanças na infraestrutura de Nível 3 entroncamento, conexão à internet e roteamento de Até 7 (sete) dias corridos chamadas. Criação ou adequação de integrações da central com sistemas e bancos de dados internos do BNDES. Geração de relatórios e demais levantamentos Até 14 (quatorze) dias Nível 4 históricos de informações sobre a prestação do corridos serviço; Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
et_source_item('et_ocs_174_2022',296,'14.4').
et_source_location('et_ocs_174_2022',296,pages([44])).
et_specification('et_ocs_174_2022',296,'cloud_contact_center','documented_item','14.4. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo Máximo de Prioridade Tipo de demanda Resolução Solicitações de recuperação de falhas graves, relacionadas à interrupção total ou parcial do serviço prestado. Nível 0 Até 3 (três) horas corridas Inclui qualquer tipo de falha sistêmica relacionada ao funcionamento da central de atendimento ou da comunicação VoIP. Solicitações de recuperação de falhas menores, não relacionadas a interrupções do serviço, mas à Até 24 (vinte e quatro) Nível 1 degradação de qualidade ou funcionalidades do horas corridas. serviço. Solicitações para mudança nas configurações da central de atendimento (filas, URAS, Relatórios, etc), não relacionadas a falhas. Até 48 (quarenta e oito) Nível 2 horas corridas Alterações em parâmetros e campos dos bilhetes CDR gerados para tarifação. Solicitações para mudanças na infraestrutura de Nível 3 entroncamento, conexão à internet e roteamento de Até 7 (sete) dias corridos chamadas. Criação ou adequação de integrações da central com sistemas e bancos de dados internos do BNDES. Geração de relatórios e demais levantamentos Até 14 (quatorze) dias Nível 4 históricos de informações sobre a prestação do corridos serviço; Solicitações diversas relacionadas ao serviço e não incluídas nos itens acima.').
et_provenance('c174_2022_et_00296','et_ocs_174_2022',paragraphs([296])).
et_provenance_page('c174_2022_et_00296','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00296','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00297','ET 14.5','14.5. Os níveis de prioridade relacionados na tabela apresentada no subitem 14.4 foram definidos segundo prioridades que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de tempo de resolução. Quanto menor o nível de prioridade, menor será o tempo máximo aceitável de resolução.').
clause_of('c174_2022_et_00297','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',297,'14.5. Os níveis de prioridade relacionados na tabela apresentada no subitem 14.4 foram definidos segundo prioridades que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de tempo de resolução. Quanto menor o nível de prioridade, menor será o tempo máximo aceitável de resolução.').
et_source_item('et_ocs_174_2022',297,'14.5').
et_source_location('et_ocs_174_2022',297,pages([44])).
et_specification('et_ocs_174_2022',297,'cloud_contact_center','documented_item','14.5. Os níveis de prioridade relacionados na tabela apresentada no subitem 14.4 foram definidos segundo prioridades que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de tempo de resolução. Quanto menor o nível de prioridade, menor será o tempo máximo aceitável de resolução.').
et_provenance('c174_2022_et_00297','et_ocs_174_2022',paragraphs([297])).
et_provenance_page('c174_2022_et_00297','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00297','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00298','ET 14.6','14.6. A CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar os tempos de resolução elencados.').
clause_of('c174_2022_et_00298','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',298,'14.6. A CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar os tempos de resolução elencados.').
et_source_item('et_ocs_174_2022',298,'14.6').
et_source_location('et_ocs_174_2022',298,pages([44])).
et_specification('et_ocs_174_2022',298,'cloud_contact_center','documented_item','14.6. A CONTRATADA não poderá questionar a classificação inicial realizada pelo BNDES, devendo observar os tempos de resolução elencados.').
et_provenance('c174_2022_et_00298','et_ocs_174_2022',paragraphs([298])).
et_provenance_page('c174_2022_et_00298','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00298','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00299','ET 14.7','14.7. Mensalmente a CONTRATADA deverá prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
clause_of('c174_2022_et_00299','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',299,'14.7. Mensalmente a CONTRATADA deverá prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
et_source_item('et_ocs_174_2022',299,'14.7').
et_source_location('et_ocs_174_2022',299,pages([44])).
et_specification('et_ocs_174_2022',299,'cloud_contact_center','documented_item','14.7. Mensalmente a CONTRATADA deverá prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
et_provenance('c174_2022_et_00299','et_ocs_174_2022',paragraphs([299])).
et_provenance_page('c174_2022_et_00299','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00299','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00300','ET 14.8','14.8. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
clause_of('c174_2022_et_00300','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',300,'14.8. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
et_source_item('et_ocs_174_2022',300,'14.8').
et_source_location('et_ocs_174_2022',300,pages([44])).
et_specification('et_ocs_174_2022',300,'cloud_contact_center','documented_item','14.8. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
et_provenance('c174_2022_et_00300','et_ocs_174_2022',paragraphs([300])).
et_provenance_page('c174_2022_et_00300','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00300','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00301','ET 14.9','14.9. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
clause_of('c174_2022_et_00301','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',301,'14.9. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
et_source_item('et_ocs_174_2022',301,'14.9').
et_source_location('et_ocs_174_2022',301,pages([44])).
et_specification('et_ocs_174_2022',301,'cloud_contact_center','documented_item','14.9. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
et_provenance('c174_2022_et_00301','et_ocs_174_2022',paragraphs([301])).
et_provenance_page('c174_2022_et_00301','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00301','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00302','ET 14.10','14.10. Não serão considerados os eventos de paradas programadas, isto é, paradas previamente acordadas com o BNDES, com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução, oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
clause_of('c174_2022_et_00302','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',302,'14.10. Não serão considerados os eventos de paradas programadas, isto é, paradas previamente acordadas com o BNDES, com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução, oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_source_item('et_ocs_174_2022',302,'14.10').
et_source_location('et_ocs_174_2022',302,pages([44])).
et_specification('et_ocs_174_2022',302,'cloud_contact_center','documented_item','14.10. Não serão considerados os eventos de paradas programadas, isto é, paradas previamente acordadas com o BNDES, com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução, oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_provenance('c174_2022_et_00302','et_ocs_174_2022',paragraphs([302])).
et_provenance_page('c174_2022_et_00302','et_ocs_174_2022',pages([44])).
et_clause_scope('c174_2022_et_00302','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00303','ET 14.11','14.11. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) falha em algum equipamento de propriedade do BNDES; b) falha decorrente de procedimentos operacionais do BNDES; c) falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
clause_of('c174_2022_et_00303','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',303,'14.11. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) falha em algum equipamento de propriedade do BNDES; b) falha decorrente de procedimentos operacionais do BNDES; c) falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
et_source_item('et_ocs_174_2022',303,'14.11').
et_source_location('et_ocs_174_2022',303,pages([45])).
et_specification('et_ocs_174_2022',303,'cloud_contact_center','documented_item','14.11. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) falha em algum equipamento de propriedade do BNDES; b) falha decorrente de procedimentos operacionais do BNDES; c) falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
et_provenance('c174_2022_et_00303','et_ocs_174_2022',paragraphs([303])).
et_provenance_page('c174_2022_et_00303','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00303','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00304','ET 14.12','14.12. A contagem dos prazos especificados no subitem 14.4 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
clause_of('c174_2022_et_00304','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',304,'14.12. A contagem dos prazos especificados no subitem 14.4 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
et_source_item('et_ocs_174_2022',304,'14.12').
et_source_location('et_ocs_174_2022',304,pages([45])).
et_specification('et_ocs_174_2022',304,'cloud_contact_center','documented_item','14.12. A contagem dos prazos especificados no subitem 14.4 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
et_provenance('c174_2022_et_00304','et_ocs_174_2022',paragraphs([304])).
et_provenance_page('c174_2022_et_00304','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00304','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00305','ET 14.13','14.13. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará: a) Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico; e b) Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada. c) A CONTRATADA não estará autorizada a encerrar quaisquer chamados sem a anuência do BNDES.').
clause_of('c174_2022_et_00305','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',305,'14.13. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará: a) Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico; e b) Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada. c) A CONTRATADA não estará autorizada a encerrar quaisquer chamados sem a anuência do BNDES.').
et_source_item('et_ocs_174_2022',305,'14.13').
et_source_location('et_ocs_174_2022',305,pages([45])).
et_specification('et_ocs_174_2022',305,'cloud_contact_center','documented_item','14.13. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará: a) Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico; e b) Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada. c) A CONTRATADA não estará autorizada a encerrar quaisquer chamados sem a anuência do BNDES.').
et_provenance('c174_2022_et_00305','et_ocs_174_2022',paragraphs([305])).
et_provenance_page('c174_2022_et_00305','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00305','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00306','ET 14.14','14.14. Os prazos máximos estipulados no subitem 14.4 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
clause_of('c174_2022_et_00306','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',306,'14.14. Os prazos máximos estipulados no subitem 14.4 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
et_source_item('et_ocs_174_2022',306,'14.14').
et_source_location('et_ocs_174_2022',306,pages([45])).
et_specification('et_ocs_174_2022',306,'cloud_contact_center','documented_item','14.14. Os prazos máximos estipulados no subitem 14.4 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
et_provenance('c174_2022_et_00306','et_ocs_174_2022',paragraphs([306])).
et_provenance_page('c174_2022_et_00306','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00306','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00307','ET 15','15. AJUSTES DE PAGAMENTO').
clause_of('c174_2022_et_00307','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',307,'15. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_174_2022',307,'15').
et_source_location('et_ocs_174_2022',307,pages([45])).
et_specification('et_ocs_174_2022',307,'cloud_contact_center','documented_item','15. AJUSTES DE PAGAMENTO').
et_provenance('c174_2022_et_00307','et_ocs_174_2022',paragraphs([307])).
et_provenance_page('c174_2022_et_00307','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00307','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00308','ET 15.1','15.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 9.3 e 9.4, ficam fixadas as seguintes regras de ajustes nos pagamentos: Período de descumprimento Ajuste no pagamento do serviço de treinamento, subitem').
clause_of('c174_2022_et_00308','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',308,'15.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 9.3 e 9.4, ficam fixadas as seguintes regras de ajustes nos pagamentos: Período de descumprimento Ajuste no pagamento do serviço de treinamento, subitem').
et_source_item('et_ocs_174_2022',308,'15.1').
et_source_location('et_ocs_174_2022',308,pages([45])).
et_specification('et_ocs_174_2022',308,'cloud_contact_center','documented_item','15.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 9.3 e 9.4, ficam fixadas as seguintes regras de ajustes nos pagamentos: Período de descumprimento Ajuste no pagamento do serviço de treinamento, subitem').
et_provenance('c174_2022_et_00308','et_ocs_174_2022',paragraphs([308])).
et_provenance_page('c174_2022_et_00308','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00308','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00309','ET 9.3','9.3 De 1(um) até 30 (trinta) dias Redução de 1% (um por cento) do pagamento referente ao corridos de atraso valor do treinamento por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente ao Superior a 30 (trinta) dias corridos valor do treinamento, relativamente aos 30 primeiros dias de de atraso atraso, e sujeição de aplicação das penalidades previstas no item 16. Período de descumprimento Ajuste no pagamento do serviço de instalação, subitem').
clause_of('c174_2022_et_00309','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',309,'9.3 De 1(um) até 30 (trinta) dias Redução de 1% (um por cento) do pagamento referente ao corridos de atraso valor do treinamento por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente ao Superior a 30 (trinta) dias corridos valor do treinamento, relativamente aos 30 primeiros dias de de atraso atraso, e sujeição de aplicação das penalidades previstas no item 16. Período de descumprimento Ajuste no pagamento do serviço de instalação, subitem').
et_source_item('et_ocs_174_2022',309,'9.3').
et_source_location('et_ocs_174_2022',309,pages([45])).
et_specification('et_ocs_174_2022',309,'cloud_contact_center','documented_item','9.3 De 1(um) até 30 (trinta) dias Redução de 1% (um por cento) do pagamento referente ao corridos de atraso valor do treinamento por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente ao Superior a 30 (trinta) dias corridos valor do treinamento, relativamente aos 30 primeiros dias de de atraso atraso, e sujeição de aplicação das penalidades previstas no item 16. Período de descumprimento Ajuste no pagamento do serviço de instalação, subitem').
et_provenance('c174_2022_et_00309','et_ocs_174_2022',paragraphs([309])).
et_provenance_page('c174_2022_et_00309','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00309','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00310','ET 9.4','9.4 De 1(um) até 30 (trinta) dias Redução de 1,0% (um por cento) do pagamento referente ao corridos de atraso valor da respectiva instalação por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente Superior a 30 (trinta) dias corridos ao valor da respectiva instalação, relativamente aos 30 de atraso primeiros dias de atraso, e sujeição de aplicação das penalidades previstas no item 16.').
clause_of('c174_2022_et_00310','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',310,'9.4 De 1(um) até 30 (trinta) dias Redução de 1,0% (um por cento) do pagamento referente ao corridos de atraso valor da respectiva instalação por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente Superior a 30 (trinta) dias corridos ao valor da respectiva instalação, relativamente aos 30 de atraso primeiros dias de atraso, e sujeição de aplicação das penalidades previstas no item 16.').
et_source_item('et_ocs_174_2022',310,'9.4').
et_source_location('et_ocs_174_2022',310,pages([45])).
et_specification('et_ocs_174_2022',310,'cloud_contact_center','documented_item','9.4 De 1(um) até 30 (trinta) dias Redução de 1,0% (um por cento) do pagamento referente ao corridos de atraso valor da respectiva instalação por dia corrido de atraso. Redução de 30% (trinta por cento) do pagamento referente Superior a 30 (trinta) dias corridos ao valor da respectiva instalação, relativamente aos 30 de atraso primeiros dias de atraso, e sujeição de aplicação das penalidades previstas no item 16.').
et_provenance('c174_2022_et_00310','et_ocs_174_2022',paragraphs([310])).
et_provenance_page('c174_2022_et_00310','et_ocs_174_2022',pages([45])).
et_clause_scope('c174_2022_et_00310','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00311','ET 15.2','15.2. No caso de não atingimento do indicador de disponibilidade mensal previsto no item 6.1.9, o percentual de desconto será equivalente a um chamado de prioridade nível 0.').
clause_of('c174_2022_et_00311','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',311,'15.2. No caso de não atingimento do indicador de disponibilidade mensal previsto no item 6.1.9, o percentual de desconto será equivalente a um chamado de prioridade nível 0.').
et_source_item('et_ocs_174_2022',311,'15.2').
et_source_location('et_ocs_174_2022',311,pages([46])).
et_specification('et_ocs_174_2022',311,'cloud_contact_center','documented_item','15.2. No caso de não atingimento do indicador de disponibilidade mensal previsto no item 6.1.9, o percentual de desconto será equivalente a um chamado de prioridade nível 0.').
et_provenance('c174_2022_et_00311','et_ocs_174_2022',paragraphs([311])).
et_provenance_page('c174_2022_et_00311','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00311','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00312','ET 15.3','15.3. Os ajustes estabelecidos no item 15.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
clause_of('c174_2022_et_00312','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',312,'15.3. Os ajustes estabelecidos no item 15.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_174_2022',312,'15.3').
et_source_location('et_ocs_174_2022',312,pages([46])).
et_specification('et_ocs_174_2022',312,'cloud_contact_center','documented_item','15.3. Os ajustes estabelecidos no item 15.1 serão comunicados à CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissão da respectiva fatura.').
et_provenance('c174_2022_et_00312','et_ocs_174_2022',paragraphs([312])).
et_provenance_page('c174_2022_et_00312','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00312','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00313','ET 15.4','15.4. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados técnicos citados no subitem 14.4, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 1,00% (um por cento) Nível 1 0,50% (meio por cento) Nível 2 0,50% (meio por cento) Nível 3 1,00% (um por cento) Nível 4 3,00% (três por cento)').
clause_of('c174_2022_et_00313','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',313,'15.4. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados técnicos citados no subitem 14.4, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 1,00% (um por cento) Nível 1 0,50% (meio por cento) Nível 2 0,50% (meio por cento) Nível 3 1,00% (um por cento) Nível 4 3,00% (três por cento)').
et_source_item('et_ocs_174_2022',313,'15.4').
et_source_location('et_ocs_174_2022',313,pages([46])).
et_specification('et_ocs_174_2022',313,'cloud_contact_center','documented_item','15.4. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados técnicos citados no subitem 14.4, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 1,00% (um por cento) Nível 1 0,50% (meio por cento) Nível 2 0,50% (meio por cento) Nível 3 1,00% (um por cento) Nível 4 3,00% (três por cento)').
et_provenance('c174_2022_et_00313','et_ocs_174_2022',paragraphs([313])).
et_provenance_page('c174_2022_et_00313','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00313','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00314','ET 15.5','15.5. Caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Níveis 0 a 2 permaneçam sem solução; e a cada dia excedente em que chamados de Níveis 3 a 4 permaneçam sem solução.').
clause_of('c174_2022_et_00314','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',314,'15.5. Caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Níveis 0 a 2 permaneçam sem solução; e a cada dia excedente em que chamados de Níveis 3 a 4 permaneçam sem solução.').
et_source_item('et_ocs_174_2022',314,'15.5').
et_source_location('et_ocs_174_2022',314,pages([46])).
et_specification('et_ocs_174_2022',314,'cloud_contact_center','documented_item','15.5. Caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Níveis 0 a 2 permaneçam sem solução; e a cada dia excedente em que chamados de Níveis 3 a 4 permaneçam sem solução.').
et_provenance('c174_2022_et_00314','et_ocs_174_2022',paragraphs([314])).
et_provenance_page('c174_2022_et_00314','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00314','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00315','ET 15.6','15.6. O somatório dos percentuais de ajuste de pagamentos estará limitado a 30% do valor da fatura mensal. Caso o somatório dos percentuais de ajuste ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas no subitem 16.1, de acordo com a avaliação do Gestor do Contrato, considerando os seguintes fatores, individualmente ou em grupo: a) O prejuízo causado ao BNDES tenha superado a esfera potencial; b) A CONTRATADA venha durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
clause_of('c174_2022_et_00315','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',315,'15.6. O somatório dos percentuais de ajuste de pagamentos estará limitado a 30% do valor da fatura mensal. Caso o somatório dos percentuais de ajuste ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas no subitem 16.1, de acordo com a avaliação do Gestor do Contrato, considerando os seguintes fatores, individualmente ou em grupo: a) O prejuízo causado ao BNDES tenha superado a esfera potencial; b) A CONTRATADA venha durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_item('et_ocs_174_2022',315,'15.6').
et_source_location('et_ocs_174_2022',315,pages([46])).
et_specification('et_ocs_174_2022',315,'cloud_contact_center','documented_item','15.6. O somatório dos percentuais de ajuste de pagamentos estará limitado a 30% do valor da fatura mensal. Caso o somatório dos percentuais de ajuste ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas no subitem 16.1, de acordo com a avaliação do Gestor do Contrato, considerando os seguintes fatores, individualmente ou em grupo: a) O prejuízo causado ao BNDES tenha superado a esfera potencial; b) A CONTRATADA venha durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_provenance('c174_2022_et_00315','et_ocs_174_2022',paragraphs([315])).
et_provenance_page('c174_2022_et_00315','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00315','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00316','ET 15.7','15.7. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c174_2022_et_00316','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',316,'15.7. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_174_2022',316,'15.7').
et_source_location('et_ocs_174_2022',316,pages([46])).
et_specification('et_ocs_174_2022',316,'cloud_contact_center','documented_item','15.7. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c174_2022_et_00316','et_ocs_174_2022',paragraphs([316])).
et_provenance_page('c174_2022_et_00316','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00316','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00317','ET 16','16. PENALIDADES').
clause_of('c174_2022_et_00317','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',317,'16. PENALIDADES').
et_source_item('et_ocs_174_2022',317,'16').
et_source_location('et_ocs_174_2022',317,pages([46])).
et_specification('et_ocs_174_2022',317,'cloud_contact_center','documented_item','16. PENALIDADES').
et_provenance('c174_2022_et_00317','et_ocs_174_2022',paragraphs([317])).
et_provenance_page('c174_2022_et_00317','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00317','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00318','ET 16.1','16.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência;').
clause_of('c174_2022_et_00318','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',318,'16.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência;').
et_source_item('et_ocs_174_2022',318,'16.1').
et_source_location('et_ocs_174_2022',318,pages([46])).
et_specification('et_ocs_174_2022',318,'cloud_contact_center','documented_item','16.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência;').
et_provenance('c174_2022_et_00318','et_ocs_174_2022',paragraphs([318])).
et_provenance_page('c174_2022_et_00318','et_ocs_174_2022',pages([46])).
et_clause_scope('c174_2022_et_00318','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00319','ET 16.1','b) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de quaisquer obrigações contratuais previstas. c) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c174_2022_et_00319','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',319,'b) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de quaisquer obrigações contratuais previstas. c) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_174_2022',319,'pagina_47').
et_source_location('et_ocs_174_2022',319,pages([47])).
et_specification('et_ocs_174_2022',319,'cloud_contact_center','documented_item','b) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de quaisquer obrigações contratuais previstas. c) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_provenance('c174_2022_et_00319','et_ocs_174_2022',paragraphs([319])).
et_provenance_page('c174_2022_et_00319','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00319','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00320','ET 16.2','16.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
clause_of('c174_2022_et_00320','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',320,'16.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_source_item('et_ocs_174_2022',320,'16.2').
et_source_location('et_ocs_174_2022',320,pages([47])).
et_specification('et_ocs_174_2022',320,'cloud_contact_center','documented_item','16.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_provenance('c174_2022_et_00320','et_ocs_174_2022',paragraphs([320])).
et_provenance_page('c174_2022_et_00320','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00320','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00321','ET 17','17. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c174_2022_et_00321','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',321,'17. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_174_2022',321,'17').
et_source_location('et_ocs_174_2022',321,pages([47])).
et_specification('et_ocs_174_2022',321,'cloud_contact_center','documented_item','17. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_provenance('c174_2022_et_00321','et_ocs_174_2022',paragraphs([321])).
et_provenance_page('c174_2022_et_00321','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00321','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00322','ET 17.1','17.1. Os valores contratuais poderão ser atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice o Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada.').
clause_of('c174_2022_et_00322','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',322,'17.1. Os valores contratuais poderão ser atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice o Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada.').
et_source_item('et_ocs_174_2022',322,'17.1').
et_source_location('et_ocs_174_2022',322,pages([47])).
et_specification('et_ocs_174_2022',322,'cloud_contact_center','documented_item','17.1. Os valores contratuais poderão ser atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice o Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada.').
et_provenance('c174_2022_et_00322','et_ocs_174_2022',paragraphs([322])).
et_provenance_page('c174_2022_et_00322','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00322','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00323','ET 17.2','17.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
clause_of('c174_2022_et_00323','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',323,'17.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_source_item('et_ocs_174_2022',323,'17.2').
et_source_location('et_ocs_174_2022',323,pages([47])).
et_specification('et_ocs_174_2022',323,'cloud_contact_center','documented_item','17.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_provenance('c174_2022_et_00323','et_ocs_174_2022',paragraphs([323])).
et_provenance_page('c174_2022_et_00323','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00323','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00324','ET 18','18. GARANTIA CONTRATUAL').
clause_of('c174_2022_et_00324','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',324,'18. GARANTIA CONTRATUAL').
et_source_item('et_ocs_174_2022',324,'18').
et_source_location('et_ocs_174_2022',324,pages([47])).
et_specification('et_ocs_174_2022',324,'cloud_contact_center','documented_item','18. GARANTIA CONTRATUAL').
et_provenance('c174_2022_et_00324','et_ocs_174_2022',paragraphs([324])).
et_provenance_page('c174_2022_et_00324','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00324','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00325','ET 18.1','18.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação em razão do valor.').
clause_of('c174_2022_et_00325','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',325,'18.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação em razão do valor.').
et_source_item('et_ocs_174_2022',325,'18.1').
et_source_location('et_ocs_174_2022',325,pages([47])).
et_specification('et_ocs_174_2022',325,'cloud_contact_center','documented_item','18.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação em razão do valor.').
et_provenance('c174_2022_et_00325','et_ocs_174_2022',paragraphs([325])).
et_provenance_page('c174_2022_et_00325','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00325','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00326','ET 19','19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c174_2022_et_00326','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',326,'19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_174_2022',326,'19').
et_source_location('et_ocs_174_2022',326,pages([47])).
et_specification('et_ocs_174_2022',326,'cloud_contact_center','documented_item','19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c174_2022_et_00326','et_ocs_174_2022',paragraphs([326])).
et_provenance_page('c174_2022_et_00326','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00326','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00327','ET 19.1','19.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c174_2022_et_00327','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',327,'19.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_174_2022',327,'19.1').
et_source_location('et_ocs_174_2022',327,pages([47])).
et_specification('et_ocs_174_2022',327,'cloud_contact_center','documented_item','19.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c174_2022_et_00327','et_ocs_174_2022',paragraphs([327])).
et_provenance_page('c174_2022_et_00327','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00327','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00328','ET 19.2','19.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c174_2022_et_00328','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',328,'19.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_174_2022',328,'19.2').
et_source_location('et_ocs_174_2022',328,pages([47])).
et_specification('et_ocs_174_2022',328,'cloud_contact_center','documented_item','19.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c174_2022_et_00328','et_ocs_174_2022',paragraphs([328])).
et_provenance_page('c174_2022_et_00328','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00328','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00329','ET 19.3','19.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c174_2022_et_00329','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',329,'19.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_174_2022',329,'19.3').
et_source_location('et_ocs_174_2022',329,pages([47])).
et_specification('et_ocs_174_2022',329,'cloud_contact_center','documented_item','19.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c174_2022_et_00329','et_ocs_174_2022',paragraphs([329])).
et_provenance_page('c174_2022_et_00329','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00329','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00330','ET 19.4','19.4. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c174_2022_et_00330','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',330,'19.4. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_174_2022',330,'19.4').
et_source_location('et_ocs_174_2022',330,pages([47])).
et_specification('et_ocs_174_2022',330,'cloud_contact_center','documented_item','19.4. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c174_2022_et_00330','et_ocs_174_2022',paragraphs([330])).
et_provenance_page('c174_2022_et_00330','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00330','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00331','ET 19.5','19.5. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c174_2022_et_00331','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',331,'19.5. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_174_2022',331,'19.5').
et_source_location('et_ocs_174_2022',331,pages([47])).
et_specification('et_ocs_174_2022',331,'cloud_contact_center','documented_item','19.5. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c174_2022_et_00331','et_ocs_174_2022',paragraphs([331])).
et_provenance_page('c174_2022_et_00331','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00331','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00332','ET 19.6','19.6. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado.').
clause_of('c174_2022_et_00332','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',332,'19.6. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado.').
et_source_item('et_ocs_174_2022',332,'19.6').
et_source_location('et_ocs_174_2022',332,pages([47])).
et_specification('et_ocs_174_2022',332,'cloud_contact_center','documented_item','19.6. A CONTRATADA deve, assim que comunicada pelo BNDES, adotar medidas determinadas pelo Banco Central do Brasil no âmbito das prestações de serviços do objeto contratado.').
et_provenance('c174_2022_et_00332','et_ocs_174_2022',paragraphs([332])).
et_provenance_page('c174_2022_et_00332','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00332','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00333','ET 19.7','19.7. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c174_2022_et_00333','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',333,'19.7. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_174_2022',333,'19.7').
et_source_location('et_ocs_174_2022',333,pages([47])).
et_specification('et_ocs_174_2022',333,'cloud_contact_center','documented_item','19.7. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c174_2022_et_00333','et_ocs_174_2022',paragraphs([333])).
et_provenance_page('c174_2022_et_00333','et_ocs_174_2022',pages([47])).
et_clause_scope('c174_2022_et_00333','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00334','ET 19.8','19.8. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeta CONTRATADA. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada;').
clause_of('c174_2022_et_00334','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',334,'19.8. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeta CONTRATADA. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada;').
et_source_item('et_ocs_174_2022',334,'19.8').
et_source_location('et_ocs_174_2022',334,pages([48])).
et_specification('et_ocs_174_2022',334,'cloud_contact_center','documented_item','19.8. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeta CONTRATADA. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada;').
et_provenance('c174_2022_et_00334','et_ocs_174_2022',paragraphs([334])).
et_provenance_page('c174_2022_et_00334','et_ocs_174_2022',pages([48])).
et_clause_scope('c174_2022_et_00334','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00335','ET 20','20. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c174_2022_et_00335','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',335,'20. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_174_2022',335,'20').
et_source_location('et_ocs_174_2022',335,pages([48])).
et_specification('et_ocs_174_2022',335,'cloud_contact_center','documented_item','20. VALOR ESTIMADO DA CONTRATAÇÃO').
et_provenance('c174_2022_et_00335','et_ocs_174_2022',paragraphs([335])).
et_provenance_page('c174_2022_et_00335','et_ocs_174_2022',pages([48])).
et_clause_scope('c174_2022_et_00335','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00336','ET 20.1','20.1. A tabela a seguir apresenta o valor máximo estimado, sendo observados os valores máximos unitários por serviço (Assinatura mensal, Treinamento e Instalação): VALOR A. Serviços de Unidad VALOR VALOR Qtde. POR assinatura mensal e MENSAL TOTAL UNIDADE Licenças de usuário Tipo I R$ Até 110 UN R$ 225,15 R$ 297.198,00 (agente) 24.766,50 Licenças de usuário Tipo II R$ Até 20 UN R$ 245,15 R$ 58.836,00 (supervisor e gestor) 4.903,00 TOTAL R$ 356.034,00 B. Serviços Complementares Qtde. VALOR TOTAL Serviço de Treinamento (2 turmas) 2 turmas R$ 11.950,00 Serviço de Instalação Primária da Central 1 R$ 26.881,95 de Atendimento TOTAL R$ 38.831,95 TOTAL GLOBAL R$ 394.865,95').
clause_of('c174_2022_et_00336','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',336,'20.1. A tabela a seguir apresenta o valor máximo estimado, sendo observados os valores máximos unitários por serviço (Assinatura mensal, Treinamento e Instalação): VALOR A. Serviços de Unidad VALOR VALOR Qtde. POR assinatura mensal e MENSAL TOTAL UNIDADE Licenças de usuário Tipo I R$ Até 110 UN R$ 225,15 R$ 297.198,00 (agente) 24.766,50 Licenças de usuário Tipo II R$ Até 20 UN R$ 245,15 R$ 58.836,00 (supervisor e gestor) 4.903,00 TOTAL R$ 356.034,00 B. Serviços Complementares Qtde. VALOR TOTAL Serviço de Treinamento (2 turmas) 2 turmas R$ 11.950,00 Serviço de Instalação Primária da Central 1 R$ 26.881,95 de Atendimento TOTAL R$ 38.831,95 TOTAL GLOBAL R$ 394.865,95').
et_source_item('et_ocs_174_2022',336,'20.1').
et_source_location('et_ocs_174_2022',336,pages([48])).
et_specification('et_ocs_174_2022',336,'cloud_contact_center','documented_item','20.1. A tabela a seguir apresenta o valor máximo estimado, sendo observados os valores máximos unitários por serviço (Assinatura mensal, Treinamento e Instalação): VALOR A. Serviços de Unidad VALOR VALOR Qtde. POR assinatura mensal e MENSAL TOTAL UNIDADE Licenças de usuário Tipo I R$ Até 110 UN R$ 225,15 R$ 297.198,00 (agente) 24.766,50 Licenças de usuário Tipo II R$ Até 20 UN R$ 245,15 R$ 58.836,00 (supervisor e gestor) 4.903,00 TOTAL R$ 356.034,00 B. Serviços Complementares Qtde. VALOR TOTAL Serviço de Treinamento (2 turmas) 2 turmas R$ 11.950,00 Serviço de Instalação Primária da Central 1 R$ 26.881,95 de Atendimento TOTAL R$ 38.831,95 TOTAL GLOBAL R$ 394.865,95').
et_provenance('c174_2022_et_00336','et_ocs_174_2022',paragraphs([336])).
et_provenance_page('c174_2022_et_00336','et_ocs_174_2022',pages([48])).
et_clause_scope('c174_2022_et_00336','general').
contract_clause('contrato_ocs_174_2022','c174_2022_et_00337','ET 21','21. CRONOGRAMA DE ATIVIDADES Prazo(dias) 10 20 30 40 50 60 70 80 90 100 Assinatura do contrato > Entrega e preliminares Treinamento TR do Treinamento Instalação Primária TR da Instalação Primária Migração da Central de Atendimento TR Definitivo').
clause_of('c174_2022_et_00337','contrato_ocs_174_2022').
et_source_paragraph('et_ocs_174_2022',337,'21. CRONOGRAMA DE ATIVIDADES Prazo(dias) 10 20 30 40 50 60 70 80 90 100 Assinatura do contrato > Entrega e preliminares Treinamento TR do Treinamento Instalação Primária TR da Instalação Primária Migração da Central de Atendimento TR Definitivo').
et_source_item('et_ocs_174_2022',337,'21').
et_source_location('et_ocs_174_2022',337,pages([48])).
et_specification('et_ocs_174_2022',337,'cloud_contact_center','documented_item','21. CRONOGRAMA DE ATIVIDADES Prazo(dias) 10 20 30 40 50 60 70 80 90 100 Assinatura do contrato > Entrega e preliminares Treinamento TR do Treinamento Instalação Primária TR da Instalação Primária Migração da Central de Atendimento TR Definitivo').
et_provenance('c174_2022_et_00337','et_ocs_174_2022',paragraphs([337])).
et_provenance_page('c174_2022_et_00337','et_ocs_174_2022',pages([48])).
et_clause_scope('c174_2022_et_00337','general').
et_document('et_ocs_174_2022','Contrato_OCS_174_2022.pdf','f1a3bc015d48946c373af9cfd38b90f3248b3450bbe8b09c4ad285c099ca841a').
et_document_for_contract('et_ocs_174_2022','contrato_ocs_174_2022').
et_document_pdf_pages('et_ocs_174_2022',[22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48]).
et_document_link('et_ocs_174_2022','contrato_ocs_174_2022','c174_2022_main_00004').
annex_document_status('contrato_ocs_174_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_174_2022',2,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II - PROPOSTA (...) 49 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',2,'page_50',[50],'PREGÃO ELETRÔNICO Nº 022/2022 ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_51',[51],'PREGÃO ELETRÔNICO Nº 022/2022 Onde estamos: Tecnologia de ponta e plataformas sofisticadas de gerenciamento. A Algar Telecom é Full Service Provider nas áreas de Telecomunicações e TI. Pioneiros no uso do Next Generation Network. Mais de 80 mil quilômetros de rede óptica. Mais de 65 anos de mercado atuando de forma sustentável. Mais de 94% de clientes corporativos satisfeitos. Mais de 1,4 milhões de clientes, com atendimento próximo e ágil. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_52',[52],'PREGÃO ELETRÔNICO Nº 022/2022 Nossa qualidade é reconhecida ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_53',[53],'PREGÃO ELETRÔNICO Nº 022/2022 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_54',[54],'PREGÃO ELETRÔNICO Nº 022/2022 PREGÃO ELETRÔNICO Nº 022/2022 - BNDES ANEXO II –PROPOSTA Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL LICITANTE: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 ENDEREÇO: Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG TELEFONE: 0800 941 2822 (24 x 7). E-MAIL: editais@algartelecom.com.br REPRESENTANTE LEGAL: JeanKarlo Rodrigues da Cunha NACIONALIDADE: Brasileiro ESTADO CIVIL: Casado PROFISSÃO: Gerente de Negócio FUNÇÃO NA SOCIEDADE: representante legal RG: 9.043.997 CPF: 047.399.926-98 REPRESENTANTE LEGAL: Marcos Roberto Lopes de Oliveira NACIONALIDADE: Brasileiro ESTADO CIVIL: Casado PROFISSÃO: Consultor Vendas Governo FUNÇÃO NA SOCIEDADE: representante legal RG: 16.291.850 CPF: 097.674.026-59 Prezados Senhores, A empresa ALGAR TELECOM S/A, inscrita no CNPJ sob o número 71.208.516/0001-74, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, representado pela Sr. Marcos Roberto Lopes de Oliveira, portador do RG nº 16.291.850 SSP MG e inscrito no CPF nº 097.674.026- 59, nos termos do presente Pregão e de acordo com as características descritas no Termo de Referência, apresenta a seguinte proposta conforme abaixo: ESPECIFICAÇÃO DO OBJETO: O presente Pregão visa à contratação de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, por menor preço global e modo de disputa aberto e fechado, conforme as especificações deste Edital e de seus Anexos. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_55',[55],'PREGÃO ELETRÔNICO Nº 022/2022 PLANILHAS DE FORMAÇÃO DE PREÇOS A. Serviços de assinatura mensal Qtde. Unidade Custo UNITÁRIO Custo TOTAL A1 Licenças de usuário Tipo I (agente) Até 110 UN R$ 107,00 R$ 11.770,00 A2 Licenças de usuário Tipo II (supervisor) Até 20 UN R$ 107,00 R$ 2.140,00 Valor total mensal da solução (VM) R$ 13.910,00 Valor total dos serviços mensais (VT1 = 12 x VM) R$ 166.920,00 B. Serviços Complementares Qtde. Unidade Custo UNITÁRIO Custo TOTAL B1 Serviço de Treinamento (2 turmas) 2 Turma R$ 2.000,00 R$ 4.000,00 B2 Serviço de Implantação 1 UN R$ 1.500,00 R$ 1.500,00 Valor total dos serviços complementares (VT2) R$ 5.500,00 Valor Total do Contrato (VT1+VT2) R$ 172.420,00 VALOR TOTAL: R$ 172.420,00 ( Cento e setenta e dois mil, quatrocentos e vinte reais) DECLARAÇÕES O Licitante Algar Telecom S/A declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de : R$ 172.420,00 ( Cento e setenta e dois mil, quatrocentos e vinte reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante Algar Telecom S/A informa que a validade da presente proposta é de 60 (sessenta) dias. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_56',[56],'PREGÃO ELETRÔNICO Nº 022/2022 DADOS COMPLETOS DA EMPRESA E REPRESENTANTES Dados completos da empresa: Razão Social: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 Inscrição Estadual: 702.980.945.00-10 Inscrição Municipal: 111.608.00 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil S/A Nº do Banco: 001 Agência: 1893-7 Conta corrente: 207.001-4 Praça de Pagamento: São Paulo/SP Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro Jose dos Santos - CONSULTOR DE VENDAS DIRETAS V - CRRJO Telefone: (21) 98030-1533 E-mail: evandrojds@algartelecom.com.br SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_57',[57],'PREGÃO ELETRÔNICO Nº 022/2022 Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Coordenação de Vendas Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG Contatos: Nome: Karlla Christina Ferreira Martins / Bárbara Costa Araújo Telefone: (34) 99643-0013 / (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Contato Representante Legal: Nome: Marcos Roberto Lopes de Oliveira Telefone: (16) 98103-0020 E-mail: marcosrlo@algartelecom.com.br Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma LOPES DE digital por MARCOS OLIVEIRA:0976740265 ROBERTO LOPES DE 9 OLIVEIRA:09767402659 _____________________________________________________ Marcos Roberto Lopes de Oliveira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_58',[58],'PREGÃO ELETRÔNICO Nº 022/2022 MODELO A DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 022/2022 – BNDES ALGAR TELECOM S/A , CNPJ nº 71.208.516/0001-74, sediada sede à Rua José Alves Garcia, nº 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG, por intermédio de seu Representante Legal, o Sr. Marcos Roberto Lopes de Oliveira, portador(a) da Carteira de Identidade nº 16291850 e do CPF nº 097.674.026-59; DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público1; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_59',[59],'PREGÃO ELETRÔNICO Nº 022/2022 (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES)2, declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020)3, declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. III) Declara, por fim, que: IV) (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma LOPES DE digital por MARCOS OLIVEIRA:09767402 ROBERTO LOPES DE OLIVEIRA:09767402659 659 _____________________________________________________ Marcos Roberto Lopes de Oliveira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_174_2022',2,'page_60',[60],'PREGÃO ELETRÔNICO Nº 022/2022 MODELO C DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: Pregão Eletrônico nº 022/2022 Data: 23 /06/2022 Empresa: Algar Telecom S/A Declaro, na qualidade de representante legal da empresa Algar Telecom S/A, que a proposta comercial referente ao pregão 22/2022 atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. Tabela – comprovação de atendimento ponto a ponto. Uberlândia, 23 de junho de 2022 MARCOS ROBERTO Assinado de forma digital por MARCOS LOPES DE ROBERTO LOPES DE OLIVEIRA:0976740 OLIVEIRA:09767402 2659 659 _____________________________________________________ Marcos Roberto Lopes de Oliveira Tel: (16) 98103-0020 E-mail: marcosrlo@algartelecom.com.br ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_document_status('contrato_ocs_174_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_174_2022',3,'page_61',[61],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de parte dos serviços Diligência da Atraso na execução da plataforma, empresa do objeto contratual aplicação de contratada na Contratada por culpa da penalidades e execução Contratada. contingenciamento contratual. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Fatos retardadores ou e atualização de Risco Atinente impeditivos da parte dos serviços ao Tempo da execução do Contrato da plataforma, Planejamento Execução próprios do risco aplicação de Contratada empresarial. ordinário da atividade penalidades e empresarial ou da contingenciamento execução. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Cumprimento e atualização de pelo BNDES Atraso na execução parte dos serviços das atividades do objeto contratual da plataforma e necessárias a BNDES por culpa do BNDES. contingenciamento regular do suporte por execução equipe interna do contratual. BNDES. 61 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',3,'page_62',[62],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que Aumento do custo Revisão de comprovadamente BNDES. do serviço. preço. repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade Aumento ou Planejamento empresarial, bem diminuição do lucro Contratada. tributário. como por erro da da Contratada. Contratada na avaliação da hipótese Risco da de incidência Atividade tributária. Empresarial Aumento ou Previsão de Variação da inflação. diminuição do custo reajuste Contratada. do serviço. anual. Aumento ou Instrumentos Variação da taxa de diminuição do custo financeiros de proteção Contratada. câmbio. do produto e/ou do cambial serviço. (hedge). 62 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',3,'page_63',[63],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Problemas ou Abertura de Indisponibilidade total impossibilidade de chamados de ou parcial do serviço uso do serviço suporte e aplicação de Contratada. na infraestrutura da impactando os penalidades contratada processos de previstas em trabalho do BNDES. contrato Monitoração Problemas ou da Indisponibilidade total impossibilidade de infraestrutura ou parcial do serviço uso do serviço e serviços usados para BNDES. na infraestrutura do impactando os BNDES processos de acesso à Risco solução trabalho do BNDES. contratada Técnico e/ou Comunicação com Operaciona antecedência l Possibilidade de mínima período sem estipulada cobertura, cobrança nas de valores indevidos Especificaçõe Descontinuidade s Técnicas do ao BNDES definitiva total ou Edital. Contratada. parcial do serviço (descontinuidade Supressão de parcial) e valor de contratação de cobrança ao serviço e migração BNDES de dados. referente aos serviços descontinuad os. Ressarciment o, pela Responsabilização do Geração de custos Contratada, BNDES por verbas trabalhistas e/ou ou retenção Riscos trabalhistas e previdenciários para de pagamento Trabalhista e previdenciárias dos o BNDES, além de e Contratada Previdenciári profissionais da eventuais honorários compensação o Contratada alocados advocatícios, multas com valores a na execução do e verbas esta devidos, objeto contratual. sucumbenciais da quantia despendida pelo BNDES. Ressarciment Responsabilização do o, pelo BNDES por Contratado, recolhimento indevido ou retenção Risco em valor menor ou Débito ou de pagamento Tributário e maior que o crédito tributário e Contratada Fiscal (não necessário, ou ainda ou fiscal (não compensação tributário). de ausência de tributário). com valores a recolhimento, quando este devidos, devido, sem que haja da quantia culpa do BNDES. despendida pelo BNDES. 63 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',3,'page_64',[64],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Risco alíquotas dos tributos incidentes sobre a Aumento do valor Reequilíbrio BNDES. Tributário e prestação dos total do contrato. contratual. Fiscal serviços objeto do contrato. 64 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_document_status('contrato_ocs_174_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_174_2022',4,'page_65',[65],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 65 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',4,'page_66',[66],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0174/2022 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0174/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 66 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',4,'page_67',[67],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0174/2022. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. Assinado de Assinado de forma MARCOS forma digital digital por ROBERTO por MARCOS JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE CUNHA:047399926 OLIVEIRA:0976 767402659 7402659 98 _______________________________________ RESPONSÁVEL 67 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_document_status('contrato_ocs_174_2022',5,'template_only').
annex_source_unit('doc_ocs_174_2022',5,'page_68',[68],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 68 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',5,'page_69',[69],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0174/2022 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 69 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',5,'page_70',[70],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 0174/2022, e abrangem as informações presentes e futuras. DE ACORDO, Local ________________, ___ de __________ de _____. Assinado de Assinado de MARCOS forma digital forma digital ROBERTO por MARCOS por JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE OLIVEIRA:0976 CUNHA:047399 767402659 7402659 92698 __________________________________________________ RESPONSÁVEL 70 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_document_status('contrato_ocs_174_2022',6,'template_only').
annex_source_unit('doc_ocs_174_2022',6,'page_71',[71],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ___________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALGAR TELECOM S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 0174/2022 (SRM 4400005105) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; 71 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',6,'page_72',[72],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0174/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0174/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0174/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0174/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou 72 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',6,'page_73',[73],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALGAR TELECOM S/A e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0174/2022. De Acordo, Local _____________, ___ de __________ de _____. __________________________________________________ RESPONSÁVEL Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 73 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_document_status('contrato_ocs_174_2022',7,'contract_annex_document').
annex_source_unit('doc_ocs_174_2022',7,'page_74',[74],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VII –DECLARAÇÃO Ref.: Pregão Eletrônico nº 022/2022 - BNDES ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, CEP 38.400-668, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74, por intermédio de seu representante legal, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público1; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado 1 Este inciso alcança todas as sanções de impedimento de licitar e contratar previstas nos demais dispositivos legais, tais como as decorrentes da Lei nº 8.429/1992, da Lei nº 9.605/1998, da Lei nº 9.504/1997 e as decorrentes de práticas lesivas à Administração Pública nos termos da Lei nº 12.846/2013. 74 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',7,'page_75',[75],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES)2, declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020)3, declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos 2 As hipóteses descritas nos itens i e ii da Seção II desta Declaração correspondem às hipóteses previstas no artigo 3º, incisos IV a VII c/c artigo 14 da Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (disponível em www.bndes.gov.br/relações com investidores/governança corporativa/regulamentos/ estatutos, código e políticas/política para transações com partes relacionadas). 3 (disponível em www.bndes.gov.br/desenvolvimento-sustentavel/o-que-nos-orienta/outras-politicas-e-regulamentos/politica-genero- diversidade). 75 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
annex_source_unit('doc_ocs_174_2022',7,'page_76',[76],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Rio de Janeiro, 25 de julho de 2022. Assinado de Assinado de MARCOS forma digital forma digital por ROBERTO por MARCOS JEANKARLO LOPES DE ROBERTO RODRIGUES DA OLIVEIRA:09 LOPES DE CUNHA:04739992 767402659 OLIVEIRA:097 698 67402659 _______________________________________ RESPONSÁVEL 76 Contrato OCS nº 0174/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
document_unit_parent('c174_2022_norm_0001','c174_2022_main_00004').
contract_provenance('c174_2022_norm_0001','doc_ocs_174_2022',paragraphs([4])).
contract_provenance_page('c174_2022_norm_0001','doc_ocs_174_2022',pages([1])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de Solução de Central de Atendimento, fornecida como serviço em nuvem, e serviços de treinamento e implantação, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 022/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c174_2022_norm_0001','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0001','duty_to_act','c174_2022_provider','perform_contracted_service','none','general').
contract_action_target('c174_2022_norm_0001','perform_contracted_service','cloud_contact_center').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c174_2022_lm_0001','duty_to_act').
instance_of('c174_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0001','c174_2022_norm_0001').
legal_moment_bearer('c174_2022_lm_0001','c174_2022_provider').
legal_moment_action('c174_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c174_2022_lm_0001','none').
legal_moment_part_of_agreement('c174_2022_lm_0001','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0001','duty_to_act','c174_2022_provider','perform_contracted_service').
document_unit_parent('c174_2022_norm_0002','c174_2022_main_00137').
contract_provenance('c174_2022_norm_0002','doc_ocs_174_2022',paragraphs([137])).
contract_provenance_page('c174_2022_norm_0002','doc_ocs_174_2022',pages([15])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestora do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c174_2022_norm_0002','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0002','right_to_action','c174_2022_customer','audit_contract_execution','none','general').
contract_action_target('c174_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c174_2022_lm_0002','right_to_action').
instance_of('c174_2022_lm_0002','sc_entitlement').
legal_moment_source('c174_2022_lm_0002','c174_2022_norm_0002').
legal_moment_bearer('c174_2022_lm_0002','c174_2022_customer').
legal_moment_action('c174_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c174_2022_lm_0002','none').
legal_moment_part_of_agreement('c174_2022_lm_0002','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0002','right_to_action','c174_2022_customer','audit_contract_execution').
document_unit_parent('c174_2022_norm_0003','c174_2022_main_00110').
contract_provenance('c174_2022_norm_0003','doc_ocs_174_2022',paragraphs([110])).
contract_provenance_page('c174_2022_norm_0003','doc_ocs_174_2022',pages([12])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c174_2022_norm_0003','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0003','duty_to_act','c174_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c174_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c174_2022_lm_0003','duty_to_act').
instance_of('c174_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0003','c174_2022_norm_0003').
legal_moment_bearer('c174_2022_lm_0003','c174_2022_provider').
legal_moment_action('c174_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c174_2022_lm_0003','none').
legal_moment_part_of_agreement('c174_2022_lm_0003','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0003','duty_to_act','c174_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c174_2022_norm_0004','c174_2022_main_00091').
contract_provenance('c174_2022_norm_0004','doc_ocs_174_2022',paragraphs([91])).
contract_provenance_page('c174_2022_norm_0004','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c174_2022_norm_0004','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0004','duty_to_act','c174_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c174_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c174_2022_lm_0004','duty_to_act').
instance_of('c174_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0004','c174_2022_norm_0004').
legal_moment_bearer('c174_2022_lm_0004','c174_2022_provider').
legal_moment_action('c174_2022_lm_0004','return_customer_resources').
legal_moment_condition('c174_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c174_2022_lm_0004','contrato_ocs_174_2022').
document_unit_parent('c174_2022_norm_0005','c174_2022_main_00091').
contract_provenance('c174_2022_norm_0005','doc_ocs_174_2022',paragraphs([91])).
contract_provenance_page('c174_2022_norm_0005','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c174_2022_norm_0005','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0005','duty_to_act','c174_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c174_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c174_2022_lm_0005','duty_to_act').
instance_of('c174_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0005','c174_2022_norm_0005').
legal_moment_bearer('c174_2022_lm_0005','c174_2022_provider').
legal_moment_action('c174_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c174_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c174_2022_lm_0005','contrato_ocs_174_2022').
document_unit_parent('c174_2022_norm_0006','c174_2022_main_00091').
contract_provenance('c174_2022_norm_0006','doc_ocs_174_2022',paragraphs([91])).
contract_provenance_page('c174_2022_norm_0006','doc_ocs_174_2022',pages([10])).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c174_2022_norm_0006','contrato_ocs_174_2022').
contract_legal_relation('c174_2022_norm_0006','duty_to_act','c174_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c174_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c174_2022_lm_0006','duty_to_act').
instance_of('c174_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0006','c174_2022_norm_0006').
legal_moment_bearer('c174_2022_lm_0006','c174_2022_provider').
legal_moment_action('c174_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c174_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c174_2022_lm_0006','contrato_ocs_174_2022').
annex_source_unit('doc_ocs_174_2022',4,'clausula_primeira',[65],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_174_2022',4,'clausula_primeira','c174_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c174_2022_norm_0007','doc_ocs_174_2022',4,'clausula_primeira',[65]).
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0174/2022 – SRM nº 4400005105, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c174_2022_norm_0007','contrato_ocs_174_2022').
annex_legal_relation('c174_2022_norm_0007','duty_to_act','c174_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c174_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c174_2022_lm_0007','duty_to_act').
instance_of('c174_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0007','c174_2022_norm_0007').
legal_moment_bearer('c174_2022_lm_0007','c174_2022_provider').
legal_moment_action('c174_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c174_2022_lm_0007','none').
legal_moment_part_of_agreement('c174_2022_lm_0007','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0007','duty_to_act','c174_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c174_2022_norm_0008','c174_2022_et_00006').
et_provenance('c174_2022_norm_0008','et_ocs_174_2022',paragraphs([6])).
et_provenance_page('c174_2022_norm_0008','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_norm_0008','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0008','ET 2.3','2.3. Por se tratar de uma solução fornecida como um serviço em nuvem, a manutenção e o suporte técnico dos componentes e subsistemas que a compõem, ficará a cargo da CONTRATADA.').
clause_of('c174_2022_norm_0008','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0008','duty_to_act','c174_2022_provider','provide_technical_support','none','general').
et_action_target('c174_2022_norm_0008','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c174_2022_lm_0008','duty_to_act').
instance_of('c174_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0008','c174_2022_norm_0008').
legal_moment_bearer('c174_2022_lm_0008','c174_2022_provider').
legal_moment_action('c174_2022_lm_0008','provide_technical_support').
legal_moment_condition('c174_2022_lm_0008','none').
legal_moment_part_of_agreement('c174_2022_lm_0008','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0008','duty_to_act','c174_2022_provider','provide_technical_support').
document_unit_parent('c174_2022_norm_0009','c174_2022_et_00009').
et_provenance('c174_2022_norm_0009','et_ocs_174_2022',paragraphs([9])).
et_provenance_page('c174_2022_norm_0009','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_norm_0009','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0009','ET 2.6','2.6. As atualizações de versões de todos os equipamentos, softwares e firmwares da solução deverão estar disponíveis pelo fabricante dos produtos e serem implementadas pela CONTRATADA durante todo o período contratual, sem ônus adicional para o BNDES.').
clause_of('c174_2022_norm_0009','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0009','duty_to_act','c174_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c174_2022_norm_0009','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c174_2022_lm_0009','duty_to_act').
instance_of('c174_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0009','c174_2022_norm_0009').
legal_moment_bearer('c174_2022_lm_0009','c174_2022_provider').
legal_moment_action('c174_2022_lm_0009','provide_software_updates_and_support').
legal_moment_condition('c174_2022_lm_0009','none').
legal_moment_part_of_agreement('c174_2022_lm_0009','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0009','duty_to_act','c174_2022_provider','provide_software_updates_and_support').
document_unit_parent('c174_2022_norm_0010','c174_2022_et_00008').
document_unit_parent('c174_2022_norm_0010','c174_2022_et_00047').
document_unit_parent('c174_2022_norm_0010','c174_2022_et_00276').
et_provenance('c174_2022_norm_0010','et_ocs_174_2022',paragraphs([8,47,276])).
et_provenance_page('c174_2022_norm_0010','et_ocs_174_2022',pages([22,25,42])).
et_clause_scope('c174_2022_norm_0010','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0010','ET 2.5 / ET 5.1.1 / ET 13.1','2.5. Além da prestação do serviço mensal de operação, manutenção e suporte técnico da Solução de Central de Atendimento, ficará a cargo da CONTRATADA a elaboração do plano de instalação, configuração e testes dos componentes e subsistemas da solução, bem como a realização de treinamento para as equipes envolvidas com o uso e administração do serviço. 5.1.1. Será de responsabilidade da CONTRATADA a conexão em nuvem da sua central de atendimento com: 13.1. A CONTRATADA deverá fornecer suporte técnico e manutenção corretiva durante a vigência do contrato, para todos os componentes, subsistemas e equipamentos integrantes da solução ofertada, a contar da data de emissão do Termo de Recebimento Definitivo, consistindo na administração, operação e manutenção, com cobertura para eventuais falhas e/ou problemas, defeitos de fabricação, mão de obra, programação e quaisquer outros problemas que venham a interferir no perfeito funcionamento da solução ofertada em nuvem.').
clause_of('c174_2022_norm_0010','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0010','duty_to_act','c174_2022_provider','operate_networks','none','general').
et_action_target('c174_2022_norm_0010','operate_networks','customer_networks').
action_type('operate_networks').
action_label('operate_networks','operate networks').
instance_of('c174_2022_lm_0010','duty_to_act').
instance_of('c174_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0010','c174_2022_norm_0010').
legal_moment_bearer('c174_2022_lm_0010','c174_2022_provider').
legal_moment_action('c174_2022_lm_0010','operate_networks').
legal_moment_condition('c174_2022_lm_0010','none').
legal_moment_part_of_agreement('c174_2022_lm_0010','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0010','duty_to_act','c174_2022_provider','operate_networks').
document_unit_parent('c174_2022_norm_0011','c174_2022_et_00054').
et_provenance('c174_2022_norm_0011','et_ocs_174_2022',paragraphs([54])).
et_provenance_page('c174_2022_norm_0011','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_norm_0011','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0011','ET 5.1.4','5.1.4. A contratada deverá disponibilizar uma conexão com o STFC (telefonia) capaz de suportar, pelo menos, 120 canais digitais bidirecionais simultâneos para conexão ao sistema da Central de Atendimento. Além disso, ela deve possuir conexão de internet com capacidade para, no mínimo, 130 canais bidirecionais de voz e dados (CTI) para suportar a totalidade das posições de atendimento e supervisão. https://docs.microsoft.com/en-us/microsoftteams/direct-routing-border-controllers').
clause_of('c174_2022_norm_0011','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0011','duty_to_act','c174_2022_provider','provide_telecommunication_services','none','general').
et_action_target('c174_2022_norm_0011','provide_telecommunication_services','contracted_telecommunication_services').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
instance_of('c174_2022_lm_0011','duty_to_act').
instance_of('c174_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0011','c174_2022_norm_0011').
legal_moment_bearer('c174_2022_lm_0011','c174_2022_provider').
legal_moment_action('c174_2022_lm_0011','provide_telecommunication_services').
legal_moment_condition('c174_2022_lm_0011','none').
legal_moment_part_of_agreement('c174_2022_lm_0011','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0011','duty_to_act','c174_2022_provider','provide_telecommunication_services').
document_unit_parent('c174_2022_norm_0012','c174_2022_et_00010').
et_provenance('c174_2022_norm_0012','et_ocs_174_2022',paragraphs([10])).
et_provenance_page('c174_2022_norm_0012','et_ocs_174_2022',pages([22])).
et_clause_scope('c174_2022_norm_0012','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0012','ET 2.7','2.7. Todos os componentes da solução em nuvem devem estar hospedados em datacenter localizado em território nacional, com as devidas redundâncias e proteções de dados, possuindo a certificação TIA 942 Rated-3 ou a Certificação Tier III. Caso o datacenter não possua uma das certificações acima mencionadas, será aceito comprovação da disponibilidade mínima de 99,982% do datacenter nos últimos 12 meses.').
clause_of('c174_2022_norm_0012','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0012','duty_to_act','c174_2022_provider','host_customer_systems','none','general').
et_action_target('c174_2022_norm_0012','host_customer_systems','customer_systems').
action_type('host_customer_systems').
action_label('host_customer_systems','host customer systems').
instance_of('c174_2022_lm_0012','duty_to_act').
instance_of('c174_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0012','c174_2022_norm_0012').
legal_moment_bearer('c174_2022_lm_0012','c174_2022_provider').
legal_moment_action('c174_2022_lm_0012','host_customer_systems').
legal_moment_condition('c174_2022_lm_0012','none').
legal_moment_part_of_agreement('c174_2022_lm_0012','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0012','duty_to_act','c174_2022_provider','host_customer_systems').
document_unit_parent('c174_2022_norm_0013','c174_2022_et_00017').
document_unit_parent('c174_2022_norm_0013','c174_2022_et_00033').
et_provenance('c174_2022_norm_0013','et_ocs_174_2022',paragraphs([17,33])).
et_provenance_page('c174_2022_norm_0013','et_ocs_174_2022',pages([23,24])).
et_clause_scope('c174_2022_norm_0013','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0013','ET 3.3 / ET 3.19','3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança. 3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
clause_of('c174_2022_norm_0013','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0013','duty_to_act','c174_2022_provider','host_customer_data','none','general').
et_action_target('c174_2022_norm_0013','host_customer_data','customer_data').
action_type('host_customer_data').
action_label('host_customer_data','host customer data').
instance_of('c174_2022_lm_0013','duty_to_act').
instance_of('c174_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0013','c174_2022_norm_0013').
legal_moment_bearer('c174_2022_lm_0013','c174_2022_provider').
legal_moment_action('c174_2022_lm_0013','host_customer_data').
legal_moment_condition('c174_2022_lm_0013','none').
legal_moment_part_of_agreement('c174_2022_lm_0013','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0013','duty_to_act','c174_2022_provider','host_customer_data').
document_unit_parent('c174_2022_norm_0014','c174_2022_et_00017').
et_provenance('c174_2022_norm_0014','et_ocs_174_2022',paragraphs([17])).
et_provenance_page('c174_2022_norm_0014','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_norm_0014','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0014','ET 3.3','3.3. A CONTRATADA deve utilizar apenas infraestrutura de Tecnologia da Informação (TI) localizada em território nacional para armazenar e processar as informações manejadas no âmbito da prestação dos serviços, incluindo eventuais réplicas e cópias de segurança.').
clause_of('c174_2022_norm_0014','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0014','duty_to_act','c174_2022_provider','use_only_brazilian_it_infrastructure_for_information_storage_and_processing','none','general').
et_action_target('c174_2022_norm_0014','use_only_brazilian_it_infrastructure_for_information_storage_and_processing','bndes_information').
action_type('use_only_brazilian_it_infrastructure_for_information_storage_and_processing').
action_label('use_only_brazilian_it_infrastructure_for_information_storage_and_processing','use only brazilian it infrastructure for information storage and processing').
instance_of('c174_2022_lm_0014','duty_to_act').
instance_of('c174_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0014','c174_2022_norm_0014').
legal_moment_bearer('c174_2022_lm_0014','c174_2022_provider').
legal_moment_action('c174_2022_lm_0014','use_only_brazilian_it_infrastructure_for_information_storage_and_processing').
legal_moment_condition('c174_2022_lm_0014','none').
legal_moment_part_of_agreement('c174_2022_lm_0014','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0014','duty_to_act','c174_2022_provider','use_only_brazilian_it_infrastructure_for_information_storage_and_processing').
document_unit_parent('c174_2022_norm_0015','c174_2022_et_00018').
et_provenance('c174_2022_norm_0015','et_ocs_174_2022',paragraphs([18])).
et_provenance_page('c174_2022_norm_0015','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_norm_0015','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0015','ET 3.4','3.4. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA.').
clause_of('c174_2022_norm_0015','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0015','duty_to_act','c174_2022_provider','irreversibly_remove_stored_information','upon_customer_request','general').
et_action_target('c174_2022_norm_0015','irreversibly_remove_stored_information','customer_information').
action_type('irreversibly_remove_stored_information').
action_label('irreversibly_remove_stored_information','irreversibly remove stored information').
instance_of('c174_2022_lm_0015','duty_to_act').
instance_of('c174_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0015','c174_2022_norm_0015').
legal_moment_bearer('c174_2022_lm_0015','c174_2022_provider').
legal_moment_action('c174_2022_lm_0015','irreversibly_remove_stored_information').
legal_moment_condition('c174_2022_lm_0015','upon_customer_request').
legal_moment_part_of_agreement('c174_2022_lm_0015','contrato_ocs_174_2022').
document_unit_parent('c174_2022_norm_0016','c174_2022_et_00019').
et_provenance('c174_2022_norm_0016','et_ocs_174_2022',paragraphs([19])).
et_provenance_page('c174_2022_norm_0016','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_norm_0016','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0016','ET 3.5','3.5. A CONTRATADA deve, quando solicitado pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA a fim de permitir a migração para outros prestadores de serviço.').
clause_of('c174_2022_norm_0016','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0016','duty_to_act','c174_2022_provider','export_stored_customer_information','upon_customer_request','general').
et_action_target('c174_2022_norm_0016','export_stored_customer_information','customer_information').
action_type('export_stored_customer_information').
action_label('export_stored_customer_information','export stored customer information').
instance_of('c174_2022_lm_0016','duty_to_act').
instance_of('c174_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0016','c174_2022_norm_0016').
legal_moment_bearer('c174_2022_lm_0016','c174_2022_provider').
legal_moment_action('c174_2022_lm_0016','export_stored_customer_information').
legal_moment_condition('c174_2022_lm_0016','upon_customer_request').
legal_moment_part_of_agreement('c174_2022_lm_0016','contrato_ocs_174_2022').
document_unit_parent('c174_2022_norm_0017','c174_2022_et_00021').
et_provenance('c174_2022_norm_0017','et_ocs_174_2022',paragraphs([21])).
et_provenance_page('c174_2022_norm_0017','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_norm_0017','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0017','ET 3.7','3.7. A CONTRATADA deve dispor de procedimentos para realização, retenção e verificação de conteúdo de cópia de segurança (backup) e recuperação de dados no âmbito da prestação dos serviços contratados.').
clause_of('c174_2022_norm_0017','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0017','duty_to_act','c174_2022_provider','establish_backup_and_recovery_procedures','none','general').
et_action_target('c174_2022_norm_0017','establish_backup_and_recovery_procedures','customer_data').
action_type('establish_backup_and_recovery_procedures').
action_label('establish_backup_and_recovery_procedures','establish backup and recovery procedures').
instance_of('c174_2022_lm_0017','duty_to_act').
instance_of('c174_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0017','c174_2022_norm_0017').
legal_moment_bearer('c174_2022_lm_0017','c174_2022_provider').
legal_moment_action('c174_2022_lm_0017','establish_backup_and_recovery_procedures').
legal_moment_condition('c174_2022_lm_0017','none').
legal_moment_part_of_agreement('c174_2022_lm_0017','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0017','duty_to_act','c174_2022_provider','establish_backup_and_recovery_procedures').
document_unit_parent('c174_2022_norm_0018','c174_2022_et_00033').
et_provenance('c174_2022_norm_0018','et_ocs_174_2022',paragraphs([33])).
et_provenance_page('c174_2022_norm_0018','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_norm_0018','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0018','ET 3.19','3.19. A CONTRATADA deve armazenar os dados corporativos do BNDES (em repouso) com a utilização de criptografia, sem que isso inviabilize a utilização dos serviços contratados, a fim de mitigar o risco de acesso indevido por terceiros não-autorizados.').
clause_of('c174_2022_norm_0018','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0018','duty_to_act','c174_2022_provider','encrypt_customer_data_at_rest','none','general').
et_action_target('c174_2022_norm_0018','encrypt_customer_data_at_rest','customer_data').
action_type('encrypt_customer_data_at_rest').
action_label('encrypt_customer_data_at_rest','encrypt customer data at rest').
instance_of('c174_2022_lm_0018','duty_to_act').
instance_of('c174_2022_lm_0018','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0018','c174_2022_norm_0018').
legal_moment_bearer('c174_2022_lm_0018','c174_2022_provider').
legal_moment_action('c174_2022_lm_0018','encrypt_customer_data_at_rest').
legal_moment_condition('c174_2022_lm_0018','none').
legal_moment_part_of_agreement('c174_2022_lm_0018','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0018','duty_to_act','c174_2022_provider','encrypt_customer_data_at_rest').
document_unit_parent('c174_2022_norm_0019','c174_2022_et_00027').
et_provenance('c174_2022_norm_0019','et_ocs_174_2022',paragraphs([27])).
et_provenance_page('c174_2022_norm_0019','et_ocs_174_2022',pages([23])).
et_clause_scope('c174_2022_norm_0019','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0019','ET 3.13','3.13. A CONTRATADA deve identificar automaticamente indícios do comprometimento e do uso indevido de credenciais de acesso à plataforma.').
clause_of('c174_2022_norm_0019','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0019','duty_to_act','c174_2022_provider','identify_compromised_platform_credentials','none','general').
et_action_target('c174_2022_norm_0019','identify_compromised_platform_credentials','customer_cloud_contact_center').
action_type('identify_compromised_platform_credentials').
action_label('identify_compromised_platform_credentials','identify compromised platform credentials').
instance_of('c174_2022_lm_0019','duty_to_act').
instance_of('c174_2022_lm_0019','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0019','c174_2022_norm_0019').
legal_moment_bearer('c174_2022_lm_0019','c174_2022_provider').
legal_moment_action('c174_2022_lm_0019','identify_compromised_platform_credentials').
legal_moment_condition('c174_2022_lm_0019','none').
legal_moment_part_of_agreement('c174_2022_lm_0019','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0019','duty_to_act','c174_2022_provider','identify_compromised_platform_credentials').
document_unit_parent('c174_2022_norm_0020','c174_2022_et_00032').
et_provenance('c174_2022_norm_0020','et_ocs_174_2022',paragraphs([32])).
et_provenance_page('c174_2022_norm_0020','et_ocs_174_2022',pages([24])).
et_clause_scope('c174_2022_norm_0020','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0020','ET 3.18','3.18. A CONTRATADA deve permitir que o BNDES consulte e exporte os registros de acesso à plataforma, bem como oferecer funcionalidade de busca que permita selecionar (filtrar) registros específicos, minimamente de acordo os seguintes critérios: identificador do usuário, data e hora, origem (endereço IP).').
clause_of('c174_2022_norm_0020','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0020','duty_to_act','c174_2022_provider','enable_customer_access_to_platform_logs','none','general').
et_action_target('c174_2022_norm_0020','enable_customer_access_to_platform_logs','customer_platform_logs').
action_type('enable_customer_access_to_platform_logs').
action_label('enable_customer_access_to_platform_logs','enable customer access to platform logs').
instance_of('c174_2022_lm_0020','duty_to_act').
instance_of('c174_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0020','c174_2022_norm_0020').
legal_moment_bearer('c174_2022_lm_0020','c174_2022_provider').
legal_moment_action('c174_2022_lm_0020','enable_customer_access_to_platform_logs').
legal_moment_condition('c174_2022_lm_0020','none').
legal_moment_part_of_agreement('c174_2022_lm_0020','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0020','duty_to_act','c174_2022_provider','enable_customer_access_to_platform_logs').
document_unit_parent('c174_2022_norm_0021','c174_2022_et_00061').
et_provenance('c174_2022_norm_0021','et_ocs_174_2022',paragraphs([61])).
et_provenance_page('c174_2022_norm_0021','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_norm_0021','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0021','ET 5.3.1','5.3.1. A CONTRATADA deve garantir a emissão dos bilhetes de registro detalhado das chamadas telefônicas (CDR’s), tanto receptivas quanto ativas, e o seu envio para armazenamento em repositório externo, dentro do ambiente on-premises do BNDES.').
clause_of('c174_2022_norm_0021','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0021','duty_to_act','c174_2022_provider','compile_service_usage_records','none','general').
et_action_target('c174_2022_norm_0021','compile_service_usage_records','service_usage_records').
action_type('compile_service_usage_records').
action_label('compile_service_usage_records','compile service usage records').
instance_of('c174_2022_lm_0021','duty_to_act').
instance_of('c174_2022_lm_0021','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0021','c174_2022_norm_0021').
legal_moment_bearer('c174_2022_lm_0021','c174_2022_provider').
legal_moment_action('c174_2022_lm_0021','compile_service_usage_records').
legal_moment_condition('c174_2022_lm_0021','none').
legal_moment_part_of_agreement('c174_2022_lm_0021','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0021','duty_to_act','c174_2022_provider','compile_service_usage_records').
document_unit_parent('c174_2022_norm_0022','c174_2022_et_00068').
et_provenance('c174_2022_norm_0022','et_ocs_174_2022',paragraphs([68])).
et_provenance_page('c174_2022_norm_0022','et_ocs_174_2022',pages([27])).
et_clause_scope('c174_2022_norm_0022','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0022','ET 5.3.8','5.3.8. Caberá à CONTRATADA a apresentação das informações do consumo efetivamente realizado pelo BNDES que viabilize processo de contestação junto à respectiva operadora de telefonia. 5.3.9.A CONTRATADA deverá realizar, a partir de solicitação do BNDES, a remoção definitiva e a exportação das informações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura da CONTRATADA ou na infraestrutura de terceiros utilizada pela CONTRATADA, conforme já previsto pelos itens 3.4 e 3.5.').
clause_of('c174_2022_norm_0022','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0022','duty_to_act','c174_2022_provider','provide_service_usage_records','none','general').
et_action_target('c174_2022_norm_0022','provide_service_usage_records','service_usage_records').
action_type('provide_service_usage_records').
action_label('provide_service_usage_records','provide service usage records').
instance_of('c174_2022_lm_0022','duty_to_act').
instance_of('c174_2022_lm_0022','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0022','c174_2022_norm_0022').
legal_moment_bearer('c174_2022_lm_0022','c174_2022_provider').
legal_moment_action('c174_2022_lm_0022','provide_service_usage_records').
legal_moment_condition('c174_2022_lm_0022','none').
legal_moment_part_of_agreement('c174_2022_lm_0022','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0022','duty_to_act','c174_2022_provider','provide_service_usage_records').
document_unit_parent('c174_2022_norm_0023','c174_2022_et_00052').
et_provenance('c174_2022_norm_0023','et_ocs_174_2022',paragraphs([52])).
et_provenance_page('c174_2022_norm_0023','et_ocs_174_2022',pages([25])).
et_clause_scope('c174_2022_norm_0023','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0023','ET 5.1.3','5.1.3. A CONTRATADA deverá configurar a conexão com a central telefônica do BNDES diretamente via Microsoft Teams, utilizando um dos equipamentos de borda homologados (SBC), certificados e listados oficialmente no site da Microsoft para as funções de Direct Routing1.').
clause_of('c174_2022_norm_0023','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0023','duty_to_act','c174_2022_provider','configure_cloud_voice_interconnection','none','general').
et_action_target('c174_2022_norm_0023','configure_cloud_voice_interconnection','customer_voice_links').
action_type('configure_cloud_voice_interconnection').
action_label('configure_cloud_voice_interconnection','configure cloud voice interconnection').
instance_of('c174_2022_lm_0023','duty_to_act').
instance_of('c174_2022_lm_0023','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0023','c174_2022_norm_0023').
legal_moment_bearer('c174_2022_lm_0023','c174_2022_provider').
legal_moment_action('c174_2022_lm_0023','configure_cloud_voice_interconnection').
legal_moment_condition('c174_2022_lm_0023','none').
legal_moment_part_of_agreement('c174_2022_lm_0023','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0023','duty_to_act','c174_2022_provider','configure_cloud_voice_interconnection').
document_unit_parent('c174_2022_norm_0024','c174_2022_et_00287').
et_provenance('c174_2022_norm_0024','et_ocs_174_2022',paragraphs([287])).
et_provenance_page('c174_2022_norm_0024','et_ocs_174_2022',pages([43])).
et_clause_scope('c174_2022_norm_0024','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0024','ET 13.6','13.6. A CONTRATADA deverá garantir e manter, em pleno funcionamento, o monitoramento da solução ofertada, 24 horas por dia, 7 dias por semana, inclusive feriados, de modo a identificar possíveis falhas de forma preventiva, para que sejam adotadas medidas proativas para reparo das falhas que vierem a ser identificadas, tais como lentidão de sistema, consumo do link de dados redundante, paralisação do serviço, falha de energia elétrica, etc.').
clause_of('c174_2022_norm_0024','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0024','duty_to_act','c174_2022_provider','monitor_cloud_contact_center','none','general').
et_action_target('c174_2022_norm_0024','monitor_cloud_contact_center','customer_cloud_contact_center').
action_type('monitor_cloud_contact_center').
action_label('monitor_cloud_contact_center','monitor cloud contact center').
instance_of('c174_2022_lm_0024','duty_to_act').
instance_of('c174_2022_lm_0024','hsp_burden_or_lack').
legal_moment_source('c174_2022_lm_0024','c174_2022_norm_0024').
legal_moment_bearer('c174_2022_lm_0024','c174_2022_provider').
legal_moment_action('c174_2022_lm_0024','monitor_cloud_contact_center').
legal_moment_condition('c174_2022_lm_0024','none').
legal_moment_part_of_agreement('c174_2022_lm_0024','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0024','duty_to_act','c174_2022_provider','monitor_cloud_contact_center').
document_unit_parent('c174_2022_norm_0025','c174_2022_et_00207').
et_provenance('c174_2022_norm_0025','et_ocs_174_2022',paragraphs([207])).
et_provenance_page('c174_2022_norm_0025','et_ocs_174_2022',pages([37])).
et_clause_scope('c174_2022_norm_0025','general').
contract_clause('contrato_ocs_174_2022','c174_2022_norm_0025','ET 7.18','7.18. É permitido à CONTRATADA subcontratar o serviço de treinamento.').
clause_of('c174_2022_norm_0025','contrato_ocs_174_2022').
et_legal_relation('c174_2022_norm_0025','permission_to_act','c174_2022_provider','subcontract_training','none','general').
et_action_target('c174_2022_norm_0025','subcontract_training','contracted_training').
action_type('subcontract_training').
action_label('subcontract_training','subcontract training').
instance_of('c174_2022_lm_0025','permission_to_act').
instance_of('c174_2022_lm_0025','hsp_entitlement').
legal_moment_source('c174_2022_lm_0025','c174_2022_norm_0025').
legal_moment_bearer('c174_2022_lm_0025','c174_2022_provider').
legal_moment_action('c174_2022_lm_0025','subcontract_training').
legal_moment_condition('c174_2022_lm_0025','none').
legal_moment_part_of_agreement('c174_2022_lm_0025','contrato_ocs_174_2022').
legal_relation_instance('c174_2022_norm_0025','permission_to_act','c174_2022_provider','subcontract_training').
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Diligência da empresa contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_174_2022_001','doc_ocs_174_2022',61,107).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_174_2022_002','doc_ocs_174_2022',61,108).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma e contingenciamento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_174_2022_003','doc_ocs_174_2022',61,113).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do serviço.','Revisão de preço.','BNDES.').
contract_risk_allocation_source('risk_174_2022_004','doc_ocs_174_2022',62,107).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('risk_174_2022_005','doc_ocs_174_2022',62,108).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_006','Risco da Atividade Empresarial','Variação da inflação.','Aumento ou diminuição do custo do serviço.','Previsão de reajuste anual.','Contratada.').
contract_risk_allocation_source('risk_174_2022_006','doc_ocs_174_2022',62,111).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_007','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('risk_174_2022_007','doc_ocs_174_2022',62,113).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_008','Risco Técnico e/ou Operacional','Indisponibilidade total ou parcial do serviço na infraestrutura da contratada','Problemas ou impossibilidade de uso do serviço impactando os processos de trabalho do BNDES.','Abertura de chamados de suporte e aplicação de penalidades previstas em contrato','Contratada.').
contract_risk_allocation_source('risk_174_2022_008','doc_ocs_174_2022',63,107).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_009','Risco Técnico e/ou Operacional','Indisponibilidade total ou parcial do serviço na infraestrutura do BNDES','Problemas ou impossibilidade de uso do serviço impactando os processos de trabalho do BNDES.','Monitoração da infraestrutura e serviços usados para acesso à solução contratada','BNDES.').
contract_risk_allocation_source('risk_174_2022_009','doc_ocs_174_2022',63,108).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_010','Risco Técnico e/ou Operacional','Descontinuidade definitiva total ou parcial do serviço','Possibilidade de período sem cobertura, cobrança de valores indevidos ao BNDES (descontinuidade parcial) e contratação de serviço e migração de dados.','Comunicação com antecedência mínima estipulada nas Especificaçõe s Técnicas do Edital. Supressão de valor de cobrança ao BNDES referente aos serviços descontinuad os.','Contratada.').
contract_risk_allocation_source('risk_174_2022_010','doc_ocs_174_2022',63,111).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_011','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais','Ressarciment o, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_174_2022_011','doc_ocs_174_2022',63,116).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_012','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarciment o, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_174_2022_012','doc_ocs_174_2022',63,122).
contract_risk_allocation('contrato_ocs_174_2022','risk_174_2022_013','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('risk_174_2022_013','doc_ocs_174_2022',64,107).
