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

% === ABox: OCS 150/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_150_2022','Contrato_OCS_150_2022.pdf','22005e5648e2ba71db015ec365f65a3c58ecbb97267fd0ca15eee576348b9667',53).
fkm_document_for_contract('doc_ocs_150_2022','contrato_ocs_150_2022').
source_page('doc_ocs_150_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 150/2022 CONTRATO SAP Nº 4400005074 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ZOOM TECNOLOGIA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ZOOM TECNOLOGIA LTDA., com sede em Avenida das Águias, nº 162, Bairro Pedra Branca, Palhoça, CEP 88.137-280, Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.105.781/0001-65, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 016/2022, de 02/06/2022, conforme previsão orçamentária sob as rubricas n° 3101700021 e 3101700010, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e 1 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 manutenção de hardware para todos os componentes da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 30 (trinta) meses, a contar de 30/06/2022 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por até 24 (vinte e quatro) meses, até o limite total de 54 (cinquenta e quatro) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 514.470,00 (quinhentos e quatorze mil, quatrocentos e setenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 4 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; 5 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a 6 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão 7 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 20/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição 8 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e 9 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 10 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; 11 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. XIII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO; XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES; XV. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa; XVI. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato. XVII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; XVIII. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; XIX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XX. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; XXI. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 12 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 13 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza 14 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o 15 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados 16 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. 17 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; 18 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de 19 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. 20 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. 21 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à 22 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; 23 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais 24 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA 765 Dados: 2022.07.04 GOMES:0927844 GOMES:09278449741 16:14:33 -03''00'' Dados: 2022.07.04 9741 _____________________________________________________________________ 10:28:33 -03''00'' BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES Assinado de forma digital por GUILHERME NUNES GUILHERME NUNES SILVA:05385266965 SILVA:05385266965 Dados: 2022.07.01 09:50:52 -03''00'' _____________________________________________________________________ ZOOM TECNOLOGIA LTDA. Testemunhas: Assinado digitalmente por 2022.06.30 CAMILA RODRIGUES Assinado digitalmente por CAMILA RODRIGUES NASCIMENTO: 18:19:08 -03''00'' 05375230909 Bruno Calvão de Abreu DN: C=BR, O=ICP-Brasil, OU=Presencial, OU=16605807000198, NASCIMENTO: OU=Secretaria da Receita Federal do Brasil - RFB, OU=RFB e-CPF A1, OU=(em branco), CN=CAMILA RODRIGUES NASCIMENTO:05375230909 Razão: sua razão de assinar aqui _________________________________ _________________________________ Localização: sua localização de assinatura aqui 05375230909 Data: 2022.07.01 09:00:20-03''00'' Foxit Reader Versão: 10.1.4 25 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação dos serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos bandeirantes, 10916, Vargem Pequena – Jacarepaguá-CEP: 22783-111 – Rio de Janeiro - RJ 2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. 3. COMPONENTES DA SOLUÇÃO DE REDES DE NÚCLEO E DE DISTRIBUIÇÃO OBJETO DOS SERVIÇOS DESTA ESPECIFICAÇÃO TÉCNICA 3.1. Atualmente, o BNDES possui uma infraestrutura de Redes de Núcleo e Distribuição composta pelos componentes descritos na tabela a seguir e que deverão estar contemplados pelo serviço de suporte técnico, objeto destas Especificações Técnicas: 26 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Quantitativo Quantitativo Equipamentos Sobressalente em Uso (spare) Chassis CE12808s 4 1 Chassis CE12804s 4 1 Módulo CE-L48GS-ED 10 0 Módulo CE-L48GT-ED 8 2 Módulo CE-L48XS-ED 18 2 Módulo CE-MPUA-S 16 4 Módulo CE-SFUB-S 24 6 Módulo CMU 16 4 Fonte PHD-3000WA 32 8 Módulo FAN-600A-B 36 9 Transceiver OMXD30000 864 96 Transceiver ESFP-GE-SX- MM850 384 96 Softwares Quantidades Licença - SOFTWARE IPV6FUNCTION 10 Licença - LOG MANAGER BASIC PACKAGE V21 2 Licença - ESIGHT PLATFORM STANDARD V21 2 Licença - ESIGHT AGILE REPORTER V21 2 Licença - ESIGHT NETWORK DEVICE MANAGER V21 2 3.1.1. Todos os componentes virtuais da solução estão instalados em servidores de uso geral, de plataforma Intel® Xeon®, com sistema de virtualização VMWare ESXi 6.5 ou superior; 3.1.2. A manutenção dos servidores e plataforma VMWare supracitados não fazem parte do serviço de suporte objeto desta Especificação Técnica; 4. VISTORIA: 4.1. As empresas licitantes terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 27 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.2. O licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas. 4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 4.5 por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 4.4. Durante a vistoria, as empresas interessadas serão acompanhadas por um colaborador designado pelo BNDES. 4.5. Todas as vistorias deverão ocorrer até o dia útil anterior à data da sessão pública. 4.6. Durante a vistoria, nas instalações das Unidades Funcionais do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. 4.7. A vistoria poderá ser utilizada pelos Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições das salas de telecomunicações, configurações dos componentes da solução de Redes de Núcleo e Distribuição, estado dos equipamentos e demais informações necessárias para a correta definição do serviço a ser ofertado pelo Licitante. 5. REQUISITOS DA PROPOSTA 5.1. O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução de Redes de Núcleo e de Distribuição, de acordo com as exigências do edital e seus anexos. 5.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo licitante. 5.3. As descrições constantes no modelo de Planilha de Formação de Preços estão apresentadas de forma resumida, sendo obrigatória, 28 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados. 5.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução de Redes de Núcleo e de Distribuição por 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses, conforme a Planilha de Formação de Preços. 5.5. Os LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços. 5.6. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 5.6.1. Planilha de preços, conforme modelo constante no Edital; 5.6.2. Declaração de que os serviços de suporte técnico da solução serão contratados pelo Licitante junto ao fabricante da mesma ofertada, contemplando todos os equipamentos e softwares, durante toda a vigência do serviço de suporte técnico. 5.6.3. Declaração de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos serviços ofertados, conforme modelo definido no Edital 5.6.4. Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. 5.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pelo LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. 6. REQUISITOS PARA HABILITAÇÃO: 6.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento: 6.1.1. Atestado de Capacidade Técnica, conforme modelo constante no Edital, emitido por cliente, que comprove que o LICITANTE executou ou executa serviços de assistência técnica em comutadores de chassis modulares da fabricante Huawei, com controladoras redundantes e pelos menos 96 portas 10GE, pelo período mínimo de 1 (um) ano. 29 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.1.2 . Não será aceito somatório de atestados. 7. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO 7.1. O serviço de suporte técnico se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e se encerrará em 30 (trinta) meses, podendo ser renovados por até 24 (vinte e quatro) meses adicionais. 7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8. 7.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto. 7.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. 7.4. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES. 7.5. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação. 7.6. A CONTRATADA arcará com todas as despesas com seus técnicos. 7.7. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: 7.7.1. Resolução de problemas de operação, que resultem em indisponibilidade dos serviços no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Alta, com tempo de resolução definido conforme tabela do item 8.5. 7.7.2. Resolução de problemas de operação, que resultem em degradação dos serviços ou perda do sistema de alta 30 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 disponibilidade da solução no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5. 7.7.3. Configuração de funcionalidades dos componentes da solução e reconfiguração da solução para otimização de desempenho e mitigação de riscos ao seu funcionamento. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5. 7.7.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução. Tal atividade será considerada como um chamado de prioridade Baixa, com tempo de resolução definido conforme tabela do item 8.5. 7.7.5. Fornecimento das licenças e execução da instalação ou atualização de novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5. 7.7.5.1. Caso algum software da solução atual, especificado no item 3.1, seja descontinuado, substituído ou rebatizado pela fabricante, a CONTRATADA deverá prover todos os recursos, como por exemplo licenças, para a substituição por outra solução equivalente do fabricante. 7.7.6. Resolução de outros problemas relativos aos componentes da solução. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5. 7.7.7. Para a resolução de problemas nos equipamentos físicos, caso o reparo não seja possível, os componentes defeituosos deverão ser substituídos; 7.7.7.1. A CONTRATADA poderá dispor dos equipamentos sobressalentes (spare), existentes no BNDES, para reposição de componentes defeituosos de forma a restabelecer tempestivamente o pleno funcionamento da solução em produção, dentro dos níveis de serviço estipulados na tabela do item 8.5; 31 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.7.7.1.1. Os equipamentos sobressalentes (spare) utilizados deverão ser repostos pela CONTRATADA, em um novo chamado de troca de peças, classificado como de prioridade Média, de forma a manter o quantitativo inicial de todos os componentes da solução, conforme tabela especificada no item 3.1; 7.7.7.2. Problemas nos equipamentos físicos para os quais o BNDES não dispõe de componentes em seu quadro de equipamentos sobressalentes (spare), serão classificados como de prioridade média, com prazo para resolução estipulado na tabela do item 8.5. 7.7.7.3. Caso os equipamentos não permitam a substituição de componentes, todo o equipamento pode precisar de reposição em caso de defeito. 7.7.7.4. Todo componente ou equipamento instalado em substituição a um componente ou equipamento defeituoso do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento que foi substituído; adicionalmente, se o equipamento substituto for de modelo superior aos atuais do BNDES, a característica de alta disponibilidade entre os equipamentos deverá ser mantida, caso contrário, todos os equipamentos deverão ser substituídos, inclusive os de laboratório, para permitir que operem juntos em alta disponibilidade; 7.8. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. 7.9. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão. 7.10. A CONTRATADA deverá disponibilizar ao BNDES, acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico; 32 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.11. A CONTRATADA será responsável pelos serviços de transporte, remessa e substituições in-loco necessárias, seja na remoção de equipamentos defeituosos ou no envio de equipamentos novos para substituição; 7.12. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: 7.12.1. Número do chamado; 7.12.2. Data e hora do chamado; 7.12.3. Data e hora do início e do término do atendimento; 7.12.4. Identificação do defeito; 7.12.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou; 7.12.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. 7.13. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 7.14. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 7.15. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 8. 8. NÍVEIS DE SERVIÇO (NS) 8.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 8.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas como, por exemplo, para o serviço de suporte técnico. 33 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. 8.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos componentes da solução que resultem em ALTA indisponibilidade dos serviços no ambiente de produção. Chamados referentes a falhas nos componentes da solução que não resultem em indisponibilidade dos serviços no ambiente de produção, mas que representem risco para o MÉDIA funcionamento da solução ou que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, reconfiguração de componentes da solução, ajustes de configurações dos componentes da solução não relacionados à BAIXA indisponibilidade, riscos iminentes ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de laboratório, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. 8.5. A cada uma das faixas de prioridade elencadas no item 8.4 corresponde um tempo de resolução do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado 8.6. A coluna “Tempo Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra ajuste de pagamento. 8.7. Na abertura do chamado, o BNDES irá classificá-lo segundo as atividades previstas no subitem 7.7, bem como nos critérios previstos no subitem 8.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. 34 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 8.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 8.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 8.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 8.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 8.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 1,5% (um e meio por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. 8.9. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 8.9.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 8.9.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) 35 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 8.10. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 9. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO 9.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos: 9.1.1. Que continua autorizada a prestar o serviço de suporte técnico junto ao fabricante da solução de Redes de Núcleo e de Distribuição; 9.1.2. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; 9.1.3. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e 9.1.4. Que foram contratados, pelo período do Contrato e junto ao fabricante, todos os part numbers necessários ao serviço de suporte técnico de todos os itens do inventário especificado no item 3.1; 9.2. Entregues os itens listados acima, o Gestor do Contrato do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários. 9.3. Verificado, pelo Gestor, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte. 10. PAGAMENTOS 36 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado: 10.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 8.8 e 8.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 10.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 10.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 11. PENALIDADES 11.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades: 11.1.1. Advertência; 11.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, em razão do descumprimento dos níveis de serviço além do limite estabelecido, conforme previsão constante no subitem 8.9; 11.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas. 37 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. 11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO. 11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa. 11.4. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado. 12. VIGÊNCIA CONTRATUAL 12.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 30 (trinta) meses, com possibilidade de renovação por até 24 (vinte e quatro) meses adicionais. 13. EQUILÍBRIO ECONÔMICO-FINANCEIRO 13.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 13.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 14. VALOR ESTIMADO DA CONTRATAÇÃO 1) O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: A - Serviço de suporte técnico para os Valor Mensal 38 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 16.463,22 B - Serviço de suporte técnico para os Valor Mensal softwares de gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 685,97 T1 - Valor Global do Serviço de Suporte Valor Mensal Total T1 = (A + B) Mensal. R$ 17.149,19 Valor Global (T1*30) TF – Valor Global da Proposta para 30 meses R$ 514.475,70 15. OBRIGAÇÕES DA CONTRATADA 15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). 15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). 15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). 15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 39 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 15.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.9. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 15.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4); 15.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 15.12. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 40 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 41 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',42,'AO BNDES PREGÃO ELETRÔNICO Nº 24/2022 PROPOSTA COMERCIAL Apresentamos nossa proposta para a contratação do serviço de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, conforme abaixo: Valor Mensal A - Serviço de suporte técnico para os equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições R$ 16.463,03 estabelecidas nestas Especificações Técnicas. Valor Mensal B - Serviço de suporte técnico para os softwares da gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições R$ 685,97 estabelecidas nestas Especificações Técnicas. Valor Mensal Total T1 = (A + B) T1 - Valor Global do Serviço de Suporte Mensal. R$ 17.149,00 Valor Global (T1*30) TF ± Valor Global da Proposta para 30 meses R$ 514.470,00 quinhentos e quatorze mil quatrocentos e Valor Global da Proposta, por extenso: setenta reais').
source_page('doc_ocs_150_2022',43,'O Licitante ZOOM TECNOLOGIA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 514.470,00 (quinhentos e quatorze mil quatrocentos e setenta reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante ZOOM TECNOLOGIA LTDA, informa que a validade da presente proposta é de 60 (sessenta) dias.').
source_page('doc_ocs_150_2022',44,'DADOS DA LICITANTE Razão Social/Nome: ZOOM TECNOLOGIA LTDA. Endereço: Avenida das Águias, Nº 162. Bairro: Pedra Branca. Município: Palhoça. Estado: Santa Catarina ± SC. CEP: 88137-280. CNPJ/CPF/MF: 06.105.781/0001-65. Fone: (48) 3279-0400. Fax: (48) 3279-0400. E-mail (para receber contrato e nota de empenho): licitacao@zoomtecnologia.com.br. Banco: Banco do Brasil. Agência/dígito: 2383-3. Conta/dígito: 19509-X. Representante Legal/Gestor do contrato pela empresa: Guilherme Nunes Silva, Brasileiro, solteiro, administrador ± Diretor de operações, rg nº 5300535 SSP/SC, CPF: 053.852.669-65. Fone: (48) 3279-0400. Fax: (48) 3279-0400. Inscrição Estadual: 254714722. Inscrição Municipal: 8206. Simples Nacional: Não optante. Palhoça, 20 de junho de 2022. ZOOM TECNOLOGIA LTDA. GUILHERME NUNES SILVA').
source_page('doc_ocs_150_2022',45,'ZOOM t&cnologia CPF: 053.852.669-65 www.zoomtecnologia.com.br | (48) 3279-0400 | 08006435890 | contato@zoomtecnologia.com.br Edificio Office Green - 816 - R. da Praga, 241 - Pedra Branca, Palhoga - SC, 88137-086').
source_page('doc_ocs_150_2022',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria Medidas Alocação do Descrição Consequência do Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de Diligência da Atraso na execução do parte dos serviços da empresa objeto contratual por plataforma, aplicação contratada na Contratada culpa da Contratada. de penalidades e execução contingenciamento contratual. do suporte por equipe interna do BNDES. Risco Período sem Atinente ao cobertura de suporte Fatos retardadores ou Tempo da e atualização de impeditivos da execução Execução parte dos serviços da do Contrato próprios do Planejamento plataforma, aplicação Contratada risco ordinário da empresarial. de penalidades e atividade empresarial ou contingenciamento da execução. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Cumprimento pelo e atualização de BNDES das Atraso na execução do parte dos serviços da atividades objeto contratual por BNDES plataforma e necessárias a culpa do BNDES. contingenciamento regular execução do suporte por equipe contratual. interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem Aumento do custo do Revisão de preço. BNDES. como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 46 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria Medidas Alocação do Descrição Consequência do Risco Mitigadoras Risco Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade Planejamento diminuição do lucro Contratada. empresarial, bem como tributário. da Contratada. por erro da Contratada na avaliação da hipótese de incidência tributária. Risco da Aumento ou Instrumentos Atividade Variação da taxa de diminuição do custo financeiros de Contratada. Empresari câmbio. do produto e/ou do proteção cambial al serviço. (hedge). Possibilidade de período sem cobertura, cobrança Supressão de Descontinuidade de valores indevidos valor de cobrança ao BNDES definitiva total ou parcial ao BNDES Contratada. referente aos do serviço (descontinuidade serviços parcial) e descontinuados. recontratação de serviço. Ressarcimento, Responsabilização do pelo BNDES por Contratado, ou recolhimento indevido retenção de Risco em valor menor ou Débito ou pagamento e Tributário e maior que o crédito tributário compensação Contratada Fiscal (não necessário, ou ainda ou fiscal (não com valores a tributário). de ausência de tributário). este devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Majoração de alíquotas Risco dos tributos incidentes Aumento do valor Reequilíbrio Tributário sobre a prestação dos BNDES. total do contrato. contratual. e Fiscal serviços objeto do contrato. 47 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ZOOM TECNOLOGIA LTDA., com sede em Avenida das Águias, nº 162, Bairro Pedra Branca, Palhoça, CEP 88.137-280, Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.105.781/0001-65, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 48 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 150/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 150/2022, a observância do presente Termo, adotando todas as 49 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 150/2022. DE ACORDO, Assinado de forma digital por GUILHERME NUNES GUILHERME NUNES SILVA:05385266965 SILVA:05385266965 Dados: 2022.07.01 09:51:27 -03''00'' _______________________________________ RESPONSÁVEL 50 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 51 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 150/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 52 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page('doc_ocs_150_2022',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 150/2022, e abrangem as informações presentes e futuras. Rio de Janeiro, ____/____/________ DE ACORDO, RESPONSÁVEL 53 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
source_page_extraction_method('doc_ocs_150_2022',45,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_150_2022','legal_service_agreement').
instance_of('c150_2022_provider','agent').
instance_of('c150_2022_customer','agent').
contract('contrato_ocs_150_2022').
plays_role('c150_2022_provider','hired_service_provider_role','contrato_ocs_150_2022').
plays_role('c150_2022_customer','service_customer_role','contrato_ocs_150_2022').
contract_metadata('contrato_ocs_150_2022','numero_ocs','150/2022').
contract_metadata_source('contrato_ocs_150_2022','numero_ocs','doc_ocs_150_2022',1).
contract_metadata('contrato_ocs_150_2022','numero_sap','4400005074').
contract_metadata_source('contrato_ocs_150_2022','numero_sap','doc_ocs_150_2022',1).
contract_metadata('contrato_ocs_150_2022','contratado','ZOOM TECNOLOGIA LTDA.').
contract_metadata_source('contrato_ocs_150_2022','contratado','doc_ocs_150_2022',1).
contract_metadata('contrato_ocs_150_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_150_2022','contratante','doc_ocs_150_2022',1).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005074').
clause_of('c150_2022_main_00001','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',1,'Preambulo','CONTRATO SAP Nº 4400005074').
contract_source_location('doc_ocs_150_2022',1,pages([1])).
contract_provenance('c150_2022_main_00001','doc_ocs_150_2022',paragraphs([1])).
contract_provenance_page('c150_2022_main_00001','doc_ocs_150_2022',pages([1])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ZOOM TECNOLOGIA LTDA., NA FORMA ABAIXO:').
clause_of('c150_2022_main_00002','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ZOOM TECNOLOGIA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_150_2022',2,pages([1])).
contract_provenance('c150_2022_main_00002','doc_ocs_150_2022',paragraphs([2])).
contract_provenance_page('c150_2022_main_00002','doc_ocs_150_2022',pages([1])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ZOOM TECNOLOGIA LTDA., com sede em Avenida das Águias, nº 162, Bairro Pedra Branca, Palhoça, CEP 88.137-280, Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.105.781/0001-65, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 016/2022, de 02/06/2022, conforme previsão orçamentária sob as rubricas n° 3101700021 e 3101700010, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c150_2022_main_00003','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ZOOM TECNOLOGIA LTDA., com sede em Avenida das Águias, nº 162, Bairro Pedra Branca, Palhoça, CEP 88.137-280, Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.105.781/0001-65, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 016/2022, de 02/06/2022, conforme previsão orçamentária sob as rubricas n° 3101700021 e 3101700010, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_150_2022',3,pages([1])).
contract_provenance('c150_2022_main_00003','doc_ocs_150_2022',paragraphs([3])).
contract_provenance_page('c150_2022_main_00003','doc_ocs_150_2022',pages([1])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e').
clause_of('c150_2022_main_00004','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e').
contract_source_location('doc_ocs_150_2022',4,pages([1])).
contract_provenance('c150_2022_main_00004','doc_ocs_150_2022',paragraphs([4])).
contract_provenance_page('c150_2022_main_00004','doc_ocs_150_2022',pages([1])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00005','CLÁUSULA PRIMEIRA – OBJETO','manutenção de hardware para todos os componentes da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c150_2022_main_00005','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',5,'CLÁUSULA PRIMEIRA – OBJETO','manutenção de hardware para todos os componentes da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_150_2022',5,pages([2])).
contract_provenance('c150_2022_main_00005','doc_ocs_150_2022',paragraphs([5])).
contract_provenance_page('c150_2022_main_00005','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 30 (trinta) meses, a contar de 30/06/2022 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por até 24 (vinte e quatro) meses, até o limite total de 54 (cinquenta e quatro) meses.').
clause_of('c150_2022_main_00006','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 30 (trinta) meses, a contar de 30/06/2022 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por até 24 (vinte e quatro) meses, até o limite total de 54 (cinquenta e quatro) meses.').
contract_source_location('doc_ocs_150_2022',6,pages([2])).
contract_provenance('c150_2022_main_00006','doc_ocs_150_2022',paragraphs([6])).
contract_provenance_page('c150_2022_main_00006','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c150_2022_main_00007','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_150_2022',7,pages([2])).
contract_provenance('c150_2022_main_00007','doc_ocs_150_2022',paragraphs([7])).
contract_provenance_page('c150_2022_main_00007','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c150_2022_main_00008','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_150_2022',8,pages([2])).
contract_provenance('c150_2022_main_00008','doc_ocs_150_2022',paragraphs([8])).
contract_provenance_page('c150_2022_main_00008','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
clause_of('c150_2022_main_00009','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_150_2022',9,pages([2])).
contract_provenance('c150_2022_main_00009','doc_ocs_150_2022',paragraphs([9])).
contract_provenance_page('c150_2022_main_00009','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00010','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c150_2022_main_00010','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',10,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_150_2022',10,pages([2])).
contract_provenance('c150_2022_main_00010','doc_ocs_150_2022',paragraphs([10])).
contract_provenance_page('c150_2022_main_00010','doc_ocs_150_2022',pages([2])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00011','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c150_2022_main_00011','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',11,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_150_2022',11,pages([3])).
contract_provenance('c150_2022_main_00011','doc_ocs_150_2022',paragraphs([11])).
contract_provenance_page('c150_2022_main_00011','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c150_2022_main_00012','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_150_2022',12,pages([3])).
contract_provenance('c150_2022_main_00012','doc_ocs_150_2022',paragraphs([12])).
contract_provenance_page('c150_2022_main_00012','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c150_2022_main_00013','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_150_2022',13,pages([3])).
contract_provenance('c150_2022_main_00013','doc_ocs_150_2022',paragraphs([13])).
contract_provenance_page('c150_2022_main_00013','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00014','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c150_2022_main_00014','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',14,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_150_2022',14,pages([3])).
contract_provenance('c150_2022_main_00014','doc_ocs_150_2022',paragraphs([14])).
contract_provenance_page('c150_2022_main_00014','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 514.470,00 (quinhentos e quatorze mil, quatrocentos e setenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c150_2022_main_00015','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 514.470,00 (quinhentos e quatorze mil, quatrocentos e setenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_150_2022',15,pages([3])).
contract_provenance('c150_2022_main_00015','doc_ocs_150_2022',paragraphs([15])).
contract_provenance_page('c150_2022_main_00015','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c150_2022_main_00016','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_150_2022',16,pages([3])).
contract_provenance('c150_2022_main_00016','doc_ocs_150_2022',paragraphs([16])).
contract_provenance_page('c150_2022_main_00016','doc_ocs_150_2022',pages([3])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c150_2022_main_00017','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_150_2022',17,pages([4])).
contract_provenance('c150_2022_main_00017','doc_ocs_150_2022',paragraphs([17])).
contract_provenance_page('c150_2022_main_00017','doc_ocs_150_2022',pages([4])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c150_2022_main_00018','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_150_2022',18,pages([4])).
contract_provenance('c150_2022_main_00018','doc_ocs_150_2022',paragraphs([18])).
contract_provenance_page('c150_2022_main_00018','doc_ocs_150_2022',pages([4])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c150_2022_main_00019','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_150_2022',19,pages([4])).
contract_provenance('c150_2022_main_00019','doc_ocs_150_2022',paragraphs([19])).
contract_provenance_page('c150_2022_main_00019','doc_ocs_150_2022',pages([4])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c150_2022_main_00020','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_150_2022',20,pages([4])).
contract_provenance('c150_2022_main_00020','doc_ocs_150_2022',paragraphs([20])).
contract_provenance_page('c150_2022_main_00020','doc_ocs_150_2022',pages([4])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c150_2022_main_00021','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_150_2022',21,pages([4])).
contract_provenance('c150_2022_main_00021','doc_ocs_150_2022',paragraphs([21])).
contract_provenance_page('c150_2022_main_00021','doc_ocs_150_2022',pages([4])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c150_2022_main_00022','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_150_2022',22,pages([5])).
contract_provenance('c150_2022_main_00022','doc_ocs_150_2022',paragraphs([22])).
contract_provenance_page('c150_2022_main_00022','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c150_2022_main_00023','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_150_2022',23,pages([5])).
contract_provenance('c150_2022_main_00023','doc_ocs_150_2022',paragraphs([23])).
contract_provenance_page('c150_2022_main_00023','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c150_2022_main_00024','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_150_2022',24,pages([5])).
contract_provenance('c150_2022_main_00024','doc_ocs_150_2022',paragraphs([24])).
contract_provenance_page('c150_2022_main_00024','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c150_2022_main_00025','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_150_2022',25,pages([5])).
contract_provenance('c150_2022_main_00025','doc_ocs_150_2022',paragraphs([25])).
contract_provenance_page('c150_2022_main_00025','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c150_2022_main_00026','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_150_2022',26,pages([5])).
contract_provenance('c150_2022_main_00026','doc_ocs_150_2022',paragraphs([26])).
contract_provenance_page('c150_2022_main_00026','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c150_2022_main_00027','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_150_2022',27,pages([5])).
contract_provenance('c150_2022_main_00027','doc_ocs_150_2022',paragraphs([27])).
contract_provenance_page('c150_2022_main_00027','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c150_2022_main_00028','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_150_2022',28,pages([5])).
contract_provenance('c150_2022_main_00028','doc_ocs_150_2022',paragraphs([28])).
contract_provenance_page('c150_2022_main_00028','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c150_2022_main_00029','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_150_2022',29,pages([5])).
contract_provenance('c150_2022_main_00029','doc_ocs_150_2022',paragraphs([29])).
contract_provenance_page('c150_2022_main_00029','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c150_2022_main_00030','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_150_2022',30,pages([5])).
contract_provenance('c150_2022_main_00030','doc_ocs_150_2022',paragraphs([30])).
contract_provenance_page('c150_2022_main_00030','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c150_2022_main_00031','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_150_2022',31,pages([5])).
contract_provenance('c150_2022_main_00031','doc_ocs_150_2022',paragraphs([31])).
contract_provenance_page('c150_2022_main_00031','doc_ocs_150_2022',pages([5])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c150_2022_main_00032','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_150_2022',32,pages([6])).
contract_provenance('c150_2022_main_00032','doc_ocs_150_2022',paragraphs([32])).
contract_provenance_page('c150_2022_main_00032','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c150_2022_main_00033','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_150_2022',33,pages([6])).
contract_provenance('c150_2022_main_00033','doc_ocs_150_2022',paragraphs([33])).
contract_provenance_page('c150_2022_main_00033','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c150_2022_main_00034','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_150_2022',34,pages([6])).
contract_provenance('c150_2022_main_00034','doc_ocs_150_2022',paragraphs([34])).
contract_provenance_page('c150_2022_main_00034','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c150_2022_main_00035','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_150_2022',35,pages([6])).
contract_provenance('c150_2022_main_00035','doc_ocs_150_2022',paragraphs([35])).
contract_provenance_page('c150_2022_main_00035','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c150_2022_main_00036','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_150_2022',36,pages([6])).
contract_provenance('c150_2022_main_00036','doc_ocs_150_2022',paragraphs([36])).
contract_provenance_page('c150_2022_main_00036','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c150_2022_main_00037','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_150_2022',37,pages([6])).
contract_provenance('c150_2022_main_00037','doc_ocs_150_2022',paragraphs([37])).
contract_provenance_page('c150_2022_main_00037','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c150_2022_main_00038','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_150_2022',38,pages([6])).
contract_provenance('c150_2022_main_00038','doc_ocs_150_2022',paragraphs([38])).
contract_provenance_page('c150_2022_main_00038','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c150_2022_main_00039','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_150_2022',39,pages([6])).
contract_provenance('c150_2022_main_00039','doc_ocs_150_2022',paragraphs([39])).
contract_provenance_page('c150_2022_main_00039','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c150_2022_main_00040','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_150_2022',40,pages([6])).
contract_provenance('c150_2022_main_00040','doc_ocs_150_2022',paragraphs([40])).
contract_provenance_page('c150_2022_main_00040','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c150_2022_main_00041','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_150_2022',41,pages([6])).
contract_provenance('c150_2022_main_00041','doc_ocs_150_2022',paragraphs([41])).
contract_provenance_page('c150_2022_main_00041','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a').
clause_of('c150_2022_main_00042','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a').
contract_source_location('doc_ocs_150_2022',42,pages([6])).
contract_provenance('c150_2022_main_00042','doc_ocs_150_2022',paragraphs([42])).
contract_provenance_page('c150_2022_main_00042','doc_ocs_150_2022',pages([6])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c150_2022_main_00043','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_150_2022',43,pages([7])).
contract_provenance('c150_2022_main_00043','doc_ocs_150_2022',paragraphs([43])).
contract_provenance_page('c150_2022_main_00043','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c150_2022_main_00044','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_150_2022',44,pages([7])).
contract_provenance('c150_2022_main_00044','doc_ocs_150_2022',paragraphs([44])).
contract_provenance_page('c150_2022_main_00044','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c150_2022_main_00045','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_150_2022',45,pages([7])).
contract_provenance('c150_2022_main_00045','doc_ocs_150_2022',paragraphs([45])).
contract_provenance_page('c150_2022_main_00045','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c150_2022_main_00046','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_150_2022',46,pages([7])).
contract_provenance('c150_2022_main_00046','doc_ocs_150_2022',paragraphs([46])).
contract_provenance_page('c150_2022_main_00046','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c150_2022_main_00047','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_150_2022',47,pages([7])).
contract_provenance('c150_2022_main_00047','doc_ocs_150_2022',paragraphs([47])).
contract_provenance_page('c150_2022_main_00047','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c150_2022_main_00048','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_150_2022',48,pages([7])).
contract_provenance('c150_2022_main_00048','doc_ocs_150_2022',paragraphs([48])).
contract_provenance_page('c150_2022_main_00048','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c150_2022_main_00049','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_150_2022',49,pages([7])).
contract_provenance('c150_2022_main_00049','doc_ocs_150_2022',paragraphs([49])).
contract_provenance_page('c150_2022_main_00049','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c150_2022_main_00050','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_150_2022',50,pages([7])).
contract_provenance('c150_2022_main_00050','doc_ocs_150_2022',paragraphs([50])).
contract_provenance_page('c150_2022_main_00050','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c150_2022_main_00051','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_150_2022',51,pages([7])).
contract_provenance('c150_2022_main_00051','doc_ocs_150_2022',paragraphs([51])).
contract_provenance_page('c150_2022_main_00051','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
clause_of('c150_2022_main_00052','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão').
contract_source_location('doc_ocs_150_2022',52,pages([7])).
contract_provenance('c150_2022_main_00052','doc_ocs_150_2022',paragraphs([52])).
contract_provenance_page('c150_2022_main_00052','doc_ocs_150_2022',pages([7])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c150_2022_main_00053','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_150_2022',53,pages([8])).
contract_provenance('c150_2022_main_00053','doc_ocs_150_2022',paragraphs([53])).
contract_provenance_page('c150_2022_main_00053','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c150_2022_main_00054','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_150_2022',54,pages([8])).
contract_provenance('c150_2022_main_00054','doc_ocs_150_2022',paragraphs([54])).
contract_provenance_page('c150_2022_main_00054','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c150_2022_main_00055','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_150_2022',55,pages([8])).
contract_provenance('c150_2022_main_00055','doc_ocs_150_2022',paragraphs([55])).
contract_provenance_page('c150_2022_main_00055','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 20/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c150_2022_main_00056','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 20/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_150_2022',56,pages([8])).
contract_provenance('c150_2022_main_00056','doc_ocs_150_2022',paragraphs([56])).
contract_provenance_page('c150_2022_main_00056','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c150_2022_main_00057','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_150_2022',57,pages([8])).
contract_provenance('c150_2022_main_00057','doc_ocs_150_2022',paragraphs([57])).
contract_provenance_page('c150_2022_main_00057','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c150_2022_main_00058','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_150_2022',58,pages([8])).
contract_provenance('c150_2022_main_00058','doc_ocs_150_2022',paragraphs([58])).
contract_provenance_page('c150_2022_main_00058','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
clause_of('c150_2022_main_00059','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição').
contract_source_location('doc_ocs_150_2022',59,pages([8])).
contract_provenance('c150_2022_main_00059','doc_ocs_150_2022',paragraphs([59])).
contract_provenance_page('c150_2022_main_00059','doc_ocs_150_2022',pages([8])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c150_2022_main_00060','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_150_2022',60,pages([9])).
contract_provenance('c150_2022_main_00060','doc_ocs_150_2022',paragraphs([60])).
contract_provenance_page('c150_2022_main_00060','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c150_2022_main_00061','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_150_2022',61,pages([9])).
contract_provenance('c150_2022_main_00061','doc_ocs_150_2022',paragraphs([61])).
contract_provenance_page('c150_2022_main_00061','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c150_2022_main_00062','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_150_2022',62,pages([9])).
contract_provenance('c150_2022_main_00062','doc_ocs_150_2022',paragraphs([62])).
contract_provenance_page('c150_2022_main_00062','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c150_2022_main_00063','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_150_2022',63,pages([9])).
contract_provenance('c150_2022_main_00063','doc_ocs_150_2022',paragraphs([63])).
contract_provenance_page('c150_2022_main_00063','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c150_2022_main_00064','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_150_2022',64,pages([9])).
contract_provenance('c150_2022_main_00064','doc_ocs_150_2022',paragraphs([64])).
contract_provenance_page('c150_2022_main_00064','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c150_2022_main_00065','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_150_2022',65,pages([9])).
contract_provenance('c150_2022_main_00065','doc_ocs_150_2022',paragraphs([65])).
contract_provenance_page('c150_2022_main_00065','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c150_2022_main_00066','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_150_2022',66,pages([9])).
contract_provenance('c150_2022_main_00066','doc_ocs_150_2022',paragraphs([66])).
contract_provenance_page('c150_2022_main_00066','doc_ocs_150_2022',pages([9])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c150_2022_main_00067','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_150_2022',67,pages([10])).
contract_provenance('c150_2022_main_00067','doc_ocs_150_2022',paragraphs([67])).
contract_provenance_page('c150_2022_main_00067','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c150_2022_main_00068','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_150_2022',68,pages([10])).
contract_provenance('c150_2022_main_00068','doc_ocs_150_2022',paragraphs([68])).
contract_provenance_page('c150_2022_main_00068','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c150_2022_main_00069','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_150_2022',69,pages([10])).
contract_provenance('c150_2022_main_00069','doc_ocs_150_2022',paragraphs([69])).
contract_provenance_page('c150_2022_main_00069','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c150_2022_main_00070','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_150_2022',70,pages([10])).
contract_provenance('c150_2022_main_00070','doc_ocs_150_2022',paragraphs([70])).
contract_provenance_page('c150_2022_main_00070','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c150_2022_main_00071','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_150_2022',71,pages([10])).
contract_provenance('c150_2022_main_00071','doc_ocs_150_2022',paragraphs([71])).
contract_provenance_page('c150_2022_main_00071','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c150_2022_main_00072','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_150_2022',72,pages([10])).
contract_provenance('c150_2022_main_00072','doc_ocs_150_2022',paragraphs([72])).
contract_provenance_page('c150_2022_main_00072','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c150_2022_main_00073','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_150_2022',73,pages([10])).
contract_provenance('c150_2022_main_00073','doc_ocs_150_2022',paragraphs([73])).
contract_provenance_page('c150_2022_main_00073','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c150_2022_main_00074','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_150_2022',74,pages([10])).
contract_provenance('c150_2022_main_00074','doc_ocs_150_2022',paragraphs([74])).
contract_provenance_page('c150_2022_main_00074','doc_ocs_150_2022',pages([10])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c150_2022_main_00075','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_150_2022',75,pages([11])).
contract_provenance('c150_2022_main_00075','doc_ocs_150_2022',paragraphs([75])).
contract_provenance_page('c150_2022_main_00075','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c150_2022_main_00076','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_150_2022',76,pages([11])).
contract_provenance('c150_2022_main_00076','doc_ocs_150_2022',paragraphs([76])).
contract_provenance_page('c150_2022_main_00076','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c150_2022_main_00077','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_150_2022',77,pages([11])).
contract_provenance('c150_2022_main_00077','doc_ocs_150_2022',paragraphs([77])).
contract_provenance_page('c150_2022_main_00077','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c150_2022_main_00078','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_150_2022',78,pages([11])).
contract_provenance('c150_2022_main_00078','doc_ocs_150_2022',paragraphs([78])).
contract_provenance_page('c150_2022_main_00078','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c150_2022_main_00079','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_150_2022',79,pages([11])).
contract_provenance('c150_2022_main_00079','doc_ocs_150_2022',paragraphs([79])).
contract_provenance_page('c150_2022_main_00079','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c150_2022_main_00080','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_150_2022',80,pages([11])).
contract_provenance('c150_2022_main_00080','doc_ocs_150_2022',paragraphs([80])).
contract_provenance_page('c150_2022_main_00080','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c150_2022_main_00081','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_150_2022',81,pages([11])).
contract_provenance('c150_2022_main_00081','doc_ocs_150_2022',paragraphs([81])).
contract_provenance_page('c150_2022_main_00081','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c150_2022_main_00082','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_150_2022',82,pages([11])).
contract_provenance('c150_2022_main_00082','doc_ocs_150_2022',paragraphs([82])).
contract_provenance_page('c150_2022_main_00082','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c150_2022_main_00083','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_150_2022',83,pages([11])).
contract_provenance('c150_2022_main_00083','doc_ocs_150_2022',paragraphs([83])).
contract_provenance_page('c150_2022_main_00083','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c150_2022_main_00084','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_150_2022',84,pages([11])).
contract_provenance('c150_2022_main_00084','doc_ocs_150_2022',paragraphs([84])).
contract_provenance_page('c150_2022_main_00084','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c150_2022_main_00085','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_150_2022',85,pages([11])).
contract_provenance('c150_2022_main_00085','doc_ocs_150_2022',paragraphs([85])).
contract_provenance_page('c150_2022_main_00085','doc_ocs_150_2022',pages([11])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c150_2022_main_00086','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_150_2022',86,pages([12])).
contract_provenance('c150_2022_main_00086','doc_ocs_150_2022',paragraphs([86])).
contract_provenance_page('c150_2022_main_00086','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c150_2022_main_00087','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_source_location('doc_ocs_150_2022',87,pages([12])).
contract_provenance('c150_2022_main_00087','doc_ocs_150_2022',paragraphs([87])).
contract_provenance_page('c150_2022_main_00087','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO;').
clause_of('c150_2022_main_00088','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO;').
contract_source_location('doc_ocs_150_2022',88,pages([12])).
contract_provenance('c150_2022_main_00088','doc_ocs_150_2022',paragraphs([88])).
contract_provenance_page('c150_2022_main_00088','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES;').
clause_of('c150_2022_main_00089','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES;').
contract_source_location('doc_ocs_150_2022',89,pages([12])).
contract_provenance('c150_2022_main_00089','doc_ocs_150_2022',paragraphs([89])).
contract_provenance_page('c150_2022_main_00089','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa;').
clause_of('c150_2022_main_00090','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa;').
contract_source_location('doc_ocs_150_2022',90,pages([12])).
contract_provenance('c150_2022_main_00090','doc_ocs_150_2022',paragraphs([90])).
contract_provenance_page('c150_2022_main_00090','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00091','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato.').
clause_of('c150_2022_main_00091','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',91,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato.').
contract_source_location('doc_ocs_150_2022',91,pages([12])).
contract_provenance('c150_2022_main_00091','doc_ocs_150_2022',paragraphs([91])).
contract_provenance_page('c150_2022_main_00091','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00092','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c150_2022_main_00092','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',92,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_source_location('doc_ocs_150_2022',92,pages([12])).
contract_provenance('c150_2022_main_00092','doc_ocs_150_2022',paragraphs([92])).
contract_provenance_page('c150_2022_main_00092','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00093','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c150_2022_main_00093','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',93,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_150_2022',93,pages([12])).
contract_provenance('c150_2022_main_00093','doc_ocs_150_2022',paragraphs([93])).
contract_provenance_page('c150_2022_main_00093','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00094','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c150_2022_main_00094','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',94,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_150_2022',94,pages([12])).
contract_provenance('c150_2022_main_00094','doc_ocs_150_2022',paragraphs([94])).
contract_provenance_page('c150_2022_main_00094','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00095','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c150_2022_main_00095','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',95,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_source_location('doc_ocs_150_2022',95,pages([12])).
contract_provenance('c150_2022_main_00095','doc_ocs_150_2022',paragraphs([95])).
contract_provenance_page('c150_2022_main_00095','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00096','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XXI. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c150_2022_main_00096','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',96,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XXI. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
contract_source_location('doc_ocs_150_2022',96,pages([12])).
contract_provenance('c150_2022_main_00096','doc_ocs_150_2022',paragraphs([96])).
contract_provenance_page('c150_2022_main_00096','doc_ocs_150_2022',pages([12])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c150_2022_main_00097','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_150_2022',97,pages([13])).
contract_provenance('c150_2022_main_00097','doc_ocs_150_2022',paragraphs([97])).
contract_provenance_page('c150_2022_main_00097','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c150_2022_main_00098','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_150_2022',98,pages([13])).
contract_provenance('c150_2022_main_00098','doc_ocs_150_2022',paragraphs([98])).
contract_provenance_page('c150_2022_main_00098','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c150_2022_main_00099','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_150_2022',99,pages([13])).
contract_provenance('c150_2022_main_00099','doc_ocs_150_2022',paragraphs([99])).
contract_provenance_page('c150_2022_main_00099','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c150_2022_main_00100','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_150_2022',100,pages([13])).
contract_provenance('c150_2022_main_00100','doc_ocs_150_2022',paragraphs([100])).
contract_provenance_page('c150_2022_main_00100','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c150_2022_main_00101','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_150_2022',101,pages([13])).
contract_provenance('c150_2022_main_00101','doc_ocs_150_2022',paragraphs([101])).
contract_provenance_page('c150_2022_main_00101','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c150_2022_main_00102','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_150_2022',102,pages([13])).
contract_provenance('c150_2022_main_00102','doc_ocs_150_2022',paragraphs([102])).
contract_provenance_page('c150_2022_main_00102','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c150_2022_main_00103','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',103,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_150_2022',103,pages([13])).
contract_provenance('c150_2022_main_00103','doc_ocs_150_2022',paragraphs([103])).
contract_provenance_page('c150_2022_main_00103','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c150_2022_main_00104','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',104,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_150_2022',104,pages([13])).
contract_provenance('c150_2022_main_00104','doc_ocs_150_2022',paragraphs([104])).
contract_provenance_page('c150_2022_main_00104','doc_ocs_150_2022',pages([13])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c150_2022_main_00105','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',105,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_150_2022',105,pages([14])).
contract_provenance('c150_2022_main_00105','doc_ocs_150_2022',paragraphs([105])).
contract_provenance_page('c150_2022_main_00105','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c150_2022_main_00106','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',106,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_150_2022',106,pages([14])).
contract_provenance('c150_2022_main_00106','doc_ocs_150_2022',paragraphs([106])).
contract_provenance_page('c150_2022_main_00106','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c150_2022_main_00107','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',107,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_150_2022',107,pages([14])).
contract_provenance('c150_2022_main_00107','doc_ocs_150_2022',paragraphs([107])).
contract_provenance_page('c150_2022_main_00107','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c150_2022_main_00108','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_150_2022',108,pages([14])).
contract_provenance('c150_2022_main_00108','doc_ocs_150_2022',paragraphs([108])).
contract_provenance_page('c150_2022_main_00108','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00109','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c150_2022_main_00109','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',109,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_150_2022',109,pages([14])).
contract_provenance('c150_2022_main_00109','doc_ocs_150_2022',paragraphs([109])).
contract_provenance_page('c150_2022_main_00109','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00110','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c150_2022_main_00110','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',110,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_150_2022',110,pages([14])).
contract_provenance('c150_2022_main_00110','doc_ocs_150_2022',paragraphs([110])).
contract_provenance_page('c150_2022_main_00110','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00111','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza').
clause_of('c150_2022_main_00111','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',111,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza').
contract_source_location('doc_ocs_150_2022',111,pages([14])).
contract_provenance('c150_2022_main_00111','doc_ocs_150_2022',paragraphs([111])).
contract_provenance_page('c150_2022_main_00111','doc_ocs_150_2022',pages([14])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00112','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c150_2022_main_00112','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',112,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_150_2022',112,pages([15])).
contract_provenance('c150_2022_main_00112','doc_ocs_150_2022',paragraphs([112])).
contract_provenance_page('c150_2022_main_00112','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00113','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c150_2022_main_00113','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',113,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_150_2022',113,pages([15])).
contract_provenance('c150_2022_main_00113','doc_ocs_150_2022',paragraphs([113])).
contract_provenance_page('c150_2022_main_00113','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00114','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c150_2022_main_00114','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',114,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_150_2022',114,pages([15])).
contract_provenance('c150_2022_main_00114','doc_ocs_150_2022',paragraphs([114])).
contract_provenance_page('c150_2022_main_00114','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00115','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c150_2022_main_00115','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',115,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_150_2022',115,pages([15])).
contract_provenance('c150_2022_main_00115','doc_ocs_150_2022',paragraphs([115])).
contract_provenance_page('c150_2022_main_00115','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c150_2022_main_00116','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_150_2022',116,pages([15])).
contract_provenance('c150_2022_main_00116','doc_ocs_150_2022',paragraphs([116])).
contract_provenance_page('c150_2022_main_00116','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c150_2022_main_00117','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_150_2022',117,pages([15])).
contract_provenance('c150_2022_main_00117','doc_ocs_150_2022',paragraphs([117])).
contract_provenance_page('c150_2022_main_00117','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o').
clause_of('c150_2022_main_00118','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o').
contract_source_location('doc_ocs_150_2022',118,pages([15])).
contract_provenance('c150_2022_main_00118','doc_ocs_150_2022',paragraphs([118])).
contract_provenance_page('c150_2022_main_00118','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c150_2022_main_00119','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_150_2022',119,pages([16])).
contract_provenance('c150_2022_main_00119','doc_ocs_150_2022',paragraphs([119])).
contract_provenance_page('c150_2022_main_00119','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00120','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c150_2022_main_00120','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',120,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_150_2022',120,pages([16])).
contract_provenance('c150_2022_main_00120','doc_ocs_150_2022',paragraphs([120])).
contract_provenance_page('c150_2022_main_00120','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00121','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c150_2022_main_00121','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',121,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_150_2022',121,pages([16])).
contract_provenance('c150_2022_main_00121','doc_ocs_150_2022',paragraphs([121])).
contract_provenance_page('c150_2022_main_00121','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00122','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c150_2022_main_00122','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',122,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_150_2022',122,pages([16])).
contract_provenance('c150_2022_main_00122','doc_ocs_150_2022',paragraphs([122])).
contract_provenance_page('c150_2022_main_00122','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00123','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c150_2022_main_00123','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',123,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_150_2022',123,pages([16])).
contract_provenance('c150_2022_main_00123','doc_ocs_150_2022',paragraphs([123])).
contract_provenance_page('c150_2022_main_00123','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00124','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c150_2022_main_00124','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',124,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_150_2022',124,pages([16])).
contract_provenance('c150_2022_main_00124','doc_ocs_150_2022',paragraphs([124])).
contract_provenance_page('c150_2022_main_00124','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00125','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c150_2022_main_00125','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',125,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_150_2022',125,pages([16])).
contract_provenance('c150_2022_main_00125','doc_ocs_150_2022',paragraphs([125])).
contract_provenance_page('c150_2022_main_00125','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c150_2022_main_00126','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_150_2022',126,pages([16])).
contract_provenance('c150_2022_main_00126','doc_ocs_150_2022',paragraphs([126])).
contract_provenance_page('c150_2022_main_00126','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c150_2022_main_00127','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_150_2022',127,pages([16])).
contract_provenance('c150_2022_main_00127','doc_ocs_150_2022',paragraphs([127])).
contract_provenance_page('c150_2022_main_00127','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c150_2022_main_00128','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_150_2022',128,pages([16])).
contract_provenance('c150_2022_main_00128','doc_ocs_150_2022',paragraphs([128])).
contract_provenance_page('c150_2022_main_00128','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados').
clause_of('c150_2022_main_00129','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados').
contract_source_location('doc_ocs_150_2022',129,pages([16])).
contract_provenance('c150_2022_main_00129','doc_ocs_150_2022',paragraphs([129])).
contract_provenance_page('c150_2022_main_00129','doc_ocs_150_2022',pages([16])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c150_2022_main_00130','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_150_2022',130,pages([17])).
contract_provenance('c150_2022_main_00130','doc_ocs_150_2022',paragraphs([130])).
contract_provenance_page('c150_2022_main_00130','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c150_2022_main_00131','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_150_2022',131,pages([17])).
contract_provenance('c150_2022_main_00131','doc_ocs_150_2022',paragraphs([131])).
contract_provenance_page('c150_2022_main_00131','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c150_2022_main_00132','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_150_2022',132,pages([17])).
contract_provenance('c150_2022_main_00132','doc_ocs_150_2022',paragraphs([132])).
contract_provenance_page('c150_2022_main_00132','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00133','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c150_2022_main_00133','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',133,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_150_2022',133,pages([17])).
contract_provenance('c150_2022_main_00133','doc_ocs_150_2022',paragraphs([133])).
contract_provenance_page('c150_2022_main_00133','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00134','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c150_2022_main_00134','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',134,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_150_2022',134,pages([17])).
contract_provenance('c150_2022_main_00134','doc_ocs_150_2022',paragraphs([134])).
contract_provenance_page('c150_2022_main_00134','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00135','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c150_2022_main_00135','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',135,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_150_2022',135,pages([17])).
contract_provenance('c150_2022_main_00135','doc_ocs_150_2022',paragraphs([135])).
contract_provenance_page('c150_2022_main_00135','doc_ocs_150_2022',pages([17])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00136','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c150_2022_main_00136','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',136,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_150_2022',136,pages([18])).
contract_provenance('c150_2022_main_00136','doc_ocs_150_2022',paragraphs([136])).
contract_provenance_page('c150_2022_main_00136','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00137','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c150_2022_main_00137','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',137,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_150_2022',137,pages([18])).
contract_provenance('c150_2022_main_00137','doc_ocs_150_2022',paragraphs([137])).
contract_provenance_page('c150_2022_main_00137','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00138','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c150_2022_main_00138','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',138,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_150_2022',138,pages([18])).
contract_provenance('c150_2022_main_00138','doc_ocs_150_2022',paragraphs([138])).
contract_provenance_page('c150_2022_main_00138','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00139','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c150_2022_main_00139','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',139,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_150_2022',139,pages([18])).
contract_provenance('c150_2022_main_00139','doc_ocs_150_2022',paragraphs([139])).
contract_provenance_page('c150_2022_main_00139','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c150_2022_main_00140','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_150_2022',140,pages([18])).
contract_provenance('c150_2022_main_00140','doc_ocs_150_2022',paragraphs([140])).
contract_provenance_page('c150_2022_main_00140','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c150_2022_main_00141','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_150_2022',141,pages([18])).
contract_provenance('c150_2022_main_00141','doc_ocs_150_2022',paragraphs([141])).
contract_provenance_page('c150_2022_main_00141','doc_ocs_150_2022',pages([18])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c150_2022_main_00142','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_150_2022',142,pages([19])).
contract_provenance('c150_2022_main_00142','doc_ocs_150_2022',paragraphs([142])).
contract_provenance_page('c150_2022_main_00142','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00143','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente;').
clause_of('c150_2022_main_00143','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',143,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente;').
contract_source_location('doc_ocs_150_2022',143,pages([19])).
contract_provenance('c150_2022_main_00143','doc_ocs_150_2022',paragraphs([143])).
contract_provenance_page('c150_2022_main_00143','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00144','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c150_2022_main_00144','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',144,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_150_2022',144,pages([19])).
contract_provenance('c150_2022_main_00144','doc_ocs_150_2022',paragraphs([144])).
contract_provenance_page('c150_2022_main_00144','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00145','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c150_2022_main_00145','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',145,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_150_2022',145,pages([19])).
contract_provenance('c150_2022_main_00145','doc_ocs_150_2022',paragraphs([145])).
contract_provenance_page('c150_2022_main_00145','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00146','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c150_2022_main_00146','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',146,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_150_2022',146,pages([19])).
contract_provenance('c150_2022_main_00146','doc_ocs_150_2022',paragraphs([146])).
contract_provenance_page('c150_2022_main_00146','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00147','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c150_2022_main_00147','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',147,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_150_2022',147,pages([19])).
contract_provenance('c150_2022_main_00147','doc_ocs_150_2022',paragraphs([147])).
contract_provenance_page('c150_2022_main_00147','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00148','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c150_2022_main_00148','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',148,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_150_2022',148,pages([19])).
contract_provenance('c150_2022_main_00148','doc_ocs_150_2022',paragraphs([148])).
contract_provenance_page('c150_2022_main_00148','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00149','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c150_2022_main_00149','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',149,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_150_2022',149,pages([19])).
contract_provenance('c150_2022_main_00149','doc_ocs_150_2022',paragraphs([149])).
contract_provenance_page('c150_2022_main_00149','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00150','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de').
clause_of('c150_2022_main_00150','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',150,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de').
contract_source_location('doc_ocs_150_2022',150,pages([19])).
contract_provenance('c150_2022_main_00150','doc_ocs_150_2022',paragraphs([150])).
contract_provenance_page('c150_2022_main_00150','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00151','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c150_2022_main_00151','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',151,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_150_2022',151,pages([20])).
contract_provenance('c150_2022_main_00151','doc_ocs_150_2022',paragraphs([151])).
contract_provenance_page('c150_2022_main_00151','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00152','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c150_2022_main_00152','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',152,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_150_2022',152,pages([20])).
contract_provenance('c150_2022_main_00152','doc_ocs_150_2022',paragraphs([152])).
contract_provenance_page('c150_2022_main_00152','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00153','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c150_2022_main_00153','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',153,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_150_2022',153,pages([20])).
contract_provenance('c150_2022_main_00153','doc_ocs_150_2022',paragraphs([153])).
contract_provenance_page('c150_2022_main_00153','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00154','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c150_2022_main_00154','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',154,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_150_2022',154,pages([20])).
contract_provenance('c150_2022_main_00154','doc_ocs_150_2022',paragraphs([154])).
contract_provenance_page('c150_2022_main_00154','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00155','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c150_2022_main_00155','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',155,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_150_2022',155,pages([20])).
contract_provenance('c150_2022_main_00155','doc_ocs_150_2022',paragraphs([155])).
contract_provenance_page('c150_2022_main_00155','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c150_2022_main_00156','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_150_2022',156,pages([20])).
contract_provenance('c150_2022_main_00156','doc_ocs_150_2022',paragraphs([156])).
contract_provenance_page('c150_2022_main_00156','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00157','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c150_2022_main_00157','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',157,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_150_2022',157,pages([20])).
contract_provenance('c150_2022_main_00157','doc_ocs_150_2022',paragraphs([157])).
contract_provenance_page('c150_2022_main_00157','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00158','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c150_2022_main_00158','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',158,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_150_2022',158,pages([20])).
contract_provenance('c150_2022_main_00158','doc_ocs_150_2022',paragraphs([158])).
contract_provenance_page('c150_2022_main_00158','doc_ocs_150_2022',pages([20])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00159','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c150_2022_main_00159','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',159,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_150_2022',159,pages([21])).
contract_provenance('c150_2022_main_00159','doc_ocs_150_2022',paragraphs([159])).
contract_provenance_page('c150_2022_main_00159','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00160','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c150_2022_main_00160','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',160,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_150_2022',160,pages([21])).
contract_provenance('c150_2022_main_00160','doc_ocs_150_2022',paragraphs([160])).
contract_provenance_page('c150_2022_main_00160','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00161','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c150_2022_main_00161','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',161,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_150_2022',161,pages([21])).
contract_provenance('c150_2022_main_00161','doc_ocs_150_2022',paragraphs([161])).
contract_provenance_page('c150_2022_main_00161','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c150_2022_main_00162','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_150_2022',162,pages([21])).
contract_provenance('c150_2022_main_00162','doc_ocs_150_2022',paragraphs([162])).
contract_provenance_page('c150_2022_main_00162','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c150_2022_main_00163','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_150_2022',163,pages([21])).
contract_provenance('c150_2022_main_00163','doc_ocs_150_2022',paragraphs([163])).
contract_provenance_page('c150_2022_main_00163','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c150_2022_main_00164','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_150_2022',164,pages([21])).
contract_provenance('c150_2022_main_00164','doc_ocs_150_2022',paragraphs([164])).
contract_provenance_page('c150_2022_main_00164','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c150_2022_main_00165','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_150_2022',165,pages([21])).
contract_provenance('c150_2022_main_00165','doc_ocs_150_2022',paragraphs([165])).
contract_provenance_page('c150_2022_main_00165','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c150_2022_main_00166','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_150_2022',166,pages([21])).
contract_provenance('c150_2022_main_00166','doc_ocs_150_2022',paragraphs([166])).
contract_provenance_page('c150_2022_main_00166','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c150_2022_main_00167','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_150_2022',167,pages([21])).
contract_provenance('c150_2022_main_00167','doc_ocs_150_2022',paragraphs([167])).
contract_provenance_page('c150_2022_main_00167','doc_ocs_150_2022',pages([21])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c150_2022_main_00168','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_150_2022',168,pages([22])).
contract_provenance('c150_2022_main_00168','doc_ocs_150_2022',paragraphs([168])).
contract_provenance_page('c150_2022_main_00168','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c150_2022_main_00169','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_150_2022',169,pages([22])).
contract_provenance('c150_2022_main_00169','doc_ocs_150_2022',paragraphs([169])).
contract_provenance_page('c150_2022_main_00169','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c150_2022_main_00170','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_150_2022',170,pages([22])).
contract_provenance('c150_2022_main_00170','doc_ocs_150_2022',paragraphs([170])).
contract_provenance_page('c150_2022_main_00170','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c150_2022_main_00171','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_150_2022',171,pages([22])).
contract_provenance('c150_2022_main_00171','doc_ocs_150_2022',paragraphs([171])).
contract_provenance_page('c150_2022_main_00171','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00172','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c150_2022_main_00172','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',172,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_150_2022',172,pages([22])).
contract_provenance('c150_2022_main_00172','doc_ocs_150_2022',paragraphs([172])).
contract_provenance_page('c150_2022_main_00172','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00173','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c150_2022_main_00173','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',173,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_150_2022',173,pages([22])).
contract_provenance('c150_2022_main_00173','doc_ocs_150_2022',paragraphs([173])).
contract_provenance_page('c150_2022_main_00173','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00174','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c150_2022_main_00174','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',174,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_150_2022',174,pages([22])).
contract_provenance('c150_2022_main_00174','doc_ocs_150_2022',paragraphs([174])).
contract_provenance_page('c150_2022_main_00174','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00175','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c150_2022_main_00175','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',175,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_150_2022',175,pages([22])).
contract_provenance('c150_2022_main_00175','doc_ocs_150_2022',paragraphs([175])).
contract_provenance_page('c150_2022_main_00175','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00176','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c150_2022_main_00176','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',176,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_150_2022',176,pages([22])).
contract_provenance('c150_2022_main_00176','doc_ocs_150_2022',paragraphs([176])).
contract_provenance_page('c150_2022_main_00176','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00177','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c150_2022_main_00177','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',177,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_150_2022',177,pages([22])).
contract_provenance('c150_2022_main_00177','doc_ocs_150_2022',paragraphs([177])).
contract_provenance_page('c150_2022_main_00177','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00178','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
clause_of('c150_2022_main_00178','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',178,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
contract_source_location('doc_ocs_150_2022',178,pages([22])).
contract_provenance('c150_2022_main_00178','doc_ocs_150_2022',paragraphs([178])).
contract_provenance_page('c150_2022_main_00178','doc_ocs_150_2022',pages([22])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00179','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c150_2022_main_00179','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',179,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_150_2022',179,pages([23])).
contract_provenance('c150_2022_main_00179','doc_ocs_150_2022',paragraphs([179])).
contract_provenance_page('c150_2022_main_00179','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00180','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c150_2022_main_00180','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',180,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_150_2022',180,pages([23])).
contract_provenance('c150_2022_main_00180','doc_ocs_150_2022',paragraphs([180])).
contract_provenance_page('c150_2022_main_00180','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00181','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c150_2022_main_00181','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',181,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_150_2022',181,pages([23])).
contract_provenance('c150_2022_main_00181','doc_ocs_150_2022',paragraphs([181])).
contract_provenance_page('c150_2022_main_00181','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c150_2022_main_00182','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_150_2022',182,pages([23])).
contract_provenance('c150_2022_main_00182','doc_ocs_150_2022',paragraphs([182])).
contract_provenance_page('c150_2022_main_00182','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c150_2022_main_00183','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_150_2022',183,pages([23])).
contract_provenance('c150_2022_main_00183','doc_ocs_150_2022',paragraphs([183])).
contract_provenance_page('c150_2022_main_00183','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c150_2022_main_00184','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_150_2022',184,pages([23])).
contract_provenance('c150_2022_main_00184','doc_ocs_150_2022',paragraphs([184])).
contract_provenance_page('c150_2022_main_00184','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c150_2022_main_00185','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_150_2022',185,pages([23])).
contract_provenance('c150_2022_main_00185','doc_ocs_150_2022',paragraphs([185])).
contract_provenance_page('c150_2022_main_00185','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c150_2022_main_00186','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_150_2022',186,pages([23])).
contract_provenance('c150_2022_main_00186','doc_ocs_150_2022',paragraphs([186])).
contract_provenance_page('c150_2022_main_00186','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c150_2022_main_00187','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_150_2022',187,pages([23])).
contract_provenance('c150_2022_main_00187','doc_ocs_150_2022',paragraphs([187])).
contract_provenance_page('c150_2022_main_00187','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c150_2022_main_00188','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_150_2022',188,pages([23])).
contract_provenance('c150_2022_main_00188','doc_ocs_150_2022',paragraphs([188])).
contract_provenance_page('c150_2022_main_00188','doc_ocs_150_2022',pages([23])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c150_2022_main_00189','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_150_2022',189,pages([24])).
contract_provenance('c150_2022_main_00189','doc_ocs_150_2022',paragraphs([189])).
contract_provenance_page('c150_2022_main_00189','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c150_2022_main_00190','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_150_2022',190,pages([24])).
contract_provenance('c150_2022_main_00190','doc_ocs_150_2022',paragraphs([190])).
contract_provenance_page('c150_2022_main_00190','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c150_2022_main_00191','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_150_2022',191,pages([24])).
contract_provenance('c150_2022_main_00191','doc_ocs_150_2022',paragraphs([191])).
contract_provenance_page('c150_2022_main_00191','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c150_2022_main_00192','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_150_2022',192,pages([24])).
contract_provenance('c150_2022_main_00192','doc_ocs_150_2022',paragraphs([192])).
contract_provenance_page('c150_2022_main_00192','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c150_2022_main_00193','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_150_2022',193,pages([24])).
contract_provenance('c150_2022_main_00193','doc_ocs_150_2022',paragraphs([193])).
contract_provenance_page('c150_2022_main_00193','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00194','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c150_2022_main_00194','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',194,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_150_2022',194,pages([24])).
contract_provenance('c150_2022_main_00194','doc_ocs_150_2022',paragraphs([194])).
contract_provenance_page('c150_2022_main_00194','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00195','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c150_2022_main_00195','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',195,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_150_2022',195,pages([24])).
contract_provenance('c150_2022_main_00195','doc_ocs_150_2022',paragraphs([195])).
contract_provenance_page('c150_2022_main_00195','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00196','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c150_2022_main_00196','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',196,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_150_2022',196,pages([24])).
contract_provenance('c150_2022_main_00196','doc_ocs_150_2022',paragraphs([196])).
contract_provenance_page('c150_2022_main_00196','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00197','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c150_2022_main_00197','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',197,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_150_2022',197,pages([24])).
contract_provenance('c150_2022_main_00197','doc_ocs_150_2022',paragraphs([197])).
contract_provenance_page('c150_2022_main_00197','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00198','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c150_2022_main_00198','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',198,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_150_2022',198,pages([24])).
contract_provenance('c150_2022_main_00198','doc_ocs_150_2022',paragraphs([198])).
contract_provenance_page('c150_2022_main_00198','doc_ocs_150_2022',pages([24])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00199','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c150_2022_main_00199','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',199,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_150_2022',199,pages([25])).
contract_provenance('c150_2022_main_00199','doc_ocs_150_2022',paragraphs([199])).
contract_provenance_page('c150_2022_main_00199','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c150_2022_main_00200','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',200,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_150_2022',200,pages([25])).
contract_provenance('c150_2022_main_00200','doc_ocs_150_2022',paragraphs([200])).
contract_provenance_page('c150_2022_main_00200','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00201','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c150_2022_main_00201','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',201,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_150_2022',201,pages([25])).
contract_provenance('c150_2022_main_00201','doc_ocs_150_2022',paragraphs([201])).
contract_provenance_page('c150_2022_main_00201','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00202','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c150_2022_main_00202','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',202,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_150_2022',202,pages([25])).
contract_provenance('c150_2022_main_00202','doc_ocs_150_2022',paragraphs([202])).
contract_provenance_page('c150_2022_main_00202','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00203','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
clause_of('c150_2022_main_00203','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',203,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo').
contract_source_location('doc_ocs_150_2022',203,pages([25])).
contract_provenance('c150_2022_main_00203','doc_ocs_150_2022',paragraphs([203])).
contract_provenance_page('c150_2022_main_00203','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA 765 Dados: 2022.07.04 GOMES:0927844 GOMES:09278449741 16:14:33 -03''00'' Dados: 2022.07.04 _____________________________________________________________________ 10:28:33 -03''00''').
clause_of('c150_2022_main_00204','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO Assinado de forma LAVRADO:00486757 LAVRADO:00486757765 PEREIRA digital por DIOGO MORENO PEREIRA 765 Dados: 2022.07.04 GOMES:0927844 GOMES:09278449741 16:14:33 -03''00'' Dados: 2022.07.04 _____________________________________________________________________ 10:28:33 -03''00''').
contract_source_location('doc_ocs_150_2022',204,pages([25])).
contract_provenance('c150_2022_main_00204','doc_ocs_150_2022',paragraphs([204])).
contract_provenance_page('c150_2022_main_00204','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c150_2022_main_00205','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_150_2022',205,pages([25])).
contract_provenance('c150_2022_main_00205','doc_ocs_150_2022',paragraphs([205])).
contract_provenance_page('c150_2022_main_00205','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital por GUILHERME NUNES GUILHERME NUNES SILVA:05385266965 SILVA:05385266965 Dados: 2022.07.01 09:50:52 -03''00'' _____________________________________________________________________ ZOOM TECNOLOGIA LTDA.').
clause_of('c150_2022_main_00206','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital por GUILHERME NUNES GUILHERME NUNES SILVA:05385266965 SILVA:05385266965 Dados: 2022.07.01 09:50:52 -03''00'' _____________________________________________________________________ ZOOM TECNOLOGIA LTDA.').
contract_source_location('doc_ocs_150_2022',206,pages([25])).
contract_provenance('c150_2022_main_00206','doc_ocs_150_2022',paragraphs([206])).
contract_provenance_page('c150_2022_main_00206','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c150_2022_main_00207','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_150_2022',207,pages([25])).
contract_provenance('c150_2022_main_00207','doc_ocs_150_2022',paragraphs([207])).
contract_provenance_page('c150_2022_main_00207','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00208','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado digitalmente por 2022.06.30 CAMILA RODRIGUES Assinado digitalmente por CAMILA RODRIGUES NASCIMENTO:').
clause_of('c150_2022_main_00208','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',208,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado digitalmente por 2022.06.30 CAMILA RODRIGUES Assinado digitalmente por CAMILA RODRIGUES NASCIMENTO:').
contract_source_location('doc_ocs_150_2022',208,pages([25])).
contract_provenance('c150_2022_main_00208','doc_ocs_150_2022',paragraphs([208])).
contract_provenance_page('c150_2022_main_00208','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00209','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','18:19:08 -03''00'' Bruno Calvão de Abreu DN: C=BR, O=ICP-Brasil, OU=Presencial, OU=16605807000198,').
clause_of('c150_2022_main_00209','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',209,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','18:19:08 -03''00'' Bruno Calvão de Abreu DN: C=BR, O=ICP-Brasil, OU=Presencial, OU=16605807000198,').
contract_source_location('doc_ocs_150_2022',209,pages([25])).
contract_provenance('c150_2022_main_00209','doc_ocs_150_2022',paragraphs([209])).
contract_provenance_page('c150_2022_main_00209','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00210','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','NASCIMENTO: OU=Secretaria da Receita Federal do Brasil - RFB, OU=RFB e-CPF A1, OU=(em branco), CN=CAMILA RODRIGUES NASCIMENTO:05375230909 Razão: sua razão de assinar aqui').
clause_of('c150_2022_main_00210','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',210,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','NASCIMENTO: OU=Secretaria da Receita Federal do Brasil - RFB, OU=RFB e-CPF A1, OU=(em branco), CN=CAMILA RODRIGUES NASCIMENTO:05375230909 Razão: sua razão de assinar aqui').
contract_source_location('doc_ocs_150_2022',210,pages([25])).
contract_provenance('c150_2022_main_00210','doc_ocs_150_2022',paragraphs([210])).
contract_provenance_page('c150_2022_main_00210','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_main_00211','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________ Localização: sua localização de assinatura aqui 05375230909 Data: 2022.07.01 09:00:20-03''00'' Foxit Reader Versão: 10.1.4').
clause_of('c150_2022_main_00211','contrato_ocs_150_2022').
contract_source_unit('doc_ocs_150_2022',211,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________ Localização: sua localização de assinatura aqui 05375230909 Data: 2022.07.01 09:00:20-03''00'' Foxit Reader Versão: 10.1.4').
contract_source_location('doc_ocs_150_2022',211,pages([25])).
contract_provenance('c150_2022_main_00211','doc_ocs_150_2022',paragraphs([211])).
contract_provenance_page('c150_2022_main_00211','doc_ocs_150_2022',pages([25])).
contract_clause('contrato_ocs_150_2022','c150_2022_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c150_2022_et_00001','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_150_2022',1,'pagina_26').
et_source_location('et_ocs_150_2022',1,pages([26])).
et_specification('et_ocs_150_2022',1,'core_distribution_network_technical_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c150_2022_et_00001','et_ocs_150_2022',paragraphs([1])).
et_provenance_page('c150_2022_et_00001','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00001','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00002','ET 1','1. OBJETO').
clause_of('c150_2022_et_00002','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',2,'1. OBJETO').
et_source_item('et_ocs_150_2022',2,'1').
et_source_location('et_ocs_150_2022',2,pages([26])).
et_specification('et_ocs_150_2022',2,'core_distribution_network_technical_support','documented_item','1. OBJETO').
et_provenance('c150_2022_et_00002','et_ocs_150_2022',paragraphs([2])).
et_provenance_page('c150_2022_et_00002','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00002','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00003','ET 1.1','1.1. Contratação dos serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses.').
clause_of('c150_2022_et_00003','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',3,'1.1. Contratação dos serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses.').
et_source_item('et_ocs_150_2022',3,'1.1').
et_source_location('et_ocs_150_2022',3,pages([26])).
et_specification('et_ocs_150_2022',3,'core_distribution_network_technical_support','documented_item','1.1. Contratação dos serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses.').
et_provenance('c150_2022_et_00003','et_ocs_150_2022',paragraphs([3])).
et_provenance_page('c150_2022_et_00003','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00003','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00004','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c150_2022_et_00004','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_150_2022',4,'2').
et_source_location('et_ocs_150_2022',4,pages([26])).
et_specification('et_ocs_150_2022',4,'core_distribution_network_technical_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c150_2022_et_00004','et_ocs_150_2022',paragraphs([4])).
et_provenance_page('c150_2022_et_00004','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00004','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00005','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos bandeirantes, 10916, Vargem Pequena – Jacarepaguá-CEP: 22783-111 – Rio de Janeiro - RJ').
clause_of('c150_2022_et_00005','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',5,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos bandeirantes, 10916, Vargem Pequena – Jacarepaguá-CEP: 22783-111 – Rio de Janeiro - RJ').
et_source_item('et_ocs_150_2022',5,'2.1').
et_source_location('et_ocs_150_2022',5,pages([26])).
et_specification('et_ocs_150_2022',5,'core_distribution_network_technical_support','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos bandeirantes, 10916, Vargem Pequena – Jacarepaguá-CEP: 22783-111 – Rio de Janeiro - RJ').
et_provenance('c150_2022_et_00005','et_ocs_150_2022',paragraphs([5])).
et_provenance_page('c150_2022_et_00005','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00005','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00006','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c150_2022_et_00006','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',6,'2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_150_2022',6,'2.2').
et_source_location('et_ocs_150_2022',6,pages([26])).
et_specification('et_ocs_150_2022',6,'core_distribution_network_technical_support','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_provenance('c150_2022_et_00006','et_ocs_150_2022',paragraphs([6])).
et_provenance_page('c150_2022_et_00006','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00006','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00007','ET 2.3','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c150_2022_et_00007','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',7,'2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_150_2022',7,'2.3').
et_source_location('et_ocs_150_2022',7,pages([26])).
et_specification('et_ocs_150_2022',7,'core_distribution_network_technical_support','documented_item','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_provenance('c150_2022_et_00007','et_ocs_150_2022',paragraphs([7])).
et_provenance_page('c150_2022_et_00007','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00007','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00008','ET 3','3. COMPONENTES DA SOLUÇÃO DE REDES DE NÚCLEO E DE DISTRIBUIÇÃO OBJETO DOS SERVIÇOS DESTA ESPECIFICAÇÃO TÉCNICA').
clause_of('c150_2022_et_00008','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',8,'3. COMPONENTES DA SOLUÇÃO DE REDES DE NÚCLEO E DE DISTRIBUIÇÃO OBJETO DOS SERVIÇOS DESTA ESPECIFICAÇÃO TÉCNICA').
et_source_item('et_ocs_150_2022',8,'3').
et_source_location('et_ocs_150_2022',8,pages([26])).
et_specification('et_ocs_150_2022',8,'core_distribution_network_technical_support','documented_item','3. COMPONENTES DA SOLUÇÃO DE REDES DE NÚCLEO E DE DISTRIBUIÇÃO OBJETO DOS SERVIÇOS DESTA ESPECIFICAÇÃO TÉCNICA').
et_provenance('c150_2022_et_00008','et_ocs_150_2022',paragraphs([8])).
et_provenance_page('c150_2022_et_00008','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00008','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00009','ET 3.1','3.1. Atualmente, o BNDES possui uma infraestrutura de Redes de Núcleo e Distribuição composta pelos componentes descritos na tabela a seguir e que deverão estar contemplados pelo serviço de suporte técnico, objeto destas Especificações Técnicas:').
clause_of('c150_2022_et_00009','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',9,'3.1. Atualmente, o BNDES possui uma infraestrutura de Redes de Núcleo e Distribuição composta pelos componentes descritos na tabela a seguir e que deverão estar contemplados pelo serviço de suporte técnico, objeto destas Especificações Técnicas:').
et_source_item('et_ocs_150_2022',9,'3.1').
et_source_location('et_ocs_150_2022',9,pages([26])).
et_specification('et_ocs_150_2022',9,'core_distribution_network_technical_support','documented_item','3.1. Atualmente, o BNDES possui uma infraestrutura de Redes de Núcleo e Distribuição composta pelos componentes descritos na tabela a seguir e que deverão estar contemplados pelo serviço de suporte técnico, objeto destas Especificações Técnicas:').
et_provenance('c150_2022_et_00009','et_ocs_150_2022',paragraphs([9])).
et_provenance_page('c150_2022_et_00009','et_ocs_150_2022',pages([26])).
et_clause_scope('c150_2022_et_00009','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00010','ET 3.1','Quantitativo Quantitativo Equipamentos Sobressalente em Uso (spare) Chassis CE12808s 4 1 Chassis CE12804s 4 1 Módulo CE-L48GS-ED 10 0 Módulo CE-L48GT-ED 8 2 Módulo CE-L48XS-ED 18 2 Módulo CE-MPUA-S 16 4 Módulo CE-SFUB-S 24 6 Módulo CMU 16 4 Fonte PHD-3000WA 32 8 Módulo FAN-600A-B 36 9 Transceiver OMXD30000 864 96 Transceiver ESFP-GE-SX- MM850 384 96').
clause_of('c150_2022_et_00010','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',10,'Quantitativo Quantitativo Equipamentos Sobressalente em Uso (spare) Chassis CE12808s 4 1 Chassis CE12804s 4 1 Módulo CE-L48GS-ED 10 0 Módulo CE-L48GT-ED 8 2 Módulo CE-L48XS-ED 18 2 Módulo CE-MPUA-S 16 4 Módulo CE-SFUB-S 24 6 Módulo CMU 16 4 Fonte PHD-3000WA 32 8 Módulo FAN-600A-B 36 9 Transceiver OMXD30000 864 96 Transceiver ESFP-GE-SX- MM850 384 96').
et_source_item('et_ocs_150_2022',10,'pagina_27').
et_source_location('et_ocs_150_2022',10,pages([27])).
et_specification('et_ocs_150_2022',10,'core_distribution_network_technical_support','documented_item','Quantitativo Quantitativo Equipamentos Sobressalente em Uso (spare) Chassis CE12808s 4 1 Chassis CE12804s 4 1 Módulo CE-L48GS-ED 10 0 Módulo CE-L48GT-ED 8 2 Módulo CE-L48XS-ED 18 2 Módulo CE-MPUA-S 16 4 Módulo CE-SFUB-S 24 6 Módulo CMU 16 4 Fonte PHD-3000WA 32 8 Módulo FAN-600A-B 36 9 Transceiver OMXD30000 864 96 Transceiver ESFP-GE-SX- MM850 384 96').
et_provenance('c150_2022_et_00010','et_ocs_150_2022',paragraphs([10])).
et_provenance_page('c150_2022_et_00010','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00010','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00011','ET 3.1','Softwares Quantidades Licença - SOFTWARE IPV6FUNCTION 10 Licença - LOG MANAGER BASIC PACKAGE V21 2 Licença - ESIGHT PLATFORM STANDARD V21 2 Licença - ESIGHT AGILE REPORTER V21 2 Licença - ESIGHT NETWORK DEVICE MANAGER V21 2').
clause_of('c150_2022_et_00011','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',11,'Softwares Quantidades Licença - SOFTWARE IPV6FUNCTION 10 Licença - LOG MANAGER BASIC PACKAGE V21 2 Licença - ESIGHT PLATFORM STANDARD V21 2 Licença - ESIGHT AGILE REPORTER V21 2 Licença - ESIGHT NETWORK DEVICE MANAGER V21 2').
et_source_item('et_ocs_150_2022',11,'pagina_27').
et_source_location('et_ocs_150_2022',11,pages([27])).
et_specification('et_ocs_150_2022',11,'core_distribution_network_technical_support','documented_item','Softwares Quantidades Licença - SOFTWARE IPV6FUNCTION 10 Licença - LOG MANAGER BASIC PACKAGE V21 2 Licença - ESIGHT PLATFORM STANDARD V21 2 Licença - ESIGHT AGILE REPORTER V21 2 Licença - ESIGHT NETWORK DEVICE MANAGER V21 2').
et_provenance('c150_2022_et_00011','et_ocs_150_2022',paragraphs([11])).
et_provenance_page('c150_2022_et_00011','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00011','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00012','ET 3.1.1','3.1.1. Todos os componentes virtuais da solução estão instalados em servidores de uso geral, de plataforma Intel® Xeon®, com sistema de virtualização VMWare ESXi 6.5 ou superior;').
clause_of('c150_2022_et_00012','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',12,'3.1.1. Todos os componentes virtuais da solução estão instalados em servidores de uso geral, de plataforma Intel® Xeon®, com sistema de virtualização VMWare ESXi 6.5 ou superior;').
et_source_item('et_ocs_150_2022',12,'3.1.1').
et_source_location('et_ocs_150_2022',12,pages([27])).
et_specification('et_ocs_150_2022',12,'core_distribution_network_technical_support','documented_item','3.1.1. Todos os componentes virtuais da solução estão instalados em servidores de uso geral, de plataforma Intel® Xeon®, com sistema de virtualização VMWare ESXi 6.5 ou superior;').
et_provenance('c150_2022_et_00012','et_ocs_150_2022',paragraphs([12])).
et_provenance_page('c150_2022_et_00012','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00012','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00013','ET 3.1.2','3.1.2. A manutenção dos servidores e plataforma VMWare supracitados não fazem parte do serviço de suporte objeto desta Especificação Técnica;').
clause_of('c150_2022_et_00013','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',13,'3.1.2. A manutenção dos servidores e plataforma VMWare supracitados não fazem parte do serviço de suporte objeto desta Especificação Técnica;').
et_source_item('et_ocs_150_2022',13,'3.1.2').
et_source_location('et_ocs_150_2022',13,pages([27])).
et_specification('et_ocs_150_2022',13,'core_distribution_network_technical_support','documented_item','3.1.2. A manutenção dos servidores e plataforma VMWare supracitados não fazem parte do serviço de suporte objeto desta Especificação Técnica;').
et_provenance('c150_2022_et_00013','et_ocs_150_2022',paragraphs([13])).
et_provenance_page('c150_2022_et_00013','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00013','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00014','ET 4','4. VISTORIA:').
clause_of('c150_2022_et_00014','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',14,'4. VISTORIA:').
et_source_item('et_ocs_150_2022',14,'4').
et_source_location('et_ocs_150_2022',14,pages([27])).
et_specification('et_ocs_150_2022',14,'core_distribution_network_technical_support','documented_item','4. VISTORIA:').
et_provenance('c150_2022_et_00014','et_ocs_150_2022',paragraphs([14])).
et_provenance_page('c150_2022_et_00014','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00014','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00015','ET 4.1','4.1. As empresas licitantes terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c150_2022_et_00015','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',15,'4.1. As empresas licitantes terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_150_2022',15,'4.1').
et_source_location('et_ocs_150_2022',15,pages([27])).
et_specification('et_ocs_150_2022',15,'core_distribution_network_technical_support','documented_item','4.1. As empresas licitantes terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c150_2022_et_00015','et_ocs_150_2022',paragraphs([15])).
et_provenance_page('c150_2022_et_00015','et_ocs_150_2022',pages([27])).
et_clause_scope('c150_2022_et_00015','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00016','ET 4.2','4.2. O licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c150_2022_et_00016','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',16,'4.2. O licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_150_2022',16,'4.2').
et_source_location('et_ocs_150_2022',16,pages([28])).
et_specification('et_ocs_150_2022',16,'core_distribution_network_technical_support','documented_item','4.2. O licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_provenance('c150_2022_et_00016','et_ocs_150_2022',paragraphs([16])).
et_provenance_page('c150_2022_et_00016','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00016','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00017','ET 4.3','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 4.5 por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
clause_of('c150_2022_et_00017','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',17,'4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 4.5 por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_source_item('et_ocs_150_2022',17,'4.3').
et_source_location('et_ocs_150_2022',17,pages([28])).
et_specification('et_ocs_150_2022',17,'core_distribution_network_technical_support','documented_item','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 4.5 por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_provenance('c150_2022_et_00017','et_ocs_150_2022',paragraphs([17])).
et_provenance_page('c150_2022_et_00017','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00017','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00018','ET 4.4','4.4. Durante a vistoria, as empresas interessadas serão acompanhadas por um colaborador designado pelo BNDES.').
clause_of('c150_2022_et_00018','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',18,'4.4. Durante a vistoria, as empresas interessadas serão acompanhadas por um colaborador designado pelo BNDES.').
et_source_item('et_ocs_150_2022',18,'4.4').
et_source_location('et_ocs_150_2022',18,pages([28])).
et_specification('et_ocs_150_2022',18,'core_distribution_network_technical_support','documented_item','4.4. Durante a vistoria, as empresas interessadas serão acompanhadas por um colaborador designado pelo BNDES.').
et_provenance('c150_2022_et_00018','et_ocs_150_2022',paragraphs([18])).
et_provenance_page('c150_2022_et_00018','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00018','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00019','ET 4.5','4.5. Todas as vistorias deverão ocorrer até o dia útil anterior à data da sessão pública.').
clause_of('c150_2022_et_00019','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',19,'4.5. Todas as vistorias deverão ocorrer até o dia útil anterior à data da sessão pública.').
et_source_item('et_ocs_150_2022',19,'4.5').
et_source_location('et_ocs_150_2022',19,pages([28])).
et_specification('et_ocs_150_2022',19,'core_distribution_network_technical_support','documented_item','4.5. Todas as vistorias deverão ocorrer até o dia útil anterior à data da sessão pública.').
et_provenance('c150_2022_et_00019','et_ocs_150_2022',paragraphs([19])).
et_provenance_page('c150_2022_et_00019','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00019','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00020','ET 4.6','4.6. Durante a vistoria, nas instalações das Unidades Funcionais do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
clause_of('c150_2022_et_00020','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',20,'4.6. Durante a vistoria, nas instalações das Unidades Funcionais do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_source_item('et_ocs_150_2022',20,'4.6').
et_source_location('et_ocs_150_2022',20,pages([28])).
et_specification('et_ocs_150_2022',20,'core_distribution_network_technical_support','documented_item','4.6. Durante a vistoria, nas instalações das Unidades Funcionais do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_provenance('c150_2022_et_00020','et_ocs_150_2022',paragraphs([20])).
et_provenance_page('c150_2022_et_00020','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00020','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00021','ET 4.7','4.7. A vistoria poderá ser utilizada pelos Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições das salas de telecomunicações, configurações dos componentes da solução de Redes de Núcleo e Distribuição, estado dos equipamentos e demais informações necessárias para a correta definição do serviço a ser ofertado pelo Licitante.').
clause_of('c150_2022_et_00021','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',21,'4.7. A vistoria poderá ser utilizada pelos Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições das salas de telecomunicações, configurações dos componentes da solução de Redes de Núcleo e Distribuição, estado dos equipamentos e demais informações necessárias para a correta definição do serviço a ser ofertado pelo Licitante.').
et_source_item('et_ocs_150_2022',21,'4.7').
et_source_location('et_ocs_150_2022',21,pages([28])).
et_specification('et_ocs_150_2022',21,'core_distribution_network_technical_support','documented_item','4.7. A vistoria poderá ser utilizada pelos Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições das salas de telecomunicações, configurações dos componentes da solução de Redes de Núcleo e Distribuição, estado dos equipamentos e demais informações necessárias para a correta definição do serviço a ser ofertado pelo Licitante.').
et_provenance('c150_2022_et_00021','et_ocs_150_2022',paragraphs([21])).
et_provenance_page('c150_2022_et_00021','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00021','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00022','ET 5','5. REQUISITOS DA PROPOSTA').
clause_of('c150_2022_et_00022','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',22,'5. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_150_2022',22,'5').
et_source_location('et_ocs_150_2022',22,pages([28])).
et_specification('et_ocs_150_2022',22,'core_distribution_network_technical_support','documented_item','5. REQUISITOS DA PROPOSTA').
et_provenance('c150_2022_et_00022','et_ocs_150_2022',paragraphs([22])).
et_provenance_page('c150_2022_et_00022','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00022','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00023','ET 5.1','5.1. O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução de Redes de Núcleo e de Distribuição, de acordo com as exigências do edital e seus anexos.').
clause_of('c150_2022_et_00023','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',23,'5.1. O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução de Redes de Núcleo e de Distribuição, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_150_2022',23,'5.1').
et_source_location('et_ocs_150_2022',23,pages([28])).
et_specification('et_ocs_150_2022',23,'core_distribution_network_technical_support','documented_item','5.1. O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução de Redes de Núcleo e de Distribuição, de acordo com as exigências do edital e seus anexos.').
et_provenance('c150_2022_et_00023','et_ocs_150_2022',paragraphs([23])).
et_provenance_page('c150_2022_et_00023','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00023','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00024','ET 5.2','5.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo licitante.').
clause_of('c150_2022_et_00024','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',24,'5.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo licitante.').
et_source_item('et_ocs_150_2022',24,'5.2').
et_source_location('et_ocs_150_2022',24,pages([28])).
et_specification('et_ocs_150_2022',24,'core_distribution_network_technical_support','documented_item','5.2. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pelo licitante.').
et_provenance('c150_2022_et_00024','et_ocs_150_2022',paragraphs([24])).
et_provenance_page('c150_2022_et_00024','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00024','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00025','ET 5.3','5.3. As descrições constantes no modelo de Planilha de Formação de Preços estão apresentadas de forma resumida, sendo obrigatória,').
clause_of('c150_2022_et_00025','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',25,'5.3. As descrições constantes no modelo de Planilha de Formação de Preços estão apresentadas de forma resumida, sendo obrigatória,').
et_source_item('et_ocs_150_2022',25,'5.3').
et_source_location('et_ocs_150_2022',25,pages([28])).
et_specification('et_ocs_150_2022',25,'core_distribution_network_technical_support','documented_item','5.3. As descrições constantes no modelo de Planilha de Formação de Preços estão apresentadas de forma resumida, sendo obrigatória,').
et_provenance('c150_2022_et_00025','et_ocs_150_2022',paragraphs([25])).
et_provenance_page('c150_2022_et_00025','et_ocs_150_2022',pages([28])).
et_clause_scope('c150_2022_et_00025','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00026','ET 5.3','portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
clause_of('c150_2022_et_00026','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',26,'portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_source_item('et_ocs_150_2022',26,'pagina_29').
et_source_location('et_ocs_150_2022',26,pages([29])).
et_specification('et_ocs_150_2022',26,'core_distribution_network_technical_support','documented_item','portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_provenance('c150_2022_et_00026','et_ocs_150_2022',paragraphs([26])).
et_provenance_page('c150_2022_et_00026','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00026','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00027','ET 5.4','5.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução de Redes de Núcleo e de Distribuição por 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses, conforme a Planilha de Formação de Preços.').
clause_of('c150_2022_et_00027','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',27,'5.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução de Redes de Núcleo e de Distribuição por 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses, conforme a Planilha de Formação de Preços.').
et_source_item('et_ocs_150_2022',27,'5.4').
et_source_location('et_ocs_150_2022',27,pages([29])).
et_specification('et_ocs_150_2022',27,'core_distribution_network_technical_support','documented_item','5.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução de Redes de Núcleo e de Distribuição por 30 (trinta) meses, com possibilidade de renovação por mais 24 (vinte e quatro) meses, conforme a Planilha de Formação de Preços.').
et_provenance('c150_2022_et_00027','et_ocs_150_2022',paragraphs([27])).
et_provenance_page('c150_2022_et_00027','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00027','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00028','ET 5.5','5.5. Os LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços.').
clause_of('c150_2022_et_00028','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',28,'5.5. Os LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços.').
et_source_item('et_ocs_150_2022',28,'5.5').
et_source_location('et_ocs_150_2022',28,pages([29])).
et_specification('et_ocs_150_2022',28,'core_distribution_network_technical_support','documented_item','5.5. Os LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços.').
et_provenance('c150_2022_et_00028','et_ocs_150_2022',paragraphs([28])).
et_provenance_page('c150_2022_et_00028','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00028','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00029','ET 5.6','5.6. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c150_2022_et_00029','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',29,'5.6. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_150_2022',29,'5.6').
et_source_location('et_ocs_150_2022',29,pages([29])).
et_specification('et_ocs_150_2022',29,'core_distribution_network_technical_support','documented_item','5.6. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c150_2022_et_00029','et_ocs_150_2022',paragraphs([29])).
et_provenance_page('c150_2022_et_00029','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00029','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00030','ET 5.6.1','5.6.1. Planilha de preços, conforme modelo constante no Edital;').
clause_of('c150_2022_et_00030','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',30,'5.6.1. Planilha de preços, conforme modelo constante no Edital;').
et_source_item('et_ocs_150_2022',30,'5.6.1').
et_source_location('et_ocs_150_2022',30,pages([29])).
et_specification('et_ocs_150_2022',30,'core_distribution_network_technical_support','documented_item','5.6.1. Planilha de preços, conforme modelo constante no Edital;').
et_provenance('c150_2022_et_00030','et_ocs_150_2022',paragraphs([30])).
et_provenance_page('c150_2022_et_00030','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00030','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00031','ET 5.6.2','5.6.2. Declaração de que os serviços de suporte técnico da solução serão contratados pelo Licitante junto ao fabricante da mesma ofertada, contemplando todos os equipamentos e softwares, durante toda a vigência do serviço de suporte técnico.').
clause_of('c150_2022_et_00031','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',31,'5.6.2. Declaração de que os serviços de suporte técnico da solução serão contratados pelo Licitante junto ao fabricante da mesma ofertada, contemplando todos os equipamentos e softwares, durante toda a vigência do serviço de suporte técnico.').
et_source_item('et_ocs_150_2022',31,'5.6.2').
et_source_location('et_ocs_150_2022',31,pages([29])).
et_specification('et_ocs_150_2022',31,'core_distribution_network_technical_support','documented_item','5.6.2. Declaração de que os serviços de suporte técnico da solução serão contratados pelo Licitante junto ao fabricante da mesma ofertada, contemplando todos os equipamentos e softwares, durante toda a vigência do serviço de suporte técnico.').
et_provenance('c150_2022_et_00031','et_ocs_150_2022',paragraphs([31])).
et_provenance_page('c150_2022_et_00031','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00031','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00032','ET 5.6.3','5.6.3. Declaração de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos serviços ofertados, conforme modelo definido no Edital').
clause_of('c150_2022_et_00032','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',32,'5.6.3. Declaração de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos serviços ofertados, conforme modelo definido no Edital').
et_source_item('et_ocs_150_2022',32,'5.6.3').
et_source_location('et_ocs_150_2022',32,pages([29])).
et_specification('et_ocs_150_2022',32,'core_distribution_network_technical_support','documented_item','5.6.3. Declaração de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos serviços ofertados, conforme modelo definido no Edital').
et_provenance('c150_2022_et_00032','et_ocs_150_2022',paragraphs([32])).
et_provenance_page('c150_2022_et_00032','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00032','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00033','ET 5.6.4','5.6.4. Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
clause_of('c150_2022_et_00033','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',33,'5.6.4. Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
et_source_item('et_ocs_150_2022',33,'5.6.4').
et_source_location('et_ocs_150_2022',33,pages([29])).
et_specification('et_ocs_150_2022',33,'core_distribution_network_technical_support','documented_item','5.6.4. Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
et_provenance('c150_2022_et_00033','et_ocs_150_2022',paragraphs([33])).
et_provenance_page('c150_2022_et_00033','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00033','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00034','ET 5.7','5.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pelo LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
clause_of('c150_2022_et_00034','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',34,'5.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pelo LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_150_2022',34,'5.7').
et_source_location('et_ocs_150_2022',34,pages([29])).
et_specification('et_ocs_150_2022',34,'core_distribution_network_technical_support','documented_item','5.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pelo LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_provenance('c150_2022_et_00034','et_ocs_150_2022',paragraphs([34])).
et_provenance_page('c150_2022_et_00034','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00034','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00035','ET 6','6. REQUISITOS PARA HABILITAÇÃO:').
clause_of('c150_2022_et_00035','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',35,'6. REQUISITOS PARA HABILITAÇÃO:').
et_source_item('et_ocs_150_2022',35,'6').
et_source_location('et_ocs_150_2022',35,pages([29])).
et_specification('et_ocs_150_2022',35,'core_distribution_network_technical_support','documented_item','6. REQUISITOS PARA HABILITAÇÃO:').
et_provenance('c150_2022_et_00035','et_ocs_150_2022',paragraphs([35])).
et_provenance_page('c150_2022_et_00035','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00035','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00036','ET 6.1','6.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
clause_of('c150_2022_et_00036','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',36,'6.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_source_item('et_ocs_150_2022',36,'6.1').
et_source_location('et_ocs_150_2022',36,pages([29])).
et_specification('et_ocs_150_2022',36,'core_distribution_network_technical_support','documented_item','6.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_provenance('c150_2022_et_00036','et_ocs_150_2022',paragraphs([36])).
et_provenance_page('c150_2022_et_00036','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00036','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00037','ET 6.1.1','6.1.1. Atestado de Capacidade Técnica, conforme modelo constante no Edital, emitido por cliente, que comprove que o LICITANTE executou ou executa serviços de assistência técnica em comutadores de chassis modulares da fabricante Huawei, com controladoras redundantes e pelos menos 96 portas 10GE, pelo período mínimo de 1 (um) ano.').
clause_of('c150_2022_et_00037','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',37,'6.1.1. Atestado de Capacidade Técnica, conforme modelo constante no Edital, emitido por cliente, que comprove que o LICITANTE executou ou executa serviços de assistência técnica em comutadores de chassis modulares da fabricante Huawei, com controladoras redundantes e pelos menos 96 portas 10GE, pelo período mínimo de 1 (um) ano.').
et_source_item('et_ocs_150_2022',37,'6.1.1').
et_source_location('et_ocs_150_2022',37,pages([29])).
et_specification('et_ocs_150_2022',37,'core_distribution_network_technical_support','documented_item','6.1.1. Atestado de Capacidade Técnica, conforme modelo constante no Edital, emitido por cliente, que comprove que o LICITANTE executou ou executa serviços de assistência técnica em comutadores de chassis modulares da fabricante Huawei, com controladoras redundantes e pelos menos 96 portas 10GE, pelo período mínimo de 1 (um) ano.').
et_provenance('c150_2022_et_00037','et_ocs_150_2022',paragraphs([37])).
et_provenance_page('c150_2022_et_00037','et_ocs_150_2022',pages([29])).
et_clause_scope('c150_2022_et_00037','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00038','ET 6.1.2','6.1.2 . Não será aceito somatório de atestados.').
clause_of('c150_2022_et_00038','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',38,'6.1.2 . Não será aceito somatório de atestados.').
et_source_item('et_ocs_150_2022',38,'6.1.2').
et_source_location('et_ocs_150_2022',38,pages([30])).
et_specification('et_ocs_150_2022',38,'core_distribution_network_technical_support','documented_item','6.1.2 . Não será aceito somatório de atestados.').
et_provenance('c150_2022_et_00038','et_ocs_150_2022',paragraphs([38])).
et_provenance_page('c150_2022_et_00038','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00038','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00039','ET 7','7. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
clause_of('c150_2022_et_00039','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',39,'7. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
et_source_item('et_ocs_150_2022',39,'7').
et_source_location('et_ocs_150_2022',39,pages([30])).
et_specification('et_ocs_150_2022',39,'core_distribution_network_technical_support','documented_item','7. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
et_provenance('c150_2022_et_00039','et_ocs_150_2022',paragraphs([39])).
et_provenance_page('c150_2022_et_00039','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00039','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00040','ET 7.1','7.1. O serviço de suporte técnico se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e se encerrará em 30 (trinta) meses, podendo ser renovados por até 24 (vinte e quatro) meses adicionais.').
clause_of('c150_2022_et_00040','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',40,'7.1. O serviço de suporte técnico se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e se encerrará em 30 (trinta) meses, podendo ser renovados por até 24 (vinte e quatro) meses adicionais.').
et_source_item('et_ocs_150_2022',40,'7.1').
et_source_location('et_ocs_150_2022',40,pages([30])).
et_specification('et_ocs_150_2022',40,'core_distribution_network_technical_support','documented_item','7.1. O serviço de suporte técnico se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e se encerrará em 30 (trinta) meses, podendo ser renovados por até 24 (vinte e quatro) meses adicionais.').
et_provenance('c150_2022_et_00040','et_ocs_150_2022',paragraphs([40])).
et_provenance_page('c150_2022_et_00040','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00040','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00041','ET 7.2','7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8.').
clause_of('c150_2022_et_00041','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',41,'7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8.').
et_source_item('et_ocs_150_2022',41,'7.2').
et_source_location('et_ocs_150_2022',41,pages([30])).
et_specification('et_ocs_150_2022',41,'core_distribution_network_technical_support','documented_item','7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8.').
et_provenance('c150_2022_et_00041','et_ocs_150_2022',paragraphs([41])).
et_provenance_page('c150_2022_et_00041','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00041','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00042','ET 7.2.1','7.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c150_2022_et_00042','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',42,'7.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_source_item('et_ocs_150_2022',42,'7.2.1').
et_source_location('et_ocs_150_2022',42,pages([30])).
et_specification('et_ocs_150_2022',42,'core_distribution_network_technical_support','documented_item','7.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_provenance('c150_2022_et_00042','et_ocs_150_2022',paragraphs([42])).
et_provenance_page('c150_2022_et_00042','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00042','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00043','ET 7.3','7.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
clause_of('c150_2022_et_00043','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',43,'7.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
et_source_item('et_ocs_150_2022',43,'7.3').
et_source_location('et_ocs_150_2022',43,pages([30])).
et_specification('et_ocs_150_2022',43,'core_distribution_network_technical_support','documented_item','7.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
et_provenance('c150_2022_et_00043','et_ocs_150_2022',paragraphs([43])).
et_provenance_page('c150_2022_et_00043','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00043','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00044','ET 7.4','7.4. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
clause_of('c150_2022_et_00044','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',44,'7.4. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
et_source_item('et_ocs_150_2022',44,'7.4').
et_source_location('et_ocs_150_2022',44,pages([30])).
et_specification('et_ocs_150_2022',44,'core_distribution_network_technical_support','documented_item','7.4. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
et_provenance('c150_2022_et_00044','et_ocs_150_2022',paragraphs([44])).
et_provenance_page('c150_2022_et_00044','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00044','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00045','ET 7.5','7.5. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
clause_of('c150_2022_et_00045','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',45,'7.5. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_source_item('et_ocs_150_2022',45,'7.5').
et_source_location('et_ocs_150_2022',45,pages([30])).
et_specification('et_ocs_150_2022',45,'core_distribution_network_technical_support','documented_item','7.5. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_provenance('c150_2022_et_00045','et_ocs_150_2022',paragraphs([45])).
et_provenance_page('c150_2022_et_00045','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00045','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00046','ET 7.6','7.6. A CONTRATADA arcará com todas as despesas com seus técnicos.').
clause_of('c150_2022_et_00046','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',46,'7.6. A CONTRATADA arcará com todas as despesas com seus técnicos.').
et_source_item('et_ocs_150_2022',46,'7.6').
et_source_location('et_ocs_150_2022',46,pages([30])).
et_specification('et_ocs_150_2022',46,'core_distribution_network_technical_support','documented_item','7.6. A CONTRATADA arcará com todas as despesas com seus técnicos.').
et_provenance('c150_2022_et_00046','et_ocs_150_2022',paragraphs([46])).
et_provenance_page('c150_2022_et_00046','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00046','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00047','ET 7.7','7.7. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
clause_of('c150_2022_et_00047','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',47,'7.7. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_item('et_ocs_150_2022',47,'7.7').
et_source_location('et_ocs_150_2022',47,pages([30])).
et_specification('et_ocs_150_2022',47,'core_distribution_network_technical_support','documented_item','7.7. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_provenance('c150_2022_et_00047','et_ocs_150_2022',paragraphs([47])).
et_provenance_page('c150_2022_et_00047','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00047','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00048','ET 7.7.1','7.7.1. Resolução de problemas de operação, que resultem em indisponibilidade dos serviços no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Alta, com tempo de resolução definido conforme tabela do item').
clause_of('c150_2022_et_00048','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',48,'7.7.1. Resolução de problemas de operação, que resultem em indisponibilidade dos serviços no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Alta, com tempo de resolução definido conforme tabela do item').
et_source_item('et_ocs_150_2022',48,'7.7.1').
et_source_location('et_ocs_150_2022',48,pages([30])).
et_specification('et_ocs_150_2022',48,'core_distribution_network_technical_support','documented_item','7.7.1. Resolução de problemas de operação, que resultem em indisponibilidade dos serviços no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Alta, com tempo de resolução definido conforme tabela do item').
et_provenance('c150_2022_et_00048','et_ocs_150_2022',paragraphs([48])).
et_provenance_page('c150_2022_et_00048','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00048','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00049','ET 8.5','8.5.').
clause_of('c150_2022_et_00049','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',49,'8.5.').
et_source_item('et_ocs_150_2022',49,'8.5').
et_source_location('et_ocs_150_2022',49,pages([30])).
et_specification('et_ocs_150_2022',49,'core_distribution_network_technical_support','documented_item','8.5.').
et_provenance('c150_2022_et_00049','et_ocs_150_2022',paragraphs([49])).
et_provenance_page('c150_2022_et_00049','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00049','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00050','ET 7.7.2','7.7.2. Resolução de problemas de operação, que resultem em degradação dos serviços ou perda do sistema de alta').
clause_of('c150_2022_et_00050','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',50,'7.7.2. Resolução de problemas de operação, que resultem em degradação dos serviços ou perda do sistema de alta').
et_source_item('et_ocs_150_2022',50,'7.7.2').
et_source_location('et_ocs_150_2022',50,pages([30])).
et_specification('et_ocs_150_2022',50,'core_distribution_network_technical_support','documented_item','7.7.2. Resolução de problemas de operação, que resultem em degradação dos serviços ou perda do sistema de alta').
et_provenance('c150_2022_et_00050','et_ocs_150_2022',paragraphs([50])).
et_provenance_page('c150_2022_et_00050','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_et_00050','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00051','ET 7.7.2','disponibilidade da solução no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
clause_of('c150_2022_et_00051','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',51,'disponibilidade da solução no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
et_source_item('et_ocs_150_2022',51,'pagina_31').
et_source_location('et_ocs_150_2022',51,pages([31])).
et_specification('et_ocs_150_2022',51,'core_distribution_network_technical_support','documented_item','disponibilidade da solução no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
et_provenance('c150_2022_et_00051','et_ocs_150_2022',paragraphs([51])).
et_provenance_page('c150_2022_et_00051','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00051','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00052','ET 7.7.3','7.7.3. Configuração de funcionalidades dos componentes da solução e reconfiguração da solução para otimização de desempenho e mitigação de riscos ao seu funcionamento. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
clause_of('c150_2022_et_00052','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',52,'7.7.3. Configuração de funcionalidades dos componentes da solução e reconfiguração da solução para otimização de desempenho e mitigação de riscos ao seu funcionamento. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
et_source_item('et_ocs_150_2022',52,'7.7.3').
et_source_location('et_ocs_150_2022',52,pages([31])).
et_specification('et_ocs_150_2022',52,'core_distribution_network_technical_support','documented_item','7.7.3. Configuração de funcionalidades dos componentes da solução e reconfiguração da solução para otimização de desempenho e mitigação de riscos ao seu funcionamento. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
et_provenance('c150_2022_et_00052','et_ocs_150_2022',paragraphs([52])).
et_provenance_page('c150_2022_et_00052','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00052','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00053','ET 7.7.4','7.7.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução. Tal atividade será considerada como um chamado de prioridade Baixa, com tempo de resolução definido conforme tabela do item 8.5.').
clause_of('c150_2022_et_00053','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',53,'7.7.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução. Tal atividade será considerada como um chamado de prioridade Baixa, com tempo de resolução definido conforme tabela do item 8.5.').
et_source_item('et_ocs_150_2022',53,'7.7.4').
et_source_location('et_ocs_150_2022',53,pages([31])).
et_specification('et_ocs_150_2022',53,'core_distribution_network_technical_support','documented_item','7.7.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos componentes da solução. Tal atividade será considerada como um chamado de prioridade Baixa, com tempo de resolução definido conforme tabela do item 8.5.').
et_provenance('c150_2022_et_00053','et_ocs_150_2022',paragraphs([53])).
et_provenance_page('c150_2022_et_00053','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00053','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00054','ET 7.7.5','7.7.5. Fornecimento das licenças e execução da instalação ou atualização de novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
clause_of('c150_2022_et_00054','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',54,'7.7.5. Fornecimento das licenças e execução da instalação ou atualização de novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
et_source_item('et_ocs_150_2022',54,'7.7.5').
et_source_location('et_ocs_150_2022',54,pages([31])).
et_specification('et_ocs_150_2022',54,'core_distribution_network_technical_support','documented_item','7.7.5. Fornecimento das licenças e execução da instalação ou atualização de novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
et_provenance('c150_2022_et_00054','et_ocs_150_2022',paragraphs([54])).
et_provenance_page('c150_2022_et_00054','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00054','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00055','ET 7.7.5.1','7.7.5.1. Caso algum software da solução atual, especificado no item 3.1, seja descontinuado, substituído ou rebatizado pela fabricante, a CONTRATADA deverá prover todos os recursos, como por exemplo licenças, para a substituição por outra solução equivalente do fabricante.').
clause_of('c150_2022_et_00055','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',55,'7.7.5.1. Caso algum software da solução atual, especificado no item 3.1, seja descontinuado, substituído ou rebatizado pela fabricante, a CONTRATADA deverá prover todos os recursos, como por exemplo licenças, para a substituição por outra solução equivalente do fabricante.').
et_source_item('et_ocs_150_2022',55,'7.7.5.1').
et_source_location('et_ocs_150_2022',55,pages([31])).
et_specification('et_ocs_150_2022',55,'core_distribution_network_technical_support','documented_item','7.7.5.1. Caso algum software da solução atual, especificado no item 3.1, seja descontinuado, substituído ou rebatizado pela fabricante, a CONTRATADA deverá prover todos os recursos, como por exemplo licenças, para a substituição por outra solução equivalente do fabricante.').
et_provenance('c150_2022_et_00055','et_ocs_150_2022',paragraphs([55])).
et_provenance_page('c150_2022_et_00055','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00055','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00056','ET 7.7.6','7.7.6. Resolução de outros problemas relativos aos componentes da solução. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
clause_of('c150_2022_et_00056','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',56,'7.7.6. Resolução de outros problemas relativos aos componentes da solução. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
et_source_item('et_ocs_150_2022',56,'7.7.6').
et_source_location('et_ocs_150_2022',56,pages([31])).
et_specification('et_ocs_150_2022',56,'core_distribution_network_technical_support','documented_item','7.7.6. Resolução de outros problemas relativos aos componentes da solução. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
et_provenance('c150_2022_et_00056','et_ocs_150_2022',paragraphs([56])).
et_provenance_page('c150_2022_et_00056','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00056','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00057','ET 7.7.7','7.7.7. Para a resolução de problemas nos equipamentos físicos, caso o reparo não seja possível, os componentes defeituosos deverão ser substituídos;').
clause_of('c150_2022_et_00057','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',57,'7.7.7. Para a resolução de problemas nos equipamentos físicos, caso o reparo não seja possível, os componentes defeituosos deverão ser substituídos;').
et_source_item('et_ocs_150_2022',57,'7.7.7').
et_source_location('et_ocs_150_2022',57,pages([31])).
et_specification('et_ocs_150_2022',57,'core_distribution_network_technical_support','documented_item','7.7.7. Para a resolução de problemas nos equipamentos físicos, caso o reparo não seja possível, os componentes defeituosos deverão ser substituídos;').
et_provenance('c150_2022_et_00057','et_ocs_150_2022',paragraphs([57])).
et_provenance_page('c150_2022_et_00057','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00057','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00058','ET 7.7.7.1','7.7.7.1. A CONTRATADA poderá dispor dos equipamentos sobressalentes (spare), existentes no BNDES, para reposição de componentes defeituosos de forma a restabelecer tempestivamente o pleno funcionamento da solução em produção, dentro dos níveis de serviço estipulados na tabela do item 8.5;').
clause_of('c150_2022_et_00058','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',58,'7.7.7.1. A CONTRATADA poderá dispor dos equipamentos sobressalentes (spare), existentes no BNDES, para reposição de componentes defeituosos de forma a restabelecer tempestivamente o pleno funcionamento da solução em produção, dentro dos níveis de serviço estipulados na tabela do item 8.5;').
et_source_item('et_ocs_150_2022',58,'7.7.7.1').
et_source_location('et_ocs_150_2022',58,pages([31])).
et_specification('et_ocs_150_2022',58,'core_distribution_network_technical_support','documented_item','7.7.7.1. A CONTRATADA poderá dispor dos equipamentos sobressalentes (spare), existentes no BNDES, para reposição de componentes defeituosos de forma a restabelecer tempestivamente o pleno funcionamento da solução em produção, dentro dos níveis de serviço estipulados na tabela do item 8.5;').
et_provenance('c150_2022_et_00058','et_ocs_150_2022',paragraphs([58])).
et_provenance_page('c150_2022_et_00058','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_et_00058','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00059','ET 7.7.7.1.1','7.7.7.1.1. Os equipamentos sobressalentes (spare) utilizados deverão ser repostos pela CONTRATADA, em um novo chamado de troca de peças, classificado como de prioridade Média, de forma a manter o quantitativo inicial de todos os componentes da solução, conforme tabela especificada no item 3.1;').
clause_of('c150_2022_et_00059','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',59,'7.7.7.1.1. Os equipamentos sobressalentes (spare) utilizados deverão ser repostos pela CONTRATADA, em um novo chamado de troca de peças, classificado como de prioridade Média, de forma a manter o quantitativo inicial de todos os componentes da solução, conforme tabela especificada no item 3.1;').
et_source_item('et_ocs_150_2022',59,'7.7.7.1.1').
et_source_location('et_ocs_150_2022',59,pages([32])).
et_specification('et_ocs_150_2022',59,'core_distribution_network_technical_support','documented_item','7.7.7.1.1. Os equipamentos sobressalentes (spare) utilizados deverão ser repostos pela CONTRATADA, em um novo chamado de troca de peças, classificado como de prioridade Média, de forma a manter o quantitativo inicial de todos os componentes da solução, conforme tabela especificada no item 3.1;').
et_provenance('c150_2022_et_00059','et_ocs_150_2022',paragraphs([59])).
et_provenance_page('c150_2022_et_00059','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00059','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00060','ET 7.7.7.2','7.7.7.2. Problemas nos equipamentos físicos para os quais o BNDES não dispõe de componentes em seu quadro de equipamentos sobressalentes (spare), serão classificados como de prioridade média, com prazo para resolução estipulado na tabela do item 8.5.').
clause_of('c150_2022_et_00060','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',60,'7.7.7.2. Problemas nos equipamentos físicos para os quais o BNDES não dispõe de componentes em seu quadro de equipamentos sobressalentes (spare), serão classificados como de prioridade média, com prazo para resolução estipulado na tabela do item 8.5.').
et_source_item('et_ocs_150_2022',60,'7.7.7.2').
et_source_location('et_ocs_150_2022',60,pages([32])).
et_specification('et_ocs_150_2022',60,'core_distribution_network_technical_support','documented_item','7.7.7.2. Problemas nos equipamentos físicos para os quais o BNDES não dispõe de componentes em seu quadro de equipamentos sobressalentes (spare), serão classificados como de prioridade média, com prazo para resolução estipulado na tabela do item 8.5.').
et_provenance('c150_2022_et_00060','et_ocs_150_2022',paragraphs([60])).
et_provenance_page('c150_2022_et_00060','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00060','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00061','ET 7.7.7.3','7.7.7.3. Caso os equipamentos não permitam a substituição de componentes, todo o equipamento pode precisar de reposição em caso de defeito.').
clause_of('c150_2022_et_00061','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',61,'7.7.7.3. Caso os equipamentos não permitam a substituição de componentes, todo o equipamento pode precisar de reposição em caso de defeito.').
et_source_item('et_ocs_150_2022',61,'7.7.7.3').
et_source_location('et_ocs_150_2022',61,pages([32])).
et_specification('et_ocs_150_2022',61,'core_distribution_network_technical_support','documented_item','7.7.7.3. Caso os equipamentos não permitam a substituição de componentes, todo o equipamento pode precisar de reposição em caso de defeito.').
et_provenance('c150_2022_et_00061','et_ocs_150_2022',paragraphs([61])).
et_provenance_page('c150_2022_et_00061','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00061','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00062','ET 7.7.7.4','7.7.7.4. Todo componente ou equipamento instalado em substituição a um componente ou equipamento defeituoso do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento que foi substituído; adicionalmente, se o equipamento substituto for de modelo superior aos atuais do BNDES, a característica de alta disponibilidade entre os equipamentos deverá ser mantida, caso contrário, todos os equipamentos deverão ser substituídos, inclusive os de laboratório, para permitir que operem juntos em alta disponibilidade;').
clause_of('c150_2022_et_00062','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',62,'7.7.7.4. Todo componente ou equipamento instalado em substituição a um componente ou equipamento defeituoso do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento que foi substituído; adicionalmente, se o equipamento substituto for de modelo superior aos atuais do BNDES, a característica de alta disponibilidade entre os equipamentos deverá ser mantida, caso contrário, todos os equipamentos deverão ser substituídos, inclusive os de laboratório, para permitir que operem juntos em alta disponibilidade;').
et_source_item('et_ocs_150_2022',62,'7.7.7.4').
et_source_location('et_ocs_150_2022',62,pages([32])).
et_specification('et_ocs_150_2022',62,'core_distribution_network_technical_support','documented_item','7.7.7.4. Todo componente ou equipamento instalado em substituição a um componente ou equipamento defeituoso do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento que foi substituído; adicionalmente, se o equipamento substituto for de modelo superior aos atuais do BNDES, a característica de alta disponibilidade entre os equipamentos deverá ser mantida, caso contrário, todos os equipamentos deverão ser substituídos, inclusive os de laboratório, para permitir que operem juntos em alta disponibilidade;').
et_provenance('c150_2022_et_00062','et_ocs_150_2022',paragraphs([62])).
et_provenance_page('c150_2022_et_00062','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00062','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00063','ET 7.8','7.8. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c150_2022_et_00063','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',63,'7.8. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_source_item('et_ocs_150_2022',63,'7.8').
et_source_location('et_ocs_150_2022',63,pages([32])).
et_specification('et_ocs_150_2022',63,'core_distribution_network_technical_support','documented_item','7.8. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_provenance('c150_2022_et_00063','et_ocs_150_2022',paragraphs([63])).
et_provenance_page('c150_2022_et_00063','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00063','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00064','ET 7.9','7.9. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
clause_of('c150_2022_et_00064','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',64,'7.9. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
et_source_item('et_ocs_150_2022',64,'7.9').
et_source_location('et_ocs_150_2022',64,pages([32])).
et_specification('et_ocs_150_2022',64,'core_distribution_network_technical_support','documented_item','7.9. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
et_provenance('c150_2022_et_00064','et_ocs_150_2022',paragraphs([64])).
et_provenance_page('c150_2022_et_00064','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00064','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00065','ET 7.10','7.10. A CONTRATADA deverá disponibilizar ao BNDES, acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico;').
clause_of('c150_2022_et_00065','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',65,'7.10. A CONTRATADA deverá disponibilizar ao BNDES, acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico;').
et_source_item('et_ocs_150_2022',65,'7.10').
et_source_location('et_ocs_150_2022',65,pages([32])).
et_specification('et_ocs_150_2022',65,'core_distribution_network_technical_support','documented_item','7.10. A CONTRATADA deverá disponibilizar ao BNDES, acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico;').
et_provenance('c150_2022_et_00065','et_ocs_150_2022',paragraphs([65])).
et_provenance_page('c150_2022_et_00065','et_ocs_150_2022',pages([32])).
et_clause_scope('c150_2022_et_00065','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00066','ET 7.11','7.11. A CONTRATADA será responsável pelos serviços de transporte, remessa e substituições in-loco necessárias, seja na remoção de equipamentos defeituosos ou no envio de equipamentos novos para substituição;').
clause_of('c150_2022_et_00066','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',66,'7.11. A CONTRATADA será responsável pelos serviços de transporte, remessa e substituições in-loco necessárias, seja na remoção de equipamentos defeituosos ou no envio de equipamentos novos para substituição;').
et_source_item('et_ocs_150_2022',66,'7.11').
et_source_location('et_ocs_150_2022',66,pages([33])).
et_specification('et_ocs_150_2022',66,'core_distribution_network_technical_support','documented_item','7.11. A CONTRATADA será responsável pelos serviços de transporte, remessa e substituições in-loco necessárias, seja na remoção de equipamentos defeituosos ou no envio de equipamentos novos para substituição;').
et_provenance('c150_2022_et_00066','et_ocs_150_2022',paragraphs([66])).
et_provenance_page('c150_2022_et_00066','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00066','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00067','ET 7.12','7.12. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c150_2022_et_00067','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',67,'7.12. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_source_item('et_ocs_150_2022',67,'7.12').
et_source_location('et_ocs_150_2022',67,pages([33])).
et_specification('et_ocs_150_2022',67,'core_distribution_network_technical_support','documented_item','7.12. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_provenance('c150_2022_et_00067','et_ocs_150_2022',paragraphs([67])).
et_provenance_page('c150_2022_et_00067','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00067','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00068','ET 7.12.1','7.12.1. Número do chamado;').
clause_of('c150_2022_et_00068','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',68,'7.12.1. Número do chamado;').
et_source_item('et_ocs_150_2022',68,'7.12.1').
et_source_location('et_ocs_150_2022',68,pages([33])).
et_specification('et_ocs_150_2022',68,'core_distribution_network_technical_support','documented_item','7.12.1. Número do chamado;').
et_provenance('c150_2022_et_00068','et_ocs_150_2022',paragraphs([68])).
et_provenance_page('c150_2022_et_00068','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00068','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00069','ET 7.12.2','7.12.2. Data e hora do chamado;').
clause_of('c150_2022_et_00069','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',69,'7.12.2. Data e hora do chamado;').
et_source_item('et_ocs_150_2022',69,'7.12.2').
et_source_location('et_ocs_150_2022',69,pages([33])).
et_specification('et_ocs_150_2022',69,'core_distribution_network_technical_support','documented_item','7.12.2. Data e hora do chamado;').
et_provenance('c150_2022_et_00069','et_ocs_150_2022',paragraphs([69])).
et_provenance_page('c150_2022_et_00069','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00069','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00070','ET 7.12.3','7.12.3. Data e hora do início e do término do atendimento;').
clause_of('c150_2022_et_00070','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',70,'7.12.3. Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_150_2022',70,'7.12.3').
et_source_location('et_ocs_150_2022',70,pages([33])).
et_specification('et_ocs_150_2022',70,'core_distribution_network_technical_support','documented_item','7.12.3. Data e hora do início e do término do atendimento;').
et_provenance('c150_2022_et_00070','et_ocs_150_2022',paragraphs([70])).
et_provenance_page('c150_2022_et_00070','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00070','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00071','ET 7.12.4','7.12.4. Identificação do defeito;').
clause_of('c150_2022_et_00071','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',71,'7.12.4. Identificação do defeito;').
et_source_item('et_ocs_150_2022',71,'7.12.4').
et_source_location('et_ocs_150_2022',71,pages([33])).
et_specification('et_ocs_150_2022',71,'core_distribution_network_technical_support','documented_item','7.12.4. Identificação do defeito;').
et_provenance('c150_2022_et_00071','et_ocs_150_2022',paragraphs([71])).
et_provenance_page('c150_2022_et_00071','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00071','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00072','ET 7.12.5','7.12.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
clause_of('c150_2022_et_00072','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',72,'7.12.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_item('et_ocs_150_2022',72,'7.12.5').
et_source_location('et_ocs_150_2022',72,pages([33])).
et_specification('et_ocs_150_2022',72,'core_distribution_network_technical_support','documented_item','7.12.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_provenance('c150_2022_et_00072','et_ocs_150_2022',paragraphs([72])).
et_provenance_page('c150_2022_et_00072','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00072','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00073','ET 7.12.6','7.12.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
clause_of('c150_2022_et_00073','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',73,'7.12.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_item('et_ocs_150_2022',73,'7.12.6').
et_source_location('et_ocs_150_2022',73,pages([33])).
et_specification('et_ocs_150_2022',73,'core_distribution_network_technical_support','documented_item','7.12.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_provenance('c150_2022_et_00073','et_ocs_150_2022',paragraphs([73])).
et_provenance_page('c150_2022_et_00073','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00073','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00074','ET 7.13','7.13. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c150_2022_et_00074','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',74,'7.13. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_150_2022',74,'7.13').
et_source_location('et_ocs_150_2022',74,pages([33])).
et_specification('et_ocs_150_2022',74,'core_distribution_network_technical_support','documented_item','7.13. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_provenance('c150_2022_et_00074','et_ocs_150_2022',paragraphs([74])).
et_provenance_page('c150_2022_et_00074','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00074','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00075','ET 7.14','7.14. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c150_2022_et_00075','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',75,'7.14. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_150_2022',75,'7.14').
et_source_location('et_ocs_150_2022',75,pages([33])).
et_specification('et_ocs_150_2022',75,'core_distribution_network_technical_support','documented_item','7.14. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_provenance('c150_2022_et_00075','et_ocs_150_2022',paragraphs([75])).
et_provenance_page('c150_2022_et_00075','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00075','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00076','ET 7.15','7.15. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 8.').
clause_of('c150_2022_et_00076','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',76,'7.15. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 8.').
et_source_item('et_ocs_150_2022',76,'7.15').
et_source_location('et_ocs_150_2022',76,pages([33])).
et_specification('et_ocs_150_2022',76,'core_distribution_network_technical_support','documented_item','7.15. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 8.').
et_provenance('c150_2022_et_00076','et_ocs_150_2022',paragraphs([76])).
et_provenance_page('c150_2022_et_00076','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00076','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00077','ET 8','8. NÍVEIS DE SERVIÇO (NS)').
clause_of('c150_2022_et_00077','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',77,'8. NÍVEIS DE SERVIÇO (NS)').
et_source_item('et_ocs_150_2022',77,'8').
et_source_location('et_ocs_150_2022',77,pages([33])).
et_specification('et_ocs_150_2022',77,'core_distribution_network_technical_support','documented_item','8. NÍVEIS DE SERVIÇO (NS)').
et_provenance('c150_2022_et_00077','et_ocs_150_2022',paragraphs([77])).
et_provenance_page('c150_2022_et_00077','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00077','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00078','ET 8.1','8.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c150_2022_et_00078','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',78,'8.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_150_2022',78,'8.1').
et_source_location('et_ocs_150_2022',78,pages([33])).
et_specification('et_ocs_150_2022',78,'core_distribution_network_technical_support','documented_item','8.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_provenance('c150_2022_et_00078','et_ocs_150_2022',paragraphs([78])).
et_provenance_page('c150_2022_et_00078','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00078','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00079','ET 8.2','8.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas como, por exemplo, para o serviço de suporte técnico.').
clause_of('c150_2022_et_00079','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',79,'8.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas como, por exemplo, para o serviço de suporte técnico.').
et_source_item('et_ocs_150_2022',79,'8.2').
et_source_location('et_ocs_150_2022',79,pages([33])).
et_specification('et_ocs_150_2022',79,'core_distribution_network_technical_support','documented_item','8.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas como, por exemplo, para o serviço de suporte técnico.').
et_provenance('c150_2022_et_00079','et_ocs_150_2022',paragraphs([79])).
et_provenance_page('c150_2022_et_00079','et_ocs_150_2022',pages([33])).
et_clause_scope('c150_2022_et_00079','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00080','ET 8.3','8.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
clause_of('c150_2022_et_00080','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',80,'8.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_source_item('et_ocs_150_2022',80,'8.3').
et_source_location('et_ocs_150_2022',80,pages([34])).
et_specification('et_ocs_150_2022',80,'core_distribution_network_technical_support','documented_item','8.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_provenance('c150_2022_et_00080','et_ocs_150_2022',paragraphs([80])).
et_provenance_page('c150_2022_et_00080','et_ocs_150_2022',pages([34])).
et_clause_scope('c150_2022_et_00080','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00081','ET 8.4','8.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos componentes da solução que resultem em ALTA indisponibilidade dos serviços no ambiente de produção. Chamados referentes a falhas nos componentes da solução que não resultem em indisponibilidade dos serviços no ambiente de produção, mas que representem risco para o MÉDIA funcionamento da solução ou que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, reconfiguração de componentes da solução, ajustes de configurações dos componentes da solução não relacionados à BAIXA indisponibilidade, riscos iminentes ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de laboratório, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
clause_of('c150_2022_et_00081','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',81,'8.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos componentes da solução que resultem em ALTA indisponibilidade dos serviços no ambiente de produção. Chamados referentes a falhas nos componentes da solução que não resultem em indisponibilidade dos serviços no ambiente de produção, mas que representem risco para o MÉDIA funcionamento da solução ou que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, reconfiguração de componentes da solução, ajustes de configurações dos componentes da solução não relacionados à BAIXA indisponibilidade, riscos iminentes ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de laboratório, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_source_item('et_ocs_150_2022',81,'8.4').
et_source_location('et_ocs_150_2022',81,pages([34])).
et_specification('et_ocs_150_2022',81,'core_distribution_network_technical_support','documented_item','8.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos componentes da solução que resultem em ALTA indisponibilidade dos serviços no ambiente de produção. Chamados referentes a falhas nos componentes da solução que não resultem em indisponibilidade dos serviços no ambiente de produção, mas que representem risco para o MÉDIA funcionamento da solução ou que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, reconfiguração de componentes da solução, ajustes de configurações dos componentes da solução não relacionados à BAIXA indisponibilidade, riscos iminentes ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de laboratório, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_provenance('c150_2022_et_00081','et_ocs_150_2022',paragraphs([81])).
et_provenance_page('c150_2022_et_00081','et_ocs_150_2022',pages([34])).
et_clause_scope('c150_2022_et_00081','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00082','ET 8.5','8.5. A cada uma das faixas de prioridade elencadas no item 8.4 corresponde um tempo de resolução do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
clause_of('c150_2022_et_00082','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',82,'8.5. A cada uma das faixas de prioridade elencadas no item 8.4 corresponde um tempo de resolução do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_source_item('et_ocs_150_2022',82,'8.5').
et_source_location('et_ocs_150_2022',82,pages([34])).
et_specification('et_ocs_150_2022',82,'core_distribution_network_technical_support','documented_item','8.5. A cada uma das faixas de prioridade elencadas no item 8.4 corresponde um tempo de resolução do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_provenance('c150_2022_et_00082','et_ocs_150_2022',paragraphs([82])).
et_provenance_page('c150_2022_et_00082','et_ocs_150_2022',pages([34])).
et_clause_scope('c150_2022_et_00082','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00083','ET 8.6','8.6. A coluna “Tempo Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra ajuste de pagamento.').
clause_of('c150_2022_et_00083','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',83,'8.6. A coluna “Tempo Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra ajuste de pagamento.').
et_source_item('et_ocs_150_2022',83,'8.6').
et_source_location('et_ocs_150_2022',83,pages([34])).
et_specification('et_ocs_150_2022',83,'core_distribution_network_technical_support','documented_item','8.6. A coluna “Tempo Resolução do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra ajuste de pagamento.').
et_provenance('c150_2022_et_00083','et_ocs_150_2022',paragraphs([83])).
et_provenance_page('c150_2022_et_00083','et_ocs_150_2022',pages([34])).
et_clause_scope('c150_2022_et_00083','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00084','ET 8.7','8.7. Na abertura do chamado, o BNDES irá classificá-lo segundo as atividades previstas no subitem 7.7, bem como nos critérios previstos no subitem 8.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c150_2022_et_00084','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',84,'8.7. Na abertura do chamado, o BNDES irá classificá-lo segundo as atividades previstas no subitem 7.7, bem como nos critérios previstos no subitem 8.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_150_2022',84,'8.7').
et_source_location('et_ocs_150_2022',84,pages([34])).
et_specification('et_ocs_150_2022',84,'core_distribution_network_technical_support','documented_item','8.7. Na abertura do chamado, o BNDES irá classificá-lo segundo as atividades previstas no subitem 7.7, bem como nos critérios previstos no subitem 8.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_provenance('c150_2022_et_00084','et_ocs_150_2022',paragraphs([84])).
et_provenance_page('c150_2022_et_00084','et_ocs_150_2022',pages([34])).
et_clause_scope('c150_2022_et_00084','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00085','ET 8.7.1','8.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c150_2022_et_00085','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',85,'8.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_150_2022',85,'8.7.1').
et_source_location('et_ocs_150_2022',85,pages([35])).
et_specification('et_ocs_150_2022',85,'core_distribution_network_technical_support','documented_item','8.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c150_2022_et_00085','et_ocs_150_2022',paragraphs([85])).
et_provenance_page('c150_2022_et_00085','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00085','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00086','ET 8.7.2','8.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c150_2022_et_00086','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',86,'8.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_150_2022',86,'8.7.2').
et_source_location('et_ocs_150_2022',86,pages([35])).
et_specification('et_ocs_150_2022',86,'core_distribution_network_technical_support','documented_item','8.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c150_2022_et_00086','et_ocs_150_2022',paragraphs([86])).
et_provenance_page('c150_2022_et_00086','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00086','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00087','ET 8.7.3','8.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c150_2022_et_00087','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',87,'8.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_150_2022',87,'8.7.3').
et_source_location('et_ocs_150_2022',87,pages([35])).
et_specification('et_ocs_150_2022',87,'core_distribution_network_technical_support','documented_item','8.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c150_2022_et_00087','et_ocs_150_2022',paragraphs([87])).
et_provenance_page('c150_2022_et_00087','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00087','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00088','ET 8.8','8.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem').
clause_of('c150_2022_et_00088','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',88,'8.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem').
et_source_item('et_ocs_150_2022',88,'8.8').
et_source_location('et_ocs_150_2022',88,pages([35])).
et_specification('et_ocs_150_2022',88,'core_distribution_network_technical_support','documented_item','8.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem').
et_provenance('c150_2022_et_00088','et_ocs_150_2022',paragraphs([88])).
et_provenance_page('c150_2022_et_00088','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00088','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00089','ET 8.5','8.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 8.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 1,5% (um e meio por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
clause_of('c150_2022_et_00089','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',89,'8.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 8.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 1,5% (um e meio por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
et_source_item('et_ocs_150_2022',89,'8.5').
et_source_location('et_ocs_150_2022',89,pages([35])).
et_specification('et_ocs_150_2022',89,'core_distribution_network_technical_support','documented_item','8.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 8.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 1,5% (um e meio por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
et_provenance('c150_2022_et_00089','et_ocs_150_2022',paragraphs([89])).
et_provenance_page('c150_2022_et_00089','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00089','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00090','ET 8.9','8.9. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c150_2022_et_00090','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',90,'8.9. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_150_2022',90,'8.9').
et_source_location('et_ocs_150_2022',90,pages([35])).
et_specification('et_ocs_150_2022',90,'core_distribution_network_technical_support','documented_item','8.9. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% (trinta por cento) do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c150_2022_et_00090','et_ocs_150_2022',paragraphs([90])).
et_provenance_page('c150_2022_et_00090','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00090','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00091','ET 8.9.1','8.9.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c150_2022_et_00091','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',91,'8.9.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_150_2022',91,'8.9.1').
et_source_location('et_ocs_150_2022',91,pages([35])).
et_specification('et_ocs_150_2022',91,'core_distribution_network_technical_support','documented_item','8.9.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c150_2022_et_00091','et_ocs_150_2022',paragraphs([91])).
et_provenance_page('c150_2022_et_00091','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00091','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00092','ET 8.9.2','8.9.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento)').
clause_of('c150_2022_et_00092','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',92,'8.9.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento)').
et_source_item('et_ocs_150_2022',92,'8.9.2').
et_source_location('et_ocs_150_2022',92,pages([35])).
et_specification('et_ocs_150_2022',92,'core_distribution_network_technical_support','documented_item','8.9.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento)').
et_provenance('c150_2022_et_00092','et_ocs_150_2022',paragraphs([92])).
et_provenance_page('c150_2022_et_00092','et_ocs_150_2022',pages([35])).
et_clause_scope('c150_2022_et_00092','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00093','ET 8.9.2','estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c150_2022_et_00093','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',93,'estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_150_2022',93,'pagina_36').
et_source_location('et_ocs_150_2022',93,pages([36])).
et_specification('et_ocs_150_2022',93,'core_distribution_network_technical_support','documented_item','estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c150_2022_et_00093','et_ocs_150_2022',paragraphs([93])).
et_provenance_page('c150_2022_et_00093','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00093','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00094','ET 8.10','8.10. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c150_2022_et_00094','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',94,'8.10. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_150_2022',94,'8.10').
et_source_location('et_ocs_150_2022',94,pages([36])).
et_specification('et_ocs_150_2022',94,'core_distribution_network_technical_support','documented_item','8.10. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c150_2022_et_00094','et_ocs_150_2022',paragraphs([94])).
et_provenance_page('c150_2022_et_00094','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00094','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00095','ET 9','9. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
clause_of('c150_2022_et_00095','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',95,'9. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_source_item('et_ocs_150_2022',95,'9').
et_source_location('et_ocs_150_2022',95,pages([36])).
et_specification('et_ocs_150_2022',95,'core_distribution_network_technical_support','documented_item','9. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_provenance('c150_2022_et_00095','et_ocs_150_2022',paragraphs([95])).
et_provenance_page('c150_2022_et_00095','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00095','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00096','ET 9.1','9.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
clause_of('c150_2022_et_00096','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',96,'9.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_source_item('et_ocs_150_2022',96,'9.1').
et_source_location('et_ocs_150_2022',96,pages([36])).
et_specification('et_ocs_150_2022',96,'core_distribution_network_technical_support','documented_item','9.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_provenance('c150_2022_et_00096','et_ocs_150_2022',paragraphs([96])).
et_provenance_page('c150_2022_et_00096','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00096','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00097','ET 9.1.1','9.1.1. Que continua autorizada a prestar o serviço de suporte técnico junto ao fabricante da solução de Redes de Núcleo e de Distribuição;').
clause_of('c150_2022_et_00097','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',97,'9.1.1. Que continua autorizada a prestar o serviço de suporte técnico junto ao fabricante da solução de Redes de Núcleo e de Distribuição;').
et_source_item('et_ocs_150_2022',97,'9.1.1').
et_source_location('et_ocs_150_2022',97,pages([36])).
et_specification('et_ocs_150_2022',97,'core_distribution_network_technical_support','documented_item','9.1.1. Que continua autorizada a prestar o serviço de suporte técnico junto ao fabricante da solução de Redes de Núcleo e de Distribuição;').
et_provenance('c150_2022_et_00097','et_ocs_150_2022',paragraphs([97])).
et_provenance_page('c150_2022_et_00097','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00097','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00098','ET 9.1.2','9.1.2. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
clause_of('c150_2022_et_00098','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',98,'9.1.2. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
et_source_item('et_ocs_150_2022',98,'9.1.2').
et_source_location('et_ocs_150_2022',98,pages([36])).
et_specification('et_ocs_150_2022',98,'core_distribution_network_technical_support','documented_item','9.1.2. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
et_provenance('c150_2022_et_00098','et_ocs_150_2022',paragraphs([98])).
et_provenance_page('c150_2022_et_00098','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00098','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00099','ET 9.1.3','9.1.3. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
clause_of('c150_2022_et_00099','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',99,'9.1.3. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_source_item('et_ocs_150_2022',99,'9.1.3').
et_source_location('et_ocs_150_2022',99,pages([36])).
et_specification('et_ocs_150_2022',99,'core_distribution_network_technical_support','documented_item','9.1.3. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_provenance('c150_2022_et_00099','et_ocs_150_2022',paragraphs([99])).
et_provenance_page('c150_2022_et_00099','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00099','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00100','ET 9.1.4','9.1.4. Que foram contratados, pelo período do Contrato e junto ao fabricante, todos os part numbers necessários ao serviço de suporte técnico de todos os itens do inventário especificado no item 3.1;').
clause_of('c150_2022_et_00100','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',100,'9.1.4. Que foram contratados, pelo período do Contrato e junto ao fabricante, todos os part numbers necessários ao serviço de suporte técnico de todos os itens do inventário especificado no item 3.1;').
et_source_item('et_ocs_150_2022',100,'9.1.4').
et_source_location('et_ocs_150_2022',100,pages([36])).
et_specification('et_ocs_150_2022',100,'core_distribution_network_technical_support','documented_item','9.1.4. Que foram contratados, pelo período do Contrato e junto ao fabricante, todos os part numbers necessários ao serviço de suporte técnico de todos os itens do inventário especificado no item 3.1;').
et_provenance('c150_2022_et_00100','et_ocs_150_2022',paragraphs([100])).
et_provenance_page('c150_2022_et_00100','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00100','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00101','ET 9.2','9.2. Entregues os itens listados acima, o Gestor do Contrato do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
clause_of('c150_2022_et_00101','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',101,'9.2. Entregues os itens listados acima, o Gestor do Contrato do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_source_item('et_ocs_150_2022',101,'9.2').
et_source_location('et_ocs_150_2022',101,pages([36])).
et_specification('et_ocs_150_2022',101,'core_distribution_network_technical_support','documented_item','9.2. Entregues os itens listados acima, o Gestor do Contrato do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_provenance('c150_2022_et_00101','et_ocs_150_2022',paragraphs([101])).
et_provenance_page('c150_2022_et_00101','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00101','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00102','ET 9.3','9.3. Verificado, pelo Gestor, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
clause_of('c150_2022_et_00102','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',102,'9.3. Verificado, pelo Gestor, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_source_item('et_ocs_150_2022',102,'9.3').
et_source_location('et_ocs_150_2022',102,pages([36])).
et_specification('et_ocs_150_2022',102,'core_distribution_network_technical_support','documented_item','9.3. Verificado, pelo Gestor, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_provenance('c150_2022_et_00102','et_ocs_150_2022',paragraphs([102])).
et_provenance_page('c150_2022_et_00102','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00102','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00103','ET 10','10. PAGAMENTOS').
clause_of('c150_2022_et_00103','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',103,'10. PAGAMENTOS').
et_source_item('et_ocs_150_2022',103,'10').
et_source_location('et_ocs_150_2022',103,pages([36])).
et_specification('et_ocs_150_2022',103,'core_distribution_network_technical_support','documented_item','10. PAGAMENTOS').
et_provenance('c150_2022_et_00103','et_ocs_150_2022',paragraphs([103])).
et_provenance_page('c150_2022_et_00103','et_ocs_150_2022',pages([36])).
et_clause_scope('c150_2022_et_00103','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00104','ET 10.1','10.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
clause_of('c150_2022_et_00104','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',104,'10.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_source_item('et_ocs_150_2022',104,'10.1').
et_source_location('et_ocs_150_2022',104,pages([37])).
et_specification('et_ocs_150_2022',104,'core_distribution_network_technical_support','documented_item','10.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_provenance('c150_2022_et_00104','et_ocs_150_2022',paragraphs([104])).
et_provenance_page('c150_2022_et_00104','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00104','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00105','ET 10.1.1','10.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 8.8 e 8.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c150_2022_et_00105','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',105,'10.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 8.8 e 8.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_150_2022',105,'10.1.1').
et_source_location('et_ocs_150_2022',105,pages([37])).
et_specification('et_ocs_150_2022',105,'core_distribution_network_technical_support','documented_item','10.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 8.8 e 8.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_provenance('c150_2022_et_00105','et_ocs_150_2022',paragraphs([105])).
et_provenance_page('c150_2022_et_00105','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00105','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00106','ET 10.1.1.1','10.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c150_2022_et_00106','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',106,'10.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_150_2022',106,'10.1.1.1').
et_source_location('et_ocs_150_2022',106,pages([37])).
et_specification('et_ocs_150_2022',106,'core_distribution_network_technical_support','documented_item','10.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_provenance('c150_2022_et_00106','et_ocs_150_2022',paragraphs([106])).
et_provenance_page('c150_2022_et_00106','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00106','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00107','ET 10.1.2','10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c150_2022_et_00107','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',107,'10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_150_2022',107,'10.1.2').
et_source_location('et_ocs_150_2022',107,pages([37])).
et_specification('et_ocs_150_2022',107,'core_distribution_network_technical_support','documented_item','10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c150_2022_et_00107','et_ocs_150_2022',paragraphs([107])).
et_provenance_page('c150_2022_et_00107','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00107','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00108','ET 10.1.3','10.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
clause_of('c150_2022_et_00108','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',108,'10.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_source_item('et_ocs_150_2022',108,'10.1.3').
et_source_location('et_ocs_150_2022',108,pages([37])).
et_specification('et_ocs_150_2022',108,'core_distribution_network_technical_support','documented_item','10.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_provenance('c150_2022_et_00108','et_ocs_150_2022',paragraphs([108])).
et_provenance_page('c150_2022_et_00108','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00108','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00109','ET 11','11. PENALIDADES').
clause_of('c150_2022_et_00109','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',109,'11. PENALIDADES').
et_source_item('et_ocs_150_2022',109,'11').
et_source_location('et_ocs_150_2022',109,pages([37])).
et_specification('et_ocs_150_2022',109,'core_distribution_network_technical_support','documented_item','11. PENALIDADES').
et_provenance('c150_2022_et_00109','et_ocs_150_2022',paragraphs([109])).
et_provenance_page('c150_2022_et_00109','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00109','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00110','ET 11.1','11.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c150_2022_et_00110','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',110,'11.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_150_2022',110,'11.1').
et_source_location('et_ocs_150_2022',110,pages([37])).
et_specification('et_ocs_150_2022',110,'core_distribution_network_technical_support','documented_item','11.1. Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c150_2022_et_00110','et_ocs_150_2022',paragraphs([110])).
et_provenance_page('c150_2022_et_00110','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00110','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00111','ET 11.1.1','11.1.1. Advertência;').
clause_of('c150_2022_et_00111','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',111,'11.1.1. Advertência;').
et_source_item('et_ocs_150_2022',111,'11.1.1').
et_source_location('et_ocs_150_2022',111,pages([37])).
et_specification('et_ocs_150_2022',111,'core_distribution_network_technical_support','documented_item','11.1.1. Advertência;').
et_provenance('c150_2022_et_00111','et_ocs_150_2022',paragraphs([111])).
et_provenance_page('c150_2022_et_00111','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00111','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00112','ET 11.1.2','11.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, em razão do descumprimento dos níveis de serviço além do limite estabelecido, conforme previsão constante no subitem 8.9;').
clause_of('c150_2022_et_00112','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',112,'11.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, em razão do descumprimento dos níveis de serviço além do limite estabelecido, conforme previsão constante no subitem 8.9;').
et_source_item('et_ocs_150_2022',112,'11.1.2').
et_source_location('et_ocs_150_2022',112,pages([37])).
et_specification('et_ocs_150_2022',112,'core_distribution_network_technical_support','documented_item','11.1.2. Multa de até 10% (dez por cento) do valor global do CONTRATO, em razão do descumprimento dos níveis de serviço além do limite estabelecido, conforme previsão constante no subitem 8.9;').
et_provenance('c150_2022_et_00112','et_ocs_150_2022',paragraphs([112])).
et_provenance_page('c150_2022_et_00112','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00112','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00113','ET 11.1.3','11.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
clause_of('c150_2022_et_00113','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',113,'11.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
et_source_item('et_ocs_150_2022',113,'11.1.3').
et_source_location('et_ocs_150_2022',113,pages([37])).
et_specification('et_ocs_150_2022',113,'core_distribution_network_technical_support','documented_item','11.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
et_provenance('c150_2022_et_00113','et_ocs_150_2022',paragraphs([113])).
et_provenance_page('c150_2022_et_00113','et_ocs_150_2022',pages([37])).
et_clause_scope('c150_2022_et_00113','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00114','ET 11.1.4','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
clause_of('c150_2022_et_00114','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',114,'11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_150_2022',114,'11.1.4').
et_source_location('et_ocs_150_2022',114,pages([38])).
et_specification('et_ocs_150_2022',114,'core_distribution_network_technical_support','documented_item','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_provenance('c150_2022_et_00114','et_ocs_150_2022',paragraphs([114])).
et_provenance_page('c150_2022_et_00114','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00114','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00115','ET 11.2','11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
clause_of('c150_2022_et_00115','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',115,'11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_150_2022',115,'11.2').
et_source_location('et_ocs_150_2022',115,pages([38])).
et_specification('et_ocs_150_2022',115,'core_distribution_network_technical_support','documented_item','11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_provenance('c150_2022_et_00115','et_ocs_150_2022',paragraphs([115])).
et_provenance_page('c150_2022_et_00115','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00115','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00116','ET 11.3','11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c150_2022_et_00116','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',116,'11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_item('et_ocs_150_2022',116,'11.3').
et_source_location('et_ocs_150_2022',116,pages([38])).
et_specification('et_ocs_150_2022',116,'core_distribution_network_technical_support','documented_item','11.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_provenance('c150_2022_et_00116','et_ocs_150_2022',paragraphs([116])).
et_provenance_page('c150_2022_et_00116','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00116','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00117','ET 11.4','11.4. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
clause_of('c150_2022_et_00117','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',117,'11.4. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
et_source_item('et_ocs_150_2022',117,'11.4').
et_source_location('et_ocs_150_2022',117,pages([38])).
et_specification('et_ocs_150_2022',117,'core_distribution_network_technical_support','documented_item','11.4. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
et_provenance('c150_2022_et_00117','et_ocs_150_2022',paragraphs([117])).
et_provenance_page('c150_2022_et_00117','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00117','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00118','ET 12','12. VIGÊNCIA CONTRATUAL').
clause_of('c150_2022_et_00118','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',118,'12. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_150_2022',118,'12').
et_source_location('et_ocs_150_2022',118,pages([38])).
et_specification('et_ocs_150_2022',118,'core_distribution_network_technical_support','documented_item','12. VIGÊNCIA CONTRATUAL').
et_provenance('c150_2022_et_00118','et_ocs_150_2022',paragraphs([118])).
et_provenance_page('c150_2022_et_00118','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00118','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00119','ET 12.1','12.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 30 (trinta) meses, com possibilidade de renovação por até 24 (vinte e quatro) meses adicionais.').
clause_of('c150_2022_et_00119','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',119,'12.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 30 (trinta) meses, com possibilidade de renovação por até 24 (vinte e quatro) meses adicionais.').
et_source_item('et_ocs_150_2022',119,'12.1').
et_source_location('et_ocs_150_2022',119,pages([38])).
et_specification('et_ocs_150_2022',119,'core_distribution_network_technical_support','documented_item','12.1. Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 30/06/2022, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 30 (trinta) meses, com possibilidade de renovação por até 24 (vinte e quatro) meses adicionais.').
et_provenance('c150_2022_et_00119','et_ocs_150_2022',paragraphs([119])).
et_provenance_page('c150_2022_et_00119','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00119','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00120','ET 13','13. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c150_2022_et_00120','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',120,'13. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_150_2022',120,'13').
et_source_location('et_ocs_150_2022',120,pages([38])).
et_specification('et_ocs_150_2022',120,'core_distribution_network_technical_support','documented_item','13. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_provenance('c150_2022_et_00120','et_ocs_150_2022',paragraphs([120])).
et_provenance_page('c150_2022_et_00120','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00120','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00121','ET 13.1','13.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c150_2022_et_00121','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',121,'13.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_150_2022',121,'13.1').
et_source_location('et_ocs_150_2022',121,pages([38])).
et_specification('et_ocs_150_2022',121,'core_distribution_network_technical_support','documented_item','13.1. O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_provenance('c150_2022_et_00121','et_ocs_150_2022',paragraphs([121])).
et_provenance_page('c150_2022_et_00121','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00121','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00122','ET 13.2','13.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
clause_of('c150_2022_et_00122','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',122,'13.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_source_item('et_ocs_150_2022',122,'13.2').
et_source_location('et_ocs_150_2022',122,pages([38])).
et_specification('et_ocs_150_2022',122,'core_distribution_network_technical_support','documented_item','13.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_provenance('c150_2022_et_00122','et_ocs_150_2022',paragraphs([122])).
et_provenance_page('c150_2022_et_00122','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00122','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00123','ET 14','14. VALOR ESTIMADO DA CONTRATAÇÃO 1) O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: A - Serviço de suporte técnico para os Valor Mensal').
clause_of('c150_2022_et_00123','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',123,'14. VALOR ESTIMADO DA CONTRATAÇÃO 1) O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: A - Serviço de suporte técnico para os Valor Mensal').
et_source_item('et_ocs_150_2022',123,'14').
et_source_location('et_ocs_150_2022',123,pages([38])).
et_specification('et_ocs_150_2022',123,'core_distribution_network_technical_support','documented_item','14. VALOR ESTIMADO DA CONTRATAÇÃO 1) O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: A - Serviço de suporte técnico para os Valor Mensal').
et_provenance('c150_2022_et_00123','et_ocs_150_2022',paragraphs([123])).
et_provenance_page('c150_2022_et_00123','et_ocs_150_2022',pages([38])).
et_clause_scope('c150_2022_et_00123','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00124','ET 14','equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 16.463,22 B - Serviço de suporte técnico para os Valor Mensal softwares de gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 685,97 T1 - Valor Global do Serviço de Suporte Valor Mensal Total T1 = (A + B) Mensal. R$ 17.149,19 Valor Global (T1*30) TF – Valor Global da Proposta para 30 meses R$ 514.475,70').
clause_of('c150_2022_et_00124','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',124,'equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 16.463,22 B - Serviço de suporte técnico para os Valor Mensal softwares de gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 685,97 T1 - Valor Global do Serviço de Suporte Valor Mensal Total T1 = (A + B) Mensal. R$ 17.149,19 Valor Global (T1*30) TF – Valor Global da Proposta para 30 meses R$ 514.475,70').
et_source_item('et_ocs_150_2022',124,'pagina_39').
et_source_location('et_ocs_150_2022',124,pages([39])).
et_specification('et_ocs_150_2022',124,'core_distribution_network_technical_support','documented_item','equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 16.463,22 B - Serviço de suporte técnico para os Valor Mensal softwares de gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições estabelecidas nestas Especificações Técnicas. R$ 685,97 T1 - Valor Global do Serviço de Suporte Valor Mensal Total T1 = (A + B) Mensal. R$ 17.149,19 Valor Global (T1*30) TF – Valor Global da Proposta para 30 meses R$ 514.475,70').
et_provenance('c150_2022_et_00124','et_ocs_150_2022',paragraphs([124])).
et_provenance_page('c150_2022_et_00124','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00124','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00125','ET 15','15. OBRIGAÇÕES DA CONTRATADA').
clause_of('c150_2022_et_00125','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',125,'15. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_150_2022',125,'15').
et_source_location('et_ocs_150_2022',125,pages([39])).
et_specification('et_ocs_150_2022',125,'core_distribution_network_technical_support','documented_item','15. OBRIGAÇÕES DA CONTRATADA').
et_provenance('c150_2022_et_00125','et_ocs_150_2022',paragraphs([125])).
et_provenance_page('c150_2022_et_00125','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00125','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00126','ET 15.1','15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
clause_of('c150_2022_et_00126','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',126,'15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_source_item('et_ocs_150_2022',126,'15.1').
et_source_location('et_ocs_150_2022',126,pages([39])).
et_specification('et_ocs_150_2022',126,'core_distribution_network_technical_support','documented_item','15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_provenance('c150_2022_et_00126','et_ocs_150_2022',paragraphs([126])).
et_provenance_page('c150_2022_et_00126','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00126','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00127','ET 15.2','15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
clause_of('c150_2022_et_00127','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',127,'15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_source_item('et_ocs_150_2022',127,'15.2').
et_source_location('et_ocs_150_2022',127,pages([39])).
et_specification('et_ocs_150_2022',127,'core_distribution_network_technical_support','documented_item','15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_provenance('c150_2022_et_00127','et_ocs_150_2022',paragraphs([127])).
et_provenance_page('c150_2022_et_00127','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00127','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00128','ET 15.3','15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
clause_of('c150_2022_et_00128','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',128,'15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_source_item('et_ocs_150_2022',128,'15.3').
et_source_location('et_ocs_150_2022',128,pages([39])).
et_specification('et_ocs_150_2022',128,'core_distribution_network_technical_support','documented_item','15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4).').
et_provenance('c150_2022_et_00128','et_ocs_150_2022',paragraphs([128])).
et_provenance_page('c150_2022_et_00128','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00128','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00129','ET 15.4','15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c150_2022_et_00129','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',129,'15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_150_2022',129,'15.4').
et_source_location('et_ocs_150_2022',129,pages([39])).
et_specification('et_ocs_150_2022',129,'core_distribution_network_technical_support','documented_item','15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_provenance('c150_2022_et_00129','et_ocs_150_2022',paragraphs([129])).
et_provenance_page('c150_2022_et_00129','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00129','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00130','ET 15.5','15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c150_2022_et_00130','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',130,'15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_150_2022',130,'15.5').
et_source_location('et_ocs_150_2022',130,pages([39])).
et_specification('et_ocs_150_2022',130,'core_distribution_network_technical_support','documented_item','15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c150_2022_et_00130','et_ocs_150_2022',paragraphs([130])).
et_provenance_page('c150_2022_et_00130','et_ocs_150_2022',pages([39])).
et_clause_scope('c150_2022_et_00130','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00131','ET 15.6','15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c150_2022_et_00131','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',131,'15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_150_2022',131,'15.6').
et_source_location('et_ocs_150_2022',131,pages([40])).
et_specification('et_ocs_150_2022',131,'core_distribution_network_technical_support','documented_item','15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_provenance('c150_2022_et_00131','et_ocs_150_2022',paragraphs([131])).
et_provenance_page('c150_2022_et_00131','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00131','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00132','ET 15.7','15.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c150_2022_et_00132','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',132,'15.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_150_2022',132,'15.7').
et_source_location('et_ocs_150_2022',132,pages([40])).
et_specification('et_ocs_150_2022',132,'core_distribution_network_technical_support','documented_item','15.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_provenance('c150_2022_et_00132','et_ocs_150_2022',paragraphs([132])).
et_provenance_page('c150_2022_et_00132','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00132','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00133','ET 15.8','15.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c150_2022_et_00133','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',133,'15.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_150_2022',133,'15.8').
et_source_location('et_ocs_150_2022',133,pages([40])).
et_specification('et_ocs_150_2022',133,'core_distribution_network_technical_support','documented_item','15.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_provenance('c150_2022_et_00133','et_ocs_150_2022',paragraphs([133])).
et_provenance_page('c150_2022_et_00133','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00133','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00134','ET 15.9','15.9. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c150_2022_et_00134','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',134,'15.9. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_150_2022',134,'15.9').
et_source_location('et_ocs_150_2022',134,pages([40])).
et_specification('et_ocs_150_2022',134,'core_distribution_network_technical_support','documented_item','15.9. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_provenance('c150_2022_et_00134','et_ocs_150_2022',paragraphs([134])).
et_provenance_page('c150_2022_et_00134','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00134','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00135','ET 15.10','15.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4);').
clause_of('c150_2022_et_00135','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',135,'15.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4);').
et_source_item('et_ocs_150_2022',135,'15.10').
et_source_location('et_ocs_150_2022',135,pages([40])).
et_specification('et_ocs_150_2022',135,'core_distribution_network_technical_support','documented_item','15.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 8.4);').
et_provenance('c150_2022_et_00135','et_ocs_150_2022',paragraphs([135])).
et_provenance_page('c150_2022_et_00135','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00135','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00136','ET 15.11','15.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c150_2022_et_00136','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',136,'15.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_150_2022',136,'15.11').
et_source_location('et_ocs_150_2022',136,pages([40])).
et_specification('et_ocs_150_2022',136,'core_distribution_network_technical_support','documented_item','15.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_provenance('c150_2022_et_00136','et_ocs_150_2022',paragraphs([136])).
et_provenance_page('c150_2022_et_00136','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00136','general').
contract_clause('contrato_ocs_150_2022','c150_2022_et_00137','ET 15.12','15.12. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c150_2022_et_00137','contrato_ocs_150_2022').
et_source_paragraph('et_ocs_150_2022',137,'15.12. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_150_2022',137,'15.12').
et_source_location('et_ocs_150_2022',137,pages([40])).
et_specification('et_ocs_150_2022',137,'core_distribution_network_technical_support','documented_item','15.12. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_provenance('c150_2022_et_00137','et_ocs_150_2022',paragraphs([137])).
et_provenance_page('c150_2022_et_00137','et_ocs_150_2022',pages([40])).
et_clause_scope('c150_2022_et_00137','general').
et_document('et_ocs_150_2022','Contrato_OCS_150_2022.pdf','22005e5648e2ba71db015ec365f65a3c58ecbb97267fd0ca15eee576348b9667').
et_document_for_contract('et_ocs_150_2022','contrato_ocs_150_2022').
et_document_pdf_pages('et_ocs_150_2022',[26,27,28,29,30,31,32,33,34,35,36,37,38,39,40]).
et_document_link('et_ocs_150_2022','contrato_ocs_150_2022','c150_2022_main_00004').
annex_document_status('contrato_ocs_150_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_150_2022',2,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 41 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',2,'page_42',[42],'AO BNDES PREGÃO ELETRÔNICO Nº 24/2022 PROPOSTA COMERCIAL Apresentamos nossa proposta para a contratação do serviço de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, conforme abaixo: Valor Mensal A - Serviço de suporte técnico para os equipamentos (hardwares) da solução de Redes de Núcleo e Distribuição, de acordo com as condições R$ 16.463,03 estabelecidas nestas Especificações Técnicas. Valor Mensal B - Serviço de suporte técnico para os softwares da gerenciamento da solução de Redes de Núcleo e Distribuição, de acordo com as condições R$ 685,97 estabelecidas nestas Especificações Técnicas. Valor Mensal Total T1 = (A + B) T1 - Valor Global do Serviço de Suporte Mensal. R$ 17.149,00 Valor Global (T1*30) TF ± Valor Global da Proposta para 30 meses R$ 514.470,00 quinhentos e quatorze mil quatrocentos e Valor Global da Proposta, por extenso: setenta reais').
annex_source_unit('doc_ocs_150_2022',2,'page_43',[43],'O Licitante ZOOM TECNOLOGIA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 514.470,00 (quinhentos e quatorze mil quatrocentos e setenta reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante ZOOM TECNOLOGIA LTDA, informa que a validade da presente proposta é de 60 (sessenta) dias.').
annex_source_unit('doc_ocs_150_2022',2,'page_44',[44],'DADOS DA LICITANTE Razão Social/Nome: ZOOM TECNOLOGIA LTDA. Endereço: Avenida das Águias, Nº 162. Bairro: Pedra Branca. Município: Palhoça. Estado: Santa Catarina ± SC. CEP: 88137-280. CNPJ/CPF/MF: 06.105.781/0001-65. Fone: (48) 3279-0400. Fax: (48) 3279-0400. E-mail (para receber contrato e nota de empenho): licitacao@zoomtecnologia.com.br. Banco: Banco do Brasil. Agência/dígito: 2383-3. Conta/dígito: 19509-X. Representante Legal/Gestor do contrato pela empresa: Guilherme Nunes Silva, Brasileiro, solteiro, administrador ± Diretor de operações, rg nº 5300535 SSP/SC, CPF: 053.852.669-65. Fone: (48) 3279-0400. Fax: (48) 3279-0400. Inscrição Estadual: 254714722. Inscrição Municipal: 8206. Simples Nacional: Não optante. Palhoça, 20 de junho de 2022. ZOOM TECNOLOGIA LTDA. GUILHERME NUNES SILVA').
annex_source_unit('doc_ocs_150_2022',2,'page_45',[45],'ZOOM t&cnologia CPF: 053.852.669-65 www.zoomtecnologia.com.br | (48) 3279-0400 | 08006435890 | contato@zoomtecnologia.com.br Edificio Office Green - 816 - R. da Praga, 241 - Pedra Branca, Palhoga - SC, 88137-086').
annex_document_status('contrato_ocs_150_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_150_2022',3,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria Medidas Alocação do Descrição Consequência do Risco Mitigadoras Risco Período sem cobertura de suporte e atualização de Diligência da Atraso na execução do parte dos serviços da empresa objeto contratual por plataforma, aplicação contratada na Contratada culpa da Contratada. de penalidades e execução contingenciamento contratual. do suporte por equipe interna do BNDES. Risco Período sem Atinente ao cobertura de suporte Fatos retardadores ou Tempo da e atualização de impeditivos da execução Execução parte dos serviços da do Contrato próprios do Planejamento plataforma, aplicação Contratada risco ordinário da empresarial. de penalidades e atividade empresarial ou contingenciamento da execução. do suporte por equipe interna do BNDES. Período sem cobertura de suporte Cumprimento pelo e atualização de BNDES das Atraso na execução do parte dos serviços da atividades objeto contratual por BNDES plataforma e necessárias a culpa do BNDES. contingenciamento regular execução do suporte por equipe contratual. interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem Aumento do custo do Revisão de preço. BNDES. como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 46 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Categoria Medidas Alocação do Descrição Consequência do Risco Mitigadoras Risco Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade Planejamento diminuição do lucro Contratada. empresarial, bem como tributário. da Contratada. por erro da Contratada na avaliação da hipótese de incidência tributária. Risco da Aumento ou Instrumentos Atividade Variação da taxa de diminuição do custo financeiros de Contratada. Empresari câmbio. do produto e/ou do proteção cambial al serviço. (hedge). Possibilidade de período sem cobertura, cobrança Supressão de Descontinuidade de valores indevidos valor de cobrança ao BNDES definitiva total ou parcial ao BNDES Contratada. referente aos do serviço (descontinuidade serviços parcial) e descontinuados. recontratação de serviço. Ressarcimento, Responsabilização do pelo BNDES por Contratado, ou recolhimento indevido retenção de Risco em valor menor ou Débito ou pagamento e Tributário e maior que o crédito tributário compensação Contratada Fiscal (não necessário, ou ainda ou fiscal (não com valores a tributário). de ausência de tributário). este devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Majoração de alíquotas Risco dos tributos incidentes Aumento do valor Reequilíbrio Tributário sobre a prestação dos BNDES. total do contrato. contratual. e Fiscal serviços objeto do contrato. 47 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_document_status('contrato_ocs_150_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_150_2022',4,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ZOOM TECNOLOGIA LTDA., com sede em Avenida das Águias, nº 162, Bairro Pedra Branca, Palhoça, CEP 88.137-280, Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.105.781/0001-65, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 48 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 150/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 150/2022, a observância do presente Termo, adotando todas as 49 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 150/2022. DE ACORDO, Assinado de forma digital por GUILHERME NUNES GUILHERME NUNES SILVA:05385266965 SILVA:05385266965 Dados: 2022.07.01 09:51:27 -03''00'' _______________________________________ RESPONSÁVEL 50 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_document_status('contrato_ocs_150_2022',5,'template_only').
annex_source_unit('doc_ocs_150_2022',5,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 51 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',5,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 150/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 150/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 150/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 52 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
annex_source_unit('doc_ocs_150_2022',5,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 150/2022, e abrangem as informações presentes e futuras. Rio de Janeiro, ____/____/________ DE ACORDO, RESPONSÁVEL 53 Contrato OCS nº 150/2022 Contratante: BNDES Contratado: ZOOM TECNOLOGIA LTDA').
document_unit_parent('c150_2022_norm_0001','c150_2022_main_00004').
contract_provenance('c150_2022_norm_0001','doc_ocs_150_2022',paragraphs([4])).
contract_provenance_page('c150_2022_norm_0001','doc_ocs_150_2022',pages([1])).
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para solução de Redes de Núcleo e de Distribuição, existente no BNDES, do fabricante Huawei, compreendendo as atividades de atualização de software e').
clause_of('c150_2022_norm_0001','contrato_ocs_150_2022').
contract_legal_relation('c150_2022_norm_0001','duty_to_act','c150_2022_provider','perform_contracted_service','none','general').
contract_action_target('c150_2022_norm_0001','perform_contracted_service','core_distribution_network_technical_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c150_2022_lm_0001','duty_to_act').
instance_of('c150_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0001','c150_2022_norm_0001').
legal_moment_bearer('c150_2022_lm_0001','c150_2022_provider').
legal_moment_action('c150_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c150_2022_lm_0001','none').
legal_moment_part_of_agreement('c150_2022_lm_0001','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0001','duty_to_act','c150_2022_provider','perform_contracted_service').
document_unit_parent('c150_2022_norm_0002','c150_2022_main_00142').
contract_provenance('c150_2022_norm_0002','doc_ocs_150_2022',paragraphs([142])).
contract_provenance_page('c150_2022_norm_0002','doc_ocs_150_2022',pages([19])).
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c150_2022_norm_0002','contrato_ocs_150_2022').
contract_legal_relation('c150_2022_norm_0002','right_to_action','c150_2022_customer','audit_contract_execution','none','general').
contract_action_target('c150_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c150_2022_lm_0002','right_to_action').
instance_of('c150_2022_lm_0002','sc_entitlement').
legal_moment_source('c150_2022_lm_0002','c150_2022_norm_0002').
legal_moment_bearer('c150_2022_lm_0002','c150_2022_customer').
legal_moment_action('c150_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c150_2022_lm_0002','none').
legal_moment_part_of_agreement('c150_2022_lm_0002','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0002','right_to_action','c150_2022_customer','audit_contract_execution').
document_unit_parent('c150_2022_norm_0003','c150_2022_main_00115').
contract_provenance('c150_2022_norm_0003','doc_ocs_150_2022',paragraphs([115])).
contract_provenance_page('c150_2022_norm_0003','doc_ocs_150_2022',pages([15])).
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c150_2022_norm_0003','contrato_ocs_150_2022').
contract_legal_relation('c150_2022_norm_0003','duty_to_act','c150_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c150_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c150_2022_lm_0003','duty_to_act').
instance_of('c150_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0003','c150_2022_norm_0003').
legal_moment_bearer('c150_2022_lm_0003','c150_2022_provider').
legal_moment_action('c150_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c150_2022_lm_0003','none').
legal_moment_part_of_agreement('c150_2022_lm_0003','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0003','duty_to_act','c150_2022_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_150_2022',4,'clausula_primeira',[48],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_150_2022',4,'clausula_primeira','c150_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c150_2022_norm_0004','doc_ocs_150_2022',4,'clausula_primeira',[48]).
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 150/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c150_2022_norm_0004','contrato_ocs_150_2022').
annex_legal_relation('c150_2022_norm_0004','duty_to_act','c150_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c150_2022_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c150_2022_lm_0004','duty_to_act').
instance_of('c150_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0004','c150_2022_norm_0004').
legal_moment_bearer('c150_2022_lm_0004','c150_2022_provider').
legal_moment_action('c150_2022_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c150_2022_lm_0004','none').
legal_moment_part_of_agreement('c150_2022_lm_0004','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0004','duty_to_act','c150_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c150_2022_norm_0005','c150_2022_et_00041').
et_provenance('c150_2022_norm_0005','et_ocs_150_2022',paragraphs([41])).
et_provenance_page('c150_2022_norm_0005','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_norm_0005','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0005','ET 7.2','7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8.').
clause_of('c150_2022_norm_0005','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0005','duty_to_act','c150_2022_provider','provide_technical_support','none','general').
et_action_target('c150_2022_norm_0005','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c150_2022_lm_0005','duty_to_act').
instance_of('c150_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0005','c150_2022_norm_0005').
legal_moment_bearer('c150_2022_lm_0005','c150_2022_provider').
legal_moment_action('c150_2022_lm_0005','provide_technical_support').
legal_moment_condition('c150_2022_lm_0005','none').
legal_moment_part_of_agreement('c150_2022_lm_0005','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0005','duty_to_act','c150_2022_provider','provide_technical_support').
document_unit_parent('c150_2022_norm_0006','c150_2022_et_00041').
et_provenance('c150_2022_norm_0006','et_ocs_150_2022',paragraphs([41])).
et_provenance_page('c150_2022_norm_0006','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_norm_0006','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0006','ET 7.2','7.2. O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado pelos técnicos da CONTRATADA, nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com os níveis de serviços descritos no item 8.').
clause_of('c150_2022_norm_0006','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0006','duty_to_act','c150_2022_provider','perform_on_site_service','none','general').
et_action_target('c150_2022_norm_0006','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c150_2022_lm_0006','duty_to_act').
instance_of('c150_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0006','c150_2022_norm_0006').
legal_moment_bearer('c150_2022_lm_0006','c150_2022_provider').
legal_moment_action('c150_2022_lm_0006','perform_on_site_service').
legal_moment_condition('c150_2022_lm_0006','none').
legal_moment_part_of_agreement('c150_2022_lm_0006','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0006','duty_to_act','c150_2022_provider','perform_on_site_service').
document_unit_parent('c150_2022_norm_0007','c150_2022_et_00042').
et_provenance('c150_2022_norm_0007','et_ocs_150_2022',paragraphs([42])).
et_provenance_page('c150_2022_norm_0007','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_norm_0007','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0007','ET 7.2.1','7.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c150_2022_norm_0007','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0007','permission_to_act','c150_2022_provider','provide_remote_support','subject_to_customer_approval','general').
et_action_target('c150_2022_norm_0007','provide_remote_support','customer_network_solution').
action_type('provide_remote_support').
action_label('provide_remote_support','provide remote support').
instance_of('c150_2022_lm_0007','permission_to_act').
instance_of('c150_2022_lm_0007','hsp_entitlement').
legal_moment_source('c150_2022_lm_0007','c150_2022_norm_0007').
legal_moment_bearer('c150_2022_lm_0007','c150_2022_provider').
legal_moment_action('c150_2022_lm_0007','provide_remote_support').
legal_moment_condition('c150_2022_lm_0007','subject_to_customer_approval').
legal_moment_part_of_agreement('c150_2022_lm_0007','contrato_ocs_150_2022').
document_unit_parent('c150_2022_norm_0008','c150_2022_et_00048').
et_provenance('c150_2022_norm_0008','et_ocs_150_2022',paragraphs([48])).
et_provenance_page('c150_2022_norm_0008','et_ocs_150_2022',pages([30])).
et_clause_scope('c150_2022_norm_0008','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0008','ET 7.7.1','7.7.1. Resolução de problemas de operação, que resultem em indisponibilidade dos serviços no ambiente de produção. Tal atividade será considerada como um chamado de prioridade Alta, com tempo de resolução definido conforme tabela do item').
clause_of('c150_2022_norm_0008','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0008','duty_to_act','c150_2022_provider','resolve_production_network_unavailability','if_operational_problem','general').
et_action_target('c150_2022_norm_0008','resolve_production_network_unavailability','customer_production_network').
action_type('resolve_production_network_unavailability').
action_label('resolve_production_network_unavailability','resolve production network unavailability').
instance_of('c150_2022_lm_0008','duty_to_act').
instance_of('c150_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0008','c150_2022_norm_0008').
legal_moment_bearer('c150_2022_lm_0008','c150_2022_provider').
legal_moment_action('c150_2022_lm_0008','resolve_production_network_unavailability').
legal_moment_condition('c150_2022_lm_0008','if_operational_problem').
legal_moment_part_of_agreement('c150_2022_lm_0008','contrato_ocs_150_2022').
document_unit_parent('c150_2022_norm_0009','c150_2022_et_00052').
et_provenance('c150_2022_norm_0009','et_ocs_150_2022',paragraphs([52])).
et_provenance_page('c150_2022_norm_0009','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_norm_0009','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0009','ET 7.7.3','7.7.3. Configuração de funcionalidades dos componentes da solução e reconfiguração da solução para otimização de desempenho e mitigação de riscos ao seu funcionamento. Tal atividade será considerada como um chamado de prioridade Média, com tempo de resolução definido conforme tabela do item 8.5.').
clause_of('c150_2022_norm_0009','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0009','duty_to_act','c150_2022_provider','reconfigure_network_components_for_performance','none','general').
et_action_target('c150_2022_norm_0009','reconfigure_network_components_for_performance','customer_network_solution').
action_type('reconfigure_network_components_for_performance').
action_label('reconfigure_network_components_for_performance','reconfigure network components for performance').
instance_of('c150_2022_lm_0009','duty_to_act').
instance_of('c150_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0009','c150_2022_norm_0009').
legal_moment_bearer('c150_2022_lm_0009','c150_2022_provider').
legal_moment_action('c150_2022_lm_0009','reconfigure_network_components_for_performance').
legal_moment_condition('c150_2022_lm_0009','none').
legal_moment_part_of_agreement('c150_2022_lm_0009','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0009','duty_to_act','c150_2022_provider','reconfigure_network_components_for_performance').
document_unit_parent('c150_2022_norm_0010','c150_2022_et_00054').
et_provenance('c150_2022_norm_0010','et_ocs_150_2022',paragraphs([54])).
et_provenance_page('c150_2022_norm_0010','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_norm_0010','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0010','ET 7.7.5','7.7.5. Fornecimento das licenças e execução da instalação ou atualização de novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. Tal atividade será classificada, pelo BNDES, conforme critérios estabelecidos na tabela do item 8.4 e terá prazo para resolução estipulados na tabela do item 8.5.').
clause_of('c150_2022_norm_0010','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0010','duty_to_act','c150_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c150_2022_norm_0010','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c150_2022_lm_0010','duty_to_act').
instance_of('c150_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0010','c150_2022_norm_0010').
legal_moment_bearer('c150_2022_lm_0010','c150_2022_provider').
legal_moment_action('c150_2022_lm_0010','provide_software_updates_and_support').
legal_moment_condition('c150_2022_lm_0010','none').
legal_moment_part_of_agreement('c150_2022_lm_0010','contrato_ocs_150_2022').
legal_relation_instance('c150_2022_norm_0010','duty_to_act','c150_2022_provider','provide_software_updates_and_support').
document_unit_parent('c150_2022_norm_0011','c150_2022_et_00057').
et_provenance('c150_2022_norm_0011','et_ocs_150_2022',paragraphs([57])).
et_provenance_page('c150_2022_norm_0011','et_ocs_150_2022',pages([31])).
et_clause_scope('c150_2022_norm_0011','general').
contract_clause('contrato_ocs_150_2022','c150_2022_norm_0011','ET 7.7.7','7.7.7. Para a resolução de problemas nos equipamentos físicos, caso o reparo não seja possível, os componentes defeituosos deverão ser substituídos;').
clause_of('c150_2022_norm_0011','contrato_ocs_150_2022').
et_legal_relation('c150_2022_norm_0011','duty_to_act','c150_2022_provider','replace_defective_network_components','if_repair_not_possible','general').
et_action_target('c150_2022_norm_0011','replace_defective_network_components','customer_network_equipment').
action_type('replace_defective_network_components').
action_label('replace_defective_network_components','replace defective network components').
instance_of('c150_2022_lm_0011','duty_to_act').
instance_of('c150_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c150_2022_lm_0011','c150_2022_norm_0011').
legal_moment_bearer('c150_2022_lm_0011','c150_2022_provider').
legal_moment_action('c150_2022_lm_0011','replace_defective_network_components').
legal_moment_condition('c150_2022_lm_0011','if_repair_not_possible').
legal_moment_part_of_agreement('c150_2022_lm_0011','contrato_ocs_150_2022').
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Diligência da empresa contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_150_2022_001','doc_ocs_150_2022',46,107).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_150_2022_002','doc_ocs_150_2022',46,108).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma e contingenciamento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_150_2022_003','doc_ocs_150_2022',46,118).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do serviço.','Revisão de preço.','BNDES.').
contract_risk_allocation_source('risk_150_2022_004','doc_ocs_150_2022',46,128).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('risk_150_2022_005','doc_ocs_150_2022',47,107).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_006','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('risk_150_2022_006','doc_ocs_150_2022',47,108).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_007','Risco da Atividade Empresarial','Descontinuidade definitiva total ou parcial do serviço','Possibilidade de período sem cobertura, cobrança de valores indevidos ao BNDES (descontinuidade parcial) e recontratação de serviço.','Supressão de valor de cobrança ao BNDES referente aos serviços descontinuados.','Contratada.').
contract_risk_allocation_source('risk_150_2022_007','doc_ocs_150_2022',47,114).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_008','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_150_2022_008','doc_ocs_150_2022',47,115).
contract_risk_allocation('contrato_ocs_150_2022','risk_150_2022_009','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('risk_150_2022_009','doc_ocs_150_2022',47,121).
