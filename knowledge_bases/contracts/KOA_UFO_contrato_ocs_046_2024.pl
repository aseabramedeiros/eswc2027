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

% === ABox: OCS 046/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_046_2024','Contrato_OCS_046_2024.pdf','7c819a50ce281e73dc11c5eea10b26a85d2c9e87c17c86fd6a4bdd253d4ca3b4',73).
fkm_document_for_contract('doc_ocs_046_2024','contrato_ocs_046_2024').
source_page('doc_ocs_046_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 046/2024 CONTRATO SAP Nº 4400005793 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SENSEDIA S.A., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SENSEDIA S.A., com sede na Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 08.583.723/0001-72, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2023 - BNDES, autorizado em 12/12/2023, por intermédio da IP ATI/DEGAT nº 013/2023, de 08/12/2023, conforme previsão orçamentária sob rubricas n° 3101700020, 3101700040 e 3101700021, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. 1 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 988.768,98 (novecentos e oitenta e oito mil, setecentos e sessenta e oito reais e noventa e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista no Termo de Referência, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; 4 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 5 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações 6 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. 7 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 49.438,44 (quarenta e nove mil, quatrocentos e trinta e oito reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de 8 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. 9 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; 10 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato. 11 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 12 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 13 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, assim que solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; 14 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da 15 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). 16 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador de equipe de aplicações da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de Gerente da ATI/DEGAT/GPLAT; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 17 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 18 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: 19 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável 20 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal 21 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ SENSEDIA S.A. Testemunhas: _________________________________ _________________________________ 22 Contrato OCS nº 046/2024 Contratante: BNDES Contratado: SENSEDIA S.A.').
source_page('doc_ocs_046_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 23').
source_page('doc_ocs_046_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Este documento descreve as especificações técnicas para contratação de uma solução em nuvem para gerenciamento de APIs1, no modelo SaaS, do serviço de implantação e integração com o ambiente tecnológico do BNDES e do serviço complementar de sus- tentação, suporte técnico, monitoração e service desk da solução, com objetivo de via- bilizar a exposição das APIs do BNDES, de forma segura e com todos os devidos con- troles, a fim de permitir a instituição: 1.1.1. Integrar-se ao ecossistema Open Finance Brasil, no perfil de “transmissor de dados”, implementando todas as especificações e requisitos mandatórios e regulatórios de- terminados pela Governança do ecossistema e/ou pelo Banco Central do Brasil – na sua definição corrente e em suas eventuais atualizações futuras – e propiciando a exposição de dados abertos do BNDES e de dados cadastrais e transacionais de seus clientes; realizar a gestão de consentimentos; oferecer a geração de relatórios obrigatórios e opcionais; e disponibilizar métricas e auditoria da utilização dessas APIs; 1.1.2. Disponibilizar externamente APIs de negócio conforme as necessidades do BNDES, descritas por este documento. 1.2. Pela natureza do serviço, as atividades de planejamento, proposição e gerenciamento de toda a infraestrutura; configurações e ajustes de performance da solução; criação e gestão de novas instâncias; atualizações evolutivas e correções de segurança; gestão de configuração e mudança; monitoramento constante da solução e de todos os seus componentes; recebimento de requisições, informes de incidentes da solução e dúvidas de usuários terceiros, via uma estrutura de service desk, assim como todas as demais atividades que envolvem o pleno funcionamento da solução contratada estão compre- endidas no fornecimento do próprio serviço. 1.3. O objeto desse contrato será composto por três serviços, a saber: 1 Interface de Programação de Aplicações (do inglês Application Programming Interface, abreviado API) é um conjunto de serviços/funções que foram implementadas em um programa de computador que são disponibilizados para que outros programas/aplicativos possam utiliza-los diretamente de forma simplificada; sem envolver-se em detalhes da implementação do programa de computador principal. Elaborado por: Revisado por: 24 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 1.3.1. Serviço em Nuvem de Gerenciamento de APIs, que suporte a participação do BNDES no ecossistema Open Finance Brasil, respeitando todas as exigências regu- latórias aplicáveis, assim como permita a exposição e gestão das APIs de negócio do BNDES, utilizando as melhores práticas de segurança e padrões de mercado; 1.3.2. Serviço de Implantação e Integração com o ambiente tecnológico do BNDES; 1.3.3. Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk da solução, disponível por telefone, web e e-mail, incluindo para atendi- mento aos chamados abertos pelo service desk do Open Finance Brasil. 1.4. A solução deverá também atender aos seguintes requisitos não funcionais: 1.4.1. Segurança: Utilização das melhores práticas de mercado na garantia da segurança da solução, dos dados dos clientes e do BNDES para exposição das APIs, com so- luções de autenticação e autorização compatíveis, e que implemente todos os requi- sitos de segurança exigidos pelo Open Finance Brasil, para as respectivas APIs; 1.4.2. Performance: As APIs intermediadas pela solução ou implementadas pela CON- TRATADA (Item 3.1.13) deverão apresentar um tempo de resposta e overhead2 mí- nimos no tratamento das requisições iniciadas pelos usuários do serviço; e deverão ser monitoradas e otimizadas pela CONTRATADA; 1.4.3. Escalabilidade: Capacidade de gerenciar picos e aumentos de utilização sem ne- cessidade de intervenção manual; 1.4.4. Visibilidade: As APIs devem estar disponíveis em um ambiente de “Loja de APIs” que informe sua definição, formas de uso, entre outros, de forma amigável e bem documentada. Deverá ser possível definir APIs com visibilidade restrita por usuários, conforme papéis de negócio; 1.4.5. Governança: Gerenciamento das APIs com controle de versão, do ciclo de vida, das autorizações de uso, workflow de aprovações, promoção entre ambientes; definição de políticas de acesso e limitação da quantidade de requisições repassadas para os servidores internos do BNDES a cada determinado período de tempo por critérios como origem e informações nas requisições (rate limiting e throttling); 1.4.6. Integrações: Permitir delegação de autenticação para provedor de identidades do BNDES, possuir ferramentas de transformação de payload, de interceptação e pos- sibilidade de integração com legados; oferecer, via API, a possibilidade de automa- ção das atividades de criação, publicação, edição e consulta de informações das APIs e de uso. 2 Nesse contexto, nos referimos a “overhead” como o tempo adicional gasto pela solução contratada para tratamento das requisições às APIs recebidas, desconsiderando o tempo de processamento utilizado pelas aplicações do BNDES. Elaborado por: Revisado por: 25 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 2. CONSIDERAÇÕES GERAIS 2.1. As especificações descritas neste documento representam os requisitos técnicos para a contratação de uma solução em nuvem, no modelo SaaS, que será responsável pelo gerenciamento das APIs do BNDES, realizando os devidos controles de acesso, de se- gurança e de fluxo de requisições a elas. 2.2. A solução contratada deverá suportar a exposição de todas as APIs obrigatórias para a participação do BNDES no ecossistema Open Finance Brasil, conforme as definições e especificações determinadas pela Governança do ecossistema e pelo Banco Central do Brasil, mantendo-se aderente a todas as suas eventuais futuras atualizações que pos- sam ocorrer durante a vigência do Contrato. A solução deverá, também, permitir que o BNDES exponha suas APIs de negócio com todos os devidos controles e segurança, conforme especificado no Item 3. 2.3. A CONTRATADA deverá oferecer o serviço de recebimento, gestão, atendimento aos chamados e correção de incidentes reportados por clientes finais ou por outras institui- ções, para as APIs de negócio. Além disso, deverá se integrar com o service desk do diretório do Open Finance Brasil, para recebimento, atendimento e correção dos cha- mados relacionados a esse ecossistema, seguindo a todas as especificações determi- nadas pela governança. 2.4. A CONTRATADA deverá apoiar o BNDES na geração de relatórios, obrigatórios e op- cionais, e na obtenção de quaisquer informações requisitadas pela Governança do ecossistema e pelo Banco Central do Brasil que envolva a solução contratada. 2.5. Deverão estar inclusos no valor total do Contrato e nos pagamentos feitos pelo BNDES à CONTRATADA, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do Contrato. 2.6. Todos os custos de mão de obra, tributos e serviços necessários para execução do Contrato serão de responsabilidade da CONTRATADA. 2.7. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do Contrato. 2.8. O BNDES poderá, a qualquer momento, realizar diligências complementares para a ve- rificação das informações enviadas pela CONTRATADA assim como para comprova- ção que a solução contratada atende a todos os requisitos técnicos descritos por este documento. Elaborado por: Revisado por: 26 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 2.9. A CONTRATADA deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES, solucionar eventuais dúvidas sobre os relatórios mensais (conforme Item 4.3.3) e fazer a priorização do atendimento junto ao fabricante, caso houver. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Bra- sil. 2.10. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, com a finalidade de tratar questões referentes ao Contrato. 3. DESCRIÇÃO DO OBJETO 3.1. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs 3.1.1. A CONTRATADA deverá oferecer uma solução em nuvem, no modelo Software as a Service (SaaS), para gerenciamento das APIs do BNDES, tanto as de negócio quanto as do Open Finance Brasil. 3.1.2. Deverá ser disponibilizado para o BNDES três instâncias da solução (também refe- renciado por este documento como “ambientes”) distintas e isoladas entre si, porém idênticas do ponto de vista de funcionalidades e modo de uso. Uma delas será utili- zada como produção, onde requisições e dados reais dos clientes do BNDES serão trafegados; as duas demais serão para desenvolvimento e homologação das APIs. 3.1.3. A CONTRATADA poderá oferecer como solução uma plataforma única, por ambi- ente, que irá receber e tratar as requisições tanto às APIs de negócio quanto às do Open Finance Brasil, ou poderá oferecer instâncias separadas (com URLs distintas, por exemplo) para cada um desse subconjunto de APIs. 3.1.3.1. No caso do uso de instâncias separadas, a forma de uso (tanto manual, via nave- gação por browsers, ou através do uso das APIs administrativas, para realização de integrações, pelo BNDES) deverá ser idêntica, a fim de minimizar os custos administrativos e de uso pela equipe técnica e pelos clientes do BNDES. 3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021. 3.1.5. A solução deverá oferecer, minimamente: 3.1.5.1. Portal do Desenvolvedor: Local onde clientes do BNDES poderão se cadastrar, criar e configurar suas aplicações, buscar e visualizar a documentação das APIs disponíveis, assim como se inscrever ou solicitar seu uso; Elaborado por: Revisado por: 27 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.5.2. Portal de Administração: Local onde os técnicos do BNDES, com perfil de “ad- ministrador da solução”, poderão visualizar e realizar configurações globais da plataforma assim como definir as políticas de uso das APIs; 3.1.5.3. Portal de Publicação: Local onde os técnicos do BNDES, com o perfil de “desen- volvedor de APIs”, poderão criar e editar as APIs, assim como visualizar e realizar a gestão do ciclo de vida das APIs. Deverá existir (ou ser possível definir) um perfil que conceda apenas leitura dessas informações para grupos de usuários. A solu- ção deverá ser compatível com as especificações OpenAPI 2.0 e 3.0; 3.1.5.4. Portal de Análise de Dados: Local onde os técnicos do BNDES, com o perfil de “análise de dados”, poderão visualizar o uso das APIs com a granularidade defi- nida neste documento; 3.1.5.5. Gateway de APIs: Componente que será responsável por receber as requisições às APIs e aplicar todos os devidos controles de acesso, segurança e fluxo. Gate- way deverá suportar o “enriquecimento” de informação nas requisições intermedi- adas como, por exemplo, adição cabeçalhos HTTP com identificadores para ras- treamento distribuído (“distributed tracing”) e permitir adicionar controles extras para inicialização de requisições (por exemplo, exigência de certificado de cli- ente/mTLS, limitação de IP ou faixa de IPs de origem, etc.); 3.1.5.6. Gerenciamento do ciclo de vida das APIs: Gestão das APIs, pelos perfis ade- quados, desde o seu design, testes, publicação e eventual descontinuação. Po- dendo permitir versões distintas das APIs serem expostas em paralelo; 3.1.5.7. Definição de Políticas de Controle de Fluxo de Acesso (Rate Limiting e Throt- tling): A solução deverá permitir a definição de políticas de controle de fluxo de acesso às APIs ou endpoints (por exemplo, os de obtenção de tokens de acesso), assim como definir controles globais. Deverá ser permitido definir quantidade má- xima de requisições em um determinado período (segundos, minutos, horas e dias), por IP ou range de IPs de origem, por aplicação (service provider), atributos de JWT ou cabeçalhos HTTP. Deverá ser permitido a criação de regras com a combinação das anteriormente descritas; 3.1.5.8. Administração por APIs: Deverá ser possível a gestão (criação, edição, listagem e remoção) das APIs, das políticas de controle de fluxo de acesso e da solução em geral por APIs administrativas, protegidas por perfis adequados de acesso. Todas as atividades de gestão, oferecidas pela interface gráfica web da solução, deverão ser possíveis de serem realizadas por APIs administrativas, para que seja viável a construção de integrações e automações pelo BNDES; Elaborado por: Revisado por: 28 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.5.9. Integração com o Provedor de Identidades do BNDES: A solução deverá se integrar com provedor de identidades dos BNDES, onde todos os usuários inter- nos e externos da solução contratada realizarão a autenticação e, opcionalmente, autorização, com os devidos limites de acesso e conforme perfis pré-definidos e especificações detalhadas no Item 3.1.30. A solução deverá suportar, também, o direcionamento de novos usuários para seu cadastro e edição de perfil no prove- dor de identidades e/ou em aplicação do BNDES dedicada a gestão das informa- ções desses usuários. A CONTRATADA deverá realizar as customizações neces- sárias na solução contratada para a completa execução desses fluxos com su- cesso; 3.1.5.10. Fluxo de Aprovação para Pedidos de Uso: A solução deverá permitir a definição de fluxos de aprovação para pedidos de criação de aplicações (service providers) e subscrição de APIs, solicitados por usuários externos do BNDES. A autorização, ou não, desses pedidos será realizada por usuários do BNDES com perfil de “apro- vador”, via interface gráfica web da solução; 3.1.5.11. Registro de Eventos: Todos os eventos relevantes ocorridos na plataforma de- vem ser registrados e associados ao seu dia e horário – com o registro de time- zone, no fuso Universal Time Coordinated (UTC) e sincronizado com fontes con- fiáveis de tempo – assim como indicar o usuário que o produziu, além de outras informações adicionais pertinentes. Deverá ser possível o acesso a esses regis- tros de eventos, por parte do BNDES, via APIs administrativas e via interface grá- fica web, com os devidos controles de segurança. Abaixo segue a lista mínima de eventos que devem ser registrados: • Requisições recebidas às APIs (inclusive às administrativas da solução) e aos endpoints de geração e gestão de tokens de acesso, com informação de código HTTP de retorno, tempo de resposta (diferenciando o tempo de tratamento pelo gateway e pelo backend do BNDES), IP de origem e infor- mações para rastreio de transações (por exemplo, x-fapi-interac- tion-id); • Criação, edição e remoção de APIs; • Criação, edição e remoção de aplicações (service providers); • Criação, edição e remoção de políticas de controle de fluxo de acesso; • Subscrição e remoção de subscrição das aplicações às APIs; • Aprovação de criação de aplicações ou subscrição de APIs; • Alterações nas configurações da plataforma; • Eventos de autenticação (com sucesso ou falha) no acesso à plataforma, caso haja usuários locais controlados pela CONTRATADA. Elaborado por: Revisado por: 29 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.5.12. Integração com o backend do BNDES: O gateway da solução deverá se integrar com o backend do BNDES, onde estarão implementadas as APIs, por VPNs IPSec ou autenticação mútua (mTLS) com uso de protocolo TLS 1.2 (ou superior). Para essa integração, a CONTRATADA deverá informar um conjunto de IPs origem da solução que serão configurados como permitidos a realizar requisições ao bac- kend do BNDES. 3.1.5.13. Protocolos de Mercado: A solução deverá ser compatível com os principais pro- tocolos de mercado3 reconhecidos e abertos para autenticação e autorização, in- tegração, definição e uso seguro das APIs (em especial, as financeiras), nas ver- sões mais recentes e sem vulnerabilidades conhecidas. Podemos citar: OAuth 2.0, OpenID Connect, FAPI Advanced Profile, SAML, REST, SOAP, JWT e relaciona- dos (JWE, JWKS, JWK, JWKS, etc.), JSON, XML, TLS/SSL, mutual-TLS Client Authentication e Certificate-Bound Access Tokens, OpenAPI, entre outros; além dos exigidos pelo Open Finance Brasil. 3.1.6. Todos os eventos gerados e registrados pela solução devem ser retidos por, pelo menos, 180 dias e serão extraídos pelo BNDES via APIs administrativas. A solução deverá oferecer um mecanismo eficiente para essa extração. Seja via API REST (polling) ou via filas/notificações. Não haverá limites a quantidade de registros que poderão ser armazenados, consultados ou transmitidos nesse período. 3.1.6.1. Todos os custos relacionados a essa transferência de dados devem estar inclusos no Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk e não haverá cobrança adicional. 3.1.7. A solução deverá oferecer uma API administrativa para consulta da quantidade men- sal de requisições tratadas no período, discriminando o tipo da API (Open Finance ou de negócio), a fim de permitir que o BNDES realize a monitoração automatizada de seu uso, conforme os limites definidos pelo Item 4.2.3. 3.1.8. A solução deve possuir documentação online atualizada e completa, incluindo as ins- truções de uso para as APIs administrativas. 3.1.9. Todos os endereços eletrônicos públicos que dão acesso à solução devem estar dis- poníveis por meio de URLs no domínio “bndes.gov.br” ou outro definido pelo BNDES. 3.1.9.1. Todos os subdomínios serão definidos pelo BNDES; 3.1.9.2. O servidor de DNS (Domain Name System) do BNDES incluirá os registros CNAME (Canonical Name) necessários para apontar para os endereços públicos da solução; 3.1.9.3. Os certificados necessários para os endereços públicos serão fornecidos pelo BNDES e deverão ser mantidos em segurança, conforme especificado no Item 3.1.37. 3 Serão consideradas como referência as especificações abertas (RFCs) definidas pela IETF (Internet Engineering Task Force: https://datatracker.ietf.org/) relacionadas ao objeto deste contrato. Elaborado por: Revisado por: 30 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.10. A solução deve permitir a personalização das suas interfaces gráficas web, de forma a permitir a sua conformidade com a identidade visual do BNDES. O GERENCIAMENTO DAS APIs OPEN FINANCE BRASIL 3.1.11. A solução contratada, além dos requisitos gerais para um gerenciador de APIs, de- verá implementar todas as especificações técnicas, funcionais e não funcionais es- tabelecidos pelo Open Finance Brasil4, no perfil “transmissor de dados”, assim como todas as eventuais atualizações futuras que venham a ocorrer durante a vigência do Contrato, dentro dos prazos de entrega estipulados pela governança e pelo regula- dor. 3.1.12. Para as APIs de dados abertos e transacionais, a solução deverá atuar apenas como um intermediário, aplicando todas as políticas de segurança e eventuais transforma- ções de dados ou “enriquecimento” de informações nas requisições (como, por exemplo, adição de cabeçalho HTTP para identificação de transação). 3.1.12.1. A implementação funcional dessas APIs será de responsabilidade do BNDES. 3.1.13. A solução deverá implementar completamente as APIs de Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM), Consentimentos, de Relatórios e Métricas e APIs comuns (Discovery), assim como qualquer eventual API que não seja relativa a dados de negócio sob posse do BNDES e que venha a ser exigido pela governança do Open Finance Brasil durante a vigência do Contrato. 3.1.14. A solução deverá oferecer APIs que disponibilizem as informações de uso da solução contratada de maneira a permitir que o BNDES consiga construir automações e inte- grações para atendimento das exigências do BACEN ou governança do Open Fi- nance Brasil, como, por exemplo, para a Plataforma de Coleta de Métrica (PCM). 3.1.15. A solução deve permitir e implementar a convivência de versões das APIs, durante os períodos mínimos e máximos exigido pela governança do Open Finance Brasil. 3.1.16. Devido às características de negócio, na corrente data, o BNDES necessita oferecer apenas um conjunto restrito das APIs do Open Finance Brasil, a saber: • Consentimentos; • Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM); • Dados Cadastrais (apenas para pessoa jurídica); • Operações de Crédito – Financiamento; • Resources; • Admins; 4 Ver https://openfinancebrasil.atlassian.net/wiki/spaces/OF/overview Elaborado por: Revisado por: 31 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 • Comuns (Discovery); • Canais de Atendimentos; • Produtos e Serviços. 3.1.16.1. Embora, no momento da publicação deste Edital, o conjunto de APIs obrigatórias para BNDES seja reduzido em relação ao conjunto total de APIs da especificação Open Finance a solução contratada deverá suportar a adição e configuração de qualquer nova API, seja por motivação regulatória ou seja por alteração de negó- cio do BNDES. 3.1.17. Os consentimentos criados pelos usuários finais deverão ser persistidos de maneira segura pela solução e deverá ser possível consulta a esses dados pelo BNDES, com o devido controle de autorização, via APIs administrativas. 3.1.18. O Fluxo de Consentimento deverá prever a integração com uma aplicação desenvol- vida e executada nos servidores do BNDES, que receberá as informações necessá- rias para realizar a autenticação do usuário final, validando suas credenciais e even- tuais informações adicionais exigidas pelo BNDES (por exemplo, CNPJ), e reenviará à solução contratada a resposta desse fluxo (sucesso ou falha). 3.1.18.1. Nessa integração deverá ser trafegado o menor conjunto possível de informações do usuário final necessário para a autenticação; 3.1.18.2. A solução deverá suportar o tratamento de diferentes casos de erro de autentica- ção, de forma a serem retornadas mensagens adequadas aos usuários finais. 3.1.19. A solução deverá armazenar e disponibilizar através de APIs administrativas ou via interface web, de maneira consolidada e de fácil obtenção, todas as informações ne- cessárias para geração dos relatórios regulatórios, exigidos pela Governança do Open Finance Brasil e pelo Banco Central. ASPECTOS DE SEGURANÇA 3.1.20. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilização das informações do BNDES manejadas no âm- bito da prestação dos serviços contratados. 3.1.20.1. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados para prestação dos serviços contratados a fim de evitar acessos indevidos ou impacto à disponibilidade por ação de outros cli- entes da CONTRATADA. 3.1.21. A CONTRATADA deverá possuir e seguir protocolos e normas de segurança da in- formação, segurança cibernética e proteção à privacidade, que acompanhem desde o desenho e desenvolvimento dos componentes que constituem a solução até sua execução em produção, para evitar incidentes de segurança e a interrupção na pres- tação dos serviços previstos por esta especificação. Elaborado por: Revisado por: 32 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.22. A CONTRATADA deverá possuir e seguir processo(s) de gestão de mudança, so- bretudo no tocante à implantação, atualização e manutenção dos recursos utilizados para prestação dos serviços contratados, a fim de evitar impacto à disponibilidade desses serviços. 3.1.23. A CONTRATADA deverá possuir e seguir metodologia de gestão de riscos, elabo- rada em conformidade com as melhores práticas e com a legislação. 3.1.24. A CONTRATADA deverá garantir que existam registro de auditoria para todos os acessos realizados a infraestrutura que suporta a solução, a fim de garantir o pro- cesso de tratamento de incidentes de segurança. 3.1.25. A CONTRATADA deverá executar periodicamente varreduras automatizadas de vul- nerabilidades de segurança e aplicação de correções de segurança nos componen- tes da solução. 3.1.26. A CONTRATADA deverá implementar mecanismos automáticos para proteção, de- tecção e tratamento de vazamento de dados que estiverem sob sua custódia. 3.1.27. A solução deverá estar protegida por protocolos, monitoração e mecanismos auto- máticos e/ou manuais (providos pela equipe técnica da CONTRATADA) para defesa contra ataques de negação de serviços (DoS ou DDoS). 3.1.28. A solução deverá possuir mecanismos de proteção de perímetro (ex.: firewalls, IPS/IDS, etc) e de deteção, prevenção e proteção de ataques na camada de aplica- ções (ex.: Web Application Firewall – WAF). 3.1.29. Quaisquer incidentes de segurança, incluídos, mas não limitados, aos ataques ciber- néticos e/ou invasões de qualquer natureza no ambiente onde se encontram hospe- dados informações e dados do BNDES, deverão ser imediatamente comunicados pela CONTRATADA, mesmo que se trate de meros indícios. 3.1.30. A solução deverá se integrar com o provedor de identidades do BNDES, suportando Single Sign-On dos usuários via protocolos de mercado (OpenID Connect/OAuth2 e/ou SAML2). 3.1.30.1. A autenticação de todos os usuários administrativos da solução, assim como dos clientes internos e externos do BNDES, deverá ser realizada através do provedor de identidades do BNDES; 3.1.30.2. A solução contratada deverá refletir a exclusão de usuários e bloqueio de creden- ciais realizados no provedor de identidades do BNDES; Elaborado por: Revisado por: 33 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.30.3. A autorização e designação de perfis aos usuários da solução deverá ser, prefe- rencialmente, realizada pelo provedor de identidades do BNDES, através do uso de roles e grupos de usuários. Caso a solução contratada não suporte a gestão de acessos pelo provedor de identidades do BNDES, essa funcionalidade deverá ser oferecida por APIs administrativas da solução contratada – para que seja pos- sível a construção de automações – e por interface gráfica web. Essa gestão de perfis deverá ser restrita a apenas funcionários e usuários de serviço do BNDES previamente designados, sendo garantido pela solução que todos os acessos se- rão registrados em logs de auditoria; 3.1.30.4. Caso a autorização seja realizada pela solução contratada, ela deverá oferecer mecanismos para revogação de acessos e permitir extrair de forma estruturada e automatizada a lista de usuários com acesso; 3.1.30.5. A solução deverá permitir o cadastro de novos usuários, que será realizado atra- vés do seu redirecionamento para o provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES, onde serão armazenadas suas informações pessoais/corporativas e de autenticação; 3.1.30.6. A interface gráfica web da solução contratada deverá oferecer ao usuário opções de acesso, via links de redirecionamento e de maneira fácil e intuitiva, às telas de edição de seu perfil no provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES; 3.1.30.7. Qualquer customização necessária na solução para que os fluxos de cadastro e edição de perfil sejam realizados completamente e com sucesso deverá ser im- plementado pela CONTRATADA, e sem custos adicionais para o BNDES; 3.1.30.8. A CONTRATADA deverá armazenar o menor conjunto de informações dos usuá- rios internos e externos do BNDES para o funcionamento da solução; 3.1.30.9. Caso a solução necessite de um usuário administrativo, de posse da CONTRA- TADA, esse usuário deverá ser autenticado por MFA (Multiple Factor Authentica- tion) e acessos com esse usuário deverão ser registrados nos eventos de audito- ria, conforme especificado no Item 3.1.5.11; 3.1.30.10. Para o Fluxo de Consentimentos, no escopo do Open Finance Brasil, a autentica- ção do cliente do BNDES será realizada por uma aplicação construída pelo BNDES, conforme Item 3.1.18. A CONTRATADA deverá apresentar os requisitos para essa integração para que o BNDES possa realizar os ajustes necessários, conforme Item 3.2.2. 3.1.31. A solução contratada deverá suportar aplicar o perfil de segurança FAPI 1.0 Advan- ced5 às APIs que necessitarem de tal nível de controle. 3.1.32. A solução contratada deverá suportar definir a exigência de autenticação das aplica- ções (client applications/service providers) dos clientes e parceiros do BNDES 5 https://openid.net/specs/openid-financial-api-part-2-1_0.html Elaborado por: Revisado por: 34 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 conforme especificado na RFC 8705 (OAuth 2.0 Mutual-TLS Client Authentication and Certificate-Bound Access Tokens)6 para as APIs que necessitarem de tal nível de segurança. 3.1.33. A solução contratada deverá permitir definir políticas de emissão e gestão de tokens (authorization token, access token, refresh token etc.), tais como: 3.1.33.1. Escopo granular, que permita o acesso estritamente necessário aos recursos pro- tegidos; 3.1.33.2. Validade máxima dos tokens emitidos, que pode ser configurado por API ou re- cursos que serão protegidos pela solução, a depender do escopo solicitado pelas aplicações clientes; 3.1.33.3. Proteção contra ataques de repetição (replay); 3.1.33.4. Possibilidade de revogação de tokens. 3.1.34. A CONTRATADA deverá manter a solução tecnologicamente atualizada em todos os seus componentes (sistema operacional, plataformas, aplicações, bancos de da- dos etc.), principalmente quando houver vulnerabilidade ou exploração conhecida com severidade CVSS (Common Vulnerability Scoring System) “crítica” ou “alta”. 3.1.34.1. As vulnerabilidades classificadas como “crítica” (CVSS entre 9.0 e 10.0) deverão ser resolvidas em até 30 dias corridos após sua identificação, exceto quando se enquadrarem no Item 3.1.34.4; 3.1.34.2. As vulnerabilidades classificadas como “alta” (CVSS entre 7.0 e 8.9) deverão ser resolvidas em até 60 dias corridos após sua identificação; 3.1.34.3. As demais vulnerabilidades – “baixa” (CVSS entre 0.1 e 3.9) e “média” (CVSS entre 4.0 e 6.9) – deverão ser reportadas mensalmente, via relatório descrito no Item 4.3.3, com prazos de resolução mais breves possíveis e justificados pela CONTRATADA. Esses prazos deverão ser aprovados pelo BNDES; 3.1.34.4. As vulnerabilidades reportadas no “Known Exploited Vulnerabilities Catalog”7 da Cybersecurity & Infrastructure Security Agency (CISA), do governo dos Estados Unidos da América, deverão ser corrigidas no prazo indicado por esse órgão. 3.1.35. As vulnerabilidades “críticas” devem ser imediatamente informadas ao Gestor do Contrato assim que identificadas. As vulnerabilidades classificadas como “alta” de- vem ser notificadas via relatórios mensais, assim como as “críticas”, conforme Item 4.3.3. 3.1.36. Os ativos de tecnologia da informação utilizados pela solução devem manter seu relógio interno sincronizado com uma fonte confiável única de referência. 6 https://datatracker.ietf.org/doc/html/rfc8705 7 https://www.cisa.gov/known-exploited-vulnerabilities-catalog Elaborado por: Revisado por: 35 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.37. A solução deverá armazenar com segurança as chaves privadas do BNDES, inclu- indo aquelas utilizadas para comunicação segura (TLS) com os clientes da solução; entre a solução e a infraestrutura do BNDES; e as chaves de assinatura e encriptação de objetos (JWKS). 3.1.37.1. O armazenamento das chaves poderá ser feito usando: hardware seguro (HSM), HSM virtual ou Serviço de Gerenciamento de Segredos (SSM); 3.1.37.1.1. Caso o mecanismo escolhido seja HSM ou HSM virtual, ele deverá possuir cer- tificação FIPS 140-2 nível 3; 3.1.37.1.2. Caso o mecanismo escolhido seja um serviço de gerenciamento de segredos, ele deverá possuir certificação de segurança ou relatório de auditoria compatí- vel com padrões nacionais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido por uma empresa de auditoria ou certificadora, reconhecida e independente. 3.1.37.2. O mecanismo escolhido deverá estar localizado em território nacional; 3.1.37.3. O mecanismo escolhido deverá garantir que apenas os funcionários do BNDES tenham permissão de leitura, edição e remoção das chaves privadas; 3.1.37.4. Todo acesso de leitura, edição ou remoção das chaves privadas do BNDES de- verão ser registradas em logs específicos e com acesso de leitura pela equipe técnica do BNDES. 3.1.38. A solução contratada deverá armazenar os dados corporativos do BNDES com a utilização de criptografia a fim de mitigar o risco de acesso indevido por terceiros. 3.1.38.1. As informações devem ser cifradas através de algoritmos criptográficos conside- rados fortes, de domínio público e que estejam especificados por um padrão FIPS (Federal Information Processing Standards). 3.1.39. A CONTRATADA deverá demostrar a segurança da solução através da apresenta- ção de: 3.1.39.1. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido anualmente por um auditor reconhecido e independente, para a infra- estrutura de nuvem utilizado pela solução; 3.1.39.2. Relatório de auditoria ou certificação de segurança compatível com padrões naci- onais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido anualmente por uma empresa de auditoria ou certificadora, reconhecida e independente, que garanta a implementação de boas práticas de segurança para a prestação dos serviços contratados e que englobe os ativos e processos relacionados; Elaborado por: Revisado por: 36 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.39.3. Evidência de execução, com periodicidade mínima anual, de testes de invasão nos elementos de infraestrutura do ambiente produtivo da solução contratada, re- alizado por empresa especializada e independente, com um planejamento previ- amente estabelecido com o BNDES; 3.1.39.4. Evidência de execução, com periodicidade mínima anual, de varreduras de vul- nerabilidades de segurança e de aplicação de correções de segurança nos com- ponentes e elementos de infraestrutura da solução; 3.1.39.5. Política e procedimentos destinados ao efetivo e eficaz tratamento de incidentes de segurança da informação e bloqueio de acessos. 3.1.40. A CONTRATADA deverá possuir um Plano de Continuidade e Contingência, in- cluindo políticas de backup com periodicidade suficiente (minimamente diária), estra- tégias para recuperação da solução contratada em situações adversas e procedi- mentos para tratamento de incidentes de segurança da informação. 3.1.40.1. O BNDES poderá solicitar uma cópia desse plano. 3.1.41. O BNDES poderá, diretamente ou via serviço de terceiros, promover diligência des- tinada a esclarecer ou complementar as informações enviadas pela CONTRATADA ou, ainda, realizar testes (por exemplo, de invasão) na solução contratada com obje- tivo de comprovar que os requisitos de segurança exigidos por este documento estão sendo adequadamente implementados. 3.2. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO 3.2.1. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e apresentar um Plano de Implantação e Integração com o ambiente tecnológico do BNDES, con- tendo as etapas, o cronograma e a arquitetura que será implementada. Esse docu- mento deverá considerar os requisitos técnicos especificados neste documento e será validado pela equipe técnica do BNDES. 3.2.1.1. O Plano de Implantação e Integração deverá ser entregue em até 10 dias úteis a partir do pedido formal realizado pelo Gestor do Contrato. 3.2.1.2. O prazo máximo para implantação dos ambientes não produtivos (desenvolvi- mento e homologação) é de até 60 dias corridos a partir da entrega do Plano de Implantação e Integração. 3.2.1.3. O prazo máximo para implantação do ambiente de produção não pode ser supe- rior a 90 dias corridos a partir da data de entrega do Plano de Implantação e Integração. 3.2.2. No Plano de Implantação e Integração deverá constar os requisitos necessários para integração da solução com o sistema de autenticação de usuários finais que será utilizado no Fluxo de Consentimentos. 3.2.3. A etapa de integração com o ambiente tecnológico do BNDES deverá ser realizada por pessoal técnico especializado fornecido pela CONTRATADA e deverá ocorrer Elaborado por: Revisado por: 37 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES. 3.2.4. Todo o processo de integração deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da solução con- tratada durante a implantação e configuração. 3.2.5. As atividades de implementação e integração da solução contratada que precisem ser executados no ambiente tecnológico do BNDES deverão seguir todos os proce- dimentos internos do BNDES, incluindo os processos de registro e aprovação de mu- danças, liberações e tratamento de incidentes. 3.2.6. Os erros e problemas da solução contratada que ocorrerem durante sua implantação e integração deverão ser tratados e resolvidos pela CONTRATADA. 3.2.7. Deverão ser disponibilizados pela CONTRATADA ao final do Serviço de Implantação e Integração: 3.2.7.1. Arquitetura (desenho) incluindo todos os componentes que compõem a solução e as integrações com o ambiente tecnológico do BNDES; 3.2.7.2. Documentação da solução e suas funcionalidades, que poderá ser online, que permita a criação, utilização e gestão das APIs pelo BNDES, de maneira autô- noma. 3.2.8. Para a integração da solução com o ambiente tecnológico do BNDES, a CONTRA- TADA precisará prever e apresentar instruções para: 3.2.8.1. A integração do gateway de APIs com os serviços de backend do BNDES; 3.2.8.2. A integração com o provedor de identidades do BNDES, para autenticação e au- torização dos usuários; 3.2.8.3. A integração para importação dos logs e métricas pelo BNDES. 3.2.9. Após a integração da solução com o provedor de identidades do BNDES, será indi- cado pelo BNDES um grupo de técnicos que terão o perfil de “administradores” da solução. 3.2.10. A CONTRATADA deverá apoiar o BNDES na preparação do ambiente – configura- ção de políticas de acesso, segurança, rate limiting/throttling, entre outros – e na inclusão dos dados existentes nas plataformas de gerenciamento de APIs de negócio e de Open Finance Brasil utilizadas pelo BNDES, que serão substituídas pela solução contratada – APIs, aplicações (service providers), subscrições (assinaturas de APIs), consentimentos, tokens, credenciais etc. Elaborado por: Revisado por: 38 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.2.10.1. O BNDES ficará responsável pela extração dos dados existentes nas plataformas que serão substituídas, sendo a CONTRATADA responsável em apoiar a equipe técnica do BNDES na transformação desses dados para o padrão esperado pela solução contratada, assim como em todas as atividades para sua inclusão; 3.2.10.2. Qualquer ajuste necessário na solução contratada, relacionado à inclusão desses dados, deverá ser realizado pela CONTRATADA para o completo funcionamento dos casos de uso associados. 3.2.11. Será de responsabilidade da CONTRATADA a configuração inicial da solução con- tratada para a limitação da quantidade máxima de requisições válidas a serem trata- das pela solução (Item 4.2.5) dentro dos limites definidos pelo Item 4.2.3. 3.2.11.1. Caso seja recebido e tratado pela solução contratada uma quantidade maior de requisições válidas do que a definida pelo Item 4.2.3, devido uma má configuração inicial de rate limiting/throttling por parte da CONTRATADA, a quantidade exce- dida não será cobrada pelo Serviço em Nuvem de Gerenciamento de APIs (Item 4.2). 3.2.12. Caso, a critério do BNDES, seja decidido pela postergação de alguma configuração, customização da solução ou migração dos dados existentes nas plataformas a serem substituídas, essas atividades deverão ser tratadas pelo Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk, sem custos adicionais para o BNDES, via chamados de suporte técnico com Severidade 4. 3.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO E SERVICE DESK 3.3.1. Além de disponibilizar uma solução para o Serviço em Nuvem de Gerenciamento de APIs, a CONTRATADA será responsável por todas as atividades de sustentação, evolução e correção de erros. 3.3.2. Para isso, deverá ser implementada uma estrutura de monitoração ativa de todos os componentes que compõem a solução a fim de garantir o pleno funcionamento dos serviços contratados e para que ações para sua recuperação ocorram a fim de mini- mizar os impactos de eventuais incidentes. 3.3.3. Além da monitoração ativa e atuação proativa para correção de incidentes, a CON- TRATADA deverá oferecer o serviço de service desk para sanar dúvidas e receber reportes de incidentes, problemas ou qualquer outro pedido de suporte técnico que possam ser registrados tanto pela equipe técnica do BNDES quanto por parceiros e clientes externos do BNDES que venham a utilizar as APIs gerenciadas pela solução. 3.3.4. O serviço deverá utilizar um sistema web, onde serão registradas todas as informa- ções e histórico do atendimento, desde a sua abertura até sua conclusão. Elaborado por: Revisado por: 39 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.3.4.1. Na abertura, para cada atualização de status e no encerramento do chamado de- verá ser enviado um e-mail de notificação para o solicitante e equipe designada, se aplicável. 3.3.5. O atendimento do service desk deverá ser feito em português para o público geral. Caso o chamado seja aberto pela equipe do BNDES, este atendimento poderá, op- cionalmente, também ser realizado no idioma inglês. 3.3.6. Não haverá limites na quantidade de chamados que poderão ser abertos no service desk da CONTRATADA durante o período de vigência do contrato. 3.3.7. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES. 3.3.7.1. Caberá ao profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES; 3.3.7.2. O profissional será o contato oficial do BNDES com a CONTRATADA para assun- tos relativos ao Serviço Complementar de Sustentação, Suporte Técnico, Monito- ração e Service Desk; 3.3.7.3. A comunicação do BNDES com o profissional será realizada obrigatoriamente em português do Brasil. 3.3.8. O serviço de service desk deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados). 3.3.8.1. Serão aceitas interrupções programadas (para manutenção) previamente comu- nicadas ao BNDES com uma antecedência mínima de 24 horas corridas; 3.3.8.2. No caso de interrupções programadas, a CONTRATADA deverá oferecer um meio alternativo de abertura e acompanhamento de chamados. 3.3.9. Os serviços de suporte técnico serão prestados nas modalidades via web, correio eletrônico, chamada telefônica ou reunião remota. 3.3.10. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato, um número de telefone e um endereço de correio eletrônico que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico. 3.3.11. A CONTRATADA deverá possibilitar o acesso de, pelo menos, 15 (quinze) profissi- onais do BNDES a um site para abertura e acompanhamento dos chamados de su- porte, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato. 3.3.12. Os incidentes identificados pela estrutura de monitoração da CONTRATADA deve- rão ser registrados no sistema web de service desk, assim como as informações ne- cessárias para acompanhando do status pela equipe técnica do BNDES. Elaborado por: Revisado por: 40 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.3.13. Os chamados de suporte técnicos serão classificados em 4 níveis de severidade, e seus prazos para resolução são descritos na tabela abaixo: Prazo Severidade Descrição da Severidade Resolução O funcionamento, no ambiente de produção, de qualquer um dos componen- 1 tes da solução está impossibilitando ou severamente prejudicando o uso de, 8 horas corridas pelo menos, uma das APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, no ambiente de produção, de qualquer um dos componen- 2 tes da solução está impactando parcialmente o uso de, pelo menos, uma das 16 horas corridas APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução está prejudicado ou apresenta degradação significativa de desempenho que ocasiona impacto à administração da solução, ao de- senvolvimento de sistemas ou à execução de sistemas; 3 16 horas úteis Ou O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução encontra-se funcionando com a implementação de uma solução de contorno. O BNDES ou usuários externos da solução requerem informações, melhorias ou esclarecimentos relativos à documentação sem impacto imediato à solu- ção. 4 72 horas úteis Ou BNDES solicita implementação de alguma nova funcionalidade. 3.3.13.1. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta-feira, exceto feriados. 3.3.13.2. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados; 3.3.13.3. A classificação da severidade dos chamados será realizada pelo BNDES. 3.3.14. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRA- TADA. Elaborado por: Revisado por: 41 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.3.14.1. Essas justificativas poderão ou não ser aceitas pelo BNDES, que poderá, a seu critério, validar as justificativas da CONTRATADA e, caso não aceite, a CONTRA- TADA estará sujeita às penalidades previstas na Seção 7. 3.3.15. Os chamados relativos a demandas e incidentes críticos de segurança (por exemplo, ataques cibernéticos ou vazamento de informações em andamento) serão abertos com Severidade 1 e o tratamento deverá ser iniciado em até 1 hora após sua aber- tura. 3.3.16. A solução deverá oferecer, via API administrativa e por interface gráfica web, a por- centagem de disponibilidade diária da solução, assim como de cada uma das APIs BNDES cadastradas na solução, de, pelo menos, dos últimos 90 dias e um consoli- dado mensal dos últimos 12 meses. 3.3.16.1. A informação apresentada deverá discriminar o período de indisponibilidade origi- nada pela solução ou pelas aplicações do BNDES que implementam as funciona- lidades APIs; 3.3.16.2. Será contabilizado, a fim de indicadores, apenas as indisponibilidades causadas por incidentes na solução contratada; 3.3.16.3. O BNDES poderá implementar uma monitoração própria das APIs administrativas ou configuradas na solução, assim como dos seus portais; 3.3.16.4. Em caso de divergência entre as disponibilidades calculadas, será realizada uma verificação em conjunto com a CONTRATADA para identificar sua causa; 3.3.16.5. Se, ao final da verificação, não for identificada uma justificativa para a divergência, a informação que será considerada para qualquer fim de indicador e seus impac- tos em ajustes de pagamento, descritos na Seção 6, será a apurada pelo BNDES. 3.3.17. A solução deverá apresentar uma disponibilidade de: 3.3.17.1. 95% do tempo a cada 24 horas; 3.3.17.2. 99,5% do tempo a cada 3 meses. 3.3.18. Será considerado como um período de indisponibilidade quando, pelo menos, uma das APIs do BNDES ou da solução (administrativas ou funcionais), ou um dos com- ponentes listados no Item 3.1.5, estiverem indisponíveis ou severamente prejudica- das por conta de um incidente na solução contratada. 3.3.19. Serão aceitas indisponibilidades programadas de manutenção desde que previa- mente comunicadas, com 10 dias de antecedência, e acordadas com o BNDES, e que poderão ocorrer apenas uma vez por mês. ESPECIFICIDADES PARA O OPEN FINANCE BRASIL 3.3.20. Além dos requisitos gerais especificados nos itens anteriores, o suporte técnico da CONTRATADA deverá atender a todas as regras, normas e prazos estabelecidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB Elaborado por: Revisado por: 42 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 n° 133 de 22/7/2021 e suas atualizações) no atendimento às requisições e chama- dos, sendo elas precedentes sobre os requisitos gerais apresentados anteriormente, em caso de conflito. 3.3.21. As demandas de ajuste na solução ou geração de informações originadas pelo Banco Central do Brasil ou Governança do Open Finance Brasil serão registradas no service desk da solução com severidade 3, mas deverão ser atendidas e finalizadas dentro do prazo estipulado por essas entidades. 3.3.22. O service desk oferecido pela solução deverá se integrar com o service desk da Go- vernança do Open Finance Brasil8, para receber e atualizar o andamento dos cha- mados abertos via esse último. Todas as regras e padrões estabelecidos pelo regu- lador deverão ser implementados na solução pela CONTRATADA e esses chama- dos deverão ser resolvidos dentro dos prazos estabelecidos. 3.3.23. Os requisitos não funcionais, como limites de tráfego, limites operacionais, desem- penho e disponibilidade, definidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB n° 133 de 22/7/2021 e suas atualizações) deverão ser atendidos pela solução. 3.3.24. A CONTRATADA deverá gerar ou apoiar na geração de qualquer relatório obrigató- rio periódico ou requisitado pontualmente pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil. 4. RECEBIMENTO E CONDIÇÕES DE PAGAMENTO 4.1. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO 4.1.1. Após as atividades do Serviço de Implantação e Integração da solução contratada com os ambientes não produtivos (desenvolvimento e homologação) do BNDES se- rem finalizadas, serão executados Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil, utilizando os motores de conformidade9,10 disponibilizado pela Governança para as APIs no escopo do Open Finance Brasil. 4.1.1.1. O objetivo desses testes é garantir que a solução implantada e integração aten- dem aos requisitos estabelecidos nesta especificação técnica e aos requisitos exi- gidos pela estrutura de Governança do Open Finance Brasil e pelo Banco Central do Brasil. 8 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/17377949/APIs+Service+Desk 9 https://www.certification.openid.net/ 10 https://web.conformance.directory.openbankingbrasil.org.br/ Elaborado por: Revisado por: 43 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.1.1.2. Os Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Fun- cionais das APIs regulatórias do Open Finance Brasil serão executados em até 10 dias úteis após a conclusão do Serviço de Implantação e Integração com o BNDES, que será formalmente comunicada ao Gestor do Contrato. 4.1.2. Ao final da execução com sucesso de todos os Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil no ambiente de homologação, serão submetidos os pedidos de certificação da solução para a OpenID Foundation e para a Governança do Open Finance Brasil. 4.1.3. Após as certificações da solução serem emitidas pela OpenID Foundation e pela Go- vernança e o recebimento dos artefatos de documentação do Item 3.2.7, será emitido o Termo de Recebimento Provisório do Serviço de Implantação e Integração dos ambientes não-produtivos. 4.1.4. Após a atividade de implantação e integração da solução contratada com o ambiente de produção do BNDES ser finalizada e formalmente comunicada ao Gestor do Con- trato, o BNDES irá: 4.1.4.1. Realizar o chaveamento das configurações do diretório do Open Finance para o recebimento e tratamento das requisições pela nova solução contratada e será solicitada ao service desk do Open Finance Brasil uma execução da Ferramenta de Verificação em Produção (FVP); 4.1.4.2. Realizar os Testes de Funcionalidade das APIs de Negócio no ambiente de PRO- DUÇÃO. 4.1.5. A CONTRATADA deverá realizar todos os devidos ajustes caso seja identificado al- gum problema ou falha nos testes executados pela FVP dentro dos prazos exigidos pela governança para resolução de incidentes. 4.1.6. Após a finalização de todos os testes descritos nos itens anteriores com sucesso será emitido um Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do Ambiente de Produção. 4.1.7. A emissão do Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do ambiente de Produção marca o início da operação assistida prestada pela CONTRATADA, pelo período de 5 dias úteis. 4.1.8. Durante a Operação Assistida a CONTRATADA deve atuar auxiliando os técnicos do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados ao software contratado. 4.1.9. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário e a critério do BNDES. A CONTRATADA deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indica- dos durante esse período. O prazo para atendimento de solicitações durante o perí- odo de operação assistida é de 1 (um) dia útil. Elaborado por: Revisado por: 44 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.1.10. O Termo de Recebimento Definitivo do Serviço de Implantação e Integração será emitido pelo BNDES após a conclusão da operação assistida, permitindo o pa- gamento pelo Serviço de Implantação e Integração. 4.1.11. Após a finalização do Serviço de Implantação e Integração com o ambiente tecnoló- gico do BNDES, para todas as futuras recertificações funcionais e de segurança obri- gatórias (anuais e eventuais) determinadas pela Governança do Open Finance Bra- sil, durante a vigência do Contrato, a CONTRATADA deverá apoiar essa atividade e realizar quaisquer ajustes necessários na solução para que os testes de conformida- des finalizem totalmente com sucesso, dentro do Serviço Complementar de Susten- tação, Suporte Técnico, Monitoração e Service Desk (Item 3.3), sem custos adicio- nais para o BNDES. 4.2. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs 4.2.1. Após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço em Nuvem de Gerenciamento de APIs. 4.2.2. A partir do dia da emissão desse termo, inicializará a contabilização de requisições recebidas pela solução que finalizará a 0 horas do mesmo dia do mês seguinte. Esse ciclo se repetirá até o último dia do Contrato. 4.2.3. O pagamento pelo Serviço em Nuvem de Gerenciamento das APIs será realizado mensalmente, após a realização do serviço, e por unidade de requisições recebidas no período, conforme limites abaixo: APIs Limite de Requisições Mensais Open Finance Brasil até 1.500.000 Negócio até 8.000.000 4.2.4. O valor mensal total a ser pago pelo serviço será calculado utilizando o somatório das quantidades de requisições válidas recebidas pela solução contratada, discrimi- nado pelo tipo da API (Open Finance Brasil ou de Negócio), multiplicado pelo res- pectivo valor unitário. 4.2.5. Para fins de contabilização para o pagamento pelo serviço, serão consideradas como requisição: 4.2.5.1. Chamadas aos endpoints de criação e gestão de tokens; 4.2.5.2. Chamadas válidas às APIs do BNDES intermediadas pela solução (Item 3.1.12); 4.2.5.3. Chamadas válidas às APIs Open Finance Brasil implementadas pela solução (Item 3.1.13). 4.2.6. Para fins de contabilização para pagamento pelo serviço, não serão consideradas como requisição: 4.2.6.1. Acesso a interface gráfica web da solução; Elaborado por: Revisado por: 45 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.2.6.2. Chamadas às APIs administrativas; 4.2.6.3. Chamadas internas realizadas pela própria solução contratada para operações como, por exemplo, monitoração e levantamento de métricas; 4.2.6.4. Chamadas às APIs cadastradas pelo BNDES ou endpoints da solução contratada (como, por exemplo, para obtenção de tokens) acima do valor máximo definido por políticas de controle de fluxo de acesso (rate limiting/throttling); 4.2.6.5. Chamadas bloqueadas pelos mecanismos de defesa contra DoS/DDoS; 4.2.6.6. Chamadas às APIs controladas sem informação de autenticação (por exemplo, sem header HTTP “Authorization” ou sem certificado de cliente mTLS); 4.2.6.7. Chamadas à APIs, endpoints ou recursos não existentes, ou seja, não cadastra- dos na solução (HTTP 404); 4.2.6.8. Chamadas mal construídas pelos clientes (HTTP 4xx); 4.2.6.9. Chamadas para replicação dos registros de eventos capturados pela solução para o BNDES (Item 3.1.6 e Item 3.1.5.11). 4.2.7. Os tratamentos relacionados às requisições listadas no Item 4.2.6, assim como os custos relativos a eles, serão considerados como parte do escopo do Serviço Com- plementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. VOLUMETRIA ESPERADA 4.2.8. Nos itens seguintes será apresentada uma projeção de uso das APIs considerando o histórico recente de uso no ambiente corrente do BNDES e expectativas de uso futuro pelos clientes e parceiros do BNDES da nova solução contratada. 4.2.8.1. A projeção abaixo possui apenas o intuito de facilitar o planejamento, dimensio- namento e precificação por parte da CONTRATADA. Não há qualquer compro- misso do BNDES com a sua materialização. 4.2.9. Para as APIs Open Finance Brasil, o BNDES recebeu, em média, 15.000 requisições mensais de participantes do ecossistema, com pico de 50.000 requisições em um dos meses avaliados. A expectativa é que esses números se mantenham durante o período do contrato. 4.2.9.1. Adicionalmente, o BNDES poderá implementar uma monitoração própria adicional (Item 3.3.16.3) a fim de verificar a disponibilidade apresentada pela CONTRA- TADA, em intervalos de tempo que julgar necessário; 4.2.9.2. As requisições realizadas pelo BNDES serão consideradas como “requisições vá- lidas”, portanto, passíveis de cobrança conforme definido no Item 4.2.5. 4.2.10. Para as APIs de negócio é considerado uma transição faseada dos clientes e parcei- ros para a nova solução contratada. Assim, há uma expectativa que seu uso médio mensal siga o seguinte padrão: 4.2.10.1. 1.000.000 de requisições no primeiro ano; Elaborado por: Revisado por: 46 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.2.10.2. 5.000.000 de requisições no segundo ano; 4.2.10.3. 7.500.000 de requisições nos demais anos. 4.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO e SERVICE DESK 4.3.1. Assim como para o Serviço em Nuvem de Gerenciamento de APIs, após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. 4.3.2. O pagamento para o serviço será um valor fixo mensal e após a prestação do serviço. 4.3.3. A CONTRATADA deverá enviar um relatório mensal, relativo ao período da presta- ção do serviço, com: 4.3.3.1. Detalhamento do uso das APIs e endpoints que será considerado para a cobrança pelo Serviço em Nuvem de Gerenciamento de APIs; 4.3.3.2. Todos os chamados abertos e fechados no período (tanto criados pelo BNDES, quanto pelos usuários externos), data de abertura e de fechamento (se for o caso), status atualizado, severidade e tempo de execução, conforme contagem definida no Item 3.3.13; 4.3.3.3. Disponibilidade da solução apurada pela CONTRATADA, conforme Itens 3.3.17 e 3.3.20; 4.3.3.4. Vulnerabilidade identificadas, data de detecção, status e prazo estimado de cor- reção, conforme o Item 3.1.31. 5. OBRIGAÇÕES E RESPONSABILIDADES DA CONTRATADA 5.1. Além de outras obrigações estabelecidas no Edital e nos seus demais anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da CONTRATADA: 5.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; 5.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES; 5.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; Elaborado por: Revisado por: 47 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 5.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indi- retamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade; 5.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; 5.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a ade- quada execução do Contrato; 5.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; 5.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato; 5.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do Contrato, assegurando-se de que seus representantes le- gais e que todos os profissionais envolvidos na execução do objeto pautem seu com- portamento e sua atuação pelos princípios nele constantes; 5.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qual- quer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo; 5.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderão ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores; 5.1.13. Atender integralmente às Resoluções CMN nº 4.557, de 23 de fevereiro de 2017, e nº 4.606, de 19 de outubro de 2017, com as atualizações definidas pela Resolução CMN n° 5.076 de 18/5/2023, no tocante às obrigações da CONTRATADA na gestão de riscos para a prestação dos serviços contratados. 5.1.14. A CONTRATADA deverá cumprir integralmente a legislação e regulamentações bra- sileiras em vigor, em especial, atendendo à Resolução CMN nº 4.893 de 26/02/2021 (que dispõe sobre políticas de segurança cibernética e sobre requisitos para contra- tação de serviços de processamento e armazenamento em nuvem), à Instrução Nor- mativa do BACEN nº 134 de 22/07/2021 (que dispõe sobre o manual de segurança para o Open Finance Brasil), à Instrução Normativa do GSI n° 5 de 30/08/2021 (que Elaborado por: Revisado por: 48 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 dispõe sobre os requisitos mínimos de segurança da informação para utilização de soluções de computação em nuvem pelos órgãos e pelas entidades da administração pública federal) e suas respectivas atualizações. 5.1.14.1. Em particular, para as APIs do Open Finance, a solução deverá seguir todas as recomendações e determinações presentes nas instruções normativas, resolu- ções, especificações, portarias e legislação pertinentes11. 5.1.15. A CONTRATADA deverá dar acesso ao Banco Central do Brasil aos contratos e aos acordos firmados para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações. 5.1.16. A CONTRATADA deverá notificar o BNDES sobre a utilização de serviços terceiros relevantes para a prestação dos serviços contratados. 5.1.17. Para o caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve: 5.1.17.1. Conceder pleno e irrestrito acesso do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamen- tos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em seu poder; 5.1.17.2. Realizar a notificação prévia do responsável pelo regime de resolução sobre a intenção do provedor de serviços de computação em nuvem interromper a pres- tação de serviços, com pelo menos trinta dias de antecedência da data prevista para a interrupção. 5.1.17.2.1. A CONTRATADA deverá aceitar eventual pedido de prazo adicional de trinta dias para a interrupção do serviço, feito pelo responsável pelo regime de reso- lução; 5.1.17.2.2. A notificação prévia deverá ocorrer também na situação em que a interrupção for motivada por inadimplência do BNDES. 11 Ver: • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Instru%C3%A7%C3%A3o %20Normativa%20BCB&numero=305 • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Resolu%C3%A7%C3%A3 o%20CMN&numero=4893 • https://openbanking-brasil.github.io/specs-seguranca/ • https://www.in.gov.br/en/web/dou/-/portaria-n-9-de-15-de-marco-de-2018-7019179 • https://www.in.gov.br/en/web/dou/-/instrucao-normativa-n-5-de-30-de-agosto-de-2021- 341649684 Elaborado por: Revisado por: 49 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.1.18. A CONTRATADA deverá manter o BNDES permanentemente informado sobre even- tuais limitações que possam afetar a prestação dos serviços ou o cumprimento da legislação e da regulamentação em vigor. 5.1.19. A CONTRATADA não terá qualquer direito de propriedade ou licença para usar, ven- der, explorar, copiar ou realizar qualquer uso secundário das informações do BNDES, nem sua propriedade intelectual, incluindo lista de fornecedores ou clientes, direitos autorais, marcas, nomes comerciais e segredos comerciais. 5.1.20. Caso a CONTRATADA receba uma solicitação de acesso emitida por uma autori- dade governamental, do Brasil ou do exterior, aos dados do BNDES armazenados em decorrência do Contrato, a CONTRATADA deverá dar ciência imediata ao BNDES, ressalvadas as hipóteses legais de sigilo na investigação e desde que ex- pressamente exigido, por escrito, pela autoridade. 5.1.21. A CONTRATADA não poderá, em hipótese alguma, armazenar qualquer informação do BNDES ou de seus clientes que não sejam estritamente necessários para o fun- cionamento da solução e atendimento às funcionalidades descritas por este docu- mento. 5.1.22. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das infor- mações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura utilizada pela solução, da CONTRATADA ou de terceiros, fornecendo evidências da execução do pedido. 5.1.23. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante o período da presta- ção dos serviços contratados que estejam na infraestrutura utilizada pela solução. 6. AJUSTES DE PAGAMENTO 6.1. Na hipótese de a CONTRATADA infringir os prazos estabelecidos pelo Serviço de Im- plantação e Integração, descritos pelo Item 3.2, por motivos alheios ao BNDES, ficará sujeita a um desconto de 1% por dia de atraso sobre o valor do Serviço de Implantação e Integração. 6.2. No caso de a solução contratada não vier a atender aos requisitos mínimos de disponi- bilidade definidos no Item 3.3.17 e Item 3.3.20, será realizado um desconto sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk de 1% a cada 0,1% abaixo do mínimo de disponibilidade requerido. O ajuste se aplicará cumulativamente tanto para o agregado mensal quanto trimestral (ou qualquer outro período que venha a ser atualizado pela governança do Open Finance Brasil), se o nível mínimo de disponibilidade for afetado nos dois índices no mesmo mês. Elaborado por: Revisado por: 50 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.3. Na situação em que a Governança do Open Finance Brasil ou o Banco Central do Brasil notificar alguma inconformidade da solução contratada e a CONTRATADA não realizar os devidos ajustes na plataforma dentro do prazo estabelecido pela entidade ou pelo regulador, será aplicada um desconto de 5% mais um adicional de 0,5% por dia exce- dido sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. 6.4. Na hipótese de a CONTRATADA deixar de garantir os níveis para atendimento de cha- mados previsto no Item 3.3.13, por problemas alheios ao BNDES, ficará sujeita à apli- cação de desconto, conforme a tabela abaixo, calculado sobre o valor da fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. Severidade Desconto 1 0,5% por hora corrida 2 0,1% por hora corrida 3 0,05% por hora útil 4 0,01% por hora útil 6.5. Caso a CONTRATADA não envie as demonstrações requeridas nos Itens 3.1.39 e 3.1.40, dentro dos prazos e periodicidades estabelecidos, será aplicado um desconto de 1% por dia excedido sobre a fatura mensal do Serviço Complementar de Sustenta- ção, Suporte Técnico, Monitoração e Service Desk. 6.6. Em caso de frações de período estabelecidos nos itens anteriores, os descontos serão calculados proporcionalmente. 6.7. Os tempos para início de atendimento ou solução definitiva e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 6.8. Os descontos serão efetuados na fatura mensal correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último mês de vigência do Contrato, quando serão efetuados mediante aplicação de penalidade. 6.9. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 7. Elaborado por: Revisado por: 51 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7. PENALIDADES 7.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obri- gação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: 7.1.1. Advertência; 7.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previs- tos para descontos; 7.1.3. Multa no valor da penalidade recebida pelo BNDES, limitada 10% (dez por cento) do valor global do Contrato, caso o banco receba alguma punição do Banco Central do Brasil pelo não cumprimento de alguma regulação ou determinação por conta de al- guma falha na solução contratada; 7.1.4. Multa de até 20% (vinte por cento) caso a contratada não cumpra os prazos e requi- sitos, bem como não realize a execução da transição contratual conforme Seção 10; 7.1.5. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração; 7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravi- dade da infração. 7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 8. GARANTIAS CONTRATUAIS 8.1. O Contratado deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A ga- rantia deverá cobrir todo o período de vigência contratual e que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. Elaborado por: Revisado por: 52 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 9. VIGÊNCIA CONTRATUAL 9.1. O Contrato terá duração de 36 (trinta e seis) meses, com início na data de sua assina- tura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses. 10. TRANSIÇÃO CONTRATUAL 10.1. É de obrigação da CONTRATADA realizar as atividades necessárias para a realização da transição contratual com o objetivo de evitar prejuízo à continuidade dos serviços contratados, tais como a transferência de conhecimento, tecnologia, dados e documen- tação. 10.2. Durante a transição contratual a CONTRATADA deve realizar e auxiliar a transferência dos dados armazenados para o novo prestador de serviço. 10.2.1. Os dados a serem transferidos deverão ser entregues pela CONTRATADA em for- mato estruturado de código aberto (por exemplo, XML, JSON, CSV), com vistas a facilitar a migração das informações para outro provedor de serviços. 10.3. Após a confirmação de transferência dos dados, a CONTRATADA se obriga a excluir todos dados armazenados, sem ônus para o BNDES, no prazo de até 5 dias após o pedido formal enviado pelo Gestor do Contrato, fornecendo evidências da execução do pedido. 10.4. Os conhecimentos adquiridos durante a prestação dos serviços contratados que sejam relevantes para a continuidade do negócio devem ser disponibilizados ao BNDES ou a empresa por ela designada, em até 90 dias antes da finalização do Contrato. 10.5. Para o planejamento da transição, um Plano de Transição deve ser enviado pela CON- TRATADA ao BNDES 180 dias antes do final do Contrato, contendo: 10.5.1. Tarefas necessárias, responsáveis e prazos; 10.5.2. Artefatos necessários; 10.5.3. Pessoas e papéis envolvidos na transição; 10.5.4. Riscos da transição. 10.6. A execução do Plano de Transição, no tocante ao fornecimento de qualquer dado, in- formação, documentação e/ou recursos necessários à transição, será de responsabili- dade da CONTRATADA. Elaborado por: Revisado por: 53 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 11. CONFIDENCIALIDADE 11.1. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informa- ções de natureza sigilosa, direta ou indiretamente, em decorrência da execução do ob- jeto contratual, deverá manter o sigilo deles, bem como orientar os profissionais envol- vidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Cor- porativa de Segurança da Informação do BNDES. 11.2. No caso de contratação pela CONTRATADA de terceiros para execução de serviços necessários à execução do Contrato, fica a CONTRATADA como única responsável pelo sigilo e confidencialidade das informações do BNDES ou de seus clientes que lhe tenham sido repassadas. 11.3. A CONTRATADA só pode repassar informações do BNDES ou seus clientes a terceiros mediante expressa autorização do BNDES. 12. REAJUSTE 12.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Con- trato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA 13.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 13.1.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e es- pecificações técnicas, em especial, de segurança; 13.1.2. Planilha de preços preenchida, conforme modelo de planilha apresentada no Edital, disponibilizada em arquivo digital e no formato Excel; 13.1.3. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido nos últimos 12 meses por um auditor reconhecido e independente, ates- tando conformidade da infraestrutura de nuvem utilizada pela solução com os pa- drões de segurança especificados. 13.2. O Licitante deverá apresentar Planilha de Preços, observando o modelo disponibilizado junto com o Edital, contendo valores unitários e totais. Elaborado por: Revisado por: 54 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 13.2.1. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 13.2.2. A proposta só será admitida caso os valores unitários sejam menores ou iguais aos dispostos abaixo. Serviço Quantidade Valor Unitário Meses Valor Total Gerenciamento APIs Open Finance Brasil 1.500.000 R$ 0,030800 36 R$ 1.663.200,00 Gerenciamento APIs de Negócio 8.000.000 R$ 0,0041355 36 R$ 1.191.024,00 Serviço de Implantação 1 R$ 158.757,77 1 R$ 158.757,77 Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service 1 R$ 28.419,34 36 R$ 1.023.096,24 Desk Valor Global para 36 Meses R$ 4.036.078,01 13.3. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua proposta e de eventuais documentos a ela anexados. 14. DOCUMENTOS PARA HABILITAÇÃO 14.1. A qualificação técnica será comprovada mediante apresentação de, pelo menos, um atestado de capacidade técnica, fornecido por pessoa jurídica de direito público ou pri- vado, que comprove que a LICITANTE preste ou tenha prestado o serviço em nuvem de gerenciamento de APIs Open Finance Brasil, com o perfil “transmissor de dados”. 14.1.1. A instância da solução oferecida pela LICITANTE ao cliente atestador deverá ter sido certificada pela certificadora oficial do Open Finance Brasil. Elaborado por: Revisado por: 55 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Junior Frederico Henrique Argolo Analista Coordenador Gerente de Sistemas de Serviço ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 56').
source_page('doc_ocs_046_2024',57,'DocuSign Envelope ID: 76BD16F8-EEAB-4B25-8B2B PREGÃO ELETRÔNICA Nº 017/2023 - BNDES LICITANTE: SENSEDIA S.A. CNPJ: 08.583.723/0001-72 ENDEREÇO: Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902 TELEFONE: (19) E-MAIL: contratos@sensedia.com ; @sensedia.com REPRESENTANTE LEGAL: Marcilio da Silva Oliveira NACIONALIDADE: ESTADO CIVIL:1- ■ PROFISSÃO: FUNÇÃO NA SOCIEDADE: Diretor de Operações RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: SENSEDIA S.A. CNPJ: 08.583.723/0001-72 ENDEREÇO: Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902 DESCRIÇÃO DO OBJETO OFERTADO: Contratação de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES. IDENTIFICAÇÃO Razão Social SENSEDIA S.A. CNPJ 08.583.723/0001-72 Inscrição Estadual Isenta Inscrição Municipal 121.875-1 Rua Doutor Ricardo Benetton Martins, n° 1000 | Complemento: Prédio 3, Piso 01 | Bairro: Endereço Completo Loteamento Parque II do Polo de Tecnologia de Campinas | UF: SP | CEP: 13086-902 Telefone(s) (19) Responsável Marcilio da Silva Oliveira E-mail Responsável contratos@sensedia.com ; @sensedia.com Serviço de Implantação e Integração Valor Unitário (A) Serviço de Implantação e Integração com o Ambiente Tecnológico do BNDES R$ 36.457,89 Serviço de Sustentação, Suporte Técnico, Monitoração e Service Desk Valor Mensal (B) Serviço de Sustentação, Suporte Técnico, Monitoração e Service Desk R$ 7.234,67 Serviço em Nuvem de Gerenciamento de APIs Valor Unitário Valor Mensal APIs Open Finance Brasil (até 1.500.000 requisições) (C) Máximo (D) R$ 0,002023 R$ 3.034,49 Valor Unitário Valor Mensal APIs de Negócio (até 8.000.000 requisições) (E) Máximo (F) R$ 0,002023 R$ 16.183,93 Valor Global Máximo para 36 meses (G) R$ 988.768,98').
source_page('doc_ocs_046_2024',58,'DocuSign Envelope ID: 76BD16F8-EEAB-4B25-8B2B O Licitante Sensedia S.A. em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 988.768,98 (novecentos e oitenta e oito mil, setecentos e sessenta e oito reais e noventa e oito centavos) observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU , a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim , o Licitante SENSEDIA S.A. informa que a validade da presente proposta é de 60 dias. Rio de Janeiro, 04 de janeiro de 2024 Representante Legal do Licitante Marcilio da Silva Oliveira').
source_page('doc_ocs_046_2024',59,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 59').
source_page('doc_ocs_046_2024',60,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem uso da solução contratada, Diligência da Atraso na execução aplicação de do objeto contratual Contratada na penalidades e Contratada por culpa da execução contingenciament Contratada. contratual. o com uso da solução WSO2 Open Banking. Período sem uso Fatos retardadores ou da solução impeditivos da contratada, execução do Contrato aplicação de Planejamento próprios do risco penalidades e Contratada empresarial. ordinário da atividade contingenciament empresarial ou da o com uso da execução. solução WSO2 Open Banking. Período sem uso Cumprimento da solução pelo BNDES das Atraso na execução contratada e atividades do objeto contratual contingenciament BNDES necessárias a por culpa do BNDES. o com uso da regular execução solução WSO2 contratual. Open Banking. Risco Atinente Ao Tempo da Fatos retardadores ou Execução impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, Aumento do custo Revisão de BNDES bem como o do serviço. preço. retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Elaborado por: Revisado por: 60 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou mudança da atividade diminuição do Planejamento empresarial, bem Contratada lucro da tributário. como por erro da Contratada. Risco da Contratada na Atividade avaliação da hipótese Empresarial de incidência tributária. Aumento ou Previsão de Variação da inflação diminuição do Contratada reajuste. custo do serviço. Impossibilidade da Período sem uso Mapeamento realização do Serviço da solução dos requisitos de Implantação e contratada e técnicos para Integração com o contingenciament BNDES viabilização da ambiente tecnológico o com uso da execução do do BNDES por solução WSO2 serviço. limitações internas Open Banking. Impossibilidade da Período sem uso realização do Serviço da solução de Implantação e Diligência da contratada e Integração com o Contratada na contingenciament Contratada ambiente tecnológico execução o com uso da do BNDES por contratual. solução WSO2 limitações da Open Banking. Contratada Impossibilidade da BNDES não realização do Serviço atendendo a Abertura de Risco Técnico em Nuvem de regulamentação chamados de e/ou Operacional Gerenciamento de do Banco Central suporte e APIs ou do Serviço e cobrança aplicação de Contratada Complementar de indevida ao penalidades Sustentação, Suporte BNDES por previstas em Técnico, Monitoração serviços não contrato. e Service Desk realizados. BNDES não Inadequação da atendendo a Abertura de solução contratada regulamentação chamados de com as especificações do Banco Central suporte e e exigências do e cobrança aplicação de Contratada BACEN ou indevida ao penalidades governança do Open BNDES por previstas em Finance Brasil serviços não contrato. realizados. Definição de políticas, Informações procedimentos e sigilosas Vazamento de dados controles de acessíveis por do BNDES ou de seus segurança Contratada pessoas ou parceiros ou clientes mínimos e instituições não aplicação de autorizadas penalidades previstas em Elaborado por: Revisado por: 61 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contrato Recebimento e tratamento de Implementação requisições acima dos das regras de limites pré-definidos Contratada não controle de por configuração poderá realizar a Contratada incorreta das políticas cobrança extra. fluxo de de controle de fluxo, requisições por parte da corretamente. Contratada Riscos Orçamentários Implementação BNDES deverá e revisão das Recebimento e regras de realizar o tratamento de controle de pagamento pela requisições acima dos fluxo de quantidade extra limites pré-definidos de requisições, requisições e BNDES por configuração considerando os monitoramento incorreta das políticas valores unitários do uso em de controle de fluxo, definidos em tempo real e por parte do BNDES Contrado. observando projeções Geração de Ressarcimento custos pela Responsabilização do trabalhistas e/ou BNDES por verbas Contratada, previdenciários ou retenção de trabalhistas e para o BNDES, Riscos pagamento e previdenciárias dos além de Trabalhista e compensação Contratada profissionais da eventuais Previdenciário com valores a Contratada alocados honorários na execução do esta devidos, da advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de em valor menor ou Débito ou pagamento e Risco Tributário maior que o compensação crédito tributário e Fiscal (não necessário, ou ainda com valores a Contratada ou fiscal (não tributário). de ausência de esta devidos, da tributário). recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Elaborado por: Revisado por: 62 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Majoração de alíquotas dos tributos Risco Tributário Aumento do valor Reequilíbrio incidentes sobre a BNDES e Fiscal total do contrato. contratual. prestação dos serviços objeto do contrato. Elaborado por: Revisado por: 63 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
source_page('doc_ocs_046_2024',64,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 64').
source_page('doc_ocs_046_2024',65,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - MINUTA DE TERMO DE CONFIDENCIALIDADE TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS SENSEDIA S.A., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 046/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 65').
source_page('doc_ocs_046_2024',66,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 046/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 046/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 046/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 66').
source_page('doc_ocs_046_2024',67,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 046/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 67').
source_page('doc_ocs_046_2024',68,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 046/2024. DE ACORDO, _______________________________________ RESPONSÁVEL 68').
source_page('doc_ocs_046_2024',69,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS 69').
source_page('doc_ocs_046_2024',70,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 046/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 70').
source_page('doc_ocs_046_2024',71,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 046/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 046/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 046/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 71').
source_page('doc_ocs_046_2024',72,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 046/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2024. RESPONSÁVEL 72').
source_page('doc_ocs_046_2024',73,'Lista de Assinaturas Sistema SMD / Trâmite: 126846').
instance_of('contrato_ocs_046_2024','legal_service_agreement').
instance_of('c046_2024_provider','agent').
instance_of('c046_2024_customer','agent').
contract('contrato_ocs_046_2024').
plays_role('c046_2024_provider','hired_service_provider_role','contrato_ocs_046_2024').
plays_role('c046_2024_customer','service_customer_role','contrato_ocs_046_2024').
contract_metadata('contrato_ocs_046_2024','numero_ocs','046/2024').
contract_metadata_source('contrato_ocs_046_2024','numero_ocs','doc_ocs_046_2024',1).
contract_metadata('contrato_ocs_046_2024','numero_sap','4400005793').
contract_metadata_source('contrato_ocs_046_2024','numero_sap','doc_ocs_046_2024',1).
contract_metadata('contrato_ocs_046_2024','contratado','SENSEDIA S.A.').
contract_metadata_source('contrato_ocs_046_2024','contratado','doc_ocs_046_2024',1).
contract_metadata('contrato_ocs_046_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_046_2024','contratante','doc_ocs_046_2024',1).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005793').
clause_of('c046_2024_main_00001','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',1,'Preambulo','CONTRATO SAP Nº 4400005793').
contract_source_location('doc_ocs_046_2024',1,pages([1])).
contract_provenance('c046_2024_main_00001','doc_ocs_046_2024',paragraphs([1])).
contract_provenance_page('c046_2024_main_00001','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SENSEDIA S.A., NA FORMA ABAIXO:').
clause_of('c046_2024_main_00002','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SENSEDIA S.A., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_046_2024',2,pages([1])).
contract_provenance('c046_2024_main_00002','doc_ocs_046_2024',paragraphs([2])).
contract_provenance_page('c046_2024_main_00002','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SENSEDIA S.A., com sede na Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 08.583.723/0001-72, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2023 - BNDES, autorizado em 12/12/2023, por intermédio da IP ATI/DEGAT nº 013/2023, de 08/12/2023, conforme previsão orçamentária sob rubricas n° 3101700020, 3101700040 e 3101700021, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c046_2024_main_00003','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SENSEDIA S.A., com sede na Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 08.583.723/0001-72, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 017/2023 - BNDES, autorizado em 12/12/2023, por intermédio da IP ATI/DEGAT nº 013/2023, de 08/12/2023, conforme previsão orçamentária sob rubricas n° 3101700020, 3101700040 e 3101700021, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_046_2024',3,pages([1])).
contract_provenance('c046_2024_main_00003','doc_ocs_046_2024',paragraphs([3])).
contract_provenance_page('c046_2024_main_00003','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c046_2024_main_00004','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_046_2024',4,pages([1])).
contract_provenance('c046_2024_main_00004','doc_ocs_046_2024',paragraphs([4])).
contract_provenance_page('c046_2024_main_00004','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c046_2024_main_00005','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_046_2024',5,pages([1])).
contract_provenance('c046_2024_main_00005','doc_ocs_046_2024',paragraphs([5])).
contract_provenance_page('c046_2024_main_00005','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c046_2024_main_00006','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_046_2024',6,pages([2])).
contract_provenance('c046_2024_main_00006','doc_ocs_046_2024',paragraphs([6])).
contract_provenance_page('c046_2024_main_00006','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c046_2024_main_00007','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_046_2024',7,pages([2])).
contract_provenance('c046_2024_main_00007','doc_ocs_046_2024',paragraphs([7])).
contract_provenance_page('c046_2024_main_00007','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c046_2024_main_00008','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_046_2024',8,pages([2])).
contract_provenance('c046_2024_main_00008','doc_ocs_046_2024',paragraphs([8])).
contract_provenance_page('c046_2024_main_00008','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c046_2024_main_00009','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_046_2024',9,pages([2])).
contract_provenance('c046_2024_main_00009','doc_ocs_046_2024',paragraphs([9])).
contract_provenance_page('c046_2024_main_00009','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c046_2024_main_00010','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_046_2024',10,pages([2])).
contract_provenance('c046_2024_main_00010','doc_ocs_046_2024',paragraphs([10])).
contract_provenance_page('c046_2024_main_00010','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c046_2024_main_00011','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_046_2024',11,pages([2])).
contract_provenance('c046_2024_main_00011','doc_ocs_046_2024',paragraphs([11])).
contract_provenance_page('c046_2024_main_00011','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c046_2024_main_00012','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_046_2024',12,pages([2])).
contract_provenance('c046_2024_main_00012','doc_ocs_046_2024',paragraphs([12])).
contract_provenance_page('c046_2024_main_00012','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na').
clause_of('c046_2024_main_00013','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na').
contract_source_location('doc_ocs_046_2024',13,pages([2])).
contract_provenance('c046_2024_main_00013','doc_ocs_046_2024',paragraphs([13])).
contract_provenance_page('c046_2024_main_00013','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00014','Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
clause_of('c046_2024_main_00014','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',14,'Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_046_2024',14,pages([2])).
contract_provenance('c046_2024_main_00014','doc_ocs_046_2024',paragraphs([14])).
contract_provenance_page('c046_2024_main_00014','doc_ocs_046_2024',pages([2])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 988.768,98 (novecentos e oitenta e oito mil, setecentos e sessenta e oito reais e noventa e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c046_2024_main_00015','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 988.768,98 (novecentos e oitenta e oito mil, setecentos e sessenta e oito reais e noventa e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_046_2024',15,pages([3])).
contract_provenance('c046_2024_main_00015','doc_ocs_046_2024',paragraphs([15])).
contract_provenance_page('c046_2024_main_00015','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c046_2024_main_00016','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_046_2024',16,pages([3])).
contract_provenance('c046_2024_main_00016','doc_ocs_046_2024',paragraphs([16])).
contract_provenance_page('c046_2024_main_00016','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c046_2024_main_00017','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_046_2024',17,pages([3])).
contract_provenance('c046_2024_main_00017','doc_ocs_046_2024',paragraphs([17])).
contract_provenance_page('c046_2024_main_00017','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c046_2024_main_00018','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_046_2024',18,pages([3])).
contract_provenance('c046_2024_main_00018','doc_ocs_046_2024',paragraphs([18])).
contract_provenance_page('c046_2024_main_00018','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c046_2024_main_00019','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_046_2024',19,pages([3])).
contract_provenance('c046_2024_main_00019','doc_ocs_046_2024',paragraphs([19])).
contract_provenance_page('c046_2024_main_00019','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista no Termo de Referência, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c046_2024_main_00020','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista no Termo de Referência, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_046_2024',20,pages([3])).
contract_provenance('c046_2024_main_00020','doc_ocs_046_2024',paragraphs([20])).
contract_provenance_page('c046_2024_main_00020','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c046_2024_main_00021','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_046_2024',21,pages([3])).
contract_provenance('c046_2024_main_00021','doc_ocs_046_2024',paragraphs([21])).
contract_provenance_page('c046_2024_main_00021','doc_ocs_046_2024',pages([3])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c046_2024_main_00022','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_046_2024',22,pages([4])).
contract_provenance('c046_2024_main_00022','doc_ocs_046_2024',paragraphs([22])).
contract_provenance_page('c046_2024_main_00022','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c046_2024_main_00023','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_046_2024',23,pages([4])).
contract_provenance('c046_2024_main_00023','doc_ocs_046_2024',paragraphs([23])).
contract_provenance_page('c046_2024_main_00023','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c046_2024_main_00024','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_046_2024',24,pages([4])).
contract_provenance('c046_2024_main_00024','doc_ocs_046_2024',paragraphs([24])).
contract_provenance_page('c046_2024_main_00024','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c046_2024_main_00025','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_046_2024',25,pages([4])).
contract_provenance('c046_2024_main_00025','doc_ocs_046_2024',paragraphs([25])).
contract_provenance_page('c046_2024_main_00025','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c046_2024_main_00026','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_046_2024',26,pages([4])).
contract_provenance('c046_2024_main_00026','doc_ocs_046_2024',paragraphs([26])).
contract_provenance_page('c046_2024_main_00026','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c046_2024_main_00027','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_046_2024',27,pages([4])).
contract_provenance('c046_2024_main_00027','doc_ocs_046_2024',paragraphs([27])).
contract_provenance_page('c046_2024_main_00027','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c046_2024_main_00028','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_046_2024',28,pages([4])).
contract_provenance('c046_2024_main_00028','doc_ocs_046_2024',paragraphs([28])).
contract_provenance_page('c046_2024_main_00028','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c046_2024_main_00029','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_046_2024',29,pages([4])).
contract_provenance('c046_2024_main_00029','doc_ocs_046_2024',paragraphs([29])).
contract_provenance_page('c046_2024_main_00029','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c046_2024_main_00030','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_046_2024',30,pages([4])).
contract_provenance('c046_2024_main_00030','doc_ocs_046_2024',paragraphs([30])).
contract_provenance_page('c046_2024_main_00030','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c046_2024_main_00031','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_046_2024',31,pages([4])).
contract_provenance('c046_2024_main_00031','doc_ocs_046_2024',paragraphs([31])).
contract_provenance_page('c046_2024_main_00031','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c046_2024_main_00032','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_046_2024',32,pages([4])).
contract_provenance('c046_2024_main_00032','doc_ocs_046_2024',paragraphs([32])).
contract_provenance_page('c046_2024_main_00032','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c046_2024_main_00033','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_046_2024',33,pages([4])).
contract_provenance('c046_2024_main_00033','doc_ocs_046_2024',paragraphs([33])).
contract_provenance_page('c046_2024_main_00033','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c046_2024_main_00034','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_046_2024',34,pages([4])).
contract_provenance('c046_2024_main_00034','doc_ocs_046_2024',paragraphs([34])).
contract_provenance_page('c046_2024_main_00034','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c046_2024_main_00035','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_046_2024',35,pages([4])).
contract_provenance('c046_2024_main_00035','doc_ocs_046_2024',paragraphs([35])).
contract_provenance_page('c046_2024_main_00035','doc_ocs_046_2024',pages([4])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c046_2024_main_00036','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_046_2024',36,pages([5])).
contract_provenance('c046_2024_main_00036','doc_ocs_046_2024',paragraphs([36])).
contract_provenance_page('c046_2024_main_00036','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c046_2024_main_00037','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_046_2024',37,pages([5])).
contract_provenance('c046_2024_main_00037','doc_ocs_046_2024',paragraphs([37])).
contract_provenance_page('c046_2024_main_00037','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c046_2024_main_00038','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_046_2024',38,pages([5])).
contract_provenance('c046_2024_main_00038','doc_ocs_046_2024',paragraphs([38])).
contract_provenance_page('c046_2024_main_00038','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c046_2024_main_00039','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_046_2024',39,pages([5])).
contract_provenance('c046_2024_main_00039','doc_ocs_046_2024',paragraphs([39])).
contract_provenance_page('c046_2024_main_00039','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c046_2024_main_00040','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_046_2024',40,pages([5])).
contract_provenance('c046_2024_main_00040','doc_ocs_046_2024',paragraphs([40])).
contract_provenance_page('c046_2024_main_00040','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c046_2024_main_00041','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_046_2024',41,pages([5])).
contract_provenance('c046_2024_main_00041','doc_ocs_046_2024',paragraphs([41])).
contract_provenance_page('c046_2024_main_00041','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c046_2024_main_00042','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_046_2024',42,pages([5])).
contract_provenance('c046_2024_main_00042','doc_ocs_046_2024',paragraphs([42])).
contract_provenance_page('c046_2024_main_00042','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c046_2024_main_00043','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_046_2024',43,pages([5])).
contract_provenance('c046_2024_main_00043','doc_ocs_046_2024',paragraphs([43])).
contract_provenance_page('c046_2024_main_00043','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c046_2024_main_00044','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_046_2024',44,pages([5])).
contract_provenance('c046_2024_main_00044','doc_ocs_046_2024',paragraphs([44])).
contract_provenance_page('c046_2024_main_00044','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c046_2024_main_00045','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_046_2024',45,pages([5])).
contract_provenance('c046_2024_main_00045','doc_ocs_046_2024',paragraphs([45])).
contract_provenance_page('c046_2024_main_00045','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c046_2024_main_00046','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_046_2024',46,pages([5])).
contract_provenance('c046_2024_main_00046','doc_ocs_046_2024',paragraphs([46])).
contract_provenance_page('c046_2024_main_00046','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c046_2024_main_00047','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_046_2024',47,pages([5])).
contract_provenance('c046_2024_main_00047','doc_ocs_046_2024',paragraphs([47])).
contract_provenance_page('c046_2024_main_00047','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c046_2024_main_00048','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_046_2024',48,pages([5])).
contract_provenance('c046_2024_main_00048','doc_ocs_046_2024',paragraphs([48])).
contract_provenance_page('c046_2024_main_00048','doc_ocs_046_2024',pages([5])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c046_2024_main_00049','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',49,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_046_2024',49,pages([6])).
contract_provenance('c046_2024_main_00049','doc_ocs_046_2024',paragraphs([49])).
contract_provenance_page('c046_2024_main_00049','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c046_2024_main_00050','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_046_2024',50,pages([6])).
contract_provenance('c046_2024_main_00050','doc_ocs_046_2024',paragraphs([50])).
contract_provenance_page('c046_2024_main_00050','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c046_2024_main_00051','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_046_2024',51,pages([6])).
contract_provenance('c046_2024_main_00051','doc_ocs_046_2024',paragraphs([51])).
contract_provenance_page('c046_2024_main_00051','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c046_2024_main_00052','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_046_2024',52,pages([6])).
contract_provenance('c046_2024_main_00052','doc_ocs_046_2024',paragraphs([52])).
contract_provenance_page('c046_2024_main_00052','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c046_2024_main_00053','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_046_2024',53,pages([6])).
contract_provenance('c046_2024_main_00053','doc_ocs_046_2024',paragraphs([53])).
contract_provenance_page('c046_2024_main_00053','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c046_2024_main_00054','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_046_2024',54,pages([6])).
contract_provenance('c046_2024_main_00054','doc_ocs_046_2024',paragraphs([54])).
contract_provenance_page('c046_2024_main_00054','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c046_2024_main_00055','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_046_2024',55,pages([6])).
contract_provenance('c046_2024_main_00055','doc_ocs_046_2024',paragraphs([55])).
contract_provenance_page('c046_2024_main_00055','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações').
clause_of('c046_2024_main_00056','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações').
contract_source_location('doc_ocs_046_2024',56,pages([6])).
contract_provenance('c046_2024_main_00056','doc_ocs_046_2024',paragraphs([56])).
contract_provenance_page('c046_2024_main_00056','doc_ocs_046_2024',pages([6])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c046_2024_main_00057','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_046_2024',57,pages([7])).
contract_provenance('c046_2024_main_00057','doc_ocs_046_2024',paragraphs([57])).
contract_provenance_page('c046_2024_main_00057','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c046_2024_main_00058','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_046_2024',58,pages([7])).
contract_provenance('c046_2024_main_00058','doc_ocs_046_2024',paragraphs([58])).
contract_provenance_page('c046_2024_main_00058','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c046_2024_main_00059','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_046_2024',59,pages([7])).
contract_provenance('c046_2024_main_00059','doc_ocs_046_2024',paragraphs([59])).
contract_provenance_page('c046_2024_main_00059','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c046_2024_main_00060','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_046_2024',60,pages([7])).
contract_provenance('c046_2024_main_00060','doc_ocs_046_2024',paragraphs([60])).
contract_provenance_page('c046_2024_main_00060','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c046_2024_main_00061','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_046_2024',61,pages([7])).
contract_provenance('c046_2024_main_00061','doc_ocs_046_2024',paragraphs([61])).
contract_provenance_page('c046_2024_main_00061','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c046_2024_main_00062','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_046_2024',62,pages([7])).
contract_provenance('c046_2024_main_00062','doc_ocs_046_2024',paragraphs([62])).
contract_provenance_page('c046_2024_main_00062','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c046_2024_main_00063','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_046_2024',63,pages([7])).
contract_provenance('c046_2024_main_00063','doc_ocs_046_2024',paragraphs([63])).
contract_provenance_page('c046_2024_main_00063','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c046_2024_main_00064','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_046_2024',64,pages([7])).
contract_provenance('c046_2024_main_00064','doc_ocs_046_2024',paragraphs([64])).
contract_provenance_page('c046_2024_main_00064','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c046_2024_main_00065','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_046_2024',65,pages([7])).
contract_provenance('c046_2024_main_00065','doc_ocs_046_2024',paragraphs([65])).
contract_provenance_page('c046_2024_main_00065','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c046_2024_main_00066','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_046_2024',66,pages([7])).
contract_provenance('c046_2024_main_00066','doc_ocs_046_2024',paragraphs([66])).
contract_provenance_page('c046_2024_main_00066','doc_ocs_046_2024',pages([7])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c046_2024_main_00067','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_046_2024',67,pages([8])).
contract_provenance('c046_2024_main_00067','doc_ocs_046_2024',paragraphs([67])).
contract_provenance_page('c046_2024_main_00067','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c046_2024_main_00068','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_046_2024',68,pages([8])).
contract_provenance('c046_2024_main_00068','doc_ocs_046_2024',paragraphs([68])).
contract_provenance_page('c046_2024_main_00068','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c046_2024_main_00069','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_046_2024',69,pages([8])).
contract_provenance('c046_2024_main_00069','doc_ocs_046_2024',paragraphs([69])).
contract_provenance_page('c046_2024_main_00069','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c046_2024_main_00070','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_046_2024',70,pages([8])).
contract_provenance('c046_2024_main_00070','doc_ocs_046_2024',paragraphs([70])).
contract_provenance_page('c046_2024_main_00070','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c046_2024_main_00071','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_046_2024',71,pages([8])).
contract_provenance('c046_2024_main_00071','doc_ocs_046_2024',paragraphs([71])).
contract_provenance_page('c046_2024_main_00071','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c046_2024_main_00072','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_046_2024',72,pages([8])).
contract_provenance('c046_2024_main_00072','doc_ocs_046_2024',paragraphs([72])).
contract_provenance_page('c046_2024_main_00072','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c046_2024_main_00073','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_046_2024',73,pages([8])).
contract_provenance('c046_2024_main_00073','doc_ocs_046_2024',paragraphs([73])).
contract_provenance_page('c046_2024_main_00073','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 49.438,44 (quarenta e nove mil, quatrocentos e trinta e oito reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c046_2024_main_00074','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 49.438,44 (quarenta e nove mil, quatrocentos e trinta e oito reais e quarenta e quatro centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_046_2024',74,pages([8])).
contract_provenance('c046_2024_main_00074','doc_ocs_046_2024',paragraphs([74])).
contract_provenance_page('c046_2024_main_00074','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c046_2024_main_00075','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_046_2024',75,pages([8])).
contract_provenance('c046_2024_main_00075','doc_ocs_046_2024',paragraphs([75])).
contract_provenance_page('c046_2024_main_00075','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de').
clause_of('c046_2024_main_00076','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de').
contract_source_location('doc_ocs_046_2024',76,pages([8])).
contract_provenance('c046_2024_main_00076','doc_ocs_046_2024',paragraphs([76])).
contract_provenance_page('c046_2024_main_00076','doc_ocs_046_2024',pages([8])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c046_2024_main_00077','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_046_2024',77,pages([9])).
contract_provenance('c046_2024_main_00077','doc_ocs_046_2024',paragraphs([77])).
contract_provenance_page('c046_2024_main_00077','doc_ocs_046_2024',pages([9])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c046_2024_main_00078','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_046_2024',78,pages([9])).
contract_provenance('c046_2024_main_00078','doc_ocs_046_2024',paragraphs([78])).
contract_provenance_page('c046_2024_main_00078','doc_ocs_046_2024',pages([9])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c046_2024_main_00079','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_046_2024',79,pages([9])).
contract_provenance('c046_2024_main_00079','doc_ocs_046_2024',paragraphs([79])).
contract_provenance_page('c046_2024_main_00079','doc_ocs_046_2024',pages([9])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c046_2024_main_00080','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_046_2024',80,pages([9])).
contract_provenance('c046_2024_main_00080','doc_ocs_046_2024',paragraphs([80])).
contract_provenance_page('c046_2024_main_00080','doc_ocs_046_2024',pages([9])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c046_2024_main_00081','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_046_2024',81,pages([9])).
contract_provenance('c046_2024_main_00081','doc_ocs_046_2024',paragraphs([81])).
contract_provenance_page('c046_2024_main_00081','doc_ocs_046_2024',pages([9])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c046_2024_main_00082','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_046_2024',82,pages([10])).
contract_provenance('c046_2024_main_00082','doc_ocs_046_2024',paragraphs([82])).
contract_provenance_page('c046_2024_main_00082','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c046_2024_main_00083','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_046_2024',83,pages([10])).
contract_provenance('c046_2024_main_00083','doc_ocs_046_2024',paragraphs([83])).
contract_provenance_page('c046_2024_main_00083','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c046_2024_main_00084','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_046_2024',84,pages([10])).
contract_provenance('c046_2024_main_00084','doc_ocs_046_2024',paragraphs([84])).
contract_provenance_page('c046_2024_main_00084','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c046_2024_main_00085','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_046_2024',85,pages([10])).
contract_provenance('c046_2024_main_00085','doc_ocs_046_2024',paragraphs([85])).
contract_provenance_page('c046_2024_main_00085','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c046_2024_main_00086','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_046_2024',86,pages([10])).
contract_provenance('c046_2024_main_00086','doc_ocs_046_2024',paragraphs([86])).
contract_provenance_page('c046_2024_main_00086','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c046_2024_main_00087','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_046_2024',87,pages([10])).
contract_provenance('c046_2024_main_00087','doc_ocs_046_2024',paragraphs([87])).
contract_provenance_page('c046_2024_main_00087','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c046_2024_main_00088','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_046_2024',88,pages([10])).
contract_provenance('c046_2024_main_00088','doc_ocs_046_2024',paragraphs([88])).
contract_provenance_page('c046_2024_main_00088','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c046_2024_main_00089','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_046_2024',89,pages([10])).
contract_provenance('c046_2024_main_00089','doc_ocs_046_2024',paragraphs([89])).
contract_provenance_page('c046_2024_main_00089','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c046_2024_main_00090','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_046_2024',90,pages([10])).
contract_provenance('c046_2024_main_00090','doc_ocs_046_2024',paragraphs([90])).
contract_provenance_page('c046_2024_main_00090','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c046_2024_main_00091','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_046_2024',91,pages([10])).
contract_provenance('c046_2024_main_00091','doc_ocs_046_2024',paragraphs([91])).
contract_provenance_page('c046_2024_main_00091','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c046_2024_main_00092','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_046_2024',92,pages([10])).
contract_provenance('c046_2024_main_00092','doc_ocs_046_2024',paragraphs([92])).
contract_provenance_page('c046_2024_main_00092','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c046_2024_main_00093','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_046_2024',93,pages([10])).
contract_provenance('c046_2024_main_00093','doc_ocs_046_2024',paragraphs([93])).
contract_provenance_page('c046_2024_main_00093','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c046_2024_main_00094','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_046_2024',94,pages([10])).
contract_provenance('c046_2024_main_00094','doc_ocs_046_2024',paragraphs([94])).
contract_provenance_page('c046_2024_main_00094','doc_ocs_046_2024',pages([10])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c046_2024_main_00095','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_046_2024',95,pages([11])).
contract_provenance('c046_2024_main_00095','doc_ocs_046_2024',paragraphs([95])).
contract_provenance_page('c046_2024_main_00095','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c046_2024_main_00096','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_046_2024',96,pages([11])).
contract_provenance('c046_2024_main_00096','doc_ocs_046_2024',paragraphs([96])).
contract_provenance_page('c046_2024_main_00096','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c046_2024_main_00097','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_046_2024',97,pages([11])).
contract_provenance('c046_2024_main_00097','doc_ocs_046_2024',paragraphs([97])).
contract_provenance_page('c046_2024_main_00097','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c046_2024_main_00098','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_046_2024',98,pages([11])).
contract_provenance('c046_2024_main_00098','doc_ocs_046_2024',paragraphs([98])).
contract_provenance_page('c046_2024_main_00098','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c046_2024_main_00099','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_046_2024',99,pages([11])).
contract_provenance('c046_2024_main_00099','doc_ocs_046_2024',paragraphs([99])).
contract_provenance_page('c046_2024_main_00099','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c046_2024_main_00100','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_046_2024',100,pages([11])).
contract_provenance('c046_2024_main_00100','doc_ocs_046_2024',paragraphs([100])).
contract_provenance_page('c046_2024_main_00100','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c046_2024_main_00101','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_046_2024',101,pages([11])).
contract_provenance('c046_2024_main_00101','doc_ocs_046_2024',paragraphs([101])).
contract_provenance_page('c046_2024_main_00101','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c046_2024_main_00102','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_046_2024',102,pages([11])).
contract_provenance('c046_2024_main_00102','doc_ocs_046_2024',paragraphs([102])).
contract_provenance_page('c046_2024_main_00102','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c046_2024_main_00103','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_046_2024',103,pages([11])).
contract_provenance('c046_2024_main_00103','doc_ocs_046_2024',paragraphs([103])).
contract_provenance_page('c046_2024_main_00103','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c046_2024_main_00104','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_046_2024',104,pages([11])).
contract_provenance('c046_2024_main_00104','doc_ocs_046_2024',paragraphs([104])).
contract_provenance_page('c046_2024_main_00104','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c046_2024_main_00105','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
contract_source_location('doc_ocs_046_2024',105,pages([11])).
contract_provenance('c046_2024_main_00105','doc_ocs_046_2024',paragraphs([105])).
contract_provenance_page('c046_2024_main_00105','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c046_2024_main_00106','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_046_2024',106,pages([12])).
contract_provenance('c046_2024_main_00106','doc_ocs_046_2024',paragraphs([106])).
contract_provenance_page('c046_2024_main_00106','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c046_2024_main_00107','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_046_2024',107,pages([12])).
contract_provenance('c046_2024_main_00107','doc_ocs_046_2024',paragraphs([107])).
contract_provenance_page('c046_2024_main_00107','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c046_2024_main_00108','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_046_2024',108,pages([12])).
contract_provenance('c046_2024_main_00108','doc_ocs_046_2024',paragraphs([108])).
contract_provenance_page('c046_2024_main_00108','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c046_2024_main_00109','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_046_2024',109,pages([12])).
contract_provenance('c046_2024_main_00109','doc_ocs_046_2024',paragraphs([109])).
contract_provenance_page('c046_2024_main_00109','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c046_2024_main_00110','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_046_2024',110,pages([12])).
contract_provenance('c046_2024_main_00110','doc_ocs_046_2024',paragraphs([110])).
contract_provenance_page('c046_2024_main_00110','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c046_2024_main_00111','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_046_2024',111,pages([12])).
contract_provenance('c046_2024_main_00111','doc_ocs_046_2024',paragraphs([111])).
contract_provenance_page('c046_2024_main_00111','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c046_2024_main_00112','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_046_2024',112,pages([12])).
contract_provenance('c046_2024_main_00112','doc_ocs_046_2024',paragraphs([112])).
contract_provenance_page('c046_2024_main_00112','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c046_2024_main_00113','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_046_2024',113,pages([12])).
contract_provenance('c046_2024_main_00113','doc_ocs_046_2024',paragraphs([113])).
contract_provenance_page('c046_2024_main_00113','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c046_2024_main_00114','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_046_2024',114,pages([12])).
contract_provenance('c046_2024_main_00114','doc_ocs_046_2024',paragraphs([114])).
contract_provenance_page('c046_2024_main_00114','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c046_2024_main_00115','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_046_2024',115,pages([12])).
contract_provenance('c046_2024_main_00115','doc_ocs_046_2024',paragraphs([115])).
contract_provenance_page('c046_2024_main_00115','doc_ocs_046_2024',pages([12])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c046_2024_main_00116','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_046_2024',116,pages([13])).
contract_provenance('c046_2024_main_00116','doc_ocs_046_2024',paragraphs([116])).
contract_provenance_page('c046_2024_main_00116','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c046_2024_main_00117','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_046_2024',117,pages([13])).
contract_provenance('c046_2024_main_00117','doc_ocs_046_2024',paragraphs([117])).
contract_provenance_page('c046_2024_main_00117','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c046_2024_main_00118','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_046_2024',118,pages([13])).
contract_provenance('c046_2024_main_00118','doc_ocs_046_2024',paragraphs([118])).
contract_provenance_page('c046_2024_main_00118','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c046_2024_main_00119','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_046_2024',119,pages([13])).
contract_provenance('c046_2024_main_00119','doc_ocs_046_2024',paragraphs([119])).
contract_provenance_page('c046_2024_main_00119','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c046_2024_main_00120','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_046_2024',120,pages([13])).
contract_provenance('c046_2024_main_00120','doc_ocs_046_2024',paragraphs([120])).
contract_provenance_page('c046_2024_main_00120','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c046_2024_main_00121','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_046_2024',121,pages([13])).
contract_provenance('c046_2024_main_00121','doc_ocs_046_2024',paragraphs([121])).
contract_provenance_page('c046_2024_main_00121','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c046_2024_main_00122','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_046_2024',122,pages([13])).
contract_provenance('c046_2024_main_00122','doc_ocs_046_2024',paragraphs([122])).
contract_provenance_page('c046_2024_main_00122','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
clause_of('c046_2024_main_00123','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
contract_source_location('doc_ocs_046_2024',123,pages([13])).
contract_provenance('c046_2024_main_00123','doc_ocs_046_2024',paragraphs([123])).
contract_provenance_page('c046_2024_main_00123','doc_ocs_046_2024',pages([13])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c046_2024_main_00124','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_046_2024',124,pages([14])).
contract_provenance('c046_2024_main_00124','doc_ocs_046_2024',paragraphs([124])).
contract_provenance_page('c046_2024_main_00124','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, assim que solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c046_2024_main_00125','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, assim que solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_046_2024',125,pages([14])).
contract_provenance('c046_2024_main_00125','doc_ocs_046_2024',paragraphs([125])).
contract_provenance_page('c046_2024_main_00125','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c046_2024_main_00126','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_046_2024',126,pages([14])).
contract_provenance('c046_2024_main_00126','doc_ocs_046_2024',paragraphs([126])).
contract_provenance_page('c046_2024_main_00126','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c046_2024_main_00127','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_046_2024',127,pages([14])).
contract_provenance('c046_2024_main_00127','doc_ocs_046_2024',paragraphs([127])).
contract_provenance_page('c046_2024_main_00127','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c046_2024_main_00128','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_046_2024',128,pages([14])).
contract_provenance('c046_2024_main_00128','doc_ocs_046_2024',paragraphs([128])).
contract_provenance_page('c046_2024_main_00128','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c046_2024_main_00129','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_046_2024',129,pages([14])).
contract_provenance('c046_2024_main_00129','doc_ocs_046_2024',paragraphs([129])).
contract_provenance_page('c046_2024_main_00129','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c046_2024_main_00130','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_046_2024',130,pages([14])).
contract_provenance('c046_2024_main_00130','doc_ocs_046_2024',paragraphs([130])).
contract_provenance_page('c046_2024_main_00130','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c046_2024_main_00131','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_046_2024',131,pages([14])).
contract_provenance('c046_2024_main_00131','doc_ocs_046_2024',paragraphs([131])).
contract_provenance_page('c046_2024_main_00131','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c046_2024_main_00132','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_046_2024',132,pages([14])).
contract_provenance('c046_2024_main_00132','doc_ocs_046_2024',paragraphs([132])).
contract_provenance_page('c046_2024_main_00132','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c046_2024_main_00133','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_046_2024',133,pages([15])).
contract_provenance('c046_2024_main_00133','doc_ocs_046_2024',paragraphs([133])).
contract_provenance_page('c046_2024_main_00133','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c046_2024_main_00134','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_046_2024',134,pages([15])).
contract_provenance('c046_2024_main_00134','doc_ocs_046_2024',paragraphs([134])).
contract_provenance_page('c046_2024_main_00134','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c046_2024_main_00135','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_046_2024',135,pages([15])).
contract_provenance('c046_2024_main_00135','doc_ocs_046_2024',paragraphs([135])).
contract_provenance_page('c046_2024_main_00135','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c046_2024_main_00136','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_046_2024',136,pages([15])).
contract_provenance('c046_2024_main_00136','doc_ocs_046_2024',paragraphs([136])).
contract_provenance_page('c046_2024_main_00136','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c046_2024_main_00137','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_046_2024',137,pages([15])).
contract_provenance('c046_2024_main_00137','doc_ocs_046_2024',paragraphs([137])).
contract_provenance_page('c046_2024_main_00137','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c046_2024_main_00138','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_046_2024',138,pages([15])).
contract_provenance('c046_2024_main_00138','doc_ocs_046_2024',paragraphs([138])).
contract_provenance_page('c046_2024_main_00138','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c046_2024_main_00139','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_046_2024',139,pages([15])).
contract_provenance('c046_2024_main_00139','doc_ocs_046_2024',paragraphs([139])).
contract_provenance_page('c046_2024_main_00139','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c046_2024_main_00140','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_046_2024',140,pages([15])).
contract_provenance('c046_2024_main_00140','doc_ocs_046_2024',paragraphs([140])).
contract_provenance_page('c046_2024_main_00140','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
clause_of('c046_2024_main_00141','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
contract_source_location('doc_ocs_046_2024',141,pages([15])).
contract_provenance('c046_2024_main_00141','doc_ocs_046_2024',paragraphs([141])).
contract_provenance_page('c046_2024_main_00141','doc_ocs_046_2024',pages([15])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c046_2024_main_00142','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_046_2024',142,pages([16])).
contract_provenance('c046_2024_main_00142','doc_ocs_046_2024',paragraphs([142])).
contract_provenance_page('c046_2024_main_00142','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c046_2024_main_00143','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_046_2024',143,pages([16])).
contract_provenance('c046_2024_main_00143','doc_ocs_046_2024',paragraphs([143])).
contract_provenance_page('c046_2024_main_00143','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c046_2024_main_00144','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_046_2024',144,pages([16])).
contract_provenance('c046_2024_main_00144','doc_ocs_046_2024',paragraphs([144])).
contract_provenance_page('c046_2024_main_00144','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c046_2024_main_00145','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_046_2024',145,pages([16])).
contract_provenance('c046_2024_main_00145','doc_ocs_046_2024',paragraphs([145])).
contract_provenance_page('c046_2024_main_00145','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c046_2024_main_00146','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_046_2024',146,pages([16])).
contract_provenance('c046_2024_main_00146','doc_ocs_046_2024',paragraphs([146])).
contract_provenance_page('c046_2024_main_00146','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c046_2024_main_00147','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_046_2024',147,pages([16])).
contract_provenance('c046_2024_main_00147','doc_ocs_046_2024',paragraphs([147])).
contract_provenance_page('c046_2024_main_00147','doc_ocs_046_2024',pages([16])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c046_2024_main_00148','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_046_2024',148,pages([17])).
contract_provenance('c046_2024_main_00148','doc_ocs_046_2024',paragraphs([148])).
contract_provenance_page('c046_2024_main_00148','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c046_2024_main_00149','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_046_2024',149,pages([17])).
contract_provenance('c046_2024_main_00149','doc_ocs_046_2024',paragraphs([149])).
contract_provenance_page('c046_2024_main_00149','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c046_2024_main_00150','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_046_2024',150,pages([17])).
contract_provenance('c046_2024_main_00150','doc_ocs_046_2024',paragraphs([150])).
contract_provenance_page('c046_2024_main_00150','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador de equipe de aplicações da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c046_2024_main_00151','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador de equipe de aplicações da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_046_2024',151,pages([17])).
contract_provenance('c046_2024_main_00151','doc_ocs_046_2024',paragraphs([151])).
contract_provenance_page('c046_2024_main_00151','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de Gerente da ATI/DEGAT/GPLAT;').
clause_of('c046_2024_main_00152','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Frederico Henrique Bohm Argolo, que atualmente exerce a função de Gerente da ATI/DEGAT/GPLAT;').
contract_source_location('doc_ocs_046_2024',152,pages([17])).
contract_provenance('c046_2024_main_00152','doc_ocs_046_2024',paragraphs([152])).
contract_provenance_page('c046_2024_main_00152','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c046_2024_main_00153','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_046_2024',153,pages([17])).
contract_provenance('c046_2024_main_00153','doc_ocs_046_2024',paragraphs([153])).
contract_provenance_page('c046_2024_main_00153','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c046_2024_main_00154','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_046_2024',154,pages([17])).
contract_provenance('c046_2024_main_00154','doc_ocs_046_2024',paragraphs([154])).
contract_provenance_page('c046_2024_main_00154','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c046_2024_main_00155','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_046_2024',155,pages([17])).
contract_provenance('c046_2024_main_00155','doc_ocs_046_2024',paragraphs([155])).
contract_provenance_page('c046_2024_main_00155','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c046_2024_main_00156','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_046_2024',156,pages([17])).
contract_provenance('c046_2024_main_00156','doc_ocs_046_2024',paragraphs([156])).
contract_provenance_page('c046_2024_main_00156','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00157','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
clause_of('c046_2024_main_00157','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',157,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
contract_source_location('doc_ocs_046_2024',157,pages([17])).
contract_provenance('c046_2024_main_00157','doc_ocs_046_2024',paragraphs([157])).
contract_provenance_page('c046_2024_main_00157','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00158','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c046_2024_main_00158','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',158,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_046_2024',158,pages([18])).
contract_provenance('c046_2024_main_00158','doc_ocs_046_2024',paragraphs([158])).
contract_provenance_page('c046_2024_main_00158','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c046_2024_main_00159','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',159,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_046_2024',159,pages([18])).
contract_provenance('c046_2024_main_00159','doc_ocs_046_2024',paragraphs([159])).
contract_provenance_page('c046_2024_main_00159','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00160','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c046_2024_main_00160','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',160,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_046_2024',160,pages([18])).
contract_provenance('c046_2024_main_00160','doc_ocs_046_2024',paragraphs([160])).
contract_provenance_page('c046_2024_main_00160','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00161','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c046_2024_main_00161','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',161,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_046_2024',161,pages([18])).
contract_provenance('c046_2024_main_00161','doc_ocs_046_2024',paragraphs([161])).
contract_provenance_page('c046_2024_main_00161','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00162','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c046_2024_main_00162','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',162,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_046_2024',162,pages([18])).
contract_provenance('c046_2024_main_00162','doc_ocs_046_2024',paragraphs([162])).
contract_provenance_page('c046_2024_main_00162','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c046_2024_main_00163','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_046_2024',163,pages([18])).
contract_provenance('c046_2024_main_00163','doc_ocs_046_2024',paragraphs([163])).
contract_provenance_page('c046_2024_main_00163','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c046_2024_main_00164','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_046_2024',164,pages([18])).
contract_provenance('c046_2024_main_00164','doc_ocs_046_2024',paragraphs([164])).
contract_provenance_page('c046_2024_main_00164','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c046_2024_main_00165','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_046_2024',165,pages([18])).
contract_provenance('c046_2024_main_00165','doc_ocs_046_2024',paragraphs([165])).
contract_provenance_page('c046_2024_main_00165','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c046_2024_main_00166','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',166,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_046_2024',166,pages([18])).
contract_provenance('c046_2024_main_00166','doc_ocs_046_2024',paragraphs([166])).
contract_provenance_page('c046_2024_main_00166','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c046_2024_main_00167','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_046_2024',167,pages([19])).
contract_provenance('c046_2024_main_00167','doc_ocs_046_2024',paragraphs([167])).
contract_provenance_page('c046_2024_main_00167','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c046_2024_main_00168','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_046_2024',168,pages([19])).
contract_provenance('c046_2024_main_00168','doc_ocs_046_2024',paragraphs([168])).
contract_provenance_page('c046_2024_main_00168','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c046_2024_main_00169','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_046_2024',169,pages([19])).
contract_provenance('c046_2024_main_00169','doc_ocs_046_2024',paragraphs([169])).
contract_provenance_page('c046_2024_main_00169','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c046_2024_main_00170','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_046_2024',170,pages([19])).
contract_provenance('c046_2024_main_00170','doc_ocs_046_2024',paragraphs([170])).
contract_provenance_page('c046_2024_main_00170','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c046_2024_main_00171','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_046_2024',171,pages([19])).
contract_provenance('c046_2024_main_00171','doc_ocs_046_2024',paragraphs([171])).
contract_provenance_page('c046_2024_main_00171','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c046_2024_main_00172','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_046_2024',172,pages([19])).
contract_provenance('c046_2024_main_00172','doc_ocs_046_2024',paragraphs([172])).
contract_provenance_page('c046_2024_main_00172','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c046_2024_main_00173','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_046_2024',173,pages([19])).
contract_provenance('c046_2024_main_00173','doc_ocs_046_2024',paragraphs([173])).
contract_provenance_page('c046_2024_main_00173','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c046_2024_main_00174','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_046_2024',174,pages([19])).
contract_provenance('c046_2024_main_00174','doc_ocs_046_2024',paragraphs([174])).
contract_provenance_page('c046_2024_main_00174','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c046_2024_main_00175','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_046_2024',175,pages([19])).
contract_provenance('c046_2024_main_00175','doc_ocs_046_2024',paragraphs([175])).
contract_provenance_page('c046_2024_main_00175','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c046_2024_main_00176','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_046_2024',176,pages([19])).
contract_provenance('c046_2024_main_00176','doc_ocs_046_2024',paragraphs([176])).
contract_provenance_page('c046_2024_main_00176','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c046_2024_main_00177','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_046_2024',177,pages([19])).
contract_provenance('c046_2024_main_00177','doc_ocs_046_2024',paragraphs([177])).
contract_provenance_page('c046_2024_main_00177','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c046_2024_main_00178','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_046_2024',178,pages([19])).
contract_provenance('c046_2024_main_00178','doc_ocs_046_2024',paragraphs([178])).
contract_provenance_page('c046_2024_main_00178','doc_ocs_046_2024',pages([19])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c046_2024_main_00179','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_046_2024',179,pages([20])).
contract_provenance('c046_2024_main_00179','doc_ocs_046_2024',paragraphs([179])).
contract_provenance_page('c046_2024_main_00179','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c046_2024_main_00180','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_046_2024',180,pages([20])).
contract_provenance('c046_2024_main_00180','doc_ocs_046_2024',paragraphs([180])).
contract_provenance_page('c046_2024_main_00180','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c046_2024_main_00181','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_046_2024',181,pages([20])).
contract_provenance('c046_2024_main_00181','doc_ocs_046_2024',paragraphs([181])).
contract_provenance_page('c046_2024_main_00181','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00182','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c046_2024_main_00182','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',182,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_046_2024',182,pages([20])).
contract_provenance('c046_2024_main_00182','doc_ocs_046_2024',paragraphs([182])).
contract_provenance_page('c046_2024_main_00182','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00183','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c046_2024_main_00183','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',183,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_046_2024',183,pages([20])).
contract_provenance('c046_2024_main_00183','doc_ocs_046_2024',paragraphs([183])).
contract_provenance_page('c046_2024_main_00183','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c046_2024_main_00184','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_046_2024',184,pages([20])).
contract_provenance('c046_2024_main_00184','doc_ocs_046_2024',paragraphs([184])).
contract_provenance_page('c046_2024_main_00184','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c046_2024_main_00185','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_046_2024',185,pages([20])).
contract_provenance('c046_2024_main_00185','doc_ocs_046_2024',paragraphs([185])).
contract_provenance_page('c046_2024_main_00185','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c046_2024_main_00186','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_046_2024',186,pages([20])).
contract_provenance('c046_2024_main_00186','doc_ocs_046_2024',paragraphs([186])).
contract_provenance_page('c046_2024_main_00186','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c046_2024_main_00187','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',187,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_046_2024',187,pages([20])).
contract_provenance('c046_2024_main_00187','doc_ocs_046_2024',paragraphs([187])).
contract_provenance_page('c046_2024_main_00187','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c046_2024_main_00188','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_046_2024',188,pages([20])).
contract_provenance('c046_2024_main_00188','doc_ocs_046_2024',paragraphs([188])).
contract_provenance_page('c046_2024_main_00188','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c046_2024_main_00189','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_046_2024',189,pages([20])).
contract_provenance('c046_2024_main_00189','doc_ocs_046_2024',paragraphs([189])).
contract_provenance_page('c046_2024_main_00189','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável').
clause_of('c046_2024_main_00190','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável').
contract_source_location('doc_ocs_046_2024',190,pages([20])).
contract_provenance('c046_2024_main_00190','doc_ocs_046_2024',paragraphs([190])).
contract_provenance_page('c046_2024_main_00190','doc_ocs_046_2024',pages([20])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c046_2024_main_00191','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_046_2024',191,pages([21])).
contract_provenance('c046_2024_main_00191','doc_ocs_046_2024',paragraphs([191])).
contract_provenance_page('c046_2024_main_00191','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c046_2024_main_00192','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_046_2024',192,pages([21])).
contract_provenance('c046_2024_main_00192','doc_ocs_046_2024',paragraphs([192])).
contract_provenance_page('c046_2024_main_00192','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c046_2024_main_00193','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_046_2024',193,pages([21])).
contract_provenance('c046_2024_main_00193','doc_ocs_046_2024',paragraphs([193])).
contract_provenance_page('c046_2024_main_00193','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c046_2024_main_00194','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_046_2024',194,pages([21])).
contract_provenance('c046_2024_main_00194','doc_ocs_046_2024',paragraphs([194])).
contract_provenance_page('c046_2024_main_00194','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c046_2024_main_00195','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_046_2024',195,pages([21])).
contract_provenance('c046_2024_main_00195','doc_ocs_046_2024',paragraphs([195])).
contract_provenance_page('c046_2024_main_00195','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c046_2024_main_00196','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_046_2024',196,pages([21])).
contract_provenance('c046_2024_main_00196','doc_ocs_046_2024',paragraphs([196])).
contract_provenance_page('c046_2024_main_00196','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c046_2024_main_00197','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_046_2024',197,pages([21])).
contract_provenance('c046_2024_main_00197','doc_ocs_046_2024',paragraphs([197])).
contract_provenance_page('c046_2024_main_00197','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c046_2024_main_00198','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_046_2024',198,pages([21])).
contract_provenance('c046_2024_main_00198','doc_ocs_046_2024',paragraphs([198])).
contract_provenance_page('c046_2024_main_00198','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c046_2024_main_00199','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_046_2024',199,pages([21])).
contract_provenance('c046_2024_main_00199','doc_ocs_046_2024',paragraphs([199])).
contract_provenance_page('c046_2024_main_00199','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c046_2024_main_00200','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_046_2024',200,pages([21])).
contract_provenance('c046_2024_main_00200','doc_ocs_046_2024',paragraphs([200])).
contract_provenance_page('c046_2024_main_00200','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c046_2024_main_00201','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_046_2024',201,pages([21])).
contract_provenance('c046_2024_main_00201','doc_ocs_046_2024',paragraphs([201])).
contract_provenance_page('c046_2024_main_00201','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c046_2024_main_00202','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_046_2024',202,pages([21])).
contract_provenance('c046_2024_main_00202','doc_ocs_046_2024',paragraphs([202])).
contract_provenance_page('c046_2024_main_00202','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c046_2024_main_00203','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_046_2024',203,pages([21])).
contract_provenance('c046_2024_main_00203','doc_ocs_046_2024',paragraphs([203])).
contract_provenance_page('c046_2024_main_00203','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c046_2024_main_00204','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_046_2024',204,pages([21])).
contract_provenance('c046_2024_main_00204','doc_ocs_046_2024',paragraphs([204])).
contract_provenance_page('c046_2024_main_00204','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c046_2024_main_00205','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_046_2024',205,pages([21])).
contract_provenance('c046_2024_main_00205','doc_ocs_046_2024',paragraphs([205])).
contract_provenance_page('c046_2024_main_00205','doc_ocs_046_2024',pages([21])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c046_2024_main_00206','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_046_2024',206,pages([22])).
contract_provenance('c046_2024_main_00206','doc_ocs_046_2024',paragraphs([206])).
contract_provenance_page('c046_2024_main_00206','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c046_2024_main_00207','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_046_2024',207,pages([22])).
contract_provenance('c046_2024_main_00207','doc_ocs_046_2024',paragraphs([207])).
contract_provenance_page('c046_2024_main_00207','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00208','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c046_2024_main_00208','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',208,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_046_2024',208,pages([22])).
contract_provenance('c046_2024_main_00208','doc_ocs_046_2024',paragraphs([208])).
contract_provenance_page('c046_2024_main_00208','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00209','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c046_2024_main_00209','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',209,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_046_2024',209,pages([22])).
contract_provenance('c046_2024_main_00209','doc_ocs_046_2024',paragraphs([209])).
contract_provenance_page('c046_2024_main_00209','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00210','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c046_2024_main_00210','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',210,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_046_2024',210,pages([22])).
contract_provenance('c046_2024_main_00210','doc_ocs_046_2024',paragraphs([210])).
contract_provenance_page('c046_2024_main_00210','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00211','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c046_2024_main_00211','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',211,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_046_2024',211,pages([22])).
contract_provenance('c046_2024_main_00211','doc_ocs_046_2024',paragraphs([211])).
contract_provenance_page('c046_2024_main_00211','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00212','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ SENSEDIA S.A.').
clause_of('c046_2024_main_00212','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',212,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ SENSEDIA S.A.').
contract_source_location('doc_ocs_046_2024',212,pages([22])).
contract_provenance('c046_2024_main_00212','doc_ocs_046_2024',paragraphs([212])).
contract_provenance_page('c046_2024_main_00212','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00213','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c046_2024_main_00213','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',213,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_046_2024',213,pages([22])).
contract_provenance('c046_2024_main_00213','doc_ocs_046_2024',paragraphs([213])).
contract_provenance_page('c046_2024_main_00213','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_main_00214','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_________________________________ _________________________________').
clause_of('c046_2024_main_00214','contrato_ocs_046_2024').
contract_source_unit('doc_ocs_046_2024',214,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_________________________________ _________________________________').
contract_source_location('doc_ocs_046_2024',214,pages([22])).
contract_provenance('c046_2024_main_00214','doc_ocs_046_2024',paragraphs([214])).
contract_provenance_page('c046_2024_main_00214','doc_ocs_046_2024',pages([22])).
contract_clause('contrato_ocs_046_2024','c046_2024_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c046_2024_et_00001','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_046_2024',1,'pagina_23').
et_source_location('et_ocs_046_2024',1,pages([23])).
et_specification('et_ocs_046_2024',1,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c046_2024_et_00001','et_ocs_046_2024',paragraphs([1])).
et_provenance_page('c046_2024_et_00001','et_ocs_046_2024',pages([23])).
et_clause_scope('c046_2024_et_00001','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00002','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c046_2024_et_00002','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',2,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_046_2024',2,'pagina_24').
et_source_location('et_ocs_046_2024',2,pages([24])).
et_specification('et_ocs_046_2024',2,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c046_2024_et_00002','et_ocs_046_2024',paragraphs([2])).
et_provenance_page('c046_2024_et_00002','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00002','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00003','ET 1','1. OBJETO').
clause_of('c046_2024_et_00003','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',3,'1. OBJETO').
et_source_item('et_ocs_046_2024',3,'1').
et_source_location('et_ocs_046_2024',3,pages([24])).
et_specification('et_ocs_046_2024',3,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1. OBJETO').
et_provenance('c046_2024_et_00003','et_ocs_046_2024',paragraphs([3])).
et_provenance_page('c046_2024_et_00003','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00003','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00004','ET 1.1','1.1. Este documento descreve as especificações técnicas para contratação de uma solução em nuvem para gerenciamento de APIs1, no modelo SaaS, do serviço de implantação e integração com o ambiente tecnológico do BNDES e do serviço complementar de sus- tentação, suporte técnico, monitoração e service desk da solução, com objetivo de via- bilizar a exposição das APIs do BNDES, de forma segura e com todos os devidos con- troles, a fim de permitir a instituição:').
clause_of('c046_2024_et_00004','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',4,'1.1. Este documento descreve as especificações técnicas para contratação de uma solução em nuvem para gerenciamento de APIs1, no modelo SaaS, do serviço de implantação e integração com o ambiente tecnológico do BNDES e do serviço complementar de sus- tentação, suporte técnico, monitoração e service desk da solução, com objetivo de via- bilizar a exposição das APIs do BNDES, de forma segura e com todos os devidos con- troles, a fim de permitir a instituição:').
et_source_item('et_ocs_046_2024',4,'1.1').
et_source_location('et_ocs_046_2024',4,pages([24])).
et_specification('et_ocs_046_2024',4,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.1. Este documento descreve as especificações técnicas para contratação de uma solução em nuvem para gerenciamento de APIs1, no modelo SaaS, do serviço de implantação e integração com o ambiente tecnológico do BNDES e do serviço complementar de sus- tentação, suporte técnico, monitoração e service desk da solução, com objetivo de via- bilizar a exposição das APIs do BNDES, de forma segura e com todos os devidos con- troles, a fim de permitir a instituição:').
et_provenance('c046_2024_et_00004','et_ocs_046_2024',paragraphs([4])).
et_provenance_page('c046_2024_et_00004','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00004','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00005','ET 1.1.1','1.1.1. Integrar-se ao ecossistema Open Finance Brasil, no perfil de “transmissor de dados”, implementando todas as especificações e requisitos mandatórios e regulatórios de- terminados pela Governança do ecossistema e/ou pelo Banco Central do Brasil – na sua definição corrente e em suas eventuais atualizações futuras – e propiciando a exposição de dados abertos do BNDES e de dados cadastrais e transacionais de seus clientes; realizar a gestão de consentimentos; oferecer a geração de relatórios obrigatórios e opcionais; e disponibilizar métricas e auditoria da utilização dessas APIs;').
clause_of('c046_2024_et_00005','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',5,'1.1.1. Integrar-se ao ecossistema Open Finance Brasil, no perfil de “transmissor de dados”, implementando todas as especificações e requisitos mandatórios e regulatórios de- terminados pela Governança do ecossistema e/ou pelo Banco Central do Brasil – na sua definição corrente e em suas eventuais atualizações futuras – e propiciando a exposição de dados abertos do BNDES e de dados cadastrais e transacionais de seus clientes; realizar a gestão de consentimentos; oferecer a geração de relatórios obrigatórios e opcionais; e disponibilizar métricas e auditoria da utilização dessas APIs;').
et_source_item('et_ocs_046_2024',5,'1.1.1').
et_source_location('et_ocs_046_2024',5,pages([24])).
et_specification('et_ocs_046_2024',5,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.1.1. Integrar-se ao ecossistema Open Finance Brasil, no perfil de “transmissor de dados”, implementando todas as especificações e requisitos mandatórios e regulatórios de- terminados pela Governança do ecossistema e/ou pelo Banco Central do Brasil – na sua definição corrente e em suas eventuais atualizações futuras – e propiciando a exposição de dados abertos do BNDES e de dados cadastrais e transacionais de seus clientes; realizar a gestão de consentimentos; oferecer a geração de relatórios obrigatórios e opcionais; e disponibilizar métricas e auditoria da utilização dessas APIs;').
et_provenance('c046_2024_et_00005','et_ocs_046_2024',paragraphs([5])).
et_provenance_page('c046_2024_et_00005','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00005','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00006','ET 1.1.2','1.1.2. Disponibilizar externamente APIs de negócio conforme as necessidades do BNDES, descritas por este documento.').
clause_of('c046_2024_et_00006','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',6,'1.1.2. Disponibilizar externamente APIs de negócio conforme as necessidades do BNDES, descritas por este documento.').
et_source_item('et_ocs_046_2024',6,'1.1.2').
et_source_location('et_ocs_046_2024',6,pages([24])).
et_specification('et_ocs_046_2024',6,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.1.2. Disponibilizar externamente APIs de negócio conforme as necessidades do BNDES, descritas por este documento.').
et_provenance('c046_2024_et_00006','et_ocs_046_2024',paragraphs([6])).
et_provenance_page('c046_2024_et_00006','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00006','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00007','ET 1.2','1.2. Pela natureza do serviço, as atividades de planejamento, proposição e gerenciamento de toda a infraestrutura; configurações e ajustes de performance da solução; criação e gestão de novas instâncias; atualizações evolutivas e correções de segurança; gestão de configuração e mudança; monitoramento constante da solução e de todos os seus componentes; recebimento de requisições, informes de incidentes da solução e dúvidas de usuários terceiros, via uma estrutura de service desk, assim como todas as demais atividades que envolvem o pleno funcionamento da solução contratada estão compre- endidas no fornecimento do próprio serviço.').
clause_of('c046_2024_et_00007','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',7,'1.2. Pela natureza do serviço, as atividades de planejamento, proposição e gerenciamento de toda a infraestrutura; configurações e ajustes de performance da solução; criação e gestão de novas instâncias; atualizações evolutivas e correções de segurança; gestão de configuração e mudança; monitoramento constante da solução e de todos os seus componentes; recebimento de requisições, informes de incidentes da solução e dúvidas de usuários terceiros, via uma estrutura de service desk, assim como todas as demais atividades que envolvem o pleno funcionamento da solução contratada estão compre- endidas no fornecimento do próprio serviço.').
et_source_item('et_ocs_046_2024',7,'1.2').
et_source_location('et_ocs_046_2024',7,pages([24])).
et_specification('et_ocs_046_2024',7,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.2. Pela natureza do serviço, as atividades de planejamento, proposição e gerenciamento de toda a infraestrutura; configurações e ajustes de performance da solução; criação e gestão de novas instâncias; atualizações evolutivas e correções de segurança; gestão de configuração e mudança; monitoramento constante da solução e de todos os seus componentes; recebimento de requisições, informes de incidentes da solução e dúvidas de usuários terceiros, via uma estrutura de service desk, assim como todas as demais atividades que envolvem o pleno funcionamento da solução contratada estão compre- endidas no fornecimento do próprio serviço.').
et_provenance('c046_2024_et_00007','et_ocs_046_2024',paragraphs([7])).
et_provenance_page('c046_2024_et_00007','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00007','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00008','ET 1.3','1.3. O objeto desse contrato será composto por três serviços, a saber: 1 Interface de Programação de Aplicações (do inglês Application Programming Interface, abreviado API) é um conjunto de serviços/funções que foram implementadas em um programa de computador que são disponibilizados para que outros programas/aplicativos possam utiliza-los diretamente de forma simplificada; sem envolver-se em detalhes da implementação do programa de computador principal.').
clause_of('c046_2024_et_00008','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',8,'1.3. O objeto desse contrato será composto por três serviços, a saber: 1 Interface de Programação de Aplicações (do inglês Application Programming Interface, abreviado API) é um conjunto de serviços/funções que foram implementadas em um programa de computador que são disponibilizados para que outros programas/aplicativos possam utiliza-los diretamente de forma simplificada; sem envolver-se em detalhes da implementação do programa de computador principal.').
et_source_item('et_ocs_046_2024',8,'1.3').
et_source_location('et_ocs_046_2024',8,pages([24])).
et_specification('et_ocs_046_2024',8,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.3. O objeto desse contrato será composto por três serviços, a saber: 1 Interface de Programação de Aplicações (do inglês Application Programming Interface, abreviado API) é um conjunto de serviços/funções que foram implementadas em um programa de computador que são disponibilizados para que outros programas/aplicativos possam utiliza-los diretamente de forma simplificada; sem envolver-se em detalhes da implementação do programa de computador principal.').
et_provenance('c046_2024_et_00008','et_ocs_046_2024',paragraphs([8])).
et_provenance_page('c046_2024_et_00008','et_ocs_046_2024',pages([24])).
et_clause_scope('c046_2024_et_00008','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00009','ET 1.3.1','1.3.1. Serviço em Nuvem de Gerenciamento de APIs, que suporte a participação do BNDES no ecossistema Open Finance Brasil, respeitando todas as exigências regu- latórias aplicáveis, assim como permita a exposição e gestão das APIs de negócio do BNDES, utilizando as melhores práticas de segurança e padrões de mercado;').
clause_of('c046_2024_et_00009','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',9,'1.3.1. Serviço em Nuvem de Gerenciamento de APIs, que suporte a participação do BNDES no ecossistema Open Finance Brasil, respeitando todas as exigências regu- latórias aplicáveis, assim como permita a exposição e gestão das APIs de negócio do BNDES, utilizando as melhores práticas de segurança e padrões de mercado;').
et_source_item('et_ocs_046_2024',9,'1.3.1').
et_source_location('et_ocs_046_2024',9,pages([25])).
et_specification('et_ocs_046_2024',9,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.3.1. Serviço em Nuvem de Gerenciamento de APIs, que suporte a participação do BNDES no ecossistema Open Finance Brasil, respeitando todas as exigências regu- latórias aplicáveis, assim como permita a exposição e gestão das APIs de negócio do BNDES, utilizando as melhores práticas de segurança e padrões de mercado;').
et_provenance('c046_2024_et_00009','et_ocs_046_2024',paragraphs([9])).
et_provenance_page('c046_2024_et_00009','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00009','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00010','ET 1.3.2','1.3.2. Serviço de Implantação e Integração com o ambiente tecnológico do BNDES;').
clause_of('c046_2024_et_00010','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',10,'1.3.2. Serviço de Implantação e Integração com o ambiente tecnológico do BNDES;').
et_source_item('et_ocs_046_2024',10,'1.3.2').
et_source_location('et_ocs_046_2024',10,pages([25])).
et_specification('et_ocs_046_2024',10,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.3.2. Serviço de Implantação e Integração com o ambiente tecnológico do BNDES;').
et_provenance('c046_2024_et_00010','et_ocs_046_2024',paragraphs([10])).
et_provenance_page('c046_2024_et_00010','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00010','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00011','ET 1.3.3','1.3.3. Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk da solução, disponível por telefone, web e e-mail, incluindo para atendi- mento aos chamados abertos pelo service desk do Open Finance Brasil.').
clause_of('c046_2024_et_00011','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',11,'1.3.3. Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk da solução, disponível por telefone, web e e-mail, incluindo para atendi- mento aos chamados abertos pelo service desk do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',11,'1.3.3').
et_source_location('et_ocs_046_2024',11,pages([25])).
et_specification('et_ocs_046_2024',11,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.3.3. Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk da solução, disponível por telefone, web e e-mail, incluindo para atendi- mento aos chamados abertos pelo service desk do Open Finance Brasil.').
et_provenance('c046_2024_et_00011','et_ocs_046_2024',paragraphs([11])).
et_provenance_page('c046_2024_et_00011','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00011','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00012','ET 1.4','1.4. A solução deverá também atender aos seguintes requisitos não funcionais:').
clause_of('c046_2024_et_00012','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',12,'1.4. A solução deverá também atender aos seguintes requisitos não funcionais:').
et_source_item('et_ocs_046_2024',12,'1.4').
et_source_location('et_ocs_046_2024',12,pages([25])).
et_specification('et_ocs_046_2024',12,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4. A solução deverá também atender aos seguintes requisitos não funcionais:').
et_provenance('c046_2024_et_00012','et_ocs_046_2024',paragraphs([12])).
et_provenance_page('c046_2024_et_00012','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00012','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00013','ET 1.4.1','1.4.1. Segurança: Utilização das melhores práticas de mercado na garantia da segurança da solução, dos dados dos clientes e do BNDES para exposição das APIs, com so- luções de autenticação e autorização compatíveis, e que implemente todos os requi- sitos de segurança exigidos pelo Open Finance Brasil, para as respectivas APIs;').
clause_of('c046_2024_et_00013','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',13,'1.4.1. Segurança: Utilização das melhores práticas de mercado na garantia da segurança da solução, dos dados dos clientes e do BNDES para exposição das APIs, com so- luções de autenticação e autorização compatíveis, e que implemente todos os requi- sitos de segurança exigidos pelo Open Finance Brasil, para as respectivas APIs;').
et_source_item('et_ocs_046_2024',13,'1.4.1').
et_source_location('et_ocs_046_2024',13,pages([25])).
et_specification('et_ocs_046_2024',13,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.1. Segurança: Utilização das melhores práticas de mercado na garantia da segurança da solução, dos dados dos clientes e do BNDES para exposição das APIs, com so- luções de autenticação e autorização compatíveis, e que implemente todos os requi- sitos de segurança exigidos pelo Open Finance Brasil, para as respectivas APIs;').
et_provenance('c046_2024_et_00013','et_ocs_046_2024',paragraphs([13])).
et_provenance_page('c046_2024_et_00013','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00013','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00014','ET 1.4.2','1.4.2. Performance: As APIs intermediadas pela solução ou implementadas pela CON- TRATADA (Item 3.1.13) deverão apresentar um tempo de resposta e overhead2 mí- nimos no tratamento das requisições iniciadas pelos usuários do serviço; e deverão ser monitoradas e otimizadas pela CONTRATADA;').
clause_of('c046_2024_et_00014','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',14,'1.4.2. Performance: As APIs intermediadas pela solução ou implementadas pela CON- TRATADA (Item 3.1.13) deverão apresentar um tempo de resposta e overhead2 mí- nimos no tratamento das requisições iniciadas pelos usuários do serviço; e deverão ser monitoradas e otimizadas pela CONTRATADA;').
et_source_item('et_ocs_046_2024',14,'1.4.2').
et_source_location('et_ocs_046_2024',14,pages([25])).
et_specification('et_ocs_046_2024',14,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.2. Performance: As APIs intermediadas pela solução ou implementadas pela CON- TRATADA (Item 3.1.13) deverão apresentar um tempo de resposta e overhead2 mí- nimos no tratamento das requisições iniciadas pelos usuários do serviço; e deverão ser monitoradas e otimizadas pela CONTRATADA;').
et_provenance('c046_2024_et_00014','et_ocs_046_2024',paragraphs([14])).
et_provenance_page('c046_2024_et_00014','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00014','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00015','ET 1.4.3','1.4.3. Escalabilidade: Capacidade de gerenciar picos e aumentos de utilização sem ne- cessidade de intervenção manual;').
clause_of('c046_2024_et_00015','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',15,'1.4.3. Escalabilidade: Capacidade de gerenciar picos e aumentos de utilização sem ne- cessidade de intervenção manual;').
et_source_item('et_ocs_046_2024',15,'1.4.3').
et_source_location('et_ocs_046_2024',15,pages([25])).
et_specification('et_ocs_046_2024',15,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.3. Escalabilidade: Capacidade de gerenciar picos e aumentos de utilização sem ne- cessidade de intervenção manual;').
et_provenance('c046_2024_et_00015','et_ocs_046_2024',paragraphs([15])).
et_provenance_page('c046_2024_et_00015','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00015','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00016','ET 1.4.4','1.4.4. Visibilidade: As APIs devem estar disponíveis em um ambiente de “Loja de APIs” que informe sua definição, formas de uso, entre outros, de forma amigável e bem documentada. Deverá ser possível definir APIs com visibilidade restrita por usuários, conforme papéis de negócio;').
clause_of('c046_2024_et_00016','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',16,'1.4.4. Visibilidade: As APIs devem estar disponíveis em um ambiente de “Loja de APIs” que informe sua definição, formas de uso, entre outros, de forma amigável e bem documentada. Deverá ser possível definir APIs com visibilidade restrita por usuários, conforme papéis de negócio;').
et_source_item('et_ocs_046_2024',16,'1.4.4').
et_source_location('et_ocs_046_2024',16,pages([25])).
et_specification('et_ocs_046_2024',16,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.4. Visibilidade: As APIs devem estar disponíveis em um ambiente de “Loja de APIs” que informe sua definição, formas de uso, entre outros, de forma amigável e bem documentada. Deverá ser possível definir APIs com visibilidade restrita por usuários, conforme papéis de negócio;').
et_provenance('c046_2024_et_00016','et_ocs_046_2024',paragraphs([16])).
et_provenance_page('c046_2024_et_00016','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00016','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00017','ET 1.4.5','1.4.5. Governança: Gerenciamento das APIs com controle de versão, do ciclo de vida, das autorizações de uso, workflow de aprovações, promoção entre ambientes; definição de políticas de acesso e limitação da quantidade de requisições repassadas para os servidores internos do BNDES a cada determinado período de tempo por critérios como origem e informações nas requisições (rate limiting e throttling);').
clause_of('c046_2024_et_00017','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',17,'1.4.5. Governança: Gerenciamento das APIs com controle de versão, do ciclo de vida, das autorizações de uso, workflow de aprovações, promoção entre ambientes; definição de políticas de acesso e limitação da quantidade de requisições repassadas para os servidores internos do BNDES a cada determinado período de tempo por critérios como origem e informações nas requisições (rate limiting e throttling);').
et_source_item('et_ocs_046_2024',17,'1.4.5').
et_source_location('et_ocs_046_2024',17,pages([25])).
et_specification('et_ocs_046_2024',17,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.5. Governança: Gerenciamento das APIs com controle de versão, do ciclo de vida, das autorizações de uso, workflow de aprovações, promoção entre ambientes; definição de políticas de acesso e limitação da quantidade de requisições repassadas para os servidores internos do BNDES a cada determinado período de tempo por critérios como origem e informações nas requisições (rate limiting e throttling);').
et_provenance('c046_2024_et_00017','et_ocs_046_2024',paragraphs([17])).
et_provenance_page('c046_2024_et_00017','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00017','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00018','ET 1.4.6','1.4.6. Integrações: Permitir delegação de autenticação para provedor de identidades do BNDES, possuir ferramentas de transformação de payload, de interceptação e pos- sibilidade de integração com legados; oferecer, via API, a possibilidade de automa- ção das atividades de criação, publicação, edição e consulta de informações das APIs e de uso. 2 Nesse contexto, nos referimos a “overhead” como o tempo adicional gasto pela solução contratada para tratamento das requisições às APIs recebidas, desconsiderando o tempo de processamento utilizado pelas aplicações do BNDES.').
clause_of('c046_2024_et_00018','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',18,'1.4.6. Integrações: Permitir delegação de autenticação para provedor de identidades do BNDES, possuir ferramentas de transformação de payload, de interceptação e pos- sibilidade de integração com legados; oferecer, via API, a possibilidade de automa- ção das atividades de criação, publicação, edição e consulta de informações das APIs e de uso. 2 Nesse contexto, nos referimos a “overhead” como o tempo adicional gasto pela solução contratada para tratamento das requisições às APIs recebidas, desconsiderando o tempo de processamento utilizado pelas aplicações do BNDES.').
et_source_item('et_ocs_046_2024',18,'1.4.6').
et_source_location('et_ocs_046_2024',18,pages([25])).
et_specification('et_ocs_046_2024',18,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','1.4.6. Integrações: Permitir delegação de autenticação para provedor de identidades do BNDES, possuir ferramentas de transformação de payload, de interceptação e pos- sibilidade de integração com legados; oferecer, via API, a possibilidade de automa- ção das atividades de criação, publicação, edição e consulta de informações das APIs e de uso. 2 Nesse contexto, nos referimos a “overhead” como o tempo adicional gasto pela solução contratada para tratamento das requisições às APIs recebidas, desconsiderando o tempo de processamento utilizado pelas aplicações do BNDES.').
et_provenance('c046_2024_et_00018','et_ocs_046_2024',paragraphs([18])).
et_provenance_page('c046_2024_et_00018','et_ocs_046_2024',pages([25])).
et_clause_scope('c046_2024_et_00018','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00019','ET 2','2. CONSIDERAÇÕES GERAIS').
clause_of('c046_2024_et_00019','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',19,'2. CONSIDERAÇÕES GERAIS').
et_source_item('et_ocs_046_2024',19,'2').
et_source_location('et_ocs_046_2024',19,pages([26])).
et_specification('et_ocs_046_2024',19,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2. CONSIDERAÇÕES GERAIS').
et_provenance('c046_2024_et_00019','et_ocs_046_2024',paragraphs([19])).
et_provenance_page('c046_2024_et_00019','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00019','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00020','ET 2.1','2.1. As especificações descritas neste documento representam os requisitos técnicos para a contratação de uma solução em nuvem, no modelo SaaS, que será responsável pelo gerenciamento das APIs do BNDES, realizando os devidos controles de acesso, de se- gurança e de fluxo de requisições a elas.').
clause_of('c046_2024_et_00020','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',20,'2.1. As especificações descritas neste documento representam os requisitos técnicos para a contratação de uma solução em nuvem, no modelo SaaS, que será responsável pelo gerenciamento das APIs do BNDES, realizando os devidos controles de acesso, de se- gurança e de fluxo de requisições a elas.').
et_source_item('et_ocs_046_2024',20,'2.1').
et_source_location('et_ocs_046_2024',20,pages([26])).
et_specification('et_ocs_046_2024',20,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.1. As especificações descritas neste documento representam os requisitos técnicos para a contratação de uma solução em nuvem, no modelo SaaS, que será responsável pelo gerenciamento das APIs do BNDES, realizando os devidos controles de acesso, de se- gurança e de fluxo de requisições a elas.').
et_provenance('c046_2024_et_00020','et_ocs_046_2024',paragraphs([20])).
et_provenance_page('c046_2024_et_00020','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00020','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00021','ET 2.2','2.2. A solução contratada deverá suportar a exposição de todas as APIs obrigatórias para a participação do BNDES no ecossistema Open Finance Brasil, conforme as definições e especificações determinadas pela Governança do ecossistema e pelo Banco Central do Brasil, mantendo-se aderente a todas as suas eventuais futuras atualizações que pos- sam ocorrer durante a vigência do Contrato. A solução deverá, também, permitir que o BNDES exponha suas APIs de negócio com todos os devidos controles e segurança, conforme especificado no Item 3.').
clause_of('c046_2024_et_00021','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',21,'2.2. A solução contratada deverá suportar a exposição de todas as APIs obrigatórias para a participação do BNDES no ecossistema Open Finance Brasil, conforme as definições e especificações determinadas pela Governança do ecossistema e pelo Banco Central do Brasil, mantendo-se aderente a todas as suas eventuais futuras atualizações que pos- sam ocorrer durante a vigência do Contrato. A solução deverá, também, permitir que o BNDES exponha suas APIs de negócio com todos os devidos controles e segurança, conforme especificado no Item 3.').
et_source_item('et_ocs_046_2024',21,'2.2').
et_source_location('et_ocs_046_2024',21,pages([26])).
et_specification('et_ocs_046_2024',21,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.2. A solução contratada deverá suportar a exposição de todas as APIs obrigatórias para a participação do BNDES no ecossistema Open Finance Brasil, conforme as definições e especificações determinadas pela Governança do ecossistema e pelo Banco Central do Brasil, mantendo-se aderente a todas as suas eventuais futuras atualizações que pos- sam ocorrer durante a vigência do Contrato. A solução deverá, também, permitir que o BNDES exponha suas APIs de negócio com todos os devidos controles e segurança, conforme especificado no Item 3.').
et_provenance('c046_2024_et_00021','et_ocs_046_2024',paragraphs([21])).
et_provenance_page('c046_2024_et_00021','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00021','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00022','ET 2.3','2.3. A CONTRATADA deverá oferecer o serviço de recebimento, gestão, atendimento aos chamados e correção de incidentes reportados por clientes finais ou por outras institui- ções, para as APIs de negócio. Além disso, deverá se integrar com o service desk do diretório do Open Finance Brasil, para recebimento, atendimento e correção dos cha- mados relacionados a esse ecossistema, seguindo a todas as especificações determi- nadas pela governança.').
clause_of('c046_2024_et_00022','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',22,'2.3. A CONTRATADA deverá oferecer o serviço de recebimento, gestão, atendimento aos chamados e correção de incidentes reportados por clientes finais ou por outras institui- ções, para as APIs de negócio. Além disso, deverá se integrar com o service desk do diretório do Open Finance Brasil, para recebimento, atendimento e correção dos cha- mados relacionados a esse ecossistema, seguindo a todas as especificações determi- nadas pela governança.').
et_source_item('et_ocs_046_2024',22,'2.3').
et_source_location('et_ocs_046_2024',22,pages([26])).
et_specification('et_ocs_046_2024',22,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.3. A CONTRATADA deverá oferecer o serviço de recebimento, gestão, atendimento aos chamados e correção de incidentes reportados por clientes finais ou por outras institui- ções, para as APIs de negócio. Além disso, deverá se integrar com o service desk do diretório do Open Finance Brasil, para recebimento, atendimento e correção dos cha- mados relacionados a esse ecossistema, seguindo a todas as especificações determi- nadas pela governança.').
et_provenance('c046_2024_et_00022','et_ocs_046_2024',paragraphs([22])).
et_provenance_page('c046_2024_et_00022','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00022','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00023','ET 2.4','2.4. A CONTRATADA deverá apoiar o BNDES na geração de relatórios, obrigatórios e op- cionais, e na obtenção de quaisquer informações requisitadas pela Governança do ecossistema e pelo Banco Central do Brasil que envolva a solução contratada.').
clause_of('c046_2024_et_00023','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',23,'2.4. A CONTRATADA deverá apoiar o BNDES na geração de relatórios, obrigatórios e op- cionais, e na obtenção de quaisquer informações requisitadas pela Governança do ecossistema e pelo Banco Central do Brasil que envolva a solução contratada.').
et_source_item('et_ocs_046_2024',23,'2.4').
et_source_location('et_ocs_046_2024',23,pages([26])).
et_specification('et_ocs_046_2024',23,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.4. A CONTRATADA deverá apoiar o BNDES na geração de relatórios, obrigatórios e op- cionais, e na obtenção de quaisquer informações requisitadas pela Governança do ecossistema e pelo Banco Central do Brasil que envolva a solução contratada.').
et_provenance('c046_2024_et_00023','et_ocs_046_2024',paragraphs([23])).
et_provenance_page('c046_2024_et_00023','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00023','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00024','ET 2.5','2.5. Deverão estar inclusos no valor total do Contrato e nos pagamentos feitos pelo BNDES à CONTRATADA, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do Contrato.').
clause_of('c046_2024_et_00024','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',24,'2.5. Deverão estar inclusos no valor total do Contrato e nos pagamentos feitos pelo BNDES à CONTRATADA, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do Contrato.').
et_source_item('et_ocs_046_2024',24,'2.5').
et_source_location('et_ocs_046_2024',24,pages([26])).
et_specification('et_ocs_046_2024',24,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.5. Deverão estar inclusos no valor total do Contrato e nos pagamentos feitos pelo BNDES à CONTRATADA, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do Contrato.').
et_provenance('c046_2024_et_00024','et_ocs_046_2024',paragraphs([24])).
et_provenance_page('c046_2024_et_00024','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00024','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00025','ET 2.6','2.6. Todos os custos de mão de obra, tributos e serviços necessários para execução do Contrato serão de responsabilidade da CONTRATADA.').
clause_of('c046_2024_et_00025','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',25,'2.6. Todos os custos de mão de obra, tributos e serviços necessários para execução do Contrato serão de responsabilidade da CONTRATADA.').
et_source_item('et_ocs_046_2024',25,'2.6').
et_source_location('et_ocs_046_2024',25,pages([26])).
et_specification('et_ocs_046_2024',25,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.6. Todos os custos de mão de obra, tributos e serviços necessários para execução do Contrato serão de responsabilidade da CONTRATADA.').
et_provenance('c046_2024_et_00025','et_ocs_046_2024',paragraphs([25])).
et_provenance_page('c046_2024_et_00025','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00025','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00026','ET 2.7','2.7. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do Contrato.').
clause_of('c046_2024_et_00026','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',26,'2.7. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do Contrato.').
et_source_item('et_ocs_046_2024',26,'2.7').
et_source_location('et_ocs_046_2024',26,pages([26])).
et_specification('et_ocs_046_2024',26,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.7. A CONTRATADA deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do Contrato.').
et_provenance('c046_2024_et_00026','et_ocs_046_2024',paragraphs([26])).
et_provenance_page('c046_2024_et_00026','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00026','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00027','ET 2.8','2.8. O BNDES poderá, a qualquer momento, realizar diligências complementares para a ve- rificação das informações enviadas pela CONTRATADA assim como para comprova- ção que a solução contratada atende a todos os requisitos técnicos descritos por este documento.').
clause_of('c046_2024_et_00027','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',27,'2.8. O BNDES poderá, a qualquer momento, realizar diligências complementares para a ve- rificação das informações enviadas pela CONTRATADA assim como para comprova- ção que a solução contratada atende a todos os requisitos técnicos descritos por este documento.').
et_source_item('et_ocs_046_2024',27,'2.8').
et_source_location('et_ocs_046_2024',27,pages([26])).
et_specification('et_ocs_046_2024',27,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.8. O BNDES poderá, a qualquer momento, realizar diligências complementares para a ve- rificação das informações enviadas pela CONTRATADA assim como para comprova- ção que a solução contratada atende a todos os requisitos técnicos descritos por este documento.').
et_provenance('c046_2024_et_00027','et_ocs_046_2024',paragraphs([27])).
et_provenance_page('c046_2024_et_00027','et_ocs_046_2024',pages([26])).
et_clause_scope('c046_2024_et_00027','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00028','ET 2.9','2.9. A CONTRATADA deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES, solucionar eventuais dúvidas sobre os relatórios mensais (conforme Item 4.3.3) e fazer a priorização do atendimento junto ao fabricante, caso houver. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Bra- sil.').
clause_of('c046_2024_et_00028','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',28,'2.9. A CONTRATADA deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES, solucionar eventuais dúvidas sobre os relatórios mensais (conforme Item 4.3.3) e fazer a priorização do atendimento junto ao fabricante, caso houver. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Bra- sil.').
et_source_item('et_ocs_046_2024',28,'2.9').
et_source_location('et_ocs_046_2024',28,pages([27])).
et_specification('et_ocs_046_2024',28,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.9. A CONTRATADA deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES, solucionar eventuais dúvidas sobre os relatórios mensais (conforme Item 4.3.3) e fazer a priorização do atendimento junto ao fabricante, caso houver. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Bra- sil.').
et_provenance('c046_2024_et_00028','et_ocs_046_2024',paragraphs([28])).
et_provenance_page('c046_2024_et_00028','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00028','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00029','ET 2.10','2.10. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, com a finalidade de tratar questões referentes ao Contrato.').
clause_of('c046_2024_et_00029','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',29,'2.10. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, com a finalidade de tratar questões referentes ao Contrato.').
et_source_item('et_ocs_046_2024',29,'2.10').
et_source_location('et_ocs_046_2024',29,pages([27])).
et_specification('et_ocs_046_2024',29,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','2.10. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, com a finalidade de tratar questões referentes ao Contrato.').
et_provenance('c046_2024_et_00029','et_ocs_046_2024',paragraphs([29])).
et_provenance_page('c046_2024_et_00029','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00029','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00030','ET 3','3. DESCRIÇÃO DO OBJETO').
clause_of('c046_2024_et_00030','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',30,'3. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_046_2024',30,'3').
et_source_location('et_ocs_046_2024',30,pages([27])).
et_specification('et_ocs_046_2024',30,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3. DESCRIÇÃO DO OBJETO').
et_provenance('c046_2024_et_00030','et_ocs_046_2024',paragraphs([30])).
et_provenance_page('c046_2024_et_00030','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00030','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00031','ET 3.1','3.1. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
clause_of('c046_2024_et_00031','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',31,'3.1. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
et_source_item('et_ocs_046_2024',31,'3.1').
et_source_location('et_ocs_046_2024',31,pages([27])).
et_specification('et_ocs_046_2024',31,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
et_provenance('c046_2024_et_00031','et_ocs_046_2024',paragraphs([31])).
et_provenance_page('c046_2024_et_00031','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00031','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00032','ET 3.1.1','3.1.1. A CONTRATADA deverá oferecer uma solução em nuvem, no modelo Software as a Service (SaaS), para gerenciamento das APIs do BNDES, tanto as de negócio quanto as do Open Finance Brasil.').
clause_of('c046_2024_et_00032','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',32,'3.1.1. A CONTRATADA deverá oferecer uma solução em nuvem, no modelo Software as a Service (SaaS), para gerenciamento das APIs do BNDES, tanto as de negócio quanto as do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',32,'3.1.1').
et_source_location('et_ocs_046_2024',32,pages([27])).
et_specification('et_ocs_046_2024',32,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.1. A CONTRATADA deverá oferecer uma solução em nuvem, no modelo Software as a Service (SaaS), para gerenciamento das APIs do BNDES, tanto as de negócio quanto as do Open Finance Brasil.').
et_provenance('c046_2024_et_00032','et_ocs_046_2024',paragraphs([32])).
et_provenance_page('c046_2024_et_00032','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00032','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00033','ET 3.1.2','3.1.2. Deverá ser disponibilizado para o BNDES três instâncias da solução (também refe- renciado por este documento como “ambientes”) distintas e isoladas entre si, porém idênticas do ponto de vista de funcionalidades e modo de uso. Uma delas será utili- zada como produção, onde requisições e dados reais dos clientes do BNDES serão trafegados; as duas demais serão para desenvolvimento e homologação das APIs.').
clause_of('c046_2024_et_00033','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',33,'3.1.2. Deverá ser disponibilizado para o BNDES três instâncias da solução (também refe- renciado por este documento como “ambientes”) distintas e isoladas entre si, porém idênticas do ponto de vista de funcionalidades e modo de uso. Uma delas será utili- zada como produção, onde requisições e dados reais dos clientes do BNDES serão trafegados; as duas demais serão para desenvolvimento e homologação das APIs.').
et_source_item('et_ocs_046_2024',33,'3.1.2').
et_source_location('et_ocs_046_2024',33,pages([27])).
et_specification('et_ocs_046_2024',33,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.2. Deverá ser disponibilizado para o BNDES três instâncias da solução (também refe- renciado por este documento como “ambientes”) distintas e isoladas entre si, porém idênticas do ponto de vista de funcionalidades e modo de uso. Uma delas será utili- zada como produção, onde requisições e dados reais dos clientes do BNDES serão trafegados; as duas demais serão para desenvolvimento e homologação das APIs.').
et_provenance('c046_2024_et_00033','et_ocs_046_2024',paragraphs([33])).
et_provenance_page('c046_2024_et_00033','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00033','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00034','ET 3.1.3','3.1.3. A CONTRATADA poderá oferecer como solução uma plataforma única, por ambi- ente, que irá receber e tratar as requisições tanto às APIs de negócio quanto às do Open Finance Brasil, ou poderá oferecer instâncias separadas (com URLs distintas, por exemplo) para cada um desse subconjunto de APIs.').
clause_of('c046_2024_et_00034','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',34,'3.1.3. A CONTRATADA poderá oferecer como solução uma plataforma única, por ambi- ente, que irá receber e tratar as requisições tanto às APIs de negócio quanto às do Open Finance Brasil, ou poderá oferecer instâncias separadas (com URLs distintas, por exemplo) para cada um desse subconjunto de APIs.').
et_source_item('et_ocs_046_2024',34,'3.1.3').
et_source_location('et_ocs_046_2024',34,pages([27])).
et_specification('et_ocs_046_2024',34,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.3. A CONTRATADA poderá oferecer como solução uma plataforma única, por ambi- ente, que irá receber e tratar as requisições tanto às APIs de negócio quanto às do Open Finance Brasil, ou poderá oferecer instâncias separadas (com URLs distintas, por exemplo) para cada um desse subconjunto de APIs.').
et_provenance('c046_2024_et_00034','et_ocs_046_2024',paragraphs([34])).
et_provenance_page('c046_2024_et_00034','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00034','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00035','ET 3.1.3.1','3.1.3.1. No caso do uso de instâncias separadas, a forma de uso (tanto manual, via nave- gação por browsers, ou através do uso das APIs administrativas, para realização de integrações, pelo BNDES) deverá ser idêntica, a fim de minimizar os custos administrativos e de uso pela equipe técnica e pelos clientes do BNDES.').
clause_of('c046_2024_et_00035','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',35,'3.1.3.1. No caso do uso de instâncias separadas, a forma de uso (tanto manual, via nave- gação por browsers, ou através do uso das APIs administrativas, para realização de integrações, pelo BNDES) deverá ser idêntica, a fim de minimizar os custos administrativos e de uso pela equipe técnica e pelos clientes do BNDES.').
et_source_item('et_ocs_046_2024',35,'3.1.3.1').
et_source_location('et_ocs_046_2024',35,pages([27])).
et_specification('et_ocs_046_2024',35,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.3.1. No caso do uso de instâncias separadas, a forma de uso (tanto manual, via nave- gação por browsers, ou através do uso das APIs administrativas, para realização de integrações, pelo BNDES) deverá ser idêntica, a fim de minimizar os custos administrativos e de uso pela equipe técnica e pelos clientes do BNDES.').
et_provenance('c046_2024_et_00035','et_ocs_046_2024',paragraphs([35])).
et_provenance_page('c046_2024_et_00035','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00035','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00036','ET 3.1.4','3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021.').
clause_of('c046_2024_et_00036','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',36,'3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021.').
et_source_item('et_ocs_046_2024',36,'3.1.4').
et_source_location('et_ocs_046_2024',36,pages([27])).
et_specification('et_ocs_046_2024',36,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021.').
et_provenance('c046_2024_et_00036','et_ocs_046_2024',paragraphs([36])).
et_provenance_page('c046_2024_et_00036','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00036','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00037','ET 3.1.5','3.1.5. A solução deverá oferecer, minimamente:').
clause_of('c046_2024_et_00037','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',37,'3.1.5. A solução deverá oferecer, minimamente:').
et_source_item('et_ocs_046_2024',37,'3.1.5').
et_source_location('et_ocs_046_2024',37,pages([27])).
et_specification('et_ocs_046_2024',37,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5. A solução deverá oferecer, minimamente:').
et_provenance('c046_2024_et_00037','et_ocs_046_2024',paragraphs([37])).
et_provenance_page('c046_2024_et_00037','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00037','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00038','ET 3.1.5.1','3.1.5.1. Portal do Desenvolvedor: Local onde clientes do BNDES poderão se cadastrar, criar e configurar suas aplicações, buscar e visualizar a documentação das APIs disponíveis, assim como se inscrever ou solicitar seu uso;').
clause_of('c046_2024_et_00038','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',38,'3.1.5.1. Portal do Desenvolvedor: Local onde clientes do BNDES poderão se cadastrar, criar e configurar suas aplicações, buscar e visualizar a documentação das APIs disponíveis, assim como se inscrever ou solicitar seu uso;').
et_source_item('et_ocs_046_2024',38,'3.1.5.1').
et_source_location('et_ocs_046_2024',38,pages([27])).
et_specification('et_ocs_046_2024',38,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.1. Portal do Desenvolvedor: Local onde clientes do BNDES poderão se cadastrar, criar e configurar suas aplicações, buscar e visualizar a documentação das APIs disponíveis, assim como se inscrever ou solicitar seu uso;').
et_provenance('c046_2024_et_00038','et_ocs_046_2024',paragraphs([38])).
et_provenance_page('c046_2024_et_00038','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_et_00038','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00039','ET 3.1.5.2','3.1.5.2. Portal de Administração: Local onde os técnicos do BNDES, com perfil de “ad- ministrador da solução”, poderão visualizar e realizar configurações globais da plataforma assim como definir as políticas de uso das APIs;').
clause_of('c046_2024_et_00039','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',39,'3.1.5.2. Portal de Administração: Local onde os técnicos do BNDES, com perfil de “ad- ministrador da solução”, poderão visualizar e realizar configurações globais da plataforma assim como definir as políticas de uso das APIs;').
et_source_item('et_ocs_046_2024',39,'3.1.5.2').
et_source_location('et_ocs_046_2024',39,pages([28])).
et_specification('et_ocs_046_2024',39,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.2. Portal de Administração: Local onde os técnicos do BNDES, com perfil de “ad- ministrador da solução”, poderão visualizar e realizar configurações globais da plataforma assim como definir as políticas de uso das APIs;').
et_provenance('c046_2024_et_00039','et_ocs_046_2024',paragraphs([39])).
et_provenance_page('c046_2024_et_00039','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00039','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00040','ET 3.1.5.3','3.1.5.3. Portal de Publicação: Local onde os técnicos do BNDES, com o perfil de “desen- volvedor de APIs”, poderão criar e editar as APIs, assim como visualizar e realizar a gestão do ciclo de vida das APIs. Deverá existir (ou ser possível definir) um perfil que conceda apenas leitura dessas informações para grupos de usuários. A solu- ção deverá ser compatível com as especificações OpenAPI 2.0 e 3.0;').
clause_of('c046_2024_et_00040','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',40,'3.1.5.3. Portal de Publicação: Local onde os técnicos do BNDES, com o perfil de “desen- volvedor de APIs”, poderão criar e editar as APIs, assim como visualizar e realizar a gestão do ciclo de vida das APIs. Deverá existir (ou ser possível definir) um perfil que conceda apenas leitura dessas informações para grupos de usuários. A solu- ção deverá ser compatível com as especificações OpenAPI 2.0 e 3.0;').
et_source_item('et_ocs_046_2024',40,'3.1.5.3').
et_source_location('et_ocs_046_2024',40,pages([28])).
et_specification('et_ocs_046_2024',40,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.3. Portal de Publicação: Local onde os técnicos do BNDES, com o perfil de “desen- volvedor de APIs”, poderão criar e editar as APIs, assim como visualizar e realizar a gestão do ciclo de vida das APIs. Deverá existir (ou ser possível definir) um perfil que conceda apenas leitura dessas informações para grupos de usuários. A solu- ção deverá ser compatível com as especificações OpenAPI 2.0 e 3.0;').
et_provenance('c046_2024_et_00040','et_ocs_046_2024',paragraphs([40])).
et_provenance_page('c046_2024_et_00040','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00040','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00041','ET 3.1.5.4','3.1.5.4. Portal de Análise de Dados: Local onde os técnicos do BNDES, com o perfil de “análise de dados”, poderão visualizar o uso das APIs com a granularidade defi- nida neste documento;').
clause_of('c046_2024_et_00041','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',41,'3.1.5.4. Portal de Análise de Dados: Local onde os técnicos do BNDES, com o perfil de “análise de dados”, poderão visualizar o uso das APIs com a granularidade defi- nida neste documento;').
et_source_item('et_ocs_046_2024',41,'3.1.5.4').
et_source_location('et_ocs_046_2024',41,pages([28])).
et_specification('et_ocs_046_2024',41,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.4. Portal de Análise de Dados: Local onde os técnicos do BNDES, com o perfil de “análise de dados”, poderão visualizar o uso das APIs com a granularidade defi- nida neste documento;').
et_provenance('c046_2024_et_00041','et_ocs_046_2024',paragraphs([41])).
et_provenance_page('c046_2024_et_00041','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00041','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00042','ET 3.1.5.5','3.1.5.5. Gateway de APIs: Componente que será responsável por receber as requisições às APIs e aplicar todos os devidos controles de acesso, segurança e fluxo. Gate- way deverá suportar o “enriquecimento” de informação nas requisições intermedi- adas como, por exemplo, adição cabeçalhos HTTP com identificadores para ras- treamento distribuído (“distributed tracing”) e permitir adicionar controles extras para inicialização de requisições (por exemplo, exigência de certificado de cli- ente/mTLS, limitação de IP ou faixa de IPs de origem, etc.);').
clause_of('c046_2024_et_00042','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',42,'3.1.5.5. Gateway de APIs: Componente que será responsável por receber as requisições às APIs e aplicar todos os devidos controles de acesso, segurança e fluxo. Gate- way deverá suportar o “enriquecimento” de informação nas requisições intermedi- adas como, por exemplo, adição cabeçalhos HTTP com identificadores para ras- treamento distribuído (“distributed tracing”) e permitir adicionar controles extras para inicialização de requisições (por exemplo, exigência de certificado de cli- ente/mTLS, limitação de IP ou faixa de IPs de origem, etc.);').
et_source_item('et_ocs_046_2024',42,'3.1.5.5').
et_source_location('et_ocs_046_2024',42,pages([28])).
et_specification('et_ocs_046_2024',42,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.5. Gateway de APIs: Componente que será responsável por receber as requisições às APIs e aplicar todos os devidos controles de acesso, segurança e fluxo. Gate- way deverá suportar o “enriquecimento” de informação nas requisições intermedi- adas como, por exemplo, adição cabeçalhos HTTP com identificadores para ras- treamento distribuído (“distributed tracing”) e permitir adicionar controles extras para inicialização de requisições (por exemplo, exigência de certificado de cli- ente/mTLS, limitação de IP ou faixa de IPs de origem, etc.);').
et_provenance('c046_2024_et_00042','et_ocs_046_2024',paragraphs([42])).
et_provenance_page('c046_2024_et_00042','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00042','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00043','ET 3.1.5.6','3.1.5.6. Gerenciamento do ciclo de vida das APIs: Gestão das APIs, pelos perfis ade- quados, desde o seu design, testes, publicação e eventual descontinuação. Po- dendo permitir versões distintas das APIs serem expostas em paralelo;').
clause_of('c046_2024_et_00043','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',43,'3.1.5.6. Gerenciamento do ciclo de vida das APIs: Gestão das APIs, pelos perfis ade- quados, desde o seu design, testes, publicação e eventual descontinuação. Po- dendo permitir versões distintas das APIs serem expostas em paralelo;').
et_source_item('et_ocs_046_2024',43,'3.1.5.6').
et_source_location('et_ocs_046_2024',43,pages([28])).
et_specification('et_ocs_046_2024',43,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.6. Gerenciamento do ciclo de vida das APIs: Gestão das APIs, pelos perfis ade- quados, desde o seu design, testes, publicação e eventual descontinuação. Po- dendo permitir versões distintas das APIs serem expostas em paralelo;').
et_provenance('c046_2024_et_00043','et_ocs_046_2024',paragraphs([43])).
et_provenance_page('c046_2024_et_00043','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00043','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00044','ET 3.1.5.7','3.1.5.7. Definição de Políticas de Controle de Fluxo de Acesso (Rate Limiting e Throt- tling): A solução deverá permitir a definição de políticas de controle de fluxo de acesso às APIs ou endpoints (por exemplo, os de obtenção de tokens de acesso), assim como definir controles globais. Deverá ser permitido definir quantidade má- xima de requisições em um determinado período (segundos, minutos, horas e dias), por IP ou range de IPs de origem, por aplicação (service provider), atributos de JWT ou cabeçalhos HTTP. Deverá ser permitido a criação de regras com a combinação das anteriormente descritas;').
clause_of('c046_2024_et_00044','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',44,'3.1.5.7. Definição de Políticas de Controle de Fluxo de Acesso (Rate Limiting e Throt- tling): A solução deverá permitir a definição de políticas de controle de fluxo de acesso às APIs ou endpoints (por exemplo, os de obtenção de tokens de acesso), assim como definir controles globais. Deverá ser permitido definir quantidade má- xima de requisições em um determinado período (segundos, minutos, horas e dias), por IP ou range de IPs de origem, por aplicação (service provider), atributos de JWT ou cabeçalhos HTTP. Deverá ser permitido a criação de regras com a combinação das anteriormente descritas;').
et_source_item('et_ocs_046_2024',44,'3.1.5.7').
et_source_location('et_ocs_046_2024',44,pages([28])).
et_specification('et_ocs_046_2024',44,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.7. Definição de Políticas de Controle de Fluxo de Acesso (Rate Limiting e Throt- tling): A solução deverá permitir a definição de políticas de controle de fluxo de acesso às APIs ou endpoints (por exemplo, os de obtenção de tokens de acesso), assim como definir controles globais. Deverá ser permitido definir quantidade má- xima de requisições em um determinado período (segundos, minutos, horas e dias), por IP ou range de IPs de origem, por aplicação (service provider), atributos de JWT ou cabeçalhos HTTP. Deverá ser permitido a criação de regras com a combinação das anteriormente descritas;').
et_provenance('c046_2024_et_00044','et_ocs_046_2024',paragraphs([44])).
et_provenance_page('c046_2024_et_00044','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00044','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00045','ET 3.1.5.8','3.1.5.8. Administração por APIs: Deverá ser possível a gestão (criação, edição, listagem e remoção) das APIs, das políticas de controle de fluxo de acesso e da solução em geral por APIs administrativas, protegidas por perfis adequados de acesso. Todas as atividades de gestão, oferecidas pela interface gráfica web da solução, deverão ser possíveis de serem realizadas por APIs administrativas, para que seja viável a construção de integrações e automações pelo BNDES;').
clause_of('c046_2024_et_00045','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',45,'3.1.5.8. Administração por APIs: Deverá ser possível a gestão (criação, edição, listagem e remoção) das APIs, das políticas de controle de fluxo de acesso e da solução em geral por APIs administrativas, protegidas por perfis adequados de acesso. Todas as atividades de gestão, oferecidas pela interface gráfica web da solução, deverão ser possíveis de serem realizadas por APIs administrativas, para que seja viável a construção de integrações e automações pelo BNDES;').
et_source_item('et_ocs_046_2024',45,'3.1.5.8').
et_source_location('et_ocs_046_2024',45,pages([28])).
et_specification('et_ocs_046_2024',45,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.8. Administração por APIs: Deverá ser possível a gestão (criação, edição, listagem e remoção) das APIs, das políticas de controle de fluxo de acesso e da solução em geral por APIs administrativas, protegidas por perfis adequados de acesso. Todas as atividades de gestão, oferecidas pela interface gráfica web da solução, deverão ser possíveis de serem realizadas por APIs administrativas, para que seja viável a construção de integrações e automações pelo BNDES;').
et_provenance('c046_2024_et_00045','et_ocs_046_2024',paragraphs([45])).
et_provenance_page('c046_2024_et_00045','et_ocs_046_2024',pages([28])).
et_clause_scope('c046_2024_et_00045','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00046','ET 3.1.5.9','3.1.5.9. Integração com o Provedor de Identidades do BNDES: A solução deverá se integrar com provedor de identidades dos BNDES, onde todos os usuários inter- nos e externos da solução contratada realizarão a autenticação e, opcionalmente, autorização, com os devidos limites de acesso e conforme perfis pré-definidos e especificações detalhadas no Item 3.1.30. A solução deverá suportar, também, o direcionamento de novos usuários para seu cadastro e edição de perfil no prove- dor de identidades e/ou em aplicação do BNDES dedicada a gestão das informa- ções desses usuários. A CONTRATADA deverá realizar as customizações neces- sárias na solução contratada para a completa execução desses fluxos com su- cesso;').
clause_of('c046_2024_et_00046','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',46,'3.1.5.9. Integração com o Provedor de Identidades do BNDES: A solução deverá se integrar com provedor de identidades dos BNDES, onde todos os usuários inter- nos e externos da solução contratada realizarão a autenticação e, opcionalmente, autorização, com os devidos limites de acesso e conforme perfis pré-definidos e especificações detalhadas no Item 3.1.30. A solução deverá suportar, também, o direcionamento de novos usuários para seu cadastro e edição de perfil no prove- dor de identidades e/ou em aplicação do BNDES dedicada a gestão das informa- ções desses usuários. A CONTRATADA deverá realizar as customizações neces- sárias na solução contratada para a completa execução desses fluxos com su- cesso;').
et_source_item('et_ocs_046_2024',46,'3.1.5.9').
et_source_location('et_ocs_046_2024',46,pages([29])).
et_specification('et_ocs_046_2024',46,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.9. Integração com o Provedor de Identidades do BNDES: A solução deverá se integrar com provedor de identidades dos BNDES, onde todos os usuários inter- nos e externos da solução contratada realizarão a autenticação e, opcionalmente, autorização, com os devidos limites de acesso e conforme perfis pré-definidos e especificações detalhadas no Item 3.1.30. A solução deverá suportar, também, o direcionamento de novos usuários para seu cadastro e edição de perfil no prove- dor de identidades e/ou em aplicação do BNDES dedicada a gestão das informa- ções desses usuários. A CONTRATADA deverá realizar as customizações neces- sárias na solução contratada para a completa execução desses fluxos com su- cesso;').
et_provenance('c046_2024_et_00046','et_ocs_046_2024',paragraphs([46])).
et_provenance_page('c046_2024_et_00046','et_ocs_046_2024',pages([29])).
et_clause_scope('c046_2024_et_00046','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00047','ET 3.1.5.10','3.1.5.10. Fluxo de Aprovação para Pedidos de Uso: A solução deverá permitir a definição de fluxos de aprovação para pedidos de criação de aplicações (service providers) e subscrição de APIs, solicitados por usuários externos do BNDES. A autorização, ou não, desses pedidos será realizada por usuários do BNDES com perfil de “apro- vador”, via interface gráfica web da solução;').
clause_of('c046_2024_et_00047','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',47,'3.1.5.10. Fluxo de Aprovação para Pedidos de Uso: A solução deverá permitir a definição de fluxos de aprovação para pedidos de criação de aplicações (service providers) e subscrição de APIs, solicitados por usuários externos do BNDES. A autorização, ou não, desses pedidos será realizada por usuários do BNDES com perfil de “apro- vador”, via interface gráfica web da solução;').
et_source_item('et_ocs_046_2024',47,'3.1.5.10').
et_source_location('et_ocs_046_2024',47,pages([29])).
et_specification('et_ocs_046_2024',47,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.10. Fluxo de Aprovação para Pedidos de Uso: A solução deverá permitir a definição de fluxos de aprovação para pedidos de criação de aplicações (service providers) e subscrição de APIs, solicitados por usuários externos do BNDES. A autorização, ou não, desses pedidos será realizada por usuários do BNDES com perfil de “apro- vador”, via interface gráfica web da solução;').
et_provenance('c046_2024_et_00047','et_ocs_046_2024',paragraphs([47])).
et_provenance_page('c046_2024_et_00047','et_ocs_046_2024',pages([29])).
et_clause_scope('c046_2024_et_00047','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00048','ET 3.1.5.11','3.1.5.11. Registro de Eventos: Todos os eventos relevantes ocorridos na plataforma de- vem ser registrados e associados ao seu dia e horário – com o registro de time- zone, no fuso Universal Time Coordinated (UTC) e sincronizado com fontes con- fiáveis de tempo – assim como indicar o usuário que o produziu, além de outras informações adicionais pertinentes. Deverá ser possível o acesso a esses regis- tros de eventos, por parte do BNDES, via APIs administrativas e via interface grá- fica web, com os devidos controles de segurança. Abaixo segue a lista mínima de eventos que devem ser registrados: • Requisições recebidas às APIs (inclusive às administrativas da solução) e aos endpoints de geração e gestão de tokens de acesso, com informação de código HTTP de retorno, tempo de resposta (diferenciando o tempo de tratamento pelo gateway e pelo backend do BNDES), IP de origem e infor- mações para rastreio de transações (por exemplo, x-fapi-interac- tion-id); • Criação, edição e remoção de APIs; • Criação, edição e remoção de aplicações (service providers); • Criação, edição e remoção de políticas de controle de fluxo de acesso; • Subscrição e remoção de subscrição das aplicações às APIs; • Aprovação de criação de aplicações ou subscrição de APIs; • Alterações nas configurações da plataforma; • Eventos de autenticação (com sucesso ou falha) no acesso à plataforma, caso haja usuários locais controlados pela CONTRATADA.').
clause_of('c046_2024_et_00048','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',48,'3.1.5.11. Registro de Eventos: Todos os eventos relevantes ocorridos na plataforma de- vem ser registrados e associados ao seu dia e horário – com o registro de time- zone, no fuso Universal Time Coordinated (UTC) e sincronizado com fontes con- fiáveis de tempo – assim como indicar o usuário que o produziu, além de outras informações adicionais pertinentes. Deverá ser possível o acesso a esses regis- tros de eventos, por parte do BNDES, via APIs administrativas e via interface grá- fica web, com os devidos controles de segurança. Abaixo segue a lista mínima de eventos que devem ser registrados: • Requisições recebidas às APIs (inclusive às administrativas da solução) e aos endpoints de geração e gestão de tokens de acesso, com informação de código HTTP de retorno, tempo de resposta (diferenciando o tempo de tratamento pelo gateway e pelo backend do BNDES), IP de origem e infor- mações para rastreio de transações (por exemplo, x-fapi-interac- tion-id); • Criação, edição e remoção de APIs; • Criação, edição e remoção de aplicações (service providers); • Criação, edição e remoção de políticas de controle de fluxo de acesso; • Subscrição e remoção de subscrição das aplicações às APIs; • Aprovação de criação de aplicações ou subscrição de APIs; • Alterações nas configurações da plataforma; • Eventos de autenticação (com sucesso ou falha) no acesso à plataforma, caso haja usuários locais controlados pela CONTRATADA.').
et_source_item('et_ocs_046_2024',48,'3.1.5.11').
et_source_location('et_ocs_046_2024',48,pages([29])).
et_specification('et_ocs_046_2024',48,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.11. Registro de Eventos: Todos os eventos relevantes ocorridos na plataforma de- vem ser registrados e associados ao seu dia e horário – com o registro de time- zone, no fuso Universal Time Coordinated (UTC) e sincronizado com fontes con- fiáveis de tempo – assim como indicar o usuário que o produziu, além de outras informações adicionais pertinentes. Deverá ser possível o acesso a esses regis- tros de eventos, por parte do BNDES, via APIs administrativas e via interface grá- fica web, com os devidos controles de segurança. Abaixo segue a lista mínima de eventos que devem ser registrados: • Requisições recebidas às APIs (inclusive às administrativas da solução) e aos endpoints de geração e gestão de tokens de acesso, com informação de código HTTP de retorno, tempo de resposta (diferenciando o tempo de tratamento pelo gateway e pelo backend do BNDES), IP de origem e infor- mações para rastreio de transações (por exemplo, x-fapi-interac- tion-id); • Criação, edição e remoção de APIs; • Criação, edição e remoção de aplicações (service providers); • Criação, edição e remoção de políticas de controle de fluxo de acesso; • Subscrição e remoção de subscrição das aplicações às APIs; • Aprovação de criação de aplicações ou subscrição de APIs; • Alterações nas configurações da plataforma; • Eventos de autenticação (com sucesso ou falha) no acesso à plataforma, caso haja usuários locais controlados pela CONTRATADA.').
et_provenance('c046_2024_et_00048','et_ocs_046_2024',paragraphs([48])).
et_provenance_page('c046_2024_et_00048','et_ocs_046_2024',pages([29])).
et_clause_scope('c046_2024_et_00048','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00049','ET 3.1.5.12','3.1.5.12. Integração com o backend do BNDES: O gateway da solução deverá se integrar com o backend do BNDES, onde estarão implementadas as APIs, por VPNs IPSec ou autenticação mútua (mTLS) com uso de protocolo TLS 1.2 (ou superior). Para essa integração, a CONTRATADA deverá informar um conjunto de IPs origem da solução que serão configurados como permitidos a realizar requisições ao bac- kend do BNDES.').
clause_of('c046_2024_et_00049','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',49,'3.1.5.12. Integração com o backend do BNDES: O gateway da solução deverá se integrar com o backend do BNDES, onde estarão implementadas as APIs, por VPNs IPSec ou autenticação mútua (mTLS) com uso de protocolo TLS 1.2 (ou superior). Para essa integração, a CONTRATADA deverá informar um conjunto de IPs origem da solução que serão configurados como permitidos a realizar requisições ao bac- kend do BNDES.').
et_source_item('et_ocs_046_2024',49,'3.1.5.12').
et_source_location('et_ocs_046_2024',49,pages([30])).
et_specification('et_ocs_046_2024',49,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.12. Integração com o backend do BNDES: O gateway da solução deverá se integrar com o backend do BNDES, onde estarão implementadas as APIs, por VPNs IPSec ou autenticação mútua (mTLS) com uso de protocolo TLS 1.2 (ou superior). Para essa integração, a CONTRATADA deverá informar um conjunto de IPs origem da solução que serão configurados como permitidos a realizar requisições ao bac- kend do BNDES.').
et_provenance('c046_2024_et_00049','et_ocs_046_2024',paragraphs([49])).
et_provenance_page('c046_2024_et_00049','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00049','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00050','ET 3.1.5.13','3.1.5.13. Protocolos de Mercado: A solução deverá ser compatível com os principais pro- tocolos de mercado3 reconhecidos e abertos para autenticação e autorização, in- tegração, definição e uso seguro das APIs (em especial, as financeiras), nas ver- sões mais recentes e sem vulnerabilidades conhecidas. Podemos citar: OAuth 2.0, OpenID Connect, FAPI Advanced Profile, SAML, REST, SOAP, JWT e relaciona- dos (JWE, JWKS, JWK, JWKS, etc.), JSON, XML, TLS/SSL, mutual-TLS Client Authentication e Certificate-Bound Access Tokens, OpenAPI, entre outros; além dos exigidos pelo Open Finance Brasil.').
clause_of('c046_2024_et_00050','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',50,'3.1.5.13. Protocolos de Mercado: A solução deverá ser compatível com os principais pro- tocolos de mercado3 reconhecidos e abertos para autenticação e autorização, in- tegração, definição e uso seguro das APIs (em especial, as financeiras), nas ver- sões mais recentes e sem vulnerabilidades conhecidas. Podemos citar: OAuth 2.0, OpenID Connect, FAPI Advanced Profile, SAML, REST, SOAP, JWT e relaciona- dos (JWE, JWKS, JWK, JWKS, etc.), JSON, XML, TLS/SSL, mutual-TLS Client Authentication e Certificate-Bound Access Tokens, OpenAPI, entre outros; além dos exigidos pelo Open Finance Brasil.').
et_source_item('et_ocs_046_2024',50,'3.1.5.13').
et_source_location('et_ocs_046_2024',50,pages([30])).
et_specification('et_ocs_046_2024',50,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.5.13. Protocolos de Mercado: A solução deverá ser compatível com os principais pro- tocolos de mercado3 reconhecidos e abertos para autenticação e autorização, in- tegração, definição e uso seguro das APIs (em especial, as financeiras), nas ver- sões mais recentes e sem vulnerabilidades conhecidas. Podemos citar: OAuth 2.0, OpenID Connect, FAPI Advanced Profile, SAML, REST, SOAP, JWT e relaciona- dos (JWE, JWKS, JWK, JWKS, etc.), JSON, XML, TLS/SSL, mutual-TLS Client Authentication e Certificate-Bound Access Tokens, OpenAPI, entre outros; além dos exigidos pelo Open Finance Brasil.').
et_provenance('c046_2024_et_00050','et_ocs_046_2024',paragraphs([50])).
et_provenance_page('c046_2024_et_00050','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00050','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00051','ET 3.1.6','3.1.6. Todos os eventos gerados e registrados pela solução devem ser retidos por, pelo menos, 180 dias e serão extraídos pelo BNDES via APIs administrativas. A solução deverá oferecer um mecanismo eficiente para essa extração. Seja via API REST (polling) ou via filas/notificações. Não haverá limites a quantidade de registros que poderão ser armazenados, consultados ou transmitidos nesse período.').
clause_of('c046_2024_et_00051','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',51,'3.1.6. Todos os eventos gerados e registrados pela solução devem ser retidos por, pelo menos, 180 dias e serão extraídos pelo BNDES via APIs administrativas. A solução deverá oferecer um mecanismo eficiente para essa extração. Seja via API REST (polling) ou via filas/notificações. Não haverá limites a quantidade de registros que poderão ser armazenados, consultados ou transmitidos nesse período.').
et_source_item('et_ocs_046_2024',51,'3.1.6').
et_source_location('et_ocs_046_2024',51,pages([30])).
et_specification('et_ocs_046_2024',51,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.6. Todos os eventos gerados e registrados pela solução devem ser retidos por, pelo menos, 180 dias e serão extraídos pelo BNDES via APIs administrativas. A solução deverá oferecer um mecanismo eficiente para essa extração. Seja via API REST (polling) ou via filas/notificações. Não haverá limites a quantidade de registros que poderão ser armazenados, consultados ou transmitidos nesse período.').
et_provenance('c046_2024_et_00051','et_ocs_046_2024',paragraphs([51])).
et_provenance_page('c046_2024_et_00051','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00051','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00052','ET 3.1.6.1','3.1.6.1. Todos os custos relacionados a essa transferência de dados devem estar inclusos no Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk e não haverá cobrança adicional.').
clause_of('c046_2024_et_00052','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',52,'3.1.6.1. Todos os custos relacionados a essa transferência de dados devem estar inclusos no Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk e não haverá cobrança adicional.').
et_source_item('et_ocs_046_2024',52,'3.1.6.1').
et_source_location('et_ocs_046_2024',52,pages([30])).
et_specification('et_ocs_046_2024',52,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.6.1. Todos os custos relacionados a essa transferência de dados devem estar inclusos no Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Ser- vice Desk e não haverá cobrança adicional.').
et_provenance('c046_2024_et_00052','et_ocs_046_2024',paragraphs([52])).
et_provenance_page('c046_2024_et_00052','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00052','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00053','ET 3.1.7','3.1.7. A solução deverá oferecer uma API administrativa para consulta da quantidade men- sal de requisições tratadas no período, discriminando o tipo da API (Open Finance ou de negócio), a fim de permitir que o BNDES realize a monitoração automatizada de seu uso, conforme os limites definidos pelo Item 4.2.3.').
clause_of('c046_2024_et_00053','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',53,'3.1.7. A solução deverá oferecer uma API administrativa para consulta da quantidade men- sal de requisições tratadas no período, discriminando o tipo da API (Open Finance ou de negócio), a fim de permitir que o BNDES realize a monitoração automatizada de seu uso, conforme os limites definidos pelo Item 4.2.3.').
et_source_item('et_ocs_046_2024',53,'3.1.7').
et_source_location('et_ocs_046_2024',53,pages([30])).
et_specification('et_ocs_046_2024',53,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.7. A solução deverá oferecer uma API administrativa para consulta da quantidade men- sal de requisições tratadas no período, discriminando o tipo da API (Open Finance ou de negócio), a fim de permitir que o BNDES realize a monitoração automatizada de seu uso, conforme os limites definidos pelo Item 4.2.3.').
et_provenance('c046_2024_et_00053','et_ocs_046_2024',paragraphs([53])).
et_provenance_page('c046_2024_et_00053','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00053','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00054','ET 3.1.8','3.1.8. A solução deve possuir documentação online atualizada e completa, incluindo as ins- truções de uso para as APIs administrativas.').
clause_of('c046_2024_et_00054','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',54,'3.1.8. A solução deve possuir documentação online atualizada e completa, incluindo as ins- truções de uso para as APIs administrativas.').
et_source_item('et_ocs_046_2024',54,'3.1.8').
et_source_location('et_ocs_046_2024',54,pages([30])).
et_specification('et_ocs_046_2024',54,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.8. A solução deve possuir documentação online atualizada e completa, incluindo as ins- truções de uso para as APIs administrativas.').
et_provenance('c046_2024_et_00054','et_ocs_046_2024',paragraphs([54])).
et_provenance_page('c046_2024_et_00054','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00054','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00055','ET 3.1.9','3.1.9. Todos os endereços eletrônicos públicos que dão acesso à solução devem estar dis- poníveis por meio de URLs no domínio “bndes.gov.br” ou outro definido pelo BNDES.').
clause_of('c046_2024_et_00055','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',55,'3.1.9. Todos os endereços eletrônicos públicos que dão acesso à solução devem estar dis- poníveis por meio de URLs no domínio “bndes.gov.br” ou outro definido pelo BNDES.').
et_source_item('et_ocs_046_2024',55,'3.1.9').
et_source_location('et_ocs_046_2024',55,pages([30])).
et_specification('et_ocs_046_2024',55,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.9. Todos os endereços eletrônicos públicos que dão acesso à solução devem estar dis- poníveis por meio de URLs no domínio “bndes.gov.br” ou outro definido pelo BNDES.').
et_provenance('c046_2024_et_00055','et_ocs_046_2024',paragraphs([55])).
et_provenance_page('c046_2024_et_00055','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00055','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00056','ET 3.1.9.1','3.1.9.1. Todos os subdomínios serão definidos pelo BNDES;').
clause_of('c046_2024_et_00056','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',56,'3.1.9.1. Todos os subdomínios serão definidos pelo BNDES;').
et_source_item('et_ocs_046_2024',56,'3.1.9.1').
et_source_location('et_ocs_046_2024',56,pages([30])).
et_specification('et_ocs_046_2024',56,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.9.1. Todos os subdomínios serão definidos pelo BNDES;').
et_provenance('c046_2024_et_00056','et_ocs_046_2024',paragraphs([56])).
et_provenance_page('c046_2024_et_00056','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00056','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00057','ET 3.1.9.2','3.1.9.2. O servidor de DNS (Domain Name System) do BNDES incluirá os registros CNAME (Canonical Name) necessários para apontar para os endereços públicos da solução;').
clause_of('c046_2024_et_00057','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',57,'3.1.9.2. O servidor de DNS (Domain Name System) do BNDES incluirá os registros CNAME (Canonical Name) necessários para apontar para os endereços públicos da solução;').
et_source_item('et_ocs_046_2024',57,'3.1.9.2').
et_source_location('et_ocs_046_2024',57,pages([30])).
et_specification('et_ocs_046_2024',57,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.9.2. O servidor de DNS (Domain Name System) do BNDES incluirá os registros CNAME (Canonical Name) necessários para apontar para os endereços públicos da solução;').
et_provenance('c046_2024_et_00057','et_ocs_046_2024',paragraphs([57])).
et_provenance_page('c046_2024_et_00057','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00057','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00058','ET 3.1.9.3','3.1.9.3. Os certificados necessários para os endereços públicos serão fornecidos pelo BNDES e deverão ser mantidos em segurança, conforme especificado no Item').
clause_of('c046_2024_et_00058','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',58,'3.1.9.3. Os certificados necessários para os endereços públicos serão fornecidos pelo BNDES e deverão ser mantidos em segurança, conforme especificado no Item').
et_source_item('et_ocs_046_2024',58,'3.1.9.3').
et_source_location('et_ocs_046_2024',58,pages([30])).
et_specification('et_ocs_046_2024',58,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.9.3. Os certificados necessários para os endereços públicos serão fornecidos pelo BNDES e deverão ser mantidos em segurança, conforme especificado no Item').
et_provenance('c046_2024_et_00058','et_ocs_046_2024',paragraphs([58])).
et_provenance_page('c046_2024_et_00058','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00058','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00059','ET 3.1.37','3.1.37. Serão consideradas como referência as especificações abertas (RFCs) definidas pela IETF (Internet Engineering Task Force: https://datatracker.ietf.org/) relacionadas ao objeto deste contrato.').
clause_of('c046_2024_et_00059','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',59,'3.1.37. Serão consideradas como referência as especificações abertas (RFCs) definidas pela IETF (Internet Engineering Task Force: https://datatracker.ietf.org/) relacionadas ao objeto deste contrato.').
et_source_item('et_ocs_046_2024',59,'3.1.37').
et_source_location('et_ocs_046_2024',59,pages([30])).
et_specification('et_ocs_046_2024',59,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37. Serão consideradas como referência as especificações abertas (RFCs) definidas pela IETF (Internet Engineering Task Force: https://datatracker.ietf.org/) relacionadas ao objeto deste contrato.').
et_provenance('c046_2024_et_00059','et_ocs_046_2024',paragraphs([59])).
et_provenance_page('c046_2024_et_00059','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_et_00059','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00060','ET 3.1.10','3.1.10. A solução deve permitir a personalização das suas interfaces gráficas web, de forma a permitir a sua conformidade com a identidade visual do BNDES. O GERENCIAMENTO DAS APIs OPEN FINANCE BRASIL').
clause_of('c046_2024_et_00060','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',60,'3.1.10. A solução deve permitir a personalização das suas interfaces gráficas web, de forma a permitir a sua conformidade com a identidade visual do BNDES. O GERENCIAMENTO DAS APIs OPEN FINANCE BRASIL').
et_source_item('et_ocs_046_2024',60,'3.1.10').
et_source_location('et_ocs_046_2024',60,pages([31])).
et_specification('et_ocs_046_2024',60,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.10. A solução deve permitir a personalização das suas interfaces gráficas web, de forma a permitir a sua conformidade com a identidade visual do BNDES. O GERENCIAMENTO DAS APIs OPEN FINANCE BRASIL').
et_provenance('c046_2024_et_00060','et_ocs_046_2024',paragraphs([60])).
et_provenance_page('c046_2024_et_00060','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00060','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00061','ET 3.1.11','3.1.11. A solução contratada, além dos requisitos gerais para um gerenciador de APIs, de- verá implementar todas as especificações técnicas, funcionais e não funcionais es- tabelecidos pelo Open Finance Brasil4, no perfil “transmissor de dados”, assim como todas as eventuais atualizações futuras que venham a ocorrer durante a vigência do Contrato, dentro dos prazos de entrega estipulados pela governança e pelo regula- dor.').
clause_of('c046_2024_et_00061','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',61,'3.1.11. A solução contratada, além dos requisitos gerais para um gerenciador de APIs, de- verá implementar todas as especificações técnicas, funcionais e não funcionais es- tabelecidos pelo Open Finance Brasil4, no perfil “transmissor de dados”, assim como todas as eventuais atualizações futuras que venham a ocorrer durante a vigência do Contrato, dentro dos prazos de entrega estipulados pela governança e pelo regula- dor.').
et_source_item('et_ocs_046_2024',61,'3.1.11').
et_source_location('et_ocs_046_2024',61,pages([31])).
et_specification('et_ocs_046_2024',61,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.11. A solução contratada, além dos requisitos gerais para um gerenciador de APIs, de- verá implementar todas as especificações técnicas, funcionais e não funcionais es- tabelecidos pelo Open Finance Brasil4, no perfil “transmissor de dados”, assim como todas as eventuais atualizações futuras que venham a ocorrer durante a vigência do Contrato, dentro dos prazos de entrega estipulados pela governança e pelo regula- dor.').
et_provenance('c046_2024_et_00061','et_ocs_046_2024',paragraphs([61])).
et_provenance_page('c046_2024_et_00061','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00061','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00062','ET 3.1.12','3.1.12. Para as APIs de dados abertos e transacionais, a solução deverá atuar apenas como um intermediário, aplicando todas as políticas de segurança e eventuais transforma- ções de dados ou “enriquecimento” de informações nas requisições (como, por exemplo, adição de cabeçalho HTTP para identificação de transação).').
clause_of('c046_2024_et_00062','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',62,'3.1.12. Para as APIs de dados abertos e transacionais, a solução deverá atuar apenas como um intermediário, aplicando todas as políticas de segurança e eventuais transforma- ções de dados ou “enriquecimento” de informações nas requisições (como, por exemplo, adição de cabeçalho HTTP para identificação de transação).').
et_source_item('et_ocs_046_2024',62,'3.1.12').
et_source_location('et_ocs_046_2024',62,pages([31])).
et_specification('et_ocs_046_2024',62,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.12. Para as APIs de dados abertos e transacionais, a solução deverá atuar apenas como um intermediário, aplicando todas as políticas de segurança e eventuais transforma- ções de dados ou “enriquecimento” de informações nas requisições (como, por exemplo, adição de cabeçalho HTTP para identificação de transação).').
et_provenance('c046_2024_et_00062','et_ocs_046_2024',paragraphs([62])).
et_provenance_page('c046_2024_et_00062','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00062','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00063','ET 3.1.12.1','3.1.12.1. A implementação funcional dessas APIs será de responsabilidade do BNDES.').
clause_of('c046_2024_et_00063','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',63,'3.1.12.1. A implementação funcional dessas APIs será de responsabilidade do BNDES.').
et_source_item('et_ocs_046_2024',63,'3.1.12.1').
et_source_location('et_ocs_046_2024',63,pages([31])).
et_specification('et_ocs_046_2024',63,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.12.1. A implementação funcional dessas APIs será de responsabilidade do BNDES.').
et_provenance('c046_2024_et_00063','et_ocs_046_2024',paragraphs([63])).
et_provenance_page('c046_2024_et_00063','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00063','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00064','ET 3.1.13','3.1.13. A solução deverá implementar completamente as APIs de Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM), Consentimentos, de Relatórios e Métricas e APIs comuns (Discovery), assim como qualquer eventual API que não seja relativa a dados de negócio sob posse do BNDES e que venha a ser exigido pela governança do Open Finance Brasil durante a vigência do Contrato.').
clause_of('c046_2024_et_00064','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',64,'3.1.13. A solução deverá implementar completamente as APIs de Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM), Consentimentos, de Relatórios e Métricas e APIs comuns (Discovery), assim como qualquer eventual API que não seja relativa a dados de negócio sob posse do BNDES e que venha a ser exigido pela governança do Open Finance Brasil durante a vigência do Contrato.').
et_source_item('et_ocs_046_2024',64,'3.1.13').
et_source_location('et_ocs_046_2024',64,pages([31])).
et_specification('et_ocs_046_2024',64,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.13. A solução deverá implementar completamente as APIs de Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM), Consentimentos, de Relatórios e Métricas e APIs comuns (Discovery), assim como qualquer eventual API que não seja relativa a dados de negócio sob posse do BNDES e que venha a ser exigido pela governança do Open Finance Brasil durante a vigência do Contrato.').
et_provenance('c046_2024_et_00064','et_ocs_046_2024',paragraphs([64])).
et_provenance_page('c046_2024_et_00064','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00064','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00065','ET 3.1.14','3.1.14. A solução deverá oferecer APIs que disponibilizem as informações de uso da solução contratada de maneira a permitir que o BNDES consiga construir automações e inte- grações para atendimento das exigências do BACEN ou governança do Open Fi- nance Brasil, como, por exemplo, para a Plataforma de Coleta de Métrica (PCM).').
clause_of('c046_2024_et_00065','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',65,'3.1.14. A solução deverá oferecer APIs que disponibilizem as informações de uso da solução contratada de maneira a permitir que o BNDES consiga construir automações e inte- grações para atendimento das exigências do BACEN ou governança do Open Fi- nance Brasil, como, por exemplo, para a Plataforma de Coleta de Métrica (PCM).').
et_source_item('et_ocs_046_2024',65,'3.1.14').
et_source_location('et_ocs_046_2024',65,pages([31])).
et_specification('et_ocs_046_2024',65,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.14. A solução deverá oferecer APIs que disponibilizem as informações de uso da solução contratada de maneira a permitir que o BNDES consiga construir automações e inte- grações para atendimento das exigências do BACEN ou governança do Open Fi- nance Brasil, como, por exemplo, para a Plataforma de Coleta de Métrica (PCM).').
et_provenance('c046_2024_et_00065','et_ocs_046_2024',paragraphs([65])).
et_provenance_page('c046_2024_et_00065','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00065','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00066','ET 3.1.15','3.1.15. A solução deve permitir e implementar a convivência de versões das APIs, durante os períodos mínimos e máximos exigido pela governança do Open Finance Brasil.').
clause_of('c046_2024_et_00066','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',66,'3.1.15. A solução deve permitir e implementar a convivência de versões das APIs, durante os períodos mínimos e máximos exigido pela governança do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',66,'3.1.15').
et_source_location('et_ocs_046_2024',66,pages([31])).
et_specification('et_ocs_046_2024',66,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.15. A solução deve permitir e implementar a convivência de versões das APIs, durante os períodos mínimos e máximos exigido pela governança do Open Finance Brasil.').
et_provenance('c046_2024_et_00066','et_ocs_046_2024',paragraphs([66])).
et_provenance_page('c046_2024_et_00066','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00066','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00067','ET 3.1.16','3.1.16. Devido às características de negócio, na corrente data, o BNDES necessita oferecer apenas um conjunto restrito das APIs do Open Finance Brasil, a saber: • Consentimentos; • Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM); • Dados Cadastrais (apenas para pessoa jurídica); • Operações de Crédito – Financiamento; • Resources; • Admins; 4 Ver https://openfinancebrasil.atlassian.net/wiki/spaces/OF/overview').
clause_of('c046_2024_et_00067','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',67,'3.1.16. Devido às características de negócio, na corrente data, o BNDES necessita oferecer apenas um conjunto restrito das APIs do Open Finance Brasil, a saber: • Consentimentos; • Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM); • Dados Cadastrais (apenas para pessoa jurídica); • Operações de Crédito – Financiamento; • Resources; • Admins; 4 Ver https://openfinancebrasil.atlassian.net/wiki/spaces/OF/overview').
et_source_item('et_ocs_046_2024',67,'3.1.16').
et_source_location('et_ocs_046_2024',67,pages([31])).
et_specification('et_ocs_046_2024',67,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.16. Devido às características de negócio, na corrente data, o BNDES necessita oferecer apenas um conjunto restrito das APIs do Open Finance Brasil, a saber: • Consentimentos; • Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM); • Dados Cadastrais (apenas para pessoa jurídica); • Operações de Crédito – Financiamento; • Resources; • Admins; 4 Ver https://openfinancebrasil.atlassian.net/wiki/spaces/OF/overview').
et_provenance('c046_2024_et_00067','et_ocs_046_2024',paragraphs([67])).
et_provenance_page('c046_2024_et_00067','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_et_00067','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00068','ET 3.1.16','• Comuns (Discovery);').
clause_of('c046_2024_et_00068','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',68,'• Comuns (Discovery);').
et_source_item('et_ocs_046_2024',68,'pagina_32').
et_source_location('et_ocs_046_2024',68,pages([32])).
et_specification('et_ocs_046_2024',68,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','• Comuns (Discovery);').
et_provenance('c046_2024_et_00068','et_ocs_046_2024',paragraphs([68])).
et_provenance_page('c046_2024_et_00068','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00068','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00069','ET 3.1.16','• Canais de Atendimentos;').
clause_of('c046_2024_et_00069','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',69,'• Canais de Atendimentos;').
et_source_item('et_ocs_046_2024',69,'pagina_32').
et_source_location('et_ocs_046_2024',69,pages([32])).
et_specification('et_ocs_046_2024',69,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','• Canais de Atendimentos;').
et_provenance('c046_2024_et_00069','et_ocs_046_2024',paragraphs([69])).
et_provenance_page('c046_2024_et_00069','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00069','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00070','ET 3.1.16','• Produtos e Serviços.').
clause_of('c046_2024_et_00070','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',70,'• Produtos e Serviços.').
et_source_item('et_ocs_046_2024',70,'pagina_32').
et_source_location('et_ocs_046_2024',70,pages([32])).
et_specification('et_ocs_046_2024',70,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','• Produtos e Serviços.').
et_provenance('c046_2024_et_00070','et_ocs_046_2024',paragraphs([70])).
et_provenance_page('c046_2024_et_00070','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00070','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00071','ET 3.1.16.1','3.1.16.1. Embora, no momento da publicação deste Edital, o conjunto de APIs obrigatórias para BNDES seja reduzido em relação ao conjunto total de APIs da especificação Open Finance a solução contratada deverá suportar a adição e configuração de qualquer nova API, seja por motivação regulatória ou seja por alteração de negó- cio do BNDES.').
clause_of('c046_2024_et_00071','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',71,'3.1.16.1. Embora, no momento da publicação deste Edital, o conjunto de APIs obrigatórias para BNDES seja reduzido em relação ao conjunto total de APIs da especificação Open Finance a solução contratada deverá suportar a adição e configuração de qualquer nova API, seja por motivação regulatória ou seja por alteração de negó- cio do BNDES.').
et_source_item('et_ocs_046_2024',71,'3.1.16.1').
et_source_location('et_ocs_046_2024',71,pages([32])).
et_specification('et_ocs_046_2024',71,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.16.1. Embora, no momento da publicação deste Edital, o conjunto de APIs obrigatórias para BNDES seja reduzido em relação ao conjunto total de APIs da especificação Open Finance a solução contratada deverá suportar a adição e configuração de qualquer nova API, seja por motivação regulatória ou seja por alteração de negó- cio do BNDES.').
et_provenance('c046_2024_et_00071','et_ocs_046_2024',paragraphs([71])).
et_provenance_page('c046_2024_et_00071','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00071','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00072','ET 3.1.17','3.1.17. Os consentimentos criados pelos usuários finais deverão ser persistidos de maneira segura pela solução e deverá ser possível consulta a esses dados pelo BNDES, com o devido controle de autorização, via APIs administrativas.').
clause_of('c046_2024_et_00072','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',72,'3.1.17. Os consentimentos criados pelos usuários finais deverão ser persistidos de maneira segura pela solução e deverá ser possível consulta a esses dados pelo BNDES, com o devido controle de autorização, via APIs administrativas.').
et_source_item('et_ocs_046_2024',72,'3.1.17').
et_source_location('et_ocs_046_2024',72,pages([32])).
et_specification('et_ocs_046_2024',72,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.17. Os consentimentos criados pelos usuários finais deverão ser persistidos de maneira segura pela solução e deverá ser possível consulta a esses dados pelo BNDES, com o devido controle de autorização, via APIs administrativas.').
et_provenance('c046_2024_et_00072','et_ocs_046_2024',paragraphs([72])).
et_provenance_page('c046_2024_et_00072','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00072','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00073','ET 3.1.18','3.1.18. O Fluxo de Consentimento deverá prever a integração com uma aplicação desenvol- vida e executada nos servidores do BNDES, que receberá as informações necessá- rias para realizar a autenticação do usuário final, validando suas credenciais e even- tuais informações adicionais exigidas pelo BNDES (por exemplo, CNPJ), e reenviará à solução contratada a resposta desse fluxo (sucesso ou falha).').
clause_of('c046_2024_et_00073','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',73,'3.1.18. O Fluxo de Consentimento deverá prever a integração com uma aplicação desenvol- vida e executada nos servidores do BNDES, que receberá as informações necessá- rias para realizar a autenticação do usuário final, validando suas credenciais e even- tuais informações adicionais exigidas pelo BNDES (por exemplo, CNPJ), e reenviará à solução contratada a resposta desse fluxo (sucesso ou falha).').
et_source_item('et_ocs_046_2024',73,'3.1.18').
et_source_location('et_ocs_046_2024',73,pages([32])).
et_specification('et_ocs_046_2024',73,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.18. O Fluxo de Consentimento deverá prever a integração com uma aplicação desenvol- vida e executada nos servidores do BNDES, que receberá as informações necessá- rias para realizar a autenticação do usuário final, validando suas credenciais e even- tuais informações adicionais exigidas pelo BNDES (por exemplo, CNPJ), e reenviará à solução contratada a resposta desse fluxo (sucesso ou falha).').
et_provenance('c046_2024_et_00073','et_ocs_046_2024',paragraphs([73])).
et_provenance_page('c046_2024_et_00073','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00073','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00074','ET 3.1.18.1','3.1.18.1. Nessa integração deverá ser trafegado o menor conjunto possível de informações do usuário final necessário para a autenticação;').
clause_of('c046_2024_et_00074','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',74,'3.1.18.1. Nessa integração deverá ser trafegado o menor conjunto possível de informações do usuário final necessário para a autenticação;').
et_source_item('et_ocs_046_2024',74,'3.1.18.1').
et_source_location('et_ocs_046_2024',74,pages([32])).
et_specification('et_ocs_046_2024',74,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.18.1. Nessa integração deverá ser trafegado o menor conjunto possível de informações do usuário final necessário para a autenticação;').
et_provenance('c046_2024_et_00074','et_ocs_046_2024',paragraphs([74])).
et_provenance_page('c046_2024_et_00074','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00074','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00075','ET 3.1.18.2','3.1.18.2. A solução deverá suportar o tratamento de diferentes casos de erro de autentica- ção, de forma a serem retornadas mensagens adequadas aos usuários finais.').
clause_of('c046_2024_et_00075','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',75,'3.1.18.2. A solução deverá suportar o tratamento de diferentes casos de erro de autentica- ção, de forma a serem retornadas mensagens adequadas aos usuários finais.').
et_source_item('et_ocs_046_2024',75,'3.1.18.2').
et_source_location('et_ocs_046_2024',75,pages([32])).
et_specification('et_ocs_046_2024',75,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.18.2. A solução deverá suportar o tratamento de diferentes casos de erro de autentica- ção, de forma a serem retornadas mensagens adequadas aos usuários finais.').
et_provenance('c046_2024_et_00075','et_ocs_046_2024',paragraphs([75])).
et_provenance_page('c046_2024_et_00075','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00075','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00076','ET 3.1.19','3.1.19. A solução deverá armazenar e disponibilizar através de APIs administrativas ou via interface web, de maneira consolidada e de fácil obtenção, todas as informações ne- cessárias para geração dos relatórios regulatórios, exigidos pela Governança do Open Finance Brasil e pelo Banco Central. ASPECTOS DE SEGURANÇA').
clause_of('c046_2024_et_00076','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',76,'3.1.19. A solução deverá armazenar e disponibilizar através de APIs administrativas ou via interface web, de maneira consolidada e de fácil obtenção, todas as informações ne- cessárias para geração dos relatórios regulatórios, exigidos pela Governança do Open Finance Brasil e pelo Banco Central. ASPECTOS DE SEGURANÇA').
et_source_item('et_ocs_046_2024',76,'3.1.19').
et_source_location('et_ocs_046_2024',76,pages([32])).
et_specification('et_ocs_046_2024',76,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.19. A solução deverá armazenar e disponibilizar através de APIs administrativas ou via interface web, de maneira consolidada e de fácil obtenção, todas as informações ne- cessárias para geração dos relatórios regulatórios, exigidos pela Governança do Open Finance Brasil e pelo Banco Central. ASPECTOS DE SEGURANÇA').
et_provenance('c046_2024_et_00076','et_ocs_046_2024',paragraphs([76])).
et_provenance_page('c046_2024_et_00076','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00076','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00077','ET 3.1.20','3.1.20. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilização das informações do BNDES manejadas no âm- bito da prestação dos serviços contratados.').
clause_of('c046_2024_et_00077','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',77,'3.1.20. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilização das informações do BNDES manejadas no âm- bito da prestação dos serviços contratados.').
et_source_item('et_ocs_046_2024',77,'3.1.20').
et_source_location('et_ocs_046_2024',77,pages([32])).
et_specification('et_ocs_046_2024',77,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.20. A CONTRATADA é responsável por assegurar a preservação da confidencialidade, da integridade e da disponibilização das informações do BNDES manejadas no âm- bito da prestação dos serviços contratados.').
et_provenance('c046_2024_et_00077','et_ocs_046_2024',paragraphs([77])).
et_provenance_page('c046_2024_et_00077','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00077','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00078','ET 3.1.20.1','3.1.20.1. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados para prestação dos serviços contratados a fim de evitar acessos indevidos ou impacto à disponibilidade por ação de outros cli- entes da CONTRATADA.').
clause_of('c046_2024_et_00078','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',78,'3.1.20.1. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados para prestação dos serviços contratados a fim de evitar acessos indevidos ou impacto à disponibilidade por ação de outros cli- entes da CONTRATADA.').
et_source_item('et_ocs_046_2024',78,'3.1.20.1').
et_source_location('et_ocs_046_2024',78,pages([32])).
et_specification('et_ocs_046_2024',78,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.20.1. A CONTRATADA é responsável por assegurar o isolamento das informações do BNDES e dos recursos utilizados para prestação dos serviços contratados a fim de evitar acessos indevidos ou impacto à disponibilidade por ação de outros cli- entes da CONTRATADA.').
et_provenance('c046_2024_et_00078','et_ocs_046_2024',paragraphs([78])).
et_provenance_page('c046_2024_et_00078','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00078','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00079','ET 3.1.21','3.1.21. A CONTRATADA deverá possuir e seguir protocolos e normas de segurança da in- formação, segurança cibernética e proteção à privacidade, que acompanhem desde o desenho e desenvolvimento dos componentes que constituem a solução até sua execução em produção, para evitar incidentes de segurança e a interrupção na pres- tação dos serviços previstos por esta especificação.').
clause_of('c046_2024_et_00079','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',79,'3.1.21. A CONTRATADA deverá possuir e seguir protocolos e normas de segurança da in- formação, segurança cibernética e proteção à privacidade, que acompanhem desde o desenho e desenvolvimento dos componentes que constituem a solução até sua execução em produção, para evitar incidentes de segurança e a interrupção na pres- tação dos serviços previstos por esta especificação.').
et_source_item('et_ocs_046_2024',79,'3.1.21').
et_source_location('et_ocs_046_2024',79,pages([32])).
et_specification('et_ocs_046_2024',79,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.21. A CONTRATADA deverá possuir e seguir protocolos e normas de segurança da in- formação, segurança cibernética e proteção à privacidade, que acompanhem desde o desenho e desenvolvimento dos componentes que constituem a solução até sua execução em produção, para evitar incidentes de segurança e a interrupção na pres- tação dos serviços previstos por esta especificação.').
et_provenance('c046_2024_et_00079','et_ocs_046_2024',paragraphs([79])).
et_provenance_page('c046_2024_et_00079','et_ocs_046_2024',pages([32])).
et_clause_scope('c046_2024_et_00079','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00080','ET 3.1.22','3.1.22. A CONTRATADA deverá possuir e seguir processo(s) de gestão de mudança, so- bretudo no tocante à implantação, atualização e manutenção dos recursos utilizados para prestação dos serviços contratados, a fim de evitar impacto à disponibilidade desses serviços.').
clause_of('c046_2024_et_00080','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',80,'3.1.22. A CONTRATADA deverá possuir e seguir processo(s) de gestão de mudança, so- bretudo no tocante à implantação, atualização e manutenção dos recursos utilizados para prestação dos serviços contratados, a fim de evitar impacto à disponibilidade desses serviços.').
et_source_item('et_ocs_046_2024',80,'3.1.22').
et_source_location('et_ocs_046_2024',80,pages([33])).
et_specification('et_ocs_046_2024',80,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.22. A CONTRATADA deverá possuir e seguir processo(s) de gestão de mudança, so- bretudo no tocante à implantação, atualização e manutenção dos recursos utilizados para prestação dos serviços contratados, a fim de evitar impacto à disponibilidade desses serviços.').
et_provenance('c046_2024_et_00080','et_ocs_046_2024',paragraphs([80])).
et_provenance_page('c046_2024_et_00080','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00080','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00081','ET 3.1.23','3.1.23. A CONTRATADA deverá possuir e seguir metodologia de gestão de riscos, elabo- rada em conformidade com as melhores práticas e com a legislação.').
clause_of('c046_2024_et_00081','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',81,'3.1.23. A CONTRATADA deverá possuir e seguir metodologia de gestão de riscos, elabo- rada em conformidade com as melhores práticas e com a legislação.').
et_source_item('et_ocs_046_2024',81,'3.1.23').
et_source_location('et_ocs_046_2024',81,pages([33])).
et_specification('et_ocs_046_2024',81,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.23. A CONTRATADA deverá possuir e seguir metodologia de gestão de riscos, elabo- rada em conformidade com as melhores práticas e com a legislação.').
et_provenance('c046_2024_et_00081','et_ocs_046_2024',paragraphs([81])).
et_provenance_page('c046_2024_et_00081','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00081','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00082','ET 3.1.24','3.1.24. A CONTRATADA deverá garantir que existam registro de auditoria para todos os acessos realizados a infraestrutura que suporta a solução, a fim de garantir o pro- cesso de tratamento de incidentes de segurança.').
clause_of('c046_2024_et_00082','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',82,'3.1.24. A CONTRATADA deverá garantir que existam registro de auditoria para todos os acessos realizados a infraestrutura que suporta a solução, a fim de garantir o pro- cesso de tratamento de incidentes de segurança.').
et_source_item('et_ocs_046_2024',82,'3.1.24').
et_source_location('et_ocs_046_2024',82,pages([33])).
et_specification('et_ocs_046_2024',82,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.24. A CONTRATADA deverá garantir que existam registro de auditoria para todos os acessos realizados a infraestrutura que suporta a solução, a fim de garantir o pro- cesso de tratamento de incidentes de segurança.').
et_provenance('c046_2024_et_00082','et_ocs_046_2024',paragraphs([82])).
et_provenance_page('c046_2024_et_00082','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00082','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00083','ET 3.1.25','3.1.25. A CONTRATADA deverá executar periodicamente varreduras automatizadas de vul- nerabilidades de segurança e aplicação de correções de segurança nos componen- tes da solução.').
clause_of('c046_2024_et_00083','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',83,'3.1.25. A CONTRATADA deverá executar periodicamente varreduras automatizadas de vul- nerabilidades de segurança e aplicação de correções de segurança nos componen- tes da solução.').
et_source_item('et_ocs_046_2024',83,'3.1.25').
et_source_location('et_ocs_046_2024',83,pages([33])).
et_specification('et_ocs_046_2024',83,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.25. A CONTRATADA deverá executar periodicamente varreduras automatizadas de vul- nerabilidades de segurança e aplicação de correções de segurança nos componen- tes da solução.').
et_provenance('c046_2024_et_00083','et_ocs_046_2024',paragraphs([83])).
et_provenance_page('c046_2024_et_00083','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00083','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00084','ET 3.1.26','3.1.26. A CONTRATADA deverá implementar mecanismos automáticos para proteção, de- tecção e tratamento de vazamento de dados que estiverem sob sua custódia.').
clause_of('c046_2024_et_00084','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',84,'3.1.26. A CONTRATADA deverá implementar mecanismos automáticos para proteção, de- tecção e tratamento de vazamento de dados que estiverem sob sua custódia.').
et_source_item('et_ocs_046_2024',84,'3.1.26').
et_source_location('et_ocs_046_2024',84,pages([33])).
et_specification('et_ocs_046_2024',84,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.26. A CONTRATADA deverá implementar mecanismos automáticos para proteção, de- tecção e tratamento de vazamento de dados que estiverem sob sua custódia.').
et_provenance('c046_2024_et_00084','et_ocs_046_2024',paragraphs([84])).
et_provenance_page('c046_2024_et_00084','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00084','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00085','ET 3.1.27','3.1.27. A solução deverá estar protegida por protocolos, monitoração e mecanismos auto- máticos e/ou manuais (providos pela equipe técnica da CONTRATADA) para defesa contra ataques de negação de serviços (DoS ou DDoS).').
clause_of('c046_2024_et_00085','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',85,'3.1.27. A solução deverá estar protegida por protocolos, monitoração e mecanismos auto- máticos e/ou manuais (providos pela equipe técnica da CONTRATADA) para defesa contra ataques de negação de serviços (DoS ou DDoS).').
et_source_item('et_ocs_046_2024',85,'3.1.27').
et_source_location('et_ocs_046_2024',85,pages([33])).
et_specification('et_ocs_046_2024',85,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.27. A solução deverá estar protegida por protocolos, monitoração e mecanismos auto- máticos e/ou manuais (providos pela equipe técnica da CONTRATADA) para defesa contra ataques de negação de serviços (DoS ou DDoS).').
et_provenance('c046_2024_et_00085','et_ocs_046_2024',paragraphs([85])).
et_provenance_page('c046_2024_et_00085','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00085','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00086','ET 3.1.28','3.1.28. A solução deverá possuir mecanismos de proteção de perímetro (ex.: firewalls, IPS/IDS, etc) e de deteção, prevenção e proteção de ataques na camada de aplica- ções (ex.: Web Application Firewall – WAF).').
clause_of('c046_2024_et_00086','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',86,'3.1.28. A solução deverá possuir mecanismos de proteção de perímetro (ex.: firewalls, IPS/IDS, etc) e de deteção, prevenção e proteção de ataques na camada de aplica- ções (ex.: Web Application Firewall – WAF).').
et_source_item('et_ocs_046_2024',86,'3.1.28').
et_source_location('et_ocs_046_2024',86,pages([33])).
et_specification('et_ocs_046_2024',86,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.28. A solução deverá possuir mecanismos de proteção de perímetro (ex.: firewalls, IPS/IDS, etc) e de deteção, prevenção e proteção de ataques na camada de aplica- ções (ex.: Web Application Firewall – WAF).').
et_provenance('c046_2024_et_00086','et_ocs_046_2024',paragraphs([86])).
et_provenance_page('c046_2024_et_00086','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00086','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00087','ET 3.1.29','3.1.29. Quaisquer incidentes de segurança, incluídos, mas não limitados, aos ataques ciber- néticos e/ou invasões de qualquer natureza no ambiente onde se encontram hospe- dados informações e dados do BNDES, deverão ser imediatamente comunicados pela CONTRATADA, mesmo que se trate de meros indícios.').
clause_of('c046_2024_et_00087','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',87,'3.1.29. Quaisquer incidentes de segurança, incluídos, mas não limitados, aos ataques ciber- néticos e/ou invasões de qualquer natureza no ambiente onde se encontram hospe- dados informações e dados do BNDES, deverão ser imediatamente comunicados pela CONTRATADA, mesmo que se trate de meros indícios.').
et_source_item('et_ocs_046_2024',87,'3.1.29').
et_source_location('et_ocs_046_2024',87,pages([33])).
et_specification('et_ocs_046_2024',87,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.29. Quaisquer incidentes de segurança, incluídos, mas não limitados, aos ataques ciber- néticos e/ou invasões de qualquer natureza no ambiente onde se encontram hospe- dados informações e dados do BNDES, deverão ser imediatamente comunicados pela CONTRATADA, mesmo que se trate de meros indícios.').
et_provenance('c046_2024_et_00087','et_ocs_046_2024',paragraphs([87])).
et_provenance_page('c046_2024_et_00087','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00087','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00088','ET 3.1.30','3.1.30. A solução deverá se integrar com o provedor de identidades do BNDES, suportando Single Sign-On dos usuários via protocolos de mercado (OpenID Connect/OAuth2 e/ou SAML2).').
clause_of('c046_2024_et_00088','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',88,'3.1.30. A solução deverá se integrar com o provedor de identidades do BNDES, suportando Single Sign-On dos usuários via protocolos de mercado (OpenID Connect/OAuth2 e/ou SAML2).').
et_source_item('et_ocs_046_2024',88,'3.1.30').
et_source_location('et_ocs_046_2024',88,pages([33])).
et_specification('et_ocs_046_2024',88,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30. A solução deverá se integrar com o provedor de identidades do BNDES, suportando Single Sign-On dos usuários via protocolos de mercado (OpenID Connect/OAuth2 e/ou SAML2).').
et_provenance('c046_2024_et_00088','et_ocs_046_2024',paragraphs([88])).
et_provenance_page('c046_2024_et_00088','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00088','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00089','ET 3.1.30.1','3.1.30.1. A autenticação de todos os usuários administrativos da solução, assim como dos clientes internos e externos do BNDES, deverá ser realizada através do provedor de identidades do BNDES;').
clause_of('c046_2024_et_00089','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',89,'3.1.30.1. A autenticação de todos os usuários administrativos da solução, assim como dos clientes internos e externos do BNDES, deverá ser realizada através do provedor de identidades do BNDES;').
et_source_item('et_ocs_046_2024',89,'3.1.30.1').
et_source_location('et_ocs_046_2024',89,pages([33])).
et_specification('et_ocs_046_2024',89,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.1. A autenticação de todos os usuários administrativos da solução, assim como dos clientes internos e externos do BNDES, deverá ser realizada através do provedor de identidades do BNDES;').
et_provenance('c046_2024_et_00089','et_ocs_046_2024',paragraphs([89])).
et_provenance_page('c046_2024_et_00089','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00089','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00090','ET 3.1.30.2','3.1.30.2. A solução contratada deverá refletir a exclusão de usuários e bloqueio de creden- ciais realizados no provedor de identidades do BNDES;').
clause_of('c046_2024_et_00090','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',90,'3.1.30.2. A solução contratada deverá refletir a exclusão de usuários e bloqueio de creden- ciais realizados no provedor de identidades do BNDES;').
et_source_item('et_ocs_046_2024',90,'3.1.30.2').
et_source_location('et_ocs_046_2024',90,pages([33])).
et_specification('et_ocs_046_2024',90,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.2. A solução contratada deverá refletir a exclusão de usuários e bloqueio de creden- ciais realizados no provedor de identidades do BNDES;').
et_provenance('c046_2024_et_00090','et_ocs_046_2024',paragraphs([90])).
et_provenance_page('c046_2024_et_00090','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_et_00090','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00091','ET 3.1.30.3','3.1.30.3. A autorização e designação de perfis aos usuários da solução deverá ser, prefe- rencialmente, realizada pelo provedor de identidades do BNDES, através do uso de roles e grupos de usuários. Caso a solução contratada não suporte a gestão de acessos pelo provedor de identidades do BNDES, essa funcionalidade deverá ser oferecida por APIs administrativas da solução contratada – para que seja pos- sível a construção de automações – e por interface gráfica web. Essa gestão de perfis deverá ser restrita a apenas funcionários e usuários de serviço do BNDES previamente designados, sendo garantido pela solução que todos os acessos se- rão registrados em logs de auditoria;').
clause_of('c046_2024_et_00091','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',91,'3.1.30.3. A autorização e designação de perfis aos usuários da solução deverá ser, prefe- rencialmente, realizada pelo provedor de identidades do BNDES, através do uso de roles e grupos de usuários. Caso a solução contratada não suporte a gestão de acessos pelo provedor de identidades do BNDES, essa funcionalidade deverá ser oferecida por APIs administrativas da solução contratada – para que seja pos- sível a construção de automações – e por interface gráfica web. Essa gestão de perfis deverá ser restrita a apenas funcionários e usuários de serviço do BNDES previamente designados, sendo garantido pela solução que todos os acessos se- rão registrados em logs de auditoria;').
et_source_item('et_ocs_046_2024',91,'3.1.30.3').
et_source_location('et_ocs_046_2024',91,pages([34])).
et_specification('et_ocs_046_2024',91,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.3. A autorização e designação de perfis aos usuários da solução deverá ser, prefe- rencialmente, realizada pelo provedor de identidades do BNDES, através do uso de roles e grupos de usuários. Caso a solução contratada não suporte a gestão de acessos pelo provedor de identidades do BNDES, essa funcionalidade deverá ser oferecida por APIs administrativas da solução contratada – para que seja pos- sível a construção de automações – e por interface gráfica web. Essa gestão de perfis deverá ser restrita a apenas funcionários e usuários de serviço do BNDES previamente designados, sendo garantido pela solução que todos os acessos se- rão registrados em logs de auditoria;').
et_provenance('c046_2024_et_00091','et_ocs_046_2024',paragraphs([91])).
et_provenance_page('c046_2024_et_00091','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00091','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00092','ET 3.1.30.4','3.1.30.4. Caso a autorização seja realizada pela solução contratada, ela deverá oferecer mecanismos para revogação de acessos e permitir extrair de forma estruturada e automatizada a lista de usuários com acesso;').
clause_of('c046_2024_et_00092','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',92,'3.1.30.4. Caso a autorização seja realizada pela solução contratada, ela deverá oferecer mecanismos para revogação de acessos e permitir extrair de forma estruturada e automatizada a lista de usuários com acesso;').
et_source_item('et_ocs_046_2024',92,'3.1.30.4').
et_source_location('et_ocs_046_2024',92,pages([34])).
et_specification('et_ocs_046_2024',92,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.4. Caso a autorização seja realizada pela solução contratada, ela deverá oferecer mecanismos para revogação de acessos e permitir extrair de forma estruturada e automatizada a lista de usuários com acesso;').
et_provenance('c046_2024_et_00092','et_ocs_046_2024',paragraphs([92])).
et_provenance_page('c046_2024_et_00092','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00092','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00093','ET 3.1.30.5','3.1.30.5. A solução deverá permitir o cadastro de novos usuários, que será realizado atra- vés do seu redirecionamento para o provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES, onde serão armazenadas suas informações pessoais/corporativas e de autenticação;').
clause_of('c046_2024_et_00093','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',93,'3.1.30.5. A solução deverá permitir o cadastro de novos usuários, que será realizado atra- vés do seu redirecionamento para o provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES, onde serão armazenadas suas informações pessoais/corporativas e de autenticação;').
et_source_item('et_ocs_046_2024',93,'3.1.30.5').
et_source_location('et_ocs_046_2024',93,pages([34])).
et_specification('et_ocs_046_2024',93,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.5. A solução deverá permitir o cadastro de novos usuários, que será realizado atra- vés do seu redirecionamento para o provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES, onde serão armazenadas suas informações pessoais/corporativas e de autenticação;').
et_provenance('c046_2024_et_00093','et_ocs_046_2024',paragraphs([93])).
et_provenance_page('c046_2024_et_00093','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00093','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00094','ET 3.1.30.6','3.1.30.6. A interface gráfica web da solução contratada deverá oferecer ao usuário opções de acesso, via links de redirecionamento e de maneira fácil e intuitiva, às telas de edição de seu perfil no provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES;').
clause_of('c046_2024_et_00094','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',94,'3.1.30.6. A interface gráfica web da solução contratada deverá oferecer ao usuário opções de acesso, via links de redirecionamento e de maneira fácil e intuitiva, às telas de edição de seu perfil no provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES;').
et_source_item('et_ocs_046_2024',94,'3.1.30.6').
et_source_location('et_ocs_046_2024',94,pages([34])).
et_specification('et_ocs_046_2024',94,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.6. A interface gráfica web da solução contratada deverá oferecer ao usuário opções de acesso, via links de redirecionamento e de maneira fácil e intuitiva, às telas de edição de seu perfil no provedor de identidades ou aplicação do BNDES dedicada a esse fim, a critério do BNDES;').
et_provenance('c046_2024_et_00094','et_ocs_046_2024',paragraphs([94])).
et_provenance_page('c046_2024_et_00094','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00094','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00095','ET 3.1.30.7','3.1.30.7. Qualquer customização necessária na solução para que os fluxos de cadastro e edição de perfil sejam realizados completamente e com sucesso deverá ser im- plementado pela CONTRATADA, e sem custos adicionais para o BNDES;').
clause_of('c046_2024_et_00095','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',95,'3.1.30.7. Qualquer customização necessária na solução para que os fluxos de cadastro e edição de perfil sejam realizados completamente e com sucesso deverá ser im- plementado pela CONTRATADA, e sem custos adicionais para o BNDES;').
et_source_item('et_ocs_046_2024',95,'3.1.30.7').
et_source_location('et_ocs_046_2024',95,pages([34])).
et_specification('et_ocs_046_2024',95,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.7. Qualquer customização necessária na solução para que os fluxos de cadastro e edição de perfil sejam realizados completamente e com sucesso deverá ser im- plementado pela CONTRATADA, e sem custos adicionais para o BNDES;').
et_provenance('c046_2024_et_00095','et_ocs_046_2024',paragraphs([95])).
et_provenance_page('c046_2024_et_00095','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00095','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00096','ET 3.1.30.8','3.1.30.8. A CONTRATADA deverá armazenar o menor conjunto de informações dos usuá- rios internos e externos do BNDES para o funcionamento da solução;').
clause_of('c046_2024_et_00096','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',96,'3.1.30.8. A CONTRATADA deverá armazenar o menor conjunto de informações dos usuá- rios internos e externos do BNDES para o funcionamento da solução;').
et_source_item('et_ocs_046_2024',96,'3.1.30.8').
et_source_location('et_ocs_046_2024',96,pages([34])).
et_specification('et_ocs_046_2024',96,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.8. A CONTRATADA deverá armazenar o menor conjunto de informações dos usuá- rios internos e externos do BNDES para o funcionamento da solução;').
et_provenance('c046_2024_et_00096','et_ocs_046_2024',paragraphs([96])).
et_provenance_page('c046_2024_et_00096','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00096','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00097','ET 3.1.30.9','3.1.30.9. Caso a solução necessite de um usuário administrativo, de posse da CONTRA- TADA, esse usuário deverá ser autenticado por MFA (Multiple Factor Authentica- tion) e acessos com esse usuário deverão ser registrados nos eventos de audito- ria, conforme especificado no Item 3.1.5.11;').
clause_of('c046_2024_et_00097','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',97,'3.1.30.9. Caso a solução necessite de um usuário administrativo, de posse da CONTRA- TADA, esse usuário deverá ser autenticado por MFA (Multiple Factor Authentica- tion) e acessos com esse usuário deverão ser registrados nos eventos de audito- ria, conforme especificado no Item 3.1.5.11;').
et_source_item('et_ocs_046_2024',97,'3.1.30.9').
et_source_location('et_ocs_046_2024',97,pages([34])).
et_specification('et_ocs_046_2024',97,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.9. Caso a solução necessite de um usuário administrativo, de posse da CONTRA- TADA, esse usuário deverá ser autenticado por MFA (Multiple Factor Authentica- tion) e acessos com esse usuário deverão ser registrados nos eventos de audito- ria, conforme especificado no Item 3.1.5.11;').
et_provenance('c046_2024_et_00097','et_ocs_046_2024',paragraphs([97])).
et_provenance_page('c046_2024_et_00097','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00097','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00098','ET 3.1.30.10','3.1.30.10. Para o Fluxo de Consentimentos, no escopo do Open Finance Brasil, a autentica- ção do cliente do BNDES será realizada por uma aplicação construída pelo BNDES, conforme Item 3.1.18. A CONTRATADA deverá apresentar os requisitos para essa integração para que o BNDES possa realizar os ajustes necessários, conforme Item 3.2.2.').
clause_of('c046_2024_et_00098','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',98,'3.1.30.10. Para o Fluxo de Consentimentos, no escopo do Open Finance Brasil, a autentica- ção do cliente do BNDES será realizada por uma aplicação construída pelo BNDES, conforme Item 3.1.18. A CONTRATADA deverá apresentar os requisitos para essa integração para que o BNDES possa realizar os ajustes necessários, conforme Item 3.2.2.').
et_source_item('et_ocs_046_2024',98,'3.1.30.10').
et_source_location('et_ocs_046_2024',98,pages([34])).
et_specification('et_ocs_046_2024',98,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.30.10. Para o Fluxo de Consentimentos, no escopo do Open Finance Brasil, a autentica- ção do cliente do BNDES será realizada por uma aplicação construída pelo BNDES, conforme Item 3.1.18. A CONTRATADA deverá apresentar os requisitos para essa integração para que o BNDES possa realizar os ajustes necessários, conforme Item 3.2.2.').
et_provenance('c046_2024_et_00098','et_ocs_046_2024',paragraphs([98])).
et_provenance_page('c046_2024_et_00098','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00098','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00099','ET 3.1.31','3.1.31. A solução contratada deverá suportar aplicar o perfil de segurança FAPI 1.0 Advan- ced5 às APIs que necessitarem de tal nível de controle.').
clause_of('c046_2024_et_00099','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',99,'3.1.31. A solução contratada deverá suportar aplicar o perfil de segurança FAPI 1.0 Advan- ced5 às APIs que necessitarem de tal nível de controle.').
et_source_item('et_ocs_046_2024',99,'3.1.31').
et_source_location('et_ocs_046_2024',99,pages([34])).
et_specification('et_ocs_046_2024',99,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.31. A solução contratada deverá suportar aplicar o perfil de segurança FAPI 1.0 Advan- ced5 às APIs que necessitarem de tal nível de controle.').
et_provenance('c046_2024_et_00099','et_ocs_046_2024',paragraphs([99])).
et_provenance_page('c046_2024_et_00099','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00099','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00100','ET 3.1.32','3.1.32. A solução contratada deverá suportar definir a exigência de autenticação das aplica- ções (client applications/service providers) dos clientes e parceiros do BNDES https://openid.net/specs/openid-financial-api-part-2-1_0.html').
clause_of('c046_2024_et_00100','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',100,'3.1.32. A solução contratada deverá suportar definir a exigência de autenticação das aplica- ções (client applications/service providers) dos clientes e parceiros do BNDES https://openid.net/specs/openid-financial-api-part-2-1_0.html').
et_source_item('et_ocs_046_2024',100,'3.1.32').
et_source_location('et_ocs_046_2024',100,pages([34])).
et_specification('et_ocs_046_2024',100,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.32. A solução contratada deverá suportar definir a exigência de autenticação das aplica- ções (client applications/service providers) dos clientes e parceiros do BNDES https://openid.net/specs/openid-financial-api-part-2-1_0.html').
et_provenance('c046_2024_et_00100','et_ocs_046_2024',paragraphs([100])).
et_provenance_page('c046_2024_et_00100','et_ocs_046_2024',pages([34])).
et_clause_scope('c046_2024_et_00100','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00101','ET 3.1.32','conforme especificado na RFC 8705 (OAuth 2.0 Mutual-TLS Client Authentication and Certificate-Bound Access Tokens)6 para as APIs que necessitarem de tal nível de segurança.').
clause_of('c046_2024_et_00101','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',101,'conforme especificado na RFC 8705 (OAuth 2.0 Mutual-TLS Client Authentication and Certificate-Bound Access Tokens)6 para as APIs que necessitarem de tal nível de segurança.').
et_source_item('et_ocs_046_2024',101,'pagina_35').
et_source_location('et_ocs_046_2024',101,pages([35])).
et_specification('et_ocs_046_2024',101,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','conforme especificado na RFC 8705 (OAuth 2.0 Mutual-TLS Client Authentication and Certificate-Bound Access Tokens)6 para as APIs que necessitarem de tal nível de segurança.').
et_provenance('c046_2024_et_00101','et_ocs_046_2024',paragraphs([101])).
et_provenance_page('c046_2024_et_00101','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00101','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00102','ET 3.1.33','3.1.33. A solução contratada deverá permitir definir políticas de emissão e gestão de tokens (authorization token, access token, refresh token etc.), tais como:').
clause_of('c046_2024_et_00102','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',102,'3.1.33. A solução contratada deverá permitir definir políticas de emissão e gestão de tokens (authorization token, access token, refresh token etc.), tais como:').
et_source_item('et_ocs_046_2024',102,'3.1.33').
et_source_location('et_ocs_046_2024',102,pages([35])).
et_specification('et_ocs_046_2024',102,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.33. A solução contratada deverá permitir definir políticas de emissão e gestão de tokens (authorization token, access token, refresh token etc.), tais como:').
et_provenance('c046_2024_et_00102','et_ocs_046_2024',paragraphs([102])).
et_provenance_page('c046_2024_et_00102','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00102','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00103','ET 3.1.33.1','3.1.33.1. Escopo granular, que permita o acesso estritamente necessário aos recursos pro- tegidos;').
clause_of('c046_2024_et_00103','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',103,'3.1.33.1. Escopo granular, que permita o acesso estritamente necessário aos recursos pro- tegidos;').
et_source_item('et_ocs_046_2024',103,'3.1.33.1').
et_source_location('et_ocs_046_2024',103,pages([35])).
et_specification('et_ocs_046_2024',103,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.33.1. Escopo granular, que permita o acesso estritamente necessário aos recursos pro- tegidos;').
et_provenance('c046_2024_et_00103','et_ocs_046_2024',paragraphs([103])).
et_provenance_page('c046_2024_et_00103','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00103','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00104','ET 3.1.33.2','3.1.33.2. Validade máxima dos tokens emitidos, que pode ser configurado por API ou re- cursos que serão protegidos pela solução, a depender do escopo solicitado pelas aplicações clientes;').
clause_of('c046_2024_et_00104','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',104,'3.1.33.2. Validade máxima dos tokens emitidos, que pode ser configurado por API ou re- cursos que serão protegidos pela solução, a depender do escopo solicitado pelas aplicações clientes;').
et_source_item('et_ocs_046_2024',104,'3.1.33.2').
et_source_location('et_ocs_046_2024',104,pages([35])).
et_specification('et_ocs_046_2024',104,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.33.2. Validade máxima dos tokens emitidos, que pode ser configurado por API ou re- cursos que serão protegidos pela solução, a depender do escopo solicitado pelas aplicações clientes;').
et_provenance('c046_2024_et_00104','et_ocs_046_2024',paragraphs([104])).
et_provenance_page('c046_2024_et_00104','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00104','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00105','ET 3.1.33.3','3.1.33.3. Proteção contra ataques de repetição (replay);').
clause_of('c046_2024_et_00105','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',105,'3.1.33.3. Proteção contra ataques de repetição (replay);').
et_source_item('et_ocs_046_2024',105,'3.1.33.3').
et_source_location('et_ocs_046_2024',105,pages([35])).
et_specification('et_ocs_046_2024',105,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.33.3. Proteção contra ataques de repetição (replay);').
et_provenance('c046_2024_et_00105','et_ocs_046_2024',paragraphs([105])).
et_provenance_page('c046_2024_et_00105','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00105','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00106','ET 3.1.33.4','3.1.33.4. Possibilidade de revogação de tokens.').
clause_of('c046_2024_et_00106','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',106,'3.1.33.4. Possibilidade de revogação de tokens.').
et_source_item('et_ocs_046_2024',106,'3.1.33.4').
et_source_location('et_ocs_046_2024',106,pages([35])).
et_specification('et_ocs_046_2024',106,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.33.4. Possibilidade de revogação de tokens.').
et_provenance('c046_2024_et_00106','et_ocs_046_2024',paragraphs([106])).
et_provenance_page('c046_2024_et_00106','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00106','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00107','ET 3.1.34','3.1.34. A CONTRATADA deverá manter a solução tecnologicamente atualizada em todos os seus componentes (sistema operacional, plataformas, aplicações, bancos de da- dos etc.), principalmente quando houver vulnerabilidade ou exploração conhecida com severidade CVSS (Common Vulnerability Scoring System) “crítica” ou “alta”.').
clause_of('c046_2024_et_00107','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',107,'3.1.34. A CONTRATADA deverá manter a solução tecnologicamente atualizada em todos os seus componentes (sistema operacional, plataformas, aplicações, bancos de da- dos etc.), principalmente quando houver vulnerabilidade ou exploração conhecida com severidade CVSS (Common Vulnerability Scoring System) “crítica” ou “alta”.').
et_source_item('et_ocs_046_2024',107,'3.1.34').
et_source_location('et_ocs_046_2024',107,pages([35])).
et_specification('et_ocs_046_2024',107,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.34. A CONTRATADA deverá manter a solução tecnologicamente atualizada em todos os seus componentes (sistema operacional, plataformas, aplicações, bancos de da- dos etc.), principalmente quando houver vulnerabilidade ou exploração conhecida com severidade CVSS (Common Vulnerability Scoring System) “crítica” ou “alta”.').
et_provenance('c046_2024_et_00107','et_ocs_046_2024',paragraphs([107])).
et_provenance_page('c046_2024_et_00107','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00107','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00108','ET 3.1.34.1','3.1.34.1. As vulnerabilidades classificadas como “crítica” (CVSS entre 9.0 e 10.0) deverão ser resolvidas em até 30 dias corridos após sua identificação, exceto quando se enquadrarem no Item 3.1.34.4;').
clause_of('c046_2024_et_00108','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',108,'3.1.34.1. As vulnerabilidades classificadas como “crítica” (CVSS entre 9.0 e 10.0) deverão ser resolvidas em até 30 dias corridos após sua identificação, exceto quando se enquadrarem no Item 3.1.34.4;').
et_source_item('et_ocs_046_2024',108,'3.1.34.1').
et_source_location('et_ocs_046_2024',108,pages([35])).
et_specification('et_ocs_046_2024',108,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.34.1. As vulnerabilidades classificadas como “crítica” (CVSS entre 9.0 e 10.0) deverão ser resolvidas em até 30 dias corridos após sua identificação, exceto quando se enquadrarem no Item 3.1.34.4;').
et_provenance('c046_2024_et_00108','et_ocs_046_2024',paragraphs([108])).
et_provenance_page('c046_2024_et_00108','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00108','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00109','ET 3.1.34.2','3.1.34.2. As vulnerabilidades classificadas como “alta” (CVSS entre 7.0 e 8.9) deverão ser resolvidas em até 60 dias corridos após sua identificação;').
clause_of('c046_2024_et_00109','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',109,'3.1.34.2. As vulnerabilidades classificadas como “alta” (CVSS entre 7.0 e 8.9) deverão ser resolvidas em até 60 dias corridos após sua identificação;').
et_source_item('et_ocs_046_2024',109,'3.1.34.2').
et_source_location('et_ocs_046_2024',109,pages([35])).
et_specification('et_ocs_046_2024',109,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.34.2. As vulnerabilidades classificadas como “alta” (CVSS entre 7.0 e 8.9) deverão ser resolvidas em até 60 dias corridos após sua identificação;').
et_provenance('c046_2024_et_00109','et_ocs_046_2024',paragraphs([109])).
et_provenance_page('c046_2024_et_00109','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00109','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00110','ET 3.1.34.3','3.1.34.3. As demais vulnerabilidades – “baixa” (CVSS entre 0.1 e 3.9) e “média” (CVSS entre 4.0 e 6.9) – deverão ser reportadas mensalmente, via relatório descrito no Item 4.3.3, com prazos de resolução mais breves possíveis e justificados pela CONTRATADA. Esses prazos deverão ser aprovados pelo BNDES;').
clause_of('c046_2024_et_00110','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',110,'3.1.34.3. As demais vulnerabilidades – “baixa” (CVSS entre 0.1 e 3.9) e “média” (CVSS entre 4.0 e 6.9) – deverão ser reportadas mensalmente, via relatório descrito no Item 4.3.3, com prazos de resolução mais breves possíveis e justificados pela CONTRATADA. Esses prazos deverão ser aprovados pelo BNDES;').
et_source_item('et_ocs_046_2024',110,'3.1.34.3').
et_source_location('et_ocs_046_2024',110,pages([35])).
et_specification('et_ocs_046_2024',110,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.34.3. As demais vulnerabilidades – “baixa” (CVSS entre 0.1 e 3.9) e “média” (CVSS entre 4.0 e 6.9) – deverão ser reportadas mensalmente, via relatório descrito no Item 4.3.3, com prazos de resolução mais breves possíveis e justificados pela CONTRATADA. Esses prazos deverão ser aprovados pelo BNDES;').
et_provenance('c046_2024_et_00110','et_ocs_046_2024',paragraphs([110])).
et_provenance_page('c046_2024_et_00110','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00110','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00111','ET 3.1.34.4','3.1.34.4. As vulnerabilidades reportadas no “Known Exploited Vulnerabilities Catalog”7 da Cybersecurity & Infrastructure Security Agency (CISA), do governo dos Estados Unidos da América, deverão ser corrigidas no prazo indicado por esse órgão.').
clause_of('c046_2024_et_00111','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',111,'3.1.34.4. As vulnerabilidades reportadas no “Known Exploited Vulnerabilities Catalog”7 da Cybersecurity & Infrastructure Security Agency (CISA), do governo dos Estados Unidos da América, deverão ser corrigidas no prazo indicado por esse órgão.').
et_source_item('et_ocs_046_2024',111,'3.1.34.4').
et_source_location('et_ocs_046_2024',111,pages([35])).
et_specification('et_ocs_046_2024',111,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.34.4. As vulnerabilidades reportadas no “Known Exploited Vulnerabilities Catalog”7 da Cybersecurity & Infrastructure Security Agency (CISA), do governo dos Estados Unidos da América, deverão ser corrigidas no prazo indicado por esse órgão.').
et_provenance('c046_2024_et_00111','et_ocs_046_2024',paragraphs([111])).
et_provenance_page('c046_2024_et_00111','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00111','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00112','ET 3.1.35','3.1.35. As vulnerabilidades “críticas” devem ser imediatamente informadas ao Gestor do Contrato assim que identificadas. As vulnerabilidades classificadas como “alta” de- vem ser notificadas via relatórios mensais, assim como as “críticas”, conforme Item').
clause_of('c046_2024_et_00112','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',112,'3.1.35. As vulnerabilidades “críticas” devem ser imediatamente informadas ao Gestor do Contrato assim que identificadas. As vulnerabilidades classificadas como “alta” de- vem ser notificadas via relatórios mensais, assim como as “críticas”, conforme Item').
et_source_item('et_ocs_046_2024',112,'3.1.35').
et_source_location('et_ocs_046_2024',112,pages([35])).
et_specification('et_ocs_046_2024',112,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.35. As vulnerabilidades “críticas” devem ser imediatamente informadas ao Gestor do Contrato assim que identificadas. As vulnerabilidades classificadas como “alta” de- vem ser notificadas via relatórios mensais, assim como as “críticas”, conforme Item').
et_provenance('c046_2024_et_00112','et_ocs_046_2024',paragraphs([112])).
et_provenance_page('c046_2024_et_00112','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00112','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00113','ET 4.3.3','4.3.3.').
clause_of('c046_2024_et_00113','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',113,'4.3.3.').
et_source_item('et_ocs_046_2024',113,'4.3.3').
et_source_location('et_ocs_046_2024',113,pages([35])).
et_specification('et_ocs_046_2024',113,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3.').
et_provenance('c046_2024_et_00113','et_ocs_046_2024',paragraphs([113])).
et_provenance_page('c046_2024_et_00113','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00113','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00114','ET 3.1.36','3.1.36. Os ativos de tecnologia da informação utilizados pela solução devem manter seu relógio interno sincronizado com uma fonte confiável única de referência. https://datatracker.ietf.org/doc/html/rfc8705 7 https://www.cisa.gov/known-exploited-vulnerabilities-catalog').
clause_of('c046_2024_et_00114','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',114,'3.1.36. Os ativos de tecnologia da informação utilizados pela solução devem manter seu relógio interno sincronizado com uma fonte confiável única de referência. https://datatracker.ietf.org/doc/html/rfc8705 7 https://www.cisa.gov/known-exploited-vulnerabilities-catalog').
et_source_item('et_ocs_046_2024',114,'3.1.36').
et_source_location('et_ocs_046_2024',114,pages([35])).
et_specification('et_ocs_046_2024',114,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.36. Os ativos de tecnologia da informação utilizados pela solução devem manter seu relógio interno sincronizado com uma fonte confiável única de referência. https://datatracker.ietf.org/doc/html/rfc8705 7 https://www.cisa.gov/known-exploited-vulnerabilities-catalog').
et_provenance('c046_2024_et_00114','et_ocs_046_2024',paragraphs([114])).
et_provenance_page('c046_2024_et_00114','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_et_00114','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00115','ET 3.1.37','3.1.37. A solução deverá armazenar com segurança as chaves privadas do BNDES, inclu- indo aquelas utilizadas para comunicação segura (TLS) com os clientes da solução; entre a solução e a infraestrutura do BNDES; e as chaves de assinatura e encriptação de objetos (JWKS).').
clause_of('c046_2024_et_00115','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',115,'3.1.37. A solução deverá armazenar com segurança as chaves privadas do BNDES, inclu- indo aquelas utilizadas para comunicação segura (TLS) com os clientes da solução; entre a solução e a infraestrutura do BNDES; e as chaves de assinatura e encriptação de objetos (JWKS).').
et_source_item('et_ocs_046_2024',115,'3.1.37').
et_source_location('et_ocs_046_2024',115,pages([36])).
et_specification('et_ocs_046_2024',115,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37. A solução deverá armazenar com segurança as chaves privadas do BNDES, inclu- indo aquelas utilizadas para comunicação segura (TLS) com os clientes da solução; entre a solução e a infraestrutura do BNDES; e as chaves de assinatura e encriptação de objetos (JWKS).').
et_provenance('c046_2024_et_00115','et_ocs_046_2024',paragraphs([115])).
et_provenance_page('c046_2024_et_00115','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00115','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00116','ET 3.1.37.1','3.1.37.1. O armazenamento das chaves poderá ser feito usando: hardware seguro (HSM), HSM virtual ou Serviço de Gerenciamento de Segredos (SSM);').
clause_of('c046_2024_et_00116','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',116,'3.1.37.1. O armazenamento das chaves poderá ser feito usando: hardware seguro (HSM), HSM virtual ou Serviço de Gerenciamento de Segredos (SSM);').
et_source_item('et_ocs_046_2024',116,'3.1.37.1').
et_source_location('et_ocs_046_2024',116,pages([36])).
et_specification('et_ocs_046_2024',116,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.1. O armazenamento das chaves poderá ser feito usando: hardware seguro (HSM), HSM virtual ou Serviço de Gerenciamento de Segredos (SSM);').
et_provenance('c046_2024_et_00116','et_ocs_046_2024',paragraphs([116])).
et_provenance_page('c046_2024_et_00116','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00116','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00117','ET 3.1.37.1.1','3.1.37.1.1. Caso o mecanismo escolhido seja HSM ou HSM virtual, ele deverá possuir cer- tificação FIPS 140-2 nível 3;').
clause_of('c046_2024_et_00117','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',117,'3.1.37.1.1. Caso o mecanismo escolhido seja HSM ou HSM virtual, ele deverá possuir cer- tificação FIPS 140-2 nível 3;').
et_source_item('et_ocs_046_2024',117,'3.1.37.1.1').
et_source_location('et_ocs_046_2024',117,pages([36])).
et_specification('et_ocs_046_2024',117,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.1.1. Caso o mecanismo escolhido seja HSM ou HSM virtual, ele deverá possuir cer- tificação FIPS 140-2 nível 3;').
et_provenance('c046_2024_et_00117','et_ocs_046_2024',paragraphs([117])).
et_provenance_page('c046_2024_et_00117','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00117','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00118','ET 3.1.37.1.2','3.1.37.1.2. Caso o mecanismo escolhido seja um serviço de gerenciamento de segredos, ele deverá possuir certificação de segurança ou relatório de auditoria compatí- vel com padrões nacionais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido por uma empresa de auditoria ou certificadora, reconhecida e independente.').
clause_of('c046_2024_et_00118','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',118,'3.1.37.1.2. Caso o mecanismo escolhido seja um serviço de gerenciamento de segredos, ele deverá possuir certificação de segurança ou relatório de auditoria compatí- vel com padrões nacionais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido por uma empresa de auditoria ou certificadora, reconhecida e independente.').
et_source_item('et_ocs_046_2024',118,'3.1.37.1.2').
et_source_location('et_ocs_046_2024',118,pages([36])).
et_specification('et_ocs_046_2024',118,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.1.2. Caso o mecanismo escolhido seja um serviço de gerenciamento de segredos, ele deverá possuir certificação de segurança ou relatório de auditoria compatí- vel com padrões nacionais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido por uma empresa de auditoria ou certificadora, reconhecida e independente.').
et_provenance('c046_2024_et_00118','et_ocs_046_2024',paragraphs([118])).
et_provenance_page('c046_2024_et_00118','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00118','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00119','ET 3.1.37.2','3.1.37.2. O mecanismo escolhido deverá estar localizado em território nacional;').
clause_of('c046_2024_et_00119','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',119,'3.1.37.2. O mecanismo escolhido deverá estar localizado em território nacional;').
et_source_item('et_ocs_046_2024',119,'3.1.37.2').
et_source_location('et_ocs_046_2024',119,pages([36])).
et_specification('et_ocs_046_2024',119,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.2. O mecanismo escolhido deverá estar localizado em território nacional;').
et_provenance('c046_2024_et_00119','et_ocs_046_2024',paragraphs([119])).
et_provenance_page('c046_2024_et_00119','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00119','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00120','ET 3.1.37.3','3.1.37.3. O mecanismo escolhido deverá garantir que apenas os funcionários do BNDES tenham permissão de leitura, edição e remoção das chaves privadas;').
clause_of('c046_2024_et_00120','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',120,'3.1.37.3. O mecanismo escolhido deverá garantir que apenas os funcionários do BNDES tenham permissão de leitura, edição e remoção das chaves privadas;').
et_source_item('et_ocs_046_2024',120,'3.1.37.3').
et_source_location('et_ocs_046_2024',120,pages([36])).
et_specification('et_ocs_046_2024',120,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.3. O mecanismo escolhido deverá garantir que apenas os funcionários do BNDES tenham permissão de leitura, edição e remoção das chaves privadas;').
et_provenance('c046_2024_et_00120','et_ocs_046_2024',paragraphs([120])).
et_provenance_page('c046_2024_et_00120','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00120','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00121','ET 3.1.37.4','3.1.37.4. Todo acesso de leitura, edição ou remoção das chaves privadas do BNDES de- verão ser registradas em logs específicos e com acesso de leitura pela equipe técnica do BNDES.').
clause_of('c046_2024_et_00121','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',121,'3.1.37.4. Todo acesso de leitura, edição ou remoção das chaves privadas do BNDES de- verão ser registradas em logs específicos e com acesso de leitura pela equipe técnica do BNDES.').
et_source_item('et_ocs_046_2024',121,'3.1.37.4').
et_source_location('et_ocs_046_2024',121,pages([36])).
et_specification('et_ocs_046_2024',121,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.37.4. Todo acesso de leitura, edição ou remoção das chaves privadas do BNDES de- verão ser registradas em logs específicos e com acesso de leitura pela equipe técnica do BNDES.').
et_provenance('c046_2024_et_00121','et_ocs_046_2024',paragraphs([121])).
et_provenance_page('c046_2024_et_00121','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00121','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00122','ET 3.1.38','3.1.38. A solução contratada deverá armazenar os dados corporativos do BNDES com a utilização de criptografia a fim de mitigar o risco de acesso indevido por terceiros.').
clause_of('c046_2024_et_00122','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',122,'3.1.38. A solução contratada deverá armazenar os dados corporativos do BNDES com a utilização de criptografia a fim de mitigar o risco de acesso indevido por terceiros.').
et_source_item('et_ocs_046_2024',122,'3.1.38').
et_source_location('et_ocs_046_2024',122,pages([36])).
et_specification('et_ocs_046_2024',122,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.38. A solução contratada deverá armazenar os dados corporativos do BNDES com a utilização de criptografia a fim de mitigar o risco de acesso indevido por terceiros.').
et_provenance('c046_2024_et_00122','et_ocs_046_2024',paragraphs([122])).
et_provenance_page('c046_2024_et_00122','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00122','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00123','ET 3.1.38.1','3.1.38.1. As informações devem ser cifradas através de algoritmos criptográficos conside- rados fortes, de domínio público e que estejam especificados por um padrão FIPS (Federal Information Processing Standards).').
clause_of('c046_2024_et_00123','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',123,'3.1.38.1. As informações devem ser cifradas através de algoritmos criptográficos conside- rados fortes, de domínio público e que estejam especificados por um padrão FIPS (Federal Information Processing Standards).').
et_source_item('et_ocs_046_2024',123,'3.1.38.1').
et_source_location('et_ocs_046_2024',123,pages([36])).
et_specification('et_ocs_046_2024',123,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.38.1. As informações devem ser cifradas através de algoritmos criptográficos conside- rados fortes, de domínio público e que estejam especificados por um padrão FIPS (Federal Information Processing Standards).').
et_provenance('c046_2024_et_00123','et_ocs_046_2024',paragraphs([123])).
et_provenance_page('c046_2024_et_00123','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00123','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00124','ET 3.1.39','3.1.39. A CONTRATADA deverá demostrar a segurança da solução através da apresenta- ção de:').
clause_of('c046_2024_et_00124','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',124,'3.1.39. A CONTRATADA deverá demostrar a segurança da solução através da apresenta- ção de:').
et_source_item('et_ocs_046_2024',124,'3.1.39').
et_source_location('et_ocs_046_2024',124,pages([36])).
et_specification('et_ocs_046_2024',124,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39. A CONTRATADA deverá demostrar a segurança da solução através da apresenta- ção de:').
et_provenance('c046_2024_et_00124','et_ocs_046_2024',paragraphs([124])).
et_provenance_page('c046_2024_et_00124','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00124','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00125','ET 3.1.39.1','3.1.39.1. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido anualmente por um auditor reconhecido e independente, para a infra- estrutura de nuvem utilizado pela solução;').
clause_of('c046_2024_et_00125','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',125,'3.1.39.1. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido anualmente por um auditor reconhecido e independente, para a infra- estrutura de nuvem utilizado pela solução;').
et_source_item('et_ocs_046_2024',125,'3.1.39.1').
et_source_location('et_ocs_046_2024',125,pages([36])).
et_specification('et_ocs_046_2024',125,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39.1. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido anualmente por um auditor reconhecido e independente, para a infra- estrutura de nuvem utilizado pela solução;').
et_provenance('c046_2024_et_00125','et_ocs_046_2024',paragraphs([125])).
et_provenance_page('c046_2024_et_00125','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00125','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00126','ET 3.1.39.2','3.1.39.2. Relatório de auditoria ou certificação de segurança compatível com padrões naci- onais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido anualmente por uma empresa de auditoria ou certificadora, reconhecida e independente, que garanta a implementação de boas práticas de segurança para a prestação dos serviços contratados e que englobe os ativos e processos relacionados;').
clause_of('c046_2024_et_00126','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',126,'3.1.39.2. Relatório de auditoria ou certificação de segurança compatível com padrões naci- onais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido anualmente por uma empresa de auditoria ou certificadora, reconhecida e independente, que garanta a implementação de boas práticas de segurança para a prestação dos serviços contratados e que englobe os ativos e processos relacionados;').
et_source_item('et_ocs_046_2024',126,'3.1.39.2').
et_source_location('et_ocs_046_2024',126,pages([36])).
et_specification('et_ocs_046_2024',126,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39.2. Relatório de auditoria ou certificação de segurança compatível com padrões naci- onais ou internacionais como SSAE 18 SOC 2, ISAE 3402, ISO 27001, ISO 27017, ISO 27701 ou similar (a ser validado pelo BNDES), emitido anualmente por uma empresa de auditoria ou certificadora, reconhecida e independente, que garanta a implementação de boas práticas de segurança para a prestação dos serviços contratados e que englobe os ativos e processos relacionados;').
et_provenance('c046_2024_et_00126','et_ocs_046_2024',paragraphs([126])).
et_provenance_page('c046_2024_et_00126','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_et_00126','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00127','ET 3.1.39.3','3.1.39.3. Evidência de execução, com periodicidade mínima anual, de testes de invasão nos elementos de infraestrutura do ambiente produtivo da solução contratada, re- alizado por empresa especializada e independente, com um planejamento previ- amente estabelecido com o BNDES;').
clause_of('c046_2024_et_00127','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',127,'3.1.39.3. Evidência de execução, com periodicidade mínima anual, de testes de invasão nos elementos de infraestrutura do ambiente produtivo da solução contratada, re- alizado por empresa especializada e independente, com um planejamento previ- amente estabelecido com o BNDES;').
et_source_item('et_ocs_046_2024',127,'3.1.39.3').
et_source_location('et_ocs_046_2024',127,pages([37])).
et_specification('et_ocs_046_2024',127,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39.3. Evidência de execução, com periodicidade mínima anual, de testes de invasão nos elementos de infraestrutura do ambiente produtivo da solução contratada, re- alizado por empresa especializada e independente, com um planejamento previ- amente estabelecido com o BNDES;').
et_provenance('c046_2024_et_00127','et_ocs_046_2024',paragraphs([127])).
et_provenance_page('c046_2024_et_00127','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00127','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00128','ET 3.1.39.4','3.1.39.4. Evidência de execução, com periodicidade mínima anual, de varreduras de vul- nerabilidades de segurança e de aplicação de correções de segurança nos com- ponentes e elementos de infraestrutura da solução;').
clause_of('c046_2024_et_00128','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',128,'3.1.39.4. Evidência de execução, com periodicidade mínima anual, de varreduras de vul- nerabilidades de segurança e de aplicação de correções de segurança nos com- ponentes e elementos de infraestrutura da solução;').
et_source_item('et_ocs_046_2024',128,'3.1.39.4').
et_source_location('et_ocs_046_2024',128,pages([37])).
et_specification('et_ocs_046_2024',128,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39.4. Evidência de execução, com periodicidade mínima anual, de varreduras de vul- nerabilidades de segurança e de aplicação de correções de segurança nos com- ponentes e elementos de infraestrutura da solução;').
et_provenance('c046_2024_et_00128','et_ocs_046_2024',paragraphs([128])).
et_provenance_page('c046_2024_et_00128','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00128','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00129','ET 3.1.39.5','3.1.39.5. Política e procedimentos destinados ao efetivo e eficaz tratamento de incidentes de segurança da informação e bloqueio de acessos.').
clause_of('c046_2024_et_00129','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',129,'3.1.39.5. Política e procedimentos destinados ao efetivo e eficaz tratamento de incidentes de segurança da informação e bloqueio de acessos.').
et_source_item('et_ocs_046_2024',129,'3.1.39.5').
et_source_location('et_ocs_046_2024',129,pages([37])).
et_specification('et_ocs_046_2024',129,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.39.5. Política e procedimentos destinados ao efetivo e eficaz tratamento de incidentes de segurança da informação e bloqueio de acessos.').
et_provenance('c046_2024_et_00129','et_ocs_046_2024',paragraphs([129])).
et_provenance_page('c046_2024_et_00129','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00129','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00130','ET 3.1.40','3.1.40. A CONTRATADA deverá possuir um Plano de Continuidade e Contingência, in- cluindo políticas de backup com periodicidade suficiente (minimamente diária), estra- tégias para recuperação da solução contratada em situações adversas e procedi- mentos para tratamento de incidentes de segurança da informação.').
clause_of('c046_2024_et_00130','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',130,'3.1.40. A CONTRATADA deverá possuir um Plano de Continuidade e Contingência, in- cluindo políticas de backup com periodicidade suficiente (minimamente diária), estra- tégias para recuperação da solução contratada em situações adversas e procedi- mentos para tratamento de incidentes de segurança da informação.').
et_source_item('et_ocs_046_2024',130,'3.1.40').
et_source_location('et_ocs_046_2024',130,pages([37])).
et_specification('et_ocs_046_2024',130,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.40. A CONTRATADA deverá possuir um Plano de Continuidade e Contingência, in- cluindo políticas de backup com periodicidade suficiente (minimamente diária), estra- tégias para recuperação da solução contratada em situações adversas e procedi- mentos para tratamento de incidentes de segurança da informação.').
et_provenance('c046_2024_et_00130','et_ocs_046_2024',paragraphs([130])).
et_provenance_page('c046_2024_et_00130','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00130','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00131','ET 3.1.40.1','3.1.40.1. O BNDES poderá solicitar uma cópia desse plano.').
clause_of('c046_2024_et_00131','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',131,'3.1.40.1. O BNDES poderá solicitar uma cópia desse plano.').
et_source_item('et_ocs_046_2024',131,'3.1.40.1').
et_source_location('et_ocs_046_2024',131,pages([37])).
et_specification('et_ocs_046_2024',131,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.40.1. O BNDES poderá solicitar uma cópia desse plano.').
et_provenance('c046_2024_et_00131','et_ocs_046_2024',paragraphs([131])).
et_provenance_page('c046_2024_et_00131','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00131','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00132','ET 3.1.41','3.1.41. O BNDES poderá, diretamente ou via serviço de terceiros, promover diligência des- tinada a esclarecer ou complementar as informações enviadas pela CONTRATADA ou, ainda, realizar testes (por exemplo, de invasão) na solução contratada com obje- tivo de comprovar que os requisitos de segurança exigidos por este documento estão sendo adequadamente implementados.').
clause_of('c046_2024_et_00132','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',132,'3.1.41. O BNDES poderá, diretamente ou via serviço de terceiros, promover diligência des- tinada a esclarecer ou complementar as informações enviadas pela CONTRATADA ou, ainda, realizar testes (por exemplo, de invasão) na solução contratada com obje- tivo de comprovar que os requisitos de segurança exigidos por este documento estão sendo adequadamente implementados.').
et_source_item('et_ocs_046_2024',132,'3.1.41').
et_source_location('et_ocs_046_2024',132,pages([37])).
et_specification('et_ocs_046_2024',132,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.41. O BNDES poderá, diretamente ou via serviço de terceiros, promover diligência des- tinada a esclarecer ou complementar as informações enviadas pela CONTRATADA ou, ainda, realizar testes (por exemplo, de invasão) na solução contratada com obje- tivo de comprovar que os requisitos de segurança exigidos por este documento estão sendo adequadamente implementados.').
et_provenance('c046_2024_et_00132','et_ocs_046_2024',paragraphs([132])).
et_provenance_page('c046_2024_et_00132','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00132','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00133','ET 3.2','3.2. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
clause_of('c046_2024_et_00133','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',133,'3.2. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
et_source_item('et_ocs_046_2024',133,'3.2').
et_source_location('et_ocs_046_2024',133,pages([37])).
et_specification('et_ocs_046_2024',133,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
et_provenance('c046_2024_et_00133','et_ocs_046_2024',paragraphs([133])).
et_provenance_page('c046_2024_et_00133','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00133','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00134','ET 3.2.1','3.2.1. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e apresentar um Plano de Implantação e Integração com o ambiente tecnológico do BNDES, con- tendo as etapas, o cronograma e a arquitetura que será implementada. Esse docu- mento deverá considerar os requisitos técnicos especificados neste documento e será validado pela equipe técnica do BNDES.').
clause_of('c046_2024_et_00134','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',134,'3.2.1. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e apresentar um Plano de Implantação e Integração com o ambiente tecnológico do BNDES, con- tendo as etapas, o cronograma e a arquitetura que será implementada. Esse docu- mento deverá considerar os requisitos técnicos especificados neste documento e será validado pela equipe técnica do BNDES.').
et_source_item('et_ocs_046_2024',134,'3.2.1').
et_source_location('et_ocs_046_2024',134,pages([37])).
et_specification('et_ocs_046_2024',134,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.1. A CONTRATADA deverá se reunir com a equipe técnica do BNDES e apresentar um Plano de Implantação e Integração com o ambiente tecnológico do BNDES, con- tendo as etapas, o cronograma e a arquitetura que será implementada. Esse docu- mento deverá considerar os requisitos técnicos especificados neste documento e será validado pela equipe técnica do BNDES.').
et_provenance('c046_2024_et_00134','et_ocs_046_2024',paragraphs([134])).
et_provenance_page('c046_2024_et_00134','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00134','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00135','ET 3.2.1.1','3.2.1.1. O Plano de Implantação e Integração deverá ser entregue em até 10 dias úteis a partir do pedido formal realizado pelo Gestor do Contrato.').
clause_of('c046_2024_et_00135','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',135,'3.2.1.1. O Plano de Implantação e Integração deverá ser entregue em até 10 dias úteis a partir do pedido formal realizado pelo Gestor do Contrato.').
et_source_item('et_ocs_046_2024',135,'3.2.1.1').
et_source_location('et_ocs_046_2024',135,pages([37])).
et_specification('et_ocs_046_2024',135,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.1.1. O Plano de Implantação e Integração deverá ser entregue em até 10 dias úteis a partir do pedido formal realizado pelo Gestor do Contrato.').
et_provenance('c046_2024_et_00135','et_ocs_046_2024',paragraphs([135])).
et_provenance_page('c046_2024_et_00135','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00135','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00136','ET 3.2.1.2','3.2.1.2. O prazo máximo para implantação dos ambientes não produtivos (desenvolvi- mento e homologação) é de até 60 dias corridos a partir da entrega do Plano de Implantação e Integração.').
clause_of('c046_2024_et_00136','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',136,'3.2.1.2. O prazo máximo para implantação dos ambientes não produtivos (desenvolvi- mento e homologação) é de até 60 dias corridos a partir da entrega do Plano de Implantação e Integração.').
et_source_item('et_ocs_046_2024',136,'3.2.1.2').
et_source_location('et_ocs_046_2024',136,pages([37])).
et_specification('et_ocs_046_2024',136,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.1.2. O prazo máximo para implantação dos ambientes não produtivos (desenvolvi- mento e homologação) é de até 60 dias corridos a partir da entrega do Plano de Implantação e Integração.').
et_provenance('c046_2024_et_00136','et_ocs_046_2024',paragraphs([136])).
et_provenance_page('c046_2024_et_00136','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00136','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00137','ET 3.2.1.3','3.2.1.3. O prazo máximo para implantação do ambiente de produção não pode ser supe- rior a 90 dias corridos a partir da data de entrega do Plano de Implantação e Integração.').
clause_of('c046_2024_et_00137','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',137,'3.2.1.3. O prazo máximo para implantação do ambiente de produção não pode ser supe- rior a 90 dias corridos a partir da data de entrega do Plano de Implantação e Integração.').
et_source_item('et_ocs_046_2024',137,'3.2.1.3').
et_source_location('et_ocs_046_2024',137,pages([37])).
et_specification('et_ocs_046_2024',137,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.1.3. O prazo máximo para implantação do ambiente de produção não pode ser supe- rior a 90 dias corridos a partir da data de entrega do Plano de Implantação e Integração.').
et_provenance('c046_2024_et_00137','et_ocs_046_2024',paragraphs([137])).
et_provenance_page('c046_2024_et_00137','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00137','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00138','ET 3.2.2','3.2.2. No Plano de Implantação e Integração deverá constar os requisitos necessários para integração da solução com o sistema de autenticação de usuários finais que será utilizado no Fluxo de Consentimentos.').
clause_of('c046_2024_et_00138','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',138,'3.2.2. No Plano de Implantação e Integração deverá constar os requisitos necessários para integração da solução com o sistema de autenticação de usuários finais que será utilizado no Fluxo de Consentimentos.').
et_source_item('et_ocs_046_2024',138,'3.2.2').
et_source_location('et_ocs_046_2024',138,pages([37])).
et_specification('et_ocs_046_2024',138,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.2. No Plano de Implantação e Integração deverá constar os requisitos necessários para integração da solução com o sistema de autenticação de usuários finais que será utilizado no Fluxo de Consentimentos.').
et_provenance('c046_2024_et_00138','et_ocs_046_2024',paragraphs([138])).
et_provenance_page('c046_2024_et_00138','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00138','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00139','ET 3.2.3','3.2.3. A etapa de integração com o ambiente tecnológico do BNDES deverá ser realizada por pessoal técnico especializado fornecido pela CONTRATADA e deverá ocorrer').
clause_of('c046_2024_et_00139','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',139,'3.2.3. A etapa de integração com o ambiente tecnológico do BNDES deverá ser realizada por pessoal técnico especializado fornecido pela CONTRATADA e deverá ocorrer').
et_source_item('et_ocs_046_2024',139,'3.2.3').
et_source_location('et_ocs_046_2024',139,pages([37])).
et_specification('et_ocs_046_2024',139,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.3. A etapa de integração com o ambiente tecnológico do BNDES deverá ser realizada por pessoal técnico especializado fornecido pela CONTRATADA e deverá ocorrer').
et_provenance('c046_2024_et_00139','et_ocs_046_2024',paragraphs([139])).
et_provenance_page('c046_2024_et_00139','et_ocs_046_2024',pages([37])).
et_clause_scope('c046_2024_et_00139','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00140','ET 3.2.3','em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
clause_of('c046_2024_et_00140','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',140,'em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_source_item('et_ocs_046_2024',140,'pagina_38').
et_source_location('et_ocs_046_2024',140,pages([38])).
et_specification('et_ocs_046_2024',140,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','em dias e horários previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horário comercial e/ou em dias não úteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES.').
et_provenance('c046_2024_et_00140','et_ocs_046_2024',paragraphs([140])).
et_provenance_page('c046_2024_et_00140','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00140','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00141','ET 3.2.4','3.2.4. Todo o processo de integração deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da solução con- tratada durante a implantação e configuração.').
clause_of('c046_2024_et_00141','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',141,'3.2.4. Todo o processo de integração deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da solução con- tratada durante a implantação e configuração.').
et_source_item('et_ocs_046_2024',141,'3.2.4').
et_source_location('et_ocs_046_2024',141,pages([38])).
et_specification('et_ocs_046_2024',141,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.4. Todo o processo de integração deverá ser acompanhado por técnicos do BNDES e a CONTRATADA deverá repassar conhecimentos dos componentes da solução con- tratada durante a implantação e configuração.').
et_provenance('c046_2024_et_00141','et_ocs_046_2024',paragraphs([141])).
et_provenance_page('c046_2024_et_00141','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00141','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00142','ET 3.2.5','3.2.5. As atividades de implementação e integração da solução contratada que precisem ser executados no ambiente tecnológico do BNDES deverão seguir todos os proce- dimentos internos do BNDES, incluindo os processos de registro e aprovação de mu- danças, liberações e tratamento de incidentes.').
clause_of('c046_2024_et_00142','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',142,'3.2.5. As atividades de implementação e integração da solução contratada que precisem ser executados no ambiente tecnológico do BNDES deverão seguir todos os proce- dimentos internos do BNDES, incluindo os processos de registro e aprovação de mu- danças, liberações e tratamento de incidentes.').
et_source_item('et_ocs_046_2024',142,'3.2.5').
et_source_location('et_ocs_046_2024',142,pages([38])).
et_specification('et_ocs_046_2024',142,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.5. As atividades de implementação e integração da solução contratada que precisem ser executados no ambiente tecnológico do BNDES deverão seguir todos os proce- dimentos internos do BNDES, incluindo os processos de registro e aprovação de mu- danças, liberações e tratamento de incidentes.').
et_provenance('c046_2024_et_00142','et_ocs_046_2024',paragraphs([142])).
et_provenance_page('c046_2024_et_00142','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00142','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00143','ET 3.2.6','3.2.6. Os erros e problemas da solução contratada que ocorrerem durante sua implantação e integração deverão ser tratados e resolvidos pela CONTRATADA.').
clause_of('c046_2024_et_00143','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',143,'3.2.6. Os erros e problemas da solução contratada que ocorrerem durante sua implantação e integração deverão ser tratados e resolvidos pela CONTRATADA.').
et_source_item('et_ocs_046_2024',143,'3.2.6').
et_source_location('et_ocs_046_2024',143,pages([38])).
et_specification('et_ocs_046_2024',143,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.6. Os erros e problemas da solução contratada que ocorrerem durante sua implantação e integração deverão ser tratados e resolvidos pela CONTRATADA.').
et_provenance('c046_2024_et_00143','et_ocs_046_2024',paragraphs([143])).
et_provenance_page('c046_2024_et_00143','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00143','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00144','ET 3.2.7','3.2.7. Deverão ser disponibilizados pela CONTRATADA ao final do Serviço de Implantação e Integração:').
clause_of('c046_2024_et_00144','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',144,'3.2.7. Deverão ser disponibilizados pela CONTRATADA ao final do Serviço de Implantação e Integração:').
et_source_item('et_ocs_046_2024',144,'3.2.7').
et_source_location('et_ocs_046_2024',144,pages([38])).
et_specification('et_ocs_046_2024',144,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.7. Deverão ser disponibilizados pela CONTRATADA ao final do Serviço de Implantação e Integração:').
et_provenance('c046_2024_et_00144','et_ocs_046_2024',paragraphs([144])).
et_provenance_page('c046_2024_et_00144','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00144','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00145','ET 3.2.7.1','3.2.7.1. Arquitetura (desenho) incluindo todos os componentes que compõem a solução e as integrações com o ambiente tecnológico do BNDES;').
clause_of('c046_2024_et_00145','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',145,'3.2.7.1. Arquitetura (desenho) incluindo todos os componentes que compõem a solução e as integrações com o ambiente tecnológico do BNDES;').
et_source_item('et_ocs_046_2024',145,'3.2.7.1').
et_source_location('et_ocs_046_2024',145,pages([38])).
et_specification('et_ocs_046_2024',145,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.7.1. Arquitetura (desenho) incluindo todos os componentes que compõem a solução e as integrações com o ambiente tecnológico do BNDES;').
et_provenance('c046_2024_et_00145','et_ocs_046_2024',paragraphs([145])).
et_provenance_page('c046_2024_et_00145','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00145','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00146','ET 3.2.7.2','3.2.7.2. Documentação da solução e suas funcionalidades, que poderá ser online, que permita a criação, utilização e gestão das APIs pelo BNDES, de maneira autô- noma.').
clause_of('c046_2024_et_00146','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',146,'3.2.7.2. Documentação da solução e suas funcionalidades, que poderá ser online, que permita a criação, utilização e gestão das APIs pelo BNDES, de maneira autô- noma.').
et_source_item('et_ocs_046_2024',146,'3.2.7.2').
et_source_location('et_ocs_046_2024',146,pages([38])).
et_specification('et_ocs_046_2024',146,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.7.2. Documentação da solução e suas funcionalidades, que poderá ser online, que permita a criação, utilização e gestão das APIs pelo BNDES, de maneira autô- noma.').
et_provenance('c046_2024_et_00146','et_ocs_046_2024',paragraphs([146])).
et_provenance_page('c046_2024_et_00146','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00146','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00147','ET 3.2.8','3.2.8. Para a integração da solução com o ambiente tecnológico do BNDES, a CONTRA- TADA precisará prever e apresentar instruções para:').
clause_of('c046_2024_et_00147','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',147,'3.2.8. Para a integração da solução com o ambiente tecnológico do BNDES, a CONTRA- TADA precisará prever e apresentar instruções para:').
et_source_item('et_ocs_046_2024',147,'3.2.8').
et_source_location('et_ocs_046_2024',147,pages([38])).
et_specification('et_ocs_046_2024',147,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.8. Para a integração da solução com o ambiente tecnológico do BNDES, a CONTRA- TADA precisará prever e apresentar instruções para:').
et_provenance('c046_2024_et_00147','et_ocs_046_2024',paragraphs([147])).
et_provenance_page('c046_2024_et_00147','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00147','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00148','ET 3.2.8.1','3.2.8.1. A integração do gateway de APIs com os serviços de backend do BNDES;').
clause_of('c046_2024_et_00148','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',148,'3.2.8.1. A integração do gateway de APIs com os serviços de backend do BNDES;').
et_source_item('et_ocs_046_2024',148,'3.2.8.1').
et_source_location('et_ocs_046_2024',148,pages([38])).
et_specification('et_ocs_046_2024',148,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.8.1. A integração do gateway de APIs com os serviços de backend do BNDES;').
et_provenance('c046_2024_et_00148','et_ocs_046_2024',paragraphs([148])).
et_provenance_page('c046_2024_et_00148','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00148','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00149','ET 3.2.8.2','3.2.8.2. A integração com o provedor de identidades do BNDES, para autenticação e au- torização dos usuários;').
clause_of('c046_2024_et_00149','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',149,'3.2.8.2. A integração com o provedor de identidades do BNDES, para autenticação e au- torização dos usuários;').
et_source_item('et_ocs_046_2024',149,'3.2.8.2').
et_source_location('et_ocs_046_2024',149,pages([38])).
et_specification('et_ocs_046_2024',149,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.8.2. A integração com o provedor de identidades do BNDES, para autenticação e au- torização dos usuários;').
et_provenance('c046_2024_et_00149','et_ocs_046_2024',paragraphs([149])).
et_provenance_page('c046_2024_et_00149','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00149','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00150','ET 3.2.8.3','3.2.8.3. A integração para importação dos logs e métricas pelo BNDES.').
clause_of('c046_2024_et_00150','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',150,'3.2.8.3. A integração para importação dos logs e métricas pelo BNDES.').
et_source_item('et_ocs_046_2024',150,'3.2.8.3').
et_source_location('et_ocs_046_2024',150,pages([38])).
et_specification('et_ocs_046_2024',150,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.8.3. A integração para importação dos logs e métricas pelo BNDES.').
et_provenance('c046_2024_et_00150','et_ocs_046_2024',paragraphs([150])).
et_provenance_page('c046_2024_et_00150','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00150','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00151','ET 3.2.9','3.2.9. Após a integração da solução com o provedor de identidades do BNDES, será indi- cado pelo BNDES um grupo de técnicos que terão o perfil de “administradores” da solução.').
clause_of('c046_2024_et_00151','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',151,'3.2.9. Após a integração da solução com o provedor de identidades do BNDES, será indi- cado pelo BNDES um grupo de técnicos que terão o perfil de “administradores” da solução.').
et_source_item('et_ocs_046_2024',151,'3.2.9').
et_source_location('et_ocs_046_2024',151,pages([38])).
et_specification('et_ocs_046_2024',151,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.9. Após a integração da solução com o provedor de identidades do BNDES, será indi- cado pelo BNDES um grupo de técnicos que terão o perfil de “administradores” da solução.').
et_provenance('c046_2024_et_00151','et_ocs_046_2024',paragraphs([151])).
et_provenance_page('c046_2024_et_00151','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00151','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00152','ET 3.2.10','3.2.10. A CONTRATADA deverá apoiar o BNDES na preparação do ambiente – configura- ção de políticas de acesso, segurança, rate limiting/throttling, entre outros – e na inclusão dos dados existentes nas plataformas de gerenciamento de APIs de negócio e de Open Finance Brasil utilizadas pelo BNDES, que serão substituídas pela solução contratada – APIs, aplicações (service providers), subscrições (assinaturas de APIs), consentimentos, tokens, credenciais etc.').
clause_of('c046_2024_et_00152','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',152,'3.2.10. A CONTRATADA deverá apoiar o BNDES na preparação do ambiente – configura- ção de políticas de acesso, segurança, rate limiting/throttling, entre outros – e na inclusão dos dados existentes nas plataformas de gerenciamento de APIs de negócio e de Open Finance Brasil utilizadas pelo BNDES, que serão substituídas pela solução contratada – APIs, aplicações (service providers), subscrições (assinaturas de APIs), consentimentos, tokens, credenciais etc.').
et_source_item('et_ocs_046_2024',152,'3.2.10').
et_source_location('et_ocs_046_2024',152,pages([38])).
et_specification('et_ocs_046_2024',152,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.10. A CONTRATADA deverá apoiar o BNDES na preparação do ambiente – configura- ção de políticas de acesso, segurança, rate limiting/throttling, entre outros – e na inclusão dos dados existentes nas plataformas de gerenciamento de APIs de negócio e de Open Finance Brasil utilizadas pelo BNDES, que serão substituídas pela solução contratada – APIs, aplicações (service providers), subscrições (assinaturas de APIs), consentimentos, tokens, credenciais etc.').
et_provenance('c046_2024_et_00152','et_ocs_046_2024',paragraphs([152])).
et_provenance_page('c046_2024_et_00152','et_ocs_046_2024',pages([38])).
et_clause_scope('c046_2024_et_00152','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00153','ET 3.2.10.1','3.2.10.1. O BNDES ficará responsável pela extração dos dados existentes nas plataformas que serão substituídas, sendo a CONTRATADA responsável em apoiar a equipe técnica do BNDES na transformação desses dados para o padrão esperado pela solução contratada, assim como em todas as atividades para sua inclusão;').
clause_of('c046_2024_et_00153','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',153,'3.2.10.1. O BNDES ficará responsável pela extração dos dados existentes nas plataformas que serão substituídas, sendo a CONTRATADA responsável em apoiar a equipe técnica do BNDES na transformação desses dados para o padrão esperado pela solução contratada, assim como em todas as atividades para sua inclusão;').
et_source_item('et_ocs_046_2024',153,'3.2.10.1').
et_source_location('et_ocs_046_2024',153,pages([39])).
et_specification('et_ocs_046_2024',153,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.10.1. O BNDES ficará responsável pela extração dos dados existentes nas plataformas que serão substituídas, sendo a CONTRATADA responsável em apoiar a equipe técnica do BNDES na transformação desses dados para o padrão esperado pela solução contratada, assim como em todas as atividades para sua inclusão;').
et_provenance('c046_2024_et_00153','et_ocs_046_2024',paragraphs([153])).
et_provenance_page('c046_2024_et_00153','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00153','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00154','ET 3.2.10.2','3.2.10.2. Qualquer ajuste necessário na solução contratada, relacionado à inclusão desses dados, deverá ser realizado pela CONTRATADA para o completo funcionamento dos casos de uso associados.').
clause_of('c046_2024_et_00154','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',154,'3.2.10.2. Qualquer ajuste necessário na solução contratada, relacionado à inclusão desses dados, deverá ser realizado pela CONTRATADA para o completo funcionamento dos casos de uso associados.').
et_source_item('et_ocs_046_2024',154,'3.2.10.2').
et_source_location('et_ocs_046_2024',154,pages([39])).
et_specification('et_ocs_046_2024',154,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.10.2. Qualquer ajuste necessário na solução contratada, relacionado à inclusão desses dados, deverá ser realizado pela CONTRATADA para o completo funcionamento dos casos de uso associados.').
et_provenance('c046_2024_et_00154','et_ocs_046_2024',paragraphs([154])).
et_provenance_page('c046_2024_et_00154','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00154','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00155','ET 3.2.11','3.2.11. Será de responsabilidade da CONTRATADA a configuração inicial da solução con- tratada para a limitação da quantidade máxima de requisições válidas a serem trata- das pela solução (Item 4.2.5) dentro dos limites definidos pelo Item 4.2.3.').
clause_of('c046_2024_et_00155','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',155,'3.2.11. Será de responsabilidade da CONTRATADA a configuração inicial da solução con- tratada para a limitação da quantidade máxima de requisições válidas a serem trata- das pela solução (Item 4.2.5) dentro dos limites definidos pelo Item 4.2.3.').
et_source_item('et_ocs_046_2024',155,'3.2.11').
et_source_location('et_ocs_046_2024',155,pages([39])).
et_specification('et_ocs_046_2024',155,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.11. Será de responsabilidade da CONTRATADA a configuração inicial da solução con- tratada para a limitação da quantidade máxima de requisições válidas a serem trata- das pela solução (Item 4.2.5) dentro dos limites definidos pelo Item 4.2.3.').
et_provenance('c046_2024_et_00155','et_ocs_046_2024',paragraphs([155])).
et_provenance_page('c046_2024_et_00155','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00155','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00156','ET 3.2.11.1','3.2.11.1. Caso seja recebido e tratado pela solução contratada uma quantidade maior de requisições válidas do que a definida pelo Item 4.2.3, devido uma má configuração inicial de rate limiting/throttling por parte da CONTRATADA, a quantidade exce- dida não será cobrada pelo Serviço em Nuvem de Gerenciamento de APIs (Item').
clause_of('c046_2024_et_00156','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',156,'3.2.11.1. Caso seja recebido e tratado pela solução contratada uma quantidade maior de requisições válidas do que a definida pelo Item 4.2.3, devido uma má configuração inicial de rate limiting/throttling por parte da CONTRATADA, a quantidade exce- dida não será cobrada pelo Serviço em Nuvem de Gerenciamento de APIs (Item').
et_source_item('et_ocs_046_2024',156,'3.2.11.1').
et_source_location('et_ocs_046_2024',156,pages([39])).
et_specification('et_ocs_046_2024',156,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.11.1. Caso seja recebido e tratado pela solução contratada uma quantidade maior de requisições válidas do que a definida pelo Item 4.2.3, devido uma má configuração inicial de rate limiting/throttling por parte da CONTRATADA, a quantidade exce- dida não será cobrada pelo Serviço em Nuvem de Gerenciamento de APIs (Item').
et_provenance('c046_2024_et_00156','et_ocs_046_2024',paragraphs([156])).
et_provenance_page('c046_2024_et_00156','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00156','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00157','ET 4.2','4.2).').
clause_of('c046_2024_et_00157','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',157,'4.2).').
et_source_item('et_ocs_046_2024',157,'4.2').
et_source_location('et_ocs_046_2024',157,pages([39])).
et_specification('et_ocs_046_2024',157,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2).').
et_provenance('c046_2024_et_00157','et_ocs_046_2024',paragraphs([157])).
et_provenance_page('c046_2024_et_00157','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00157','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00158','ET 3.2.12','3.2.12. Caso, a critério do BNDES, seja decidido pela postergação de alguma configuração, customização da solução ou migração dos dados existentes nas plataformas a serem substituídas, essas atividades deverão ser tratadas pelo Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk, sem custos adicionais para o BNDES, via chamados de suporte técnico com Severidade 4.').
clause_of('c046_2024_et_00158','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',158,'3.2.12. Caso, a critério do BNDES, seja decidido pela postergação de alguma configuração, customização da solução ou migração dos dados existentes nas plataformas a serem substituídas, essas atividades deverão ser tratadas pelo Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk, sem custos adicionais para o BNDES, via chamados de suporte técnico com Severidade 4.').
et_source_item('et_ocs_046_2024',158,'3.2.12').
et_source_location('et_ocs_046_2024',158,pages([39])).
et_specification('et_ocs_046_2024',158,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.2.12. Caso, a critério do BNDES, seja decidido pela postergação de alguma configuração, customização da solução ou migração dos dados existentes nas plataformas a serem substituídas, essas atividades deverão ser tratadas pelo Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk, sem custos adicionais para o BNDES, via chamados de suporte técnico com Severidade 4.').
et_provenance('c046_2024_et_00158','et_ocs_046_2024',paragraphs([158])).
et_provenance_page('c046_2024_et_00158','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00158','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00159','ET 3.3','3.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO E SERVICE DESK').
clause_of('c046_2024_et_00159','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',159,'3.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO E SERVICE DESK').
et_source_item('et_ocs_046_2024',159,'3.3').
et_source_location('et_ocs_046_2024',159,pages([39])).
et_specification('et_ocs_046_2024',159,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO E SERVICE DESK').
et_provenance('c046_2024_et_00159','et_ocs_046_2024',paragraphs([159])).
et_provenance_page('c046_2024_et_00159','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00159','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00160','ET 3.3.1','3.3.1. Além de disponibilizar uma solução para o Serviço em Nuvem de Gerenciamento de APIs, a CONTRATADA será responsável por todas as atividades de sustentação, evolução e correção de erros.').
clause_of('c046_2024_et_00160','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',160,'3.3.1. Além de disponibilizar uma solução para o Serviço em Nuvem de Gerenciamento de APIs, a CONTRATADA será responsável por todas as atividades de sustentação, evolução e correção de erros.').
et_source_item('et_ocs_046_2024',160,'3.3.1').
et_source_location('et_ocs_046_2024',160,pages([39])).
et_specification('et_ocs_046_2024',160,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.1. Além de disponibilizar uma solução para o Serviço em Nuvem de Gerenciamento de APIs, a CONTRATADA será responsável por todas as atividades de sustentação, evolução e correção de erros.').
et_provenance('c046_2024_et_00160','et_ocs_046_2024',paragraphs([160])).
et_provenance_page('c046_2024_et_00160','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00160','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00161','ET 3.3.2','3.3.2. Para isso, deverá ser implementada uma estrutura de monitoração ativa de todos os componentes que compõem a solução a fim de garantir o pleno funcionamento dos serviços contratados e para que ações para sua recuperação ocorram a fim de mini- mizar os impactos de eventuais incidentes.').
clause_of('c046_2024_et_00161','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',161,'3.3.2. Para isso, deverá ser implementada uma estrutura de monitoração ativa de todos os componentes que compõem a solução a fim de garantir o pleno funcionamento dos serviços contratados e para que ações para sua recuperação ocorram a fim de mini- mizar os impactos de eventuais incidentes.').
et_source_item('et_ocs_046_2024',161,'3.3.2').
et_source_location('et_ocs_046_2024',161,pages([39])).
et_specification('et_ocs_046_2024',161,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.2. Para isso, deverá ser implementada uma estrutura de monitoração ativa de todos os componentes que compõem a solução a fim de garantir o pleno funcionamento dos serviços contratados e para que ações para sua recuperação ocorram a fim de mini- mizar os impactos de eventuais incidentes.').
et_provenance('c046_2024_et_00161','et_ocs_046_2024',paragraphs([161])).
et_provenance_page('c046_2024_et_00161','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00161','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00162','ET 3.3.3','3.3.3. Além da monitoração ativa e atuação proativa para correção de incidentes, a CON- TRATADA deverá oferecer o serviço de service desk para sanar dúvidas e receber reportes de incidentes, problemas ou qualquer outro pedido de suporte técnico que possam ser registrados tanto pela equipe técnica do BNDES quanto por parceiros e clientes externos do BNDES que venham a utilizar as APIs gerenciadas pela solução.').
clause_of('c046_2024_et_00162','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',162,'3.3.3. Além da monitoração ativa e atuação proativa para correção de incidentes, a CON- TRATADA deverá oferecer o serviço de service desk para sanar dúvidas e receber reportes de incidentes, problemas ou qualquer outro pedido de suporte técnico que possam ser registrados tanto pela equipe técnica do BNDES quanto por parceiros e clientes externos do BNDES que venham a utilizar as APIs gerenciadas pela solução.').
et_source_item('et_ocs_046_2024',162,'3.3.3').
et_source_location('et_ocs_046_2024',162,pages([39])).
et_specification('et_ocs_046_2024',162,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.3. Além da monitoração ativa e atuação proativa para correção de incidentes, a CON- TRATADA deverá oferecer o serviço de service desk para sanar dúvidas e receber reportes de incidentes, problemas ou qualquer outro pedido de suporte técnico que possam ser registrados tanto pela equipe técnica do BNDES quanto por parceiros e clientes externos do BNDES que venham a utilizar as APIs gerenciadas pela solução.').
et_provenance('c046_2024_et_00162','et_ocs_046_2024',paragraphs([162])).
et_provenance_page('c046_2024_et_00162','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00162','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00163','ET 3.3.4','3.3.4. O serviço deverá utilizar um sistema web, onde serão registradas todas as informa- ções e histórico do atendimento, desde a sua abertura até sua conclusão.').
clause_of('c046_2024_et_00163','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',163,'3.3.4. O serviço deverá utilizar um sistema web, onde serão registradas todas as informa- ções e histórico do atendimento, desde a sua abertura até sua conclusão.').
et_source_item('et_ocs_046_2024',163,'3.3.4').
et_source_location('et_ocs_046_2024',163,pages([39])).
et_specification('et_ocs_046_2024',163,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.4. O serviço deverá utilizar um sistema web, onde serão registradas todas as informa- ções e histórico do atendimento, desde a sua abertura até sua conclusão.').
et_provenance('c046_2024_et_00163','et_ocs_046_2024',paragraphs([163])).
et_provenance_page('c046_2024_et_00163','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_et_00163','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00164','ET 3.3.4.1','3.3.4.1. Na abertura, para cada atualização de status e no encerramento do chamado de- verá ser enviado um e-mail de notificação para o solicitante e equipe designada, se aplicável.').
clause_of('c046_2024_et_00164','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',164,'3.3.4.1. Na abertura, para cada atualização de status e no encerramento do chamado de- verá ser enviado um e-mail de notificação para o solicitante e equipe designada, se aplicável.').
et_source_item('et_ocs_046_2024',164,'3.3.4.1').
et_source_location('et_ocs_046_2024',164,pages([40])).
et_specification('et_ocs_046_2024',164,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.4.1. Na abertura, para cada atualização de status e no encerramento do chamado de- verá ser enviado um e-mail de notificação para o solicitante e equipe designada, se aplicável.').
et_provenance('c046_2024_et_00164','et_ocs_046_2024',paragraphs([164])).
et_provenance_page('c046_2024_et_00164','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00164','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00165','ET 3.3.5','3.3.5. O atendimento do service desk deverá ser feito em português para o público geral. Caso o chamado seja aberto pela equipe do BNDES, este atendimento poderá, op- cionalmente, também ser realizado no idioma inglês.').
clause_of('c046_2024_et_00165','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',165,'3.3.5. O atendimento do service desk deverá ser feito em português para o público geral. Caso o chamado seja aberto pela equipe do BNDES, este atendimento poderá, op- cionalmente, também ser realizado no idioma inglês.').
et_source_item('et_ocs_046_2024',165,'3.3.5').
et_source_location('et_ocs_046_2024',165,pages([40])).
et_specification('et_ocs_046_2024',165,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.5. O atendimento do service desk deverá ser feito em português para o público geral. Caso o chamado seja aberto pela equipe do BNDES, este atendimento poderá, op- cionalmente, também ser realizado no idioma inglês.').
et_provenance('c046_2024_et_00165','et_ocs_046_2024',paragraphs([165])).
et_provenance_page('c046_2024_et_00165','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00165','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00166','ET 3.3.6','3.3.6. Não haverá limites na quantidade de chamados que poderão ser abertos no service desk da CONTRATADA durante o período de vigência do contrato.').
clause_of('c046_2024_et_00166','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',166,'3.3.6. Não haverá limites na quantidade de chamados que poderão ser abertos no service desk da CONTRATADA durante o período de vigência do contrato.').
et_source_item('et_ocs_046_2024',166,'3.3.6').
et_source_location('et_ocs_046_2024',166,pages([40])).
et_specification('et_ocs_046_2024',166,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.6. Não haverá limites na quantidade de chamados que poderão ser abertos no service desk da CONTRATADA durante o período de vigência do contrato.').
et_provenance('c046_2024_et_00166','et_ocs_046_2024',paragraphs([166])).
et_provenance_page('c046_2024_et_00166','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00166','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00167','ET 3.3.7','3.3.7. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
clause_of('c046_2024_et_00167','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',167,'3.3.7. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
et_source_item('et_ocs_046_2024',167,'3.3.7').
et_source_location('et_ocs_046_2024',167,pages([40])).
et_specification('et_ocs_046_2024',167,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.7. A CONTRATADA deverá designar um profissional responsável pelo acompanha- mento das solicitações de suporte abertas pelo BNDES.').
et_provenance('c046_2024_et_00167','et_ocs_046_2024',paragraphs([167])).
et_provenance_page('c046_2024_et_00167','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00167','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00168','ET 3.3.7.1','3.3.7.1. Caberá ao profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES;').
clause_of('c046_2024_et_00168','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',168,'3.3.7.1. Caberá ao profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES;').
et_source_item('et_ocs_046_2024',168,'3.3.7.1').
et_source_location('et_ocs_046_2024',168,pages([40])).
et_specification('et_ocs_046_2024',168,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.7.1. Caberá ao profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES;').
et_provenance('c046_2024_et_00168','et_ocs_046_2024',paragraphs([168])).
et_provenance_page('c046_2024_et_00168','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00168','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00169','ET 3.3.7.2','3.3.7.2. O profissional será o contato oficial do BNDES com a CONTRATADA para assun- tos relativos ao Serviço Complementar de Sustentação, Suporte Técnico, Monito- ração e Service Desk;').
clause_of('c046_2024_et_00169','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',169,'3.3.7.2. O profissional será o contato oficial do BNDES com a CONTRATADA para assun- tos relativos ao Serviço Complementar de Sustentação, Suporte Técnico, Monito- ração e Service Desk;').
et_source_item('et_ocs_046_2024',169,'3.3.7.2').
et_source_location('et_ocs_046_2024',169,pages([40])).
et_specification('et_ocs_046_2024',169,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.7.2. O profissional será o contato oficial do BNDES com a CONTRATADA para assun- tos relativos ao Serviço Complementar de Sustentação, Suporte Técnico, Monito- ração e Service Desk;').
et_provenance('c046_2024_et_00169','et_ocs_046_2024',paragraphs([169])).
et_provenance_page('c046_2024_et_00169','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00169','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00170','ET 3.3.7.3','3.3.7.3. A comunicação do BNDES com o profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c046_2024_et_00170','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',170,'3.3.7.3. A comunicação do BNDES com o profissional será realizada obrigatoriamente em português do Brasil.').
et_source_item('et_ocs_046_2024',170,'3.3.7.3').
et_source_location('et_ocs_046_2024',170,pages([40])).
et_specification('et_ocs_046_2024',170,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.7.3. A comunicação do BNDES com o profissional será realizada obrigatoriamente em português do Brasil.').
et_provenance('c046_2024_et_00170','et_ocs_046_2024',paragraphs([170])).
et_provenance_page('c046_2024_et_00170','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00170','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00171','ET 3.3.8','3.3.8. O serviço de service desk deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados).').
clause_of('c046_2024_et_00171','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',171,'3.3.8. O serviço de service desk deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados).').
et_source_item('et_ocs_046_2024',171,'3.3.8').
et_source_location('et_ocs_046_2024',171,pages([40])).
et_specification('et_ocs_046_2024',171,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.8. O serviço de service desk deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados).').
et_provenance('c046_2024_et_00171','et_ocs_046_2024',paragraphs([171])).
et_provenance_page('c046_2024_et_00171','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00171','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00172','ET 3.3.8.1','3.3.8.1. Serão aceitas interrupções programadas (para manutenção) previamente comu- nicadas ao BNDES com uma antecedência mínima de 24 horas corridas;').
clause_of('c046_2024_et_00172','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',172,'3.3.8.1. Serão aceitas interrupções programadas (para manutenção) previamente comu- nicadas ao BNDES com uma antecedência mínima de 24 horas corridas;').
et_source_item('et_ocs_046_2024',172,'3.3.8.1').
et_source_location('et_ocs_046_2024',172,pages([40])).
et_specification('et_ocs_046_2024',172,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.8.1. Serão aceitas interrupções programadas (para manutenção) previamente comu- nicadas ao BNDES com uma antecedência mínima de 24 horas corridas;').
et_provenance('c046_2024_et_00172','et_ocs_046_2024',paragraphs([172])).
et_provenance_page('c046_2024_et_00172','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00172','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00173','ET 3.3.8.2','3.3.8.2. No caso de interrupções programadas, a CONTRATADA deverá oferecer um meio alternativo de abertura e acompanhamento de chamados.').
clause_of('c046_2024_et_00173','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',173,'3.3.8.2. No caso de interrupções programadas, a CONTRATADA deverá oferecer um meio alternativo de abertura e acompanhamento de chamados.').
et_source_item('et_ocs_046_2024',173,'3.3.8.2').
et_source_location('et_ocs_046_2024',173,pages([40])).
et_specification('et_ocs_046_2024',173,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.8.2. No caso de interrupções programadas, a CONTRATADA deverá oferecer um meio alternativo de abertura e acompanhamento de chamados.').
et_provenance('c046_2024_et_00173','et_ocs_046_2024',paragraphs([173])).
et_provenance_page('c046_2024_et_00173','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00173','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00174','ET 3.3.9','3.3.9. Os serviços de suporte técnico serão prestados nas modalidades via web, correio eletrônico, chamada telefônica ou reunião remota.').
clause_of('c046_2024_et_00174','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',174,'3.3.9. Os serviços de suporte técnico serão prestados nas modalidades via web, correio eletrônico, chamada telefônica ou reunião remota.').
et_source_item('et_ocs_046_2024',174,'3.3.9').
et_source_location('et_ocs_046_2024',174,pages([40])).
et_specification('et_ocs_046_2024',174,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.9. Os serviços de suporte técnico serão prestados nas modalidades via web, correio eletrônico, chamada telefônica ou reunião remota.').
et_provenance('c046_2024_et_00174','et_ocs_046_2024',paragraphs([174])).
et_provenance_page('c046_2024_et_00174','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00174','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00175','ET 3.3.10','3.3.10. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato, um número de telefone e um endereço de correio eletrônico que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
clause_of('c046_2024_et_00175','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',175,'3.3.10. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato, um número de telefone e um endereço de correio eletrônico que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
et_source_item('et_ocs_046_2024',175,'3.3.10').
et_source_location('et_ocs_046_2024',175,pages([40])).
et_specification('et_ocs_046_2024',175,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.10. A CONTRATADA deverá fornecer ao BNDES, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato, um número de telefone e um endereço de correio eletrônico que possibilite acionamento da sua central de suporte técnico, para fins de abertura e acompanhamento de chamados de suporte técnico.').
et_provenance('c046_2024_et_00175','et_ocs_046_2024',paragraphs([175])).
et_provenance_page('c046_2024_et_00175','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00175','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00176','ET 3.3.11','3.3.11. A CONTRATADA deverá possibilitar o acesso de, pelo menos, 15 (quinze) profissi- onais do BNDES a um site para abertura e acompanhamento dos chamados de su- porte, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato.').
clause_of('c046_2024_et_00176','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',176,'3.3.11. A CONTRATADA deverá possibilitar o acesso de, pelo menos, 15 (quinze) profissi- onais do BNDES a um site para abertura e acompanhamento dos chamados de su- porte, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato.').
et_source_item('et_ocs_046_2024',176,'3.3.11').
et_source_location('et_ocs_046_2024',176,pages([40])).
et_specification('et_ocs_046_2024',176,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.11. A CONTRATADA deverá possibilitar o acesso de, pelo menos, 15 (quinze) profissi- onais do BNDES a um site para abertura e acompanhamento dos chamados de su- porte, em até 15 (quinze) dias úteis a partir da data de vigência do Contrato.').
et_provenance('c046_2024_et_00176','et_ocs_046_2024',paragraphs([176])).
et_provenance_page('c046_2024_et_00176','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00176','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00177','ET 3.3.12','3.3.12. Os incidentes identificados pela estrutura de monitoração da CONTRATADA deve- rão ser registrados no sistema web de service desk, assim como as informações ne- cessárias para acompanhando do status pela equipe técnica do BNDES.').
clause_of('c046_2024_et_00177','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',177,'3.3.12. Os incidentes identificados pela estrutura de monitoração da CONTRATADA deve- rão ser registrados no sistema web de service desk, assim como as informações ne- cessárias para acompanhando do status pela equipe técnica do BNDES.').
et_source_item('et_ocs_046_2024',177,'3.3.12').
et_source_location('et_ocs_046_2024',177,pages([40])).
et_specification('et_ocs_046_2024',177,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.12. Os incidentes identificados pela estrutura de monitoração da CONTRATADA deve- rão ser registrados no sistema web de service desk, assim como as informações ne- cessárias para acompanhando do status pela equipe técnica do BNDES.').
et_provenance('c046_2024_et_00177','et_ocs_046_2024',paragraphs([177])).
et_provenance_page('c046_2024_et_00177','et_ocs_046_2024',pages([40])).
et_clause_scope('c046_2024_et_00177','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00178','ET 3.3.13','3.3.13. Os chamados de suporte técnicos serão classificados em 4 níveis de severidade, e seus prazos para resolução são descritos na tabela abaixo: Prazo Severidade Descrição da Severidade Resolução O funcionamento, no ambiente de produção, de qualquer um dos componen- 1 tes da solução está impossibilitando ou severamente prejudicando o uso de, 8 horas corridas pelo menos, uma das APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, no ambiente de produção, de qualquer um dos componen- 2 tes da solução está impactando parcialmente o uso de, pelo menos, uma das 16 horas corridas APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução está prejudicado ou apresenta degradação significativa de desempenho que ocasiona impacto à administração da solução, ao de- senvolvimento de sistemas ou à execução de sistemas; 3 16 horas úteis Ou O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução encontra-se funcionando com a implementação de uma solução de contorno. O BNDES ou usuários externos da solução requerem informações, melhorias ou esclarecimentos relativos à documentação sem impacto imediato à solu- ção. 4 72 horas úteis Ou BNDES solicita implementação de alguma nova funcionalidade.').
clause_of('c046_2024_et_00178','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',178,'3.3.13. Os chamados de suporte técnicos serão classificados em 4 níveis de severidade, e seus prazos para resolução são descritos na tabela abaixo: Prazo Severidade Descrição da Severidade Resolução O funcionamento, no ambiente de produção, de qualquer um dos componen- 1 tes da solução está impossibilitando ou severamente prejudicando o uso de, 8 horas corridas pelo menos, uma das APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, no ambiente de produção, de qualquer um dos componen- 2 tes da solução está impactando parcialmente o uso de, pelo menos, uma das 16 horas corridas APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução está prejudicado ou apresenta degradação significativa de desempenho que ocasiona impacto à administração da solução, ao de- senvolvimento de sistemas ou à execução de sistemas; 3 16 horas úteis Ou O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução encontra-se funcionando com a implementação de uma solução de contorno. O BNDES ou usuários externos da solução requerem informações, melhorias ou esclarecimentos relativos à documentação sem impacto imediato à solu- ção. 4 72 horas úteis Ou BNDES solicita implementação de alguma nova funcionalidade.').
et_source_item('et_ocs_046_2024',178,'3.3.13').
et_source_location('et_ocs_046_2024',178,pages([41])).
et_specification('et_ocs_046_2024',178,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.13. Os chamados de suporte técnicos serão classificados em 4 níveis de severidade, e seus prazos para resolução são descritos na tabela abaixo: Prazo Severidade Descrição da Severidade Resolução O funcionamento, no ambiente de produção, de qualquer um dos componen- 1 tes da solução está impossibilitando ou severamente prejudicando o uso de, 8 horas corridas pelo menos, uma das APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, no ambiente de produção, de qualquer um dos componen- 2 tes da solução está impactando parcialmente o uso de, pelo menos, uma das 16 horas corridas APIs pelo BNDES, seus parceiros ou clientes. O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução está prejudicado ou apresenta degradação significativa de desempenho que ocasiona impacto à administração da solução, ao de- senvolvimento de sistemas ou à execução de sistemas; 3 16 horas úteis Ou O funcionamento, em qualquer ambiente, de qualquer um dos produtos que compõem a solução encontra-se funcionando com a implementação de uma solução de contorno. O BNDES ou usuários externos da solução requerem informações, melhorias ou esclarecimentos relativos à documentação sem impacto imediato à solu- ção. 4 72 horas úteis Ou BNDES solicita implementação de alguma nova funcionalidade.').
et_provenance('c046_2024_et_00178','et_ocs_046_2024',paragraphs([178])).
et_provenance_page('c046_2024_et_00178','et_ocs_046_2024',pages([41])).
et_clause_scope('c046_2024_et_00178','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00179','ET 3.3.13.1','3.3.13.1. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta-feira, exceto feriados.').
clause_of('c046_2024_et_00179','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',179,'3.3.13.1. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta-feira, exceto feriados.').
et_source_item('et_ocs_046_2024',179,'3.3.13.1').
et_source_location('et_ocs_046_2024',179,pages([41])).
et_specification('et_ocs_046_2024',179,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.13.1. Compreende-se como horário útil aquele entre as 9:00 e 18:00 de segunda a sexta-feira, exceto feriados.').
et_provenance('c046_2024_et_00179','et_ocs_046_2024',paragraphs([179])).
et_provenance_page('c046_2024_et_00179','et_ocs_046_2024',pages([41])).
et_clause_scope('c046_2024_et_00179','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00180','ET 3.3.13.2','3.3.13.2. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados;').
clause_of('c046_2024_et_00180','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',180,'3.3.13.2. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados;').
et_source_item('et_ocs_046_2024',180,'3.3.13.2').
et_source_location('et_ocs_046_2024',180,pages([41])).
et_specification('et_ocs_046_2024',180,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.13.2. Compreende-se como horário corrido aquele que considera 24 horas contínuas, 7 dias por semana, incluindo feriados;').
et_provenance('c046_2024_et_00180','et_ocs_046_2024',paragraphs([180])).
et_provenance_page('c046_2024_et_00180','et_ocs_046_2024',pages([41])).
et_clause_scope('c046_2024_et_00180','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00181','ET 3.3.13.3','3.3.13.3. A classificação da severidade dos chamados será realizada pelo BNDES.').
clause_of('c046_2024_et_00181','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',181,'3.3.13.3. A classificação da severidade dos chamados será realizada pelo BNDES.').
et_source_item('et_ocs_046_2024',181,'3.3.13.3').
et_source_location('et_ocs_046_2024',181,pages([41])).
et_specification('et_ocs_046_2024',181,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.13.3. A classificação da severidade dos chamados será realizada pelo BNDES.').
et_provenance('c046_2024_et_00181','et_ocs_046_2024',paragraphs([181])).
et_provenance_page('c046_2024_et_00181','et_ocs_046_2024',pages([41])).
et_clause_scope('c046_2024_et_00181','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00182','ET 3.3.14','3.3.14. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRA- TADA.').
clause_of('c046_2024_et_00182','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',182,'3.3.14. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRA- TADA.').
et_source_item('et_ocs_046_2024',182,'3.3.14').
et_source_location('et_ocs_046_2024',182,pages([41])).
et_specification('et_ocs_046_2024',182,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.14. Os chamados de suporte técnico de severidade 1, 2 e 3 só serão considerados en- cerrados quando for encontrada uma solução definitiva para o problema e com anuência formal do Gestor de Contrato ou do funcionário do BNDES responsável por sua abertura. Caso não seja possível encontrar uma solução definitiva, serão aceitas soluções de contorno desde que a impossibilidade para a implementação de uma solução definitiva seja formalmente justificada ao final do chamado pela CONTRA- TADA.').
et_provenance('c046_2024_et_00182','et_ocs_046_2024',paragraphs([182])).
et_provenance_page('c046_2024_et_00182','et_ocs_046_2024',pages([41])).
et_clause_scope('c046_2024_et_00182','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00183','ET 3.3.14.1','3.3.14.1. Essas justificativas poderão ou não ser aceitas pelo BNDES, que poderá, a seu critério, validar as justificativas da CONTRATADA e, caso não aceite, a CONTRA- TADA estará sujeita às penalidades previstas na Seção 7.').
clause_of('c046_2024_et_00183','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',183,'3.3.14.1. Essas justificativas poderão ou não ser aceitas pelo BNDES, que poderá, a seu critério, validar as justificativas da CONTRATADA e, caso não aceite, a CONTRA- TADA estará sujeita às penalidades previstas na Seção 7.').
et_source_item('et_ocs_046_2024',183,'3.3.14.1').
et_source_location('et_ocs_046_2024',183,pages([42])).
et_specification('et_ocs_046_2024',183,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.14.1. Essas justificativas poderão ou não ser aceitas pelo BNDES, que poderá, a seu critério, validar as justificativas da CONTRATADA e, caso não aceite, a CONTRA- TADA estará sujeita às penalidades previstas na Seção 7.').
et_provenance('c046_2024_et_00183','et_ocs_046_2024',paragraphs([183])).
et_provenance_page('c046_2024_et_00183','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00183','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00184','ET 3.3.15','3.3.15. Os chamados relativos a demandas e incidentes críticos de segurança (por exemplo, ataques cibernéticos ou vazamento de informações em andamento) serão abertos com Severidade 1 e o tratamento deverá ser iniciado em até 1 hora após sua aber- tura.').
clause_of('c046_2024_et_00184','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',184,'3.3.15. Os chamados relativos a demandas e incidentes críticos de segurança (por exemplo, ataques cibernéticos ou vazamento de informações em andamento) serão abertos com Severidade 1 e o tratamento deverá ser iniciado em até 1 hora após sua aber- tura.').
et_source_item('et_ocs_046_2024',184,'3.3.15').
et_source_location('et_ocs_046_2024',184,pages([42])).
et_specification('et_ocs_046_2024',184,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.15. Os chamados relativos a demandas e incidentes críticos de segurança (por exemplo, ataques cibernéticos ou vazamento de informações em andamento) serão abertos com Severidade 1 e o tratamento deverá ser iniciado em até 1 hora após sua aber- tura.').
et_provenance('c046_2024_et_00184','et_ocs_046_2024',paragraphs([184])).
et_provenance_page('c046_2024_et_00184','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00184','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00185','ET 3.3.16','3.3.16. A solução deverá oferecer, via API administrativa e por interface gráfica web, a por- centagem de disponibilidade diária da solução, assim como de cada uma das APIs BNDES cadastradas na solução, de, pelo menos, dos últimos 90 dias e um consoli- dado mensal dos últimos 12 meses.').
clause_of('c046_2024_et_00185','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',185,'3.3.16. A solução deverá oferecer, via API administrativa e por interface gráfica web, a por- centagem de disponibilidade diária da solução, assim como de cada uma das APIs BNDES cadastradas na solução, de, pelo menos, dos últimos 90 dias e um consoli- dado mensal dos últimos 12 meses.').
et_source_item('et_ocs_046_2024',185,'3.3.16').
et_source_location('et_ocs_046_2024',185,pages([42])).
et_specification('et_ocs_046_2024',185,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16. A solução deverá oferecer, via API administrativa e por interface gráfica web, a por- centagem de disponibilidade diária da solução, assim como de cada uma das APIs BNDES cadastradas na solução, de, pelo menos, dos últimos 90 dias e um consoli- dado mensal dos últimos 12 meses.').
et_provenance('c046_2024_et_00185','et_ocs_046_2024',paragraphs([185])).
et_provenance_page('c046_2024_et_00185','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00185','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00186','ET 3.3.16.1','3.3.16.1. A informação apresentada deverá discriminar o período de indisponibilidade origi- nada pela solução ou pelas aplicações do BNDES que implementam as funciona- lidades APIs;').
clause_of('c046_2024_et_00186','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',186,'3.3.16.1. A informação apresentada deverá discriminar o período de indisponibilidade origi- nada pela solução ou pelas aplicações do BNDES que implementam as funciona- lidades APIs;').
et_source_item('et_ocs_046_2024',186,'3.3.16.1').
et_source_location('et_ocs_046_2024',186,pages([42])).
et_specification('et_ocs_046_2024',186,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16.1. A informação apresentada deverá discriminar o período de indisponibilidade origi- nada pela solução ou pelas aplicações do BNDES que implementam as funciona- lidades APIs;').
et_provenance('c046_2024_et_00186','et_ocs_046_2024',paragraphs([186])).
et_provenance_page('c046_2024_et_00186','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00186','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00187','ET 3.3.16.2','3.3.16.2. Será contabilizado, a fim de indicadores, apenas as indisponibilidades causadas por incidentes na solução contratada;').
clause_of('c046_2024_et_00187','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',187,'3.3.16.2. Será contabilizado, a fim de indicadores, apenas as indisponibilidades causadas por incidentes na solução contratada;').
et_source_item('et_ocs_046_2024',187,'3.3.16.2').
et_source_location('et_ocs_046_2024',187,pages([42])).
et_specification('et_ocs_046_2024',187,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16.2. Será contabilizado, a fim de indicadores, apenas as indisponibilidades causadas por incidentes na solução contratada;').
et_provenance('c046_2024_et_00187','et_ocs_046_2024',paragraphs([187])).
et_provenance_page('c046_2024_et_00187','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00187','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00188','ET 3.3.16.3','3.3.16.3. O BNDES poderá implementar uma monitoração própria das APIs administrativas ou configuradas na solução, assim como dos seus portais;').
clause_of('c046_2024_et_00188','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',188,'3.3.16.3. O BNDES poderá implementar uma monitoração própria das APIs administrativas ou configuradas na solução, assim como dos seus portais;').
et_source_item('et_ocs_046_2024',188,'3.3.16.3').
et_source_location('et_ocs_046_2024',188,pages([42])).
et_specification('et_ocs_046_2024',188,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16.3. O BNDES poderá implementar uma monitoração própria das APIs administrativas ou configuradas na solução, assim como dos seus portais;').
et_provenance('c046_2024_et_00188','et_ocs_046_2024',paragraphs([188])).
et_provenance_page('c046_2024_et_00188','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00188','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00189','ET 3.3.16.4','3.3.16.4. Em caso de divergência entre as disponibilidades calculadas, será realizada uma verificação em conjunto com a CONTRATADA para identificar sua causa;').
clause_of('c046_2024_et_00189','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',189,'3.3.16.4. Em caso de divergência entre as disponibilidades calculadas, será realizada uma verificação em conjunto com a CONTRATADA para identificar sua causa;').
et_source_item('et_ocs_046_2024',189,'3.3.16.4').
et_source_location('et_ocs_046_2024',189,pages([42])).
et_specification('et_ocs_046_2024',189,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16.4. Em caso de divergência entre as disponibilidades calculadas, será realizada uma verificação em conjunto com a CONTRATADA para identificar sua causa;').
et_provenance('c046_2024_et_00189','et_ocs_046_2024',paragraphs([189])).
et_provenance_page('c046_2024_et_00189','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00189','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00190','ET 3.3.16.5','3.3.16.5. Se, ao final da verificação, não for identificada uma justificativa para a divergência, a informação que será considerada para qualquer fim de indicador e seus impac- tos em ajustes de pagamento, descritos na Seção 6, será a apurada pelo BNDES.').
clause_of('c046_2024_et_00190','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',190,'3.3.16.5. Se, ao final da verificação, não for identificada uma justificativa para a divergência, a informação que será considerada para qualquer fim de indicador e seus impac- tos em ajustes de pagamento, descritos na Seção 6, será a apurada pelo BNDES.').
et_source_item('et_ocs_046_2024',190,'3.3.16.5').
et_source_location('et_ocs_046_2024',190,pages([42])).
et_specification('et_ocs_046_2024',190,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.16.5. Se, ao final da verificação, não for identificada uma justificativa para a divergência, a informação que será considerada para qualquer fim de indicador e seus impac- tos em ajustes de pagamento, descritos na Seção 6, será a apurada pelo BNDES.').
et_provenance('c046_2024_et_00190','et_ocs_046_2024',paragraphs([190])).
et_provenance_page('c046_2024_et_00190','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00190','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00191','ET 3.3.17','3.3.17. A solução deverá apresentar uma disponibilidade de:').
clause_of('c046_2024_et_00191','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',191,'3.3.17. A solução deverá apresentar uma disponibilidade de:').
et_source_item('et_ocs_046_2024',191,'3.3.17').
et_source_location('et_ocs_046_2024',191,pages([42])).
et_specification('et_ocs_046_2024',191,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.17. A solução deverá apresentar uma disponibilidade de:').
et_provenance('c046_2024_et_00191','et_ocs_046_2024',paragraphs([191])).
et_provenance_page('c046_2024_et_00191','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00191','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00192','ET 3.3.17.1.95','3.3.17.1. 95% do tempo a cada 24 horas;').
clause_of('c046_2024_et_00192','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',192,'3.3.17.1. 95% do tempo a cada 24 horas;').
et_source_item('et_ocs_046_2024',192,'3.3.17.1.95').
et_source_location('et_ocs_046_2024',192,pages([42])).
et_specification('et_ocs_046_2024',192,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.17.1. 95% do tempo a cada 24 horas;').
et_provenance('c046_2024_et_00192','et_ocs_046_2024',paragraphs([192])).
et_provenance_page('c046_2024_et_00192','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00192','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00193','ET 3.3.17.2.99','3.3.17.2. 99,5% do tempo a cada 3 meses.').
clause_of('c046_2024_et_00193','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',193,'3.3.17.2. 99,5% do tempo a cada 3 meses.').
et_source_item('et_ocs_046_2024',193,'3.3.17.2.99').
et_source_location('et_ocs_046_2024',193,pages([42])).
et_specification('et_ocs_046_2024',193,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.17.2. 99,5% do tempo a cada 3 meses.').
et_provenance('c046_2024_et_00193','et_ocs_046_2024',paragraphs([193])).
et_provenance_page('c046_2024_et_00193','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00193','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00194','ET 3.3.18','3.3.18. Será considerado como um período de indisponibilidade quando, pelo menos, uma das APIs do BNDES ou da solução (administrativas ou funcionais), ou um dos com- ponentes listados no Item 3.1.5, estiverem indisponíveis ou severamente prejudica- das por conta de um incidente na solução contratada.').
clause_of('c046_2024_et_00194','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',194,'3.3.18. Será considerado como um período de indisponibilidade quando, pelo menos, uma das APIs do BNDES ou da solução (administrativas ou funcionais), ou um dos com- ponentes listados no Item 3.1.5, estiverem indisponíveis ou severamente prejudica- das por conta de um incidente na solução contratada.').
et_source_item('et_ocs_046_2024',194,'3.3.18').
et_source_location('et_ocs_046_2024',194,pages([42])).
et_specification('et_ocs_046_2024',194,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.18. Será considerado como um período de indisponibilidade quando, pelo menos, uma das APIs do BNDES ou da solução (administrativas ou funcionais), ou um dos com- ponentes listados no Item 3.1.5, estiverem indisponíveis ou severamente prejudica- das por conta de um incidente na solução contratada.').
et_provenance('c046_2024_et_00194','et_ocs_046_2024',paragraphs([194])).
et_provenance_page('c046_2024_et_00194','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00194','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00195','ET 3.3.19','3.3.19. Serão aceitas indisponibilidades programadas de manutenção desde que previa- mente comunicadas, com 10 dias de antecedência, e acordadas com o BNDES, e que poderão ocorrer apenas uma vez por mês. ESPECIFICIDADES PARA O OPEN FINANCE BRASIL').
clause_of('c046_2024_et_00195','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',195,'3.3.19. Serão aceitas indisponibilidades programadas de manutenção desde que previa- mente comunicadas, com 10 dias de antecedência, e acordadas com o BNDES, e que poderão ocorrer apenas uma vez por mês. ESPECIFICIDADES PARA O OPEN FINANCE BRASIL').
et_source_item('et_ocs_046_2024',195,'3.3.19').
et_source_location('et_ocs_046_2024',195,pages([42])).
et_specification('et_ocs_046_2024',195,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.19. Serão aceitas indisponibilidades programadas de manutenção desde que previa- mente comunicadas, com 10 dias de antecedência, e acordadas com o BNDES, e que poderão ocorrer apenas uma vez por mês. ESPECIFICIDADES PARA O OPEN FINANCE BRASIL').
et_provenance('c046_2024_et_00195','et_ocs_046_2024',paragraphs([195])).
et_provenance_page('c046_2024_et_00195','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00195','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00196','ET 3.3.20','3.3.20. Além dos requisitos gerais especificados nos itens anteriores, o suporte técnico da CONTRATADA deverá atender a todas as regras, normas e prazos estabelecidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB').
clause_of('c046_2024_et_00196','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',196,'3.3.20. Além dos requisitos gerais especificados nos itens anteriores, o suporte técnico da CONTRATADA deverá atender a todas as regras, normas e prazos estabelecidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB').
et_source_item('et_ocs_046_2024',196,'3.3.20').
et_source_location('et_ocs_046_2024',196,pages([42])).
et_specification('et_ocs_046_2024',196,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.20. Além dos requisitos gerais especificados nos itens anteriores, o suporte técnico da CONTRATADA deverá atender a todas as regras, normas e prazos estabelecidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB').
et_provenance('c046_2024_et_00196','et_ocs_046_2024',paragraphs([196])).
et_provenance_page('c046_2024_et_00196','et_ocs_046_2024',pages([42])).
et_clause_scope('c046_2024_et_00196','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00197','ET 3.3.20','n° 133 de 22/7/2021 e suas atualizações) no atendimento às requisições e chama- dos, sendo elas precedentes sobre os requisitos gerais apresentados anteriormente, em caso de conflito.').
clause_of('c046_2024_et_00197','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',197,'n° 133 de 22/7/2021 e suas atualizações) no atendimento às requisições e chama- dos, sendo elas precedentes sobre os requisitos gerais apresentados anteriormente, em caso de conflito.').
et_source_item('et_ocs_046_2024',197,'pagina_43').
et_source_location('et_ocs_046_2024',197,pages([43])).
et_specification('et_ocs_046_2024',197,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','n° 133 de 22/7/2021 e suas atualizações) no atendimento às requisições e chama- dos, sendo elas precedentes sobre os requisitos gerais apresentados anteriormente, em caso de conflito.').
et_provenance('c046_2024_et_00197','et_ocs_046_2024',paragraphs([197])).
et_provenance_page('c046_2024_et_00197','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00197','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00198','ET 3.3.21','3.3.21. As demandas de ajuste na solução ou geração de informações originadas pelo Banco Central do Brasil ou Governança do Open Finance Brasil serão registradas no service desk da solução com severidade 3, mas deverão ser atendidas e finalizadas dentro do prazo estipulado por essas entidades.').
clause_of('c046_2024_et_00198','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',198,'3.3.21. As demandas de ajuste na solução ou geração de informações originadas pelo Banco Central do Brasil ou Governança do Open Finance Brasil serão registradas no service desk da solução com severidade 3, mas deverão ser atendidas e finalizadas dentro do prazo estipulado por essas entidades.').
et_source_item('et_ocs_046_2024',198,'3.3.21').
et_source_location('et_ocs_046_2024',198,pages([43])).
et_specification('et_ocs_046_2024',198,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.21. As demandas de ajuste na solução ou geração de informações originadas pelo Banco Central do Brasil ou Governança do Open Finance Brasil serão registradas no service desk da solução com severidade 3, mas deverão ser atendidas e finalizadas dentro do prazo estipulado por essas entidades.').
et_provenance('c046_2024_et_00198','et_ocs_046_2024',paragraphs([198])).
et_provenance_page('c046_2024_et_00198','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00198','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00199','ET 3.3.22','3.3.22. O service desk oferecido pela solução deverá se integrar com o service desk da Go- vernança do Open Finance Brasil8, para receber e atualizar o andamento dos cha- mados abertos via esse último. Todas as regras e padrões estabelecidos pelo regu- lador deverão ser implementados na solução pela CONTRATADA e esses chama- dos deverão ser resolvidos dentro dos prazos estabelecidos.').
clause_of('c046_2024_et_00199','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',199,'3.3.22. O service desk oferecido pela solução deverá se integrar com o service desk da Go- vernança do Open Finance Brasil8, para receber e atualizar o andamento dos cha- mados abertos via esse último. Todas as regras e padrões estabelecidos pelo regu- lador deverão ser implementados na solução pela CONTRATADA e esses chama- dos deverão ser resolvidos dentro dos prazos estabelecidos.').
et_source_item('et_ocs_046_2024',199,'3.3.22').
et_source_location('et_ocs_046_2024',199,pages([43])).
et_specification('et_ocs_046_2024',199,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.22. O service desk oferecido pela solução deverá se integrar com o service desk da Go- vernança do Open Finance Brasil8, para receber e atualizar o andamento dos cha- mados abertos via esse último. Todas as regras e padrões estabelecidos pelo regu- lador deverão ser implementados na solução pela CONTRATADA e esses chama- dos deverão ser resolvidos dentro dos prazos estabelecidos.').
et_provenance('c046_2024_et_00199','et_ocs_046_2024',paragraphs([199])).
et_provenance_page('c046_2024_et_00199','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00199','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00200','ET 3.3.23','3.3.23. Os requisitos não funcionais, como limites de tráfego, limites operacionais, desem- penho e disponibilidade, definidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB n° 133 de 22/7/2021 e suas atualizações) deverão ser atendidos pela solução.').
clause_of('c046_2024_et_00200','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',200,'3.3.23. Os requisitos não funcionais, como limites de tráfego, limites operacionais, desem- penho e disponibilidade, definidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB n° 133 de 22/7/2021 e suas atualizações) deverão ser atendidos pela solução.').
et_source_item('et_ocs_046_2024',200,'3.3.23').
et_source_location('et_ocs_046_2024',200,pages([43])).
et_specification('et_ocs_046_2024',200,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.23. Os requisitos não funcionais, como limites de tráfego, limites operacionais, desem- penho e disponibilidade, definidos pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil (IN BCB n° 133 de 22/7/2021 e suas atualizações) deverão ser atendidos pela solução.').
et_provenance('c046_2024_et_00200','et_ocs_046_2024',paragraphs([200])).
et_provenance_page('c046_2024_et_00200','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00200','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00201','ET 3.3.24','3.3.24. A CONTRATADA deverá gerar ou apoiar na geração de qualquer relatório obrigató- rio periódico ou requisitado pontualmente pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil.').
clause_of('c046_2024_et_00201','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',201,'3.3.24. A CONTRATADA deverá gerar ou apoiar na geração de qualquer relatório obrigató- rio periódico ou requisitado pontualmente pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil.').
et_source_item('et_ocs_046_2024',201,'3.3.24').
et_source_location('et_ocs_046_2024',201,pages([43])).
et_specification('et_ocs_046_2024',201,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.3.24. A CONTRATADA deverá gerar ou apoiar na geração de qualquer relatório obrigató- rio periódico ou requisitado pontualmente pela Governança do Open Finance Brasil ou pelo Banco Central do Brasil.').
et_provenance('c046_2024_et_00201','et_ocs_046_2024',paragraphs([201])).
et_provenance_page('c046_2024_et_00201','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00201','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00202','ET 4','4. RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
clause_of('c046_2024_et_00202','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',202,'4. RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_046_2024',202,'4').
et_source_location('et_ocs_046_2024',202,pages([43])).
et_specification('et_ocs_046_2024',202,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4. RECEBIMENTO E CONDIÇÕES DE PAGAMENTO').
et_provenance('c046_2024_et_00202','et_ocs_046_2024',paragraphs([202])).
et_provenance_page('c046_2024_et_00202','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00202','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00203','ET 4.1','4.1. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
clause_of('c046_2024_et_00203','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',203,'4.1. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
et_source_item('et_ocs_046_2024',203,'4.1').
et_source_location('et_ocs_046_2024',203,pages([43])).
et_specification('et_ocs_046_2024',203,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1. O SERVIÇO DE IMPLANTAÇÃO E INTEGRAÇÃO').
et_provenance('c046_2024_et_00203','et_ocs_046_2024',paragraphs([203])).
et_provenance_page('c046_2024_et_00203','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00203','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00204','ET 4.1.1','4.1.1. Após as atividades do Serviço de Implantação e Integração da solução contratada com os ambientes não produtivos (desenvolvimento e homologação) do BNDES se- rem finalizadas, serão executados Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil, utilizando os motores de conformidade9,10 disponibilizado pela Governança para as APIs no escopo do Open Finance Brasil.').
clause_of('c046_2024_et_00204','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',204,'4.1.1. Após as atividades do Serviço de Implantação e Integração da solução contratada com os ambientes não produtivos (desenvolvimento e homologação) do BNDES se- rem finalizadas, serão executados Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil, utilizando os motores de conformidade9,10 disponibilizado pela Governança para as APIs no escopo do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',204,'4.1.1').
et_source_location('et_ocs_046_2024',204,pages([43])).
et_specification('et_ocs_046_2024',204,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.1. Após as atividades do Serviço de Implantação e Integração da solução contratada com os ambientes não produtivos (desenvolvimento e homologação) do BNDES se- rem finalizadas, serão executados Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil, utilizando os motores de conformidade9,10 disponibilizado pela Governança para as APIs no escopo do Open Finance Brasil.').
et_provenance('c046_2024_et_00204','et_ocs_046_2024',paragraphs([204])).
et_provenance_page('c046_2024_et_00204','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00204','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00205','ET 4.1.1.1','4.1.1.1. O objetivo desses testes é garantir que a solução implantada e integração aten- dem aos requisitos estabelecidos nesta especificação técnica e aos requisitos exi- gidos pela estrutura de Governança do Open Finance Brasil e pelo Banco Central do Brasil. 8 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/17377949/APIs+Service+Desk 9 https://www.certification.openid.net/ 10 https://web.conformance.directory.openbankingbrasil.org.br/').
clause_of('c046_2024_et_00205','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',205,'4.1.1.1. O objetivo desses testes é garantir que a solução implantada e integração aten- dem aos requisitos estabelecidos nesta especificação técnica e aos requisitos exi- gidos pela estrutura de Governança do Open Finance Brasil e pelo Banco Central do Brasil. 8 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/17377949/APIs+Service+Desk 9 https://www.certification.openid.net/ 10 https://web.conformance.directory.openbankingbrasil.org.br/').
et_source_item('et_ocs_046_2024',205,'4.1.1.1').
et_source_location('et_ocs_046_2024',205,pages([43])).
et_specification('et_ocs_046_2024',205,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.1.1. O objetivo desses testes é garantir que a solução implantada e integração aten- dem aos requisitos estabelecidos nesta especificação técnica e aos requisitos exi- gidos pela estrutura de Governança do Open Finance Brasil e pelo Banco Central do Brasil. 8 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/17377949/APIs+Service+Desk 9 https://www.certification.openid.net/ 10 https://web.conformance.directory.openbankingbrasil.org.br/').
et_provenance('c046_2024_et_00205','et_ocs_046_2024',paragraphs([205])).
et_provenance_page('c046_2024_et_00205','et_ocs_046_2024',pages([43])).
et_clause_scope('c046_2024_et_00205','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00206','ET 4.1.1.2','4.1.1.2. Os Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Fun- cionais das APIs regulatórias do Open Finance Brasil serão executados em até 10 dias úteis após a conclusão do Serviço de Implantação e Integração com o BNDES, que será formalmente comunicada ao Gestor do Contrato.').
clause_of('c046_2024_et_00206','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',206,'4.1.1.2. Os Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Fun- cionais das APIs regulatórias do Open Finance Brasil serão executados em até 10 dias úteis após a conclusão do Serviço de Implantação e Integração com o BNDES, que será formalmente comunicada ao Gestor do Contrato.').
et_source_item('et_ocs_046_2024',206,'4.1.1.2').
et_source_location('et_ocs_046_2024',206,pages([44])).
et_specification('et_ocs_046_2024',206,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.1.2. Os Testes de Funcionalidade das APIs de Negócio e Testes de Segurança e Fun- cionais das APIs regulatórias do Open Finance Brasil serão executados em até 10 dias úteis após a conclusão do Serviço de Implantação e Integração com o BNDES, que será formalmente comunicada ao Gestor do Contrato.').
et_provenance('c046_2024_et_00206','et_ocs_046_2024',paragraphs([206])).
et_provenance_page('c046_2024_et_00206','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00206','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00207','ET 4.1.2','4.1.2. Ao final da execução com sucesso de todos os Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil no ambiente de homologação, serão submetidos os pedidos de certificação da solução para a OpenID Foundation e para a Governança do Open Finance Brasil.').
clause_of('c046_2024_et_00207','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',207,'4.1.2. Ao final da execução com sucesso de todos os Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil no ambiente de homologação, serão submetidos os pedidos de certificação da solução para a OpenID Foundation e para a Governança do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',207,'4.1.2').
et_source_location('et_ocs_046_2024',207,pages([44])).
et_specification('et_ocs_046_2024',207,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.2. Ao final da execução com sucesso de todos os Testes de Segurança e Funcionais das APIs regulatórias do Open Finance Brasil no ambiente de homologação, serão submetidos os pedidos de certificação da solução para a OpenID Foundation e para a Governança do Open Finance Brasil.').
et_provenance('c046_2024_et_00207','et_ocs_046_2024',paragraphs([207])).
et_provenance_page('c046_2024_et_00207','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00207','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00208','ET 4.1.3','4.1.3. Após as certificações da solução serem emitidas pela OpenID Foundation e pela Go- vernança e o recebimento dos artefatos de documentação do Item 3.2.7, será emitido o Termo de Recebimento Provisório do Serviço de Implantação e Integração dos ambientes não-produtivos.').
clause_of('c046_2024_et_00208','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',208,'4.1.3. Após as certificações da solução serem emitidas pela OpenID Foundation e pela Go- vernança e o recebimento dos artefatos de documentação do Item 3.2.7, será emitido o Termo de Recebimento Provisório do Serviço de Implantação e Integração dos ambientes não-produtivos.').
et_source_item('et_ocs_046_2024',208,'4.1.3').
et_source_location('et_ocs_046_2024',208,pages([44])).
et_specification('et_ocs_046_2024',208,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.3. Após as certificações da solução serem emitidas pela OpenID Foundation e pela Go- vernança e o recebimento dos artefatos de documentação do Item 3.2.7, será emitido o Termo de Recebimento Provisório do Serviço de Implantação e Integração dos ambientes não-produtivos.').
et_provenance('c046_2024_et_00208','et_ocs_046_2024',paragraphs([208])).
et_provenance_page('c046_2024_et_00208','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00208','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00209','ET 4.1.4','4.1.4. Após a atividade de implantação e integração da solução contratada com o ambiente de produção do BNDES ser finalizada e formalmente comunicada ao Gestor do Con- trato, o BNDES irá:').
clause_of('c046_2024_et_00209','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',209,'4.1.4. Após a atividade de implantação e integração da solução contratada com o ambiente de produção do BNDES ser finalizada e formalmente comunicada ao Gestor do Con- trato, o BNDES irá:').
et_source_item('et_ocs_046_2024',209,'4.1.4').
et_source_location('et_ocs_046_2024',209,pages([44])).
et_specification('et_ocs_046_2024',209,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.4. Após a atividade de implantação e integração da solução contratada com o ambiente de produção do BNDES ser finalizada e formalmente comunicada ao Gestor do Con- trato, o BNDES irá:').
et_provenance('c046_2024_et_00209','et_ocs_046_2024',paragraphs([209])).
et_provenance_page('c046_2024_et_00209','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00209','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00210','ET 4.1.4.1','4.1.4.1. Realizar o chaveamento das configurações do diretório do Open Finance para o recebimento e tratamento das requisições pela nova solução contratada e será solicitada ao service desk do Open Finance Brasil uma execução da Ferramenta de Verificação em Produção (FVP);').
clause_of('c046_2024_et_00210','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',210,'4.1.4.1. Realizar o chaveamento das configurações do diretório do Open Finance para o recebimento e tratamento das requisições pela nova solução contratada e será solicitada ao service desk do Open Finance Brasil uma execução da Ferramenta de Verificação em Produção (FVP);').
et_source_item('et_ocs_046_2024',210,'4.1.4.1').
et_source_location('et_ocs_046_2024',210,pages([44])).
et_specification('et_ocs_046_2024',210,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.4.1. Realizar o chaveamento das configurações do diretório do Open Finance para o recebimento e tratamento das requisições pela nova solução contratada e será solicitada ao service desk do Open Finance Brasil uma execução da Ferramenta de Verificação em Produção (FVP);').
et_provenance('c046_2024_et_00210','et_ocs_046_2024',paragraphs([210])).
et_provenance_page('c046_2024_et_00210','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00210','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00211','ET 4.1.4.2','4.1.4.2. Realizar os Testes de Funcionalidade das APIs de Negócio no ambiente de PRO- DUÇÃO.').
clause_of('c046_2024_et_00211','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',211,'4.1.4.2. Realizar os Testes de Funcionalidade das APIs de Negócio no ambiente de PRO- DUÇÃO.').
et_source_item('et_ocs_046_2024',211,'4.1.4.2').
et_source_location('et_ocs_046_2024',211,pages([44])).
et_specification('et_ocs_046_2024',211,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.4.2. Realizar os Testes de Funcionalidade das APIs de Negócio no ambiente de PRO- DUÇÃO.').
et_provenance('c046_2024_et_00211','et_ocs_046_2024',paragraphs([211])).
et_provenance_page('c046_2024_et_00211','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00211','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00212','ET 4.1.5','4.1.5. A CONTRATADA deverá realizar todos os devidos ajustes caso seja identificado al- gum problema ou falha nos testes executados pela FVP dentro dos prazos exigidos pela governança para resolução de incidentes.').
clause_of('c046_2024_et_00212','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',212,'4.1.5. A CONTRATADA deverá realizar todos os devidos ajustes caso seja identificado al- gum problema ou falha nos testes executados pela FVP dentro dos prazos exigidos pela governança para resolução de incidentes.').
et_source_item('et_ocs_046_2024',212,'4.1.5').
et_source_location('et_ocs_046_2024',212,pages([44])).
et_specification('et_ocs_046_2024',212,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.5. A CONTRATADA deverá realizar todos os devidos ajustes caso seja identificado al- gum problema ou falha nos testes executados pela FVP dentro dos prazos exigidos pela governança para resolução de incidentes.').
et_provenance('c046_2024_et_00212','et_ocs_046_2024',paragraphs([212])).
et_provenance_page('c046_2024_et_00212','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00212','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00213','ET 4.1.6','4.1.6. Após a finalização de todos os testes descritos nos itens anteriores com sucesso será emitido um Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do Ambiente de Produção.').
clause_of('c046_2024_et_00213','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',213,'4.1.6. Após a finalização de todos os testes descritos nos itens anteriores com sucesso será emitido um Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do Ambiente de Produção.').
et_source_item('et_ocs_046_2024',213,'4.1.6').
et_source_location('et_ocs_046_2024',213,pages([44])).
et_specification('et_ocs_046_2024',213,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.6. Após a finalização de todos os testes descritos nos itens anteriores com sucesso será emitido um Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do Ambiente de Produção.').
et_provenance('c046_2024_et_00213','et_ocs_046_2024',paragraphs([213])).
et_provenance_page('c046_2024_et_00213','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00213','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00214','ET 4.1.7','4.1.7. A emissão do Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do ambiente de Produção marca o início da operação assistida prestada pela CONTRATADA, pelo período de 5 dias úteis.').
clause_of('c046_2024_et_00214','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',214,'4.1.7. A emissão do Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do ambiente de Produção marca o início da operação assistida prestada pela CONTRATADA, pelo período de 5 dias úteis.').
et_source_item('et_ocs_046_2024',214,'4.1.7').
et_source_location('et_ocs_046_2024',214,pages([44])).
et_specification('et_ocs_046_2024',214,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.7. A emissão do Termo de Recebimento Provisório do Serviço de Implantação e Inte- gração do ambiente de Produção marca o início da operação assistida prestada pela CONTRATADA, pelo período de 5 dias úteis.').
et_provenance('c046_2024_et_00214','et_ocs_046_2024',paragraphs([214])).
et_provenance_page('c046_2024_et_00214','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00214','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00215','ET 4.1.8','4.1.8. Durante a Operação Assistida a CONTRATADA deve atuar auxiliando os técnicos do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados ao software contratado.').
clause_of('c046_2024_et_00215','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',215,'4.1.8. Durante a Operação Assistida a CONTRATADA deve atuar auxiliando os técnicos do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados ao software contratado.').
et_source_item('et_ocs_046_2024',215,'4.1.8').
et_source_location('et_ocs_046_2024',215,pages([44])).
et_specification('et_ocs_046_2024',215,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.8. Durante a Operação Assistida a CONTRATADA deve atuar auxiliando os técnicos do BNDES a solucionar solicitações, dúvidas, incidentes e problemas relacionados ao software contratado.').
et_provenance('c046_2024_et_00215','et_ocs_046_2024',paragraphs([215])).
et_provenance_page('c046_2024_et_00215','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00215','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00216','ET 4.1.9','4.1.9. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário e a critério do BNDES. A CONTRATADA deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indica- dos durante esse período. O prazo para atendimento de solicitações durante o perí- odo de operação assistida é de 1 (um) dia útil.').
clause_of('c046_2024_et_00216','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',216,'4.1.9. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário e a critério do BNDES. A CONTRATADA deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indica- dos durante esse período. O prazo para atendimento de solicitações durante o perí- odo de operação assistida é de 1 (um) dia útil.').
et_source_item('et_ocs_046_2024',216,'4.1.9').
et_source_location('et_ocs_046_2024',216,pages([44])).
et_specification('et_ocs_046_2024',216,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.9. A Operação Assistida será mantida através de ligações telefônicas, e-mails, chats e acesso remoto quando necessário e a critério do BNDES. A CONTRATADA deverá responder tempestivamente a solicitações do BNDES ou de terceiros por ele indica- dos durante esse período. O prazo para atendimento de solicitações durante o perí- odo de operação assistida é de 1 (um) dia útil.').
et_provenance('c046_2024_et_00216','et_ocs_046_2024',paragraphs([216])).
et_provenance_page('c046_2024_et_00216','et_ocs_046_2024',pages([44])).
et_clause_scope('c046_2024_et_00216','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00217','ET 4.1.10','4.1.10. O Termo de Recebimento Definitivo do Serviço de Implantação e Integração será emitido pelo BNDES após a conclusão da operação assistida, permitindo o pa- gamento pelo Serviço de Implantação e Integração.').
clause_of('c046_2024_et_00217','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',217,'4.1.10. O Termo de Recebimento Definitivo do Serviço de Implantação e Integração será emitido pelo BNDES após a conclusão da operação assistida, permitindo o pa- gamento pelo Serviço de Implantação e Integração.').
et_source_item('et_ocs_046_2024',217,'4.1.10').
et_source_location('et_ocs_046_2024',217,pages([45])).
et_specification('et_ocs_046_2024',217,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.10. O Termo de Recebimento Definitivo do Serviço de Implantação e Integração será emitido pelo BNDES após a conclusão da operação assistida, permitindo o pa- gamento pelo Serviço de Implantação e Integração.').
et_provenance('c046_2024_et_00217','et_ocs_046_2024',paragraphs([217])).
et_provenance_page('c046_2024_et_00217','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00217','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00218','ET 4.1.11','4.1.11. Após a finalização do Serviço de Implantação e Integração com o ambiente tecnoló- gico do BNDES, para todas as futuras recertificações funcionais e de segurança obri- gatórias (anuais e eventuais) determinadas pela Governança do Open Finance Bra- sil, durante a vigência do Contrato, a CONTRATADA deverá apoiar essa atividade e realizar quaisquer ajustes necessários na solução para que os testes de conformida- des finalizem totalmente com sucesso, dentro do Serviço Complementar de Susten- tação, Suporte Técnico, Monitoração e Service Desk (Item 3.3), sem custos adicio- nais para o BNDES.').
clause_of('c046_2024_et_00218','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',218,'4.1.11. Após a finalização do Serviço de Implantação e Integração com o ambiente tecnoló- gico do BNDES, para todas as futuras recertificações funcionais e de segurança obri- gatórias (anuais e eventuais) determinadas pela Governança do Open Finance Bra- sil, durante a vigência do Contrato, a CONTRATADA deverá apoiar essa atividade e realizar quaisquer ajustes necessários na solução para que os testes de conformida- des finalizem totalmente com sucesso, dentro do Serviço Complementar de Susten- tação, Suporte Técnico, Monitoração e Service Desk (Item 3.3), sem custos adicio- nais para o BNDES.').
et_source_item('et_ocs_046_2024',218,'4.1.11').
et_source_location('et_ocs_046_2024',218,pages([45])).
et_specification('et_ocs_046_2024',218,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.1.11. Após a finalização do Serviço de Implantação e Integração com o ambiente tecnoló- gico do BNDES, para todas as futuras recertificações funcionais e de segurança obri- gatórias (anuais e eventuais) determinadas pela Governança do Open Finance Bra- sil, durante a vigência do Contrato, a CONTRATADA deverá apoiar essa atividade e realizar quaisquer ajustes necessários na solução para que os testes de conformida- des finalizem totalmente com sucesso, dentro do Serviço Complementar de Susten- tação, Suporte Técnico, Monitoração e Service Desk (Item 3.3), sem custos adicio- nais para o BNDES.').
et_provenance('c046_2024_et_00218','et_ocs_046_2024',paragraphs([218])).
et_provenance_page('c046_2024_et_00218','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00218','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00219','ET 4.2','4.2. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
clause_of('c046_2024_et_00219','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',219,'4.2. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
et_source_item('et_ocs_046_2024',219,'4.2').
et_source_location('et_ocs_046_2024',219,pages([45])).
et_specification('et_ocs_046_2024',219,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2. O SERVIÇO EM NUVEM DE GERENCIAMENTO DE APIs').
et_provenance('c046_2024_et_00219','et_ocs_046_2024',paragraphs([219])).
et_provenance_page('c046_2024_et_00219','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00219','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00220','ET 4.2.1','4.2.1. Após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço em Nuvem de Gerenciamento de APIs.').
clause_of('c046_2024_et_00220','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',220,'4.2.1. Após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço em Nuvem de Gerenciamento de APIs.').
et_source_item('et_ocs_046_2024',220,'4.2.1').
et_source_location('et_ocs_046_2024',220,pages([45])).
et_specification('et_ocs_046_2024',220,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.1. Após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço em Nuvem de Gerenciamento de APIs.').
et_provenance('c046_2024_et_00220','et_ocs_046_2024',paragraphs([220])).
et_provenance_page('c046_2024_et_00220','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00220','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00221','ET 4.2.2','4.2.2. A partir do dia da emissão desse termo, inicializará a contabilização de requisições recebidas pela solução que finalizará a 0 horas do mesmo dia do mês seguinte. Esse ciclo se repetirá até o último dia do Contrato.').
clause_of('c046_2024_et_00221','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',221,'4.2.2. A partir do dia da emissão desse termo, inicializará a contabilização de requisições recebidas pela solução que finalizará a 0 horas do mesmo dia do mês seguinte. Esse ciclo se repetirá até o último dia do Contrato.').
et_source_item('et_ocs_046_2024',221,'4.2.2').
et_source_location('et_ocs_046_2024',221,pages([45])).
et_specification('et_ocs_046_2024',221,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.2. A partir do dia da emissão desse termo, inicializará a contabilização de requisições recebidas pela solução que finalizará a 0 horas do mesmo dia do mês seguinte. Esse ciclo se repetirá até o último dia do Contrato.').
et_provenance('c046_2024_et_00221','et_ocs_046_2024',paragraphs([221])).
et_provenance_page('c046_2024_et_00221','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00221','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00222','ET 4.2.3','4.2.3. O pagamento pelo Serviço em Nuvem de Gerenciamento das APIs será realizado mensalmente, após a realização do serviço, e por unidade de requisições recebidas no período, conforme limites abaixo: APIs Limite de Requisições Mensais Open Finance Brasil até 1.500.000 Negócio até 8.000.000').
clause_of('c046_2024_et_00222','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',222,'4.2.3. O pagamento pelo Serviço em Nuvem de Gerenciamento das APIs será realizado mensalmente, após a realização do serviço, e por unidade de requisições recebidas no período, conforme limites abaixo: APIs Limite de Requisições Mensais Open Finance Brasil até 1.500.000 Negócio até 8.000.000').
et_source_item('et_ocs_046_2024',222,'4.2.3').
et_source_location('et_ocs_046_2024',222,pages([45])).
et_specification('et_ocs_046_2024',222,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.3. O pagamento pelo Serviço em Nuvem de Gerenciamento das APIs será realizado mensalmente, após a realização do serviço, e por unidade de requisições recebidas no período, conforme limites abaixo: APIs Limite de Requisições Mensais Open Finance Brasil até 1.500.000 Negócio até 8.000.000').
et_provenance('c046_2024_et_00222','et_ocs_046_2024',paragraphs([222])).
et_provenance_page('c046_2024_et_00222','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00222','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00223','ET 4.2.4','4.2.4. O valor mensal total a ser pago pelo serviço será calculado utilizando o somatório das quantidades de requisições válidas recebidas pela solução contratada, discrimi- nado pelo tipo da API (Open Finance Brasil ou de Negócio), multiplicado pelo res- pectivo valor unitário.').
clause_of('c046_2024_et_00223','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',223,'4.2.4. O valor mensal total a ser pago pelo serviço será calculado utilizando o somatório das quantidades de requisições válidas recebidas pela solução contratada, discrimi- nado pelo tipo da API (Open Finance Brasil ou de Negócio), multiplicado pelo res- pectivo valor unitário.').
et_source_item('et_ocs_046_2024',223,'4.2.4').
et_source_location('et_ocs_046_2024',223,pages([45])).
et_specification('et_ocs_046_2024',223,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.4. O valor mensal total a ser pago pelo serviço será calculado utilizando o somatório das quantidades de requisições válidas recebidas pela solução contratada, discrimi- nado pelo tipo da API (Open Finance Brasil ou de Negócio), multiplicado pelo res- pectivo valor unitário.').
et_provenance('c046_2024_et_00223','et_ocs_046_2024',paragraphs([223])).
et_provenance_page('c046_2024_et_00223','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00223','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00224','ET 4.2.5','4.2.5. Para fins de contabilização para o pagamento pelo serviço, serão consideradas como requisição:').
clause_of('c046_2024_et_00224','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',224,'4.2.5. Para fins de contabilização para o pagamento pelo serviço, serão consideradas como requisição:').
et_source_item('et_ocs_046_2024',224,'4.2.5').
et_source_location('et_ocs_046_2024',224,pages([45])).
et_specification('et_ocs_046_2024',224,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.5. Para fins de contabilização para o pagamento pelo serviço, serão consideradas como requisição:').
et_provenance('c046_2024_et_00224','et_ocs_046_2024',paragraphs([224])).
et_provenance_page('c046_2024_et_00224','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00224','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00225','ET 4.2.5.1','4.2.5.1. Chamadas aos endpoints de criação e gestão de tokens;').
clause_of('c046_2024_et_00225','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',225,'4.2.5.1. Chamadas aos endpoints de criação e gestão de tokens;').
et_source_item('et_ocs_046_2024',225,'4.2.5.1').
et_source_location('et_ocs_046_2024',225,pages([45])).
et_specification('et_ocs_046_2024',225,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.5.1. Chamadas aos endpoints de criação e gestão de tokens;').
et_provenance('c046_2024_et_00225','et_ocs_046_2024',paragraphs([225])).
et_provenance_page('c046_2024_et_00225','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00225','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00226','ET 4.2.5.2','4.2.5.2. Chamadas válidas às APIs do BNDES intermediadas pela solução (Item 3.1.12);').
clause_of('c046_2024_et_00226','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',226,'4.2.5.2. Chamadas válidas às APIs do BNDES intermediadas pela solução (Item 3.1.12);').
et_source_item('et_ocs_046_2024',226,'4.2.5.2').
et_source_location('et_ocs_046_2024',226,pages([45])).
et_specification('et_ocs_046_2024',226,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.5.2. Chamadas válidas às APIs do BNDES intermediadas pela solução (Item 3.1.12);').
et_provenance('c046_2024_et_00226','et_ocs_046_2024',paragraphs([226])).
et_provenance_page('c046_2024_et_00226','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00226','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00227','ET 4.2.5.3','4.2.5.3. Chamadas válidas às APIs Open Finance Brasil implementadas pela solução (Item 3.1.13).').
clause_of('c046_2024_et_00227','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',227,'4.2.5.3. Chamadas válidas às APIs Open Finance Brasil implementadas pela solução (Item 3.1.13).').
et_source_item('et_ocs_046_2024',227,'4.2.5.3').
et_source_location('et_ocs_046_2024',227,pages([45])).
et_specification('et_ocs_046_2024',227,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.5.3. Chamadas válidas às APIs Open Finance Brasil implementadas pela solução (Item 3.1.13).').
et_provenance('c046_2024_et_00227','et_ocs_046_2024',paragraphs([227])).
et_provenance_page('c046_2024_et_00227','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00227','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00228','ET 4.2.6','4.2.6. Para fins de contabilização para pagamento pelo serviço, não serão consideradas como requisição:').
clause_of('c046_2024_et_00228','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',228,'4.2.6. Para fins de contabilização para pagamento pelo serviço, não serão consideradas como requisição:').
et_source_item('et_ocs_046_2024',228,'4.2.6').
et_source_location('et_ocs_046_2024',228,pages([45])).
et_specification('et_ocs_046_2024',228,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6. Para fins de contabilização para pagamento pelo serviço, não serão consideradas como requisição:').
et_provenance('c046_2024_et_00228','et_ocs_046_2024',paragraphs([228])).
et_provenance_page('c046_2024_et_00228','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00228','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00229','ET 4.2.6.1','4.2.6.1. Acesso a interface gráfica web da solução;').
clause_of('c046_2024_et_00229','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',229,'4.2.6.1. Acesso a interface gráfica web da solução;').
et_source_item('et_ocs_046_2024',229,'4.2.6.1').
et_source_location('et_ocs_046_2024',229,pages([45])).
et_specification('et_ocs_046_2024',229,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.1. Acesso a interface gráfica web da solução;').
et_provenance('c046_2024_et_00229','et_ocs_046_2024',paragraphs([229])).
et_provenance_page('c046_2024_et_00229','et_ocs_046_2024',pages([45])).
et_clause_scope('c046_2024_et_00229','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00230','ET 4.2.6.2','4.2.6.2. Chamadas às APIs administrativas;').
clause_of('c046_2024_et_00230','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',230,'4.2.6.2. Chamadas às APIs administrativas;').
et_source_item('et_ocs_046_2024',230,'4.2.6.2').
et_source_location('et_ocs_046_2024',230,pages([46])).
et_specification('et_ocs_046_2024',230,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.2. Chamadas às APIs administrativas;').
et_provenance('c046_2024_et_00230','et_ocs_046_2024',paragraphs([230])).
et_provenance_page('c046_2024_et_00230','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00230','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00231','ET 4.2.6.3','4.2.6.3. Chamadas internas realizadas pela própria solução contratada para operações como, por exemplo, monitoração e levantamento de métricas;').
clause_of('c046_2024_et_00231','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',231,'4.2.6.3. Chamadas internas realizadas pela própria solução contratada para operações como, por exemplo, monitoração e levantamento de métricas;').
et_source_item('et_ocs_046_2024',231,'4.2.6.3').
et_source_location('et_ocs_046_2024',231,pages([46])).
et_specification('et_ocs_046_2024',231,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.3. Chamadas internas realizadas pela própria solução contratada para operações como, por exemplo, monitoração e levantamento de métricas;').
et_provenance('c046_2024_et_00231','et_ocs_046_2024',paragraphs([231])).
et_provenance_page('c046_2024_et_00231','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00231','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00232','ET 4.2.6.4','4.2.6.4. Chamadas às APIs cadastradas pelo BNDES ou endpoints da solução contratada (como, por exemplo, para obtenção de tokens) acima do valor máximo definido por políticas de controle de fluxo de acesso (rate limiting/throttling);').
clause_of('c046_2024_et_00232','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',232,'4.2.6.4. Chamadas às APIs cadastradas pelo BNDES ou endpoints da solução contratada (como, por exemplo, para obtenção de tokens) acima do valor máximo definido por políticas de controle de fluxo de acesso (rate limiting/throttling);').
et_source_item('et_ocs_046_2024',232,'4.2.6.4').
et_source_location('et_ocs_046_2024',232,pages([46])).
et_specification('et_ocs_046_2024',232,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.4. Chamadas às APIs cadastradas pelo BNDES ou endpoints da solução contratada (como, por exemplo, para obtenção de tokens) acima do valor máximo definido por políticas de controle de fluxo de acesso (rate limiting/throttling);').
et_provenance('c046_2024_et_00232','et_ocs_046_2024',paragraphs([232])).
et_provenance_page('c046_2024_et_00232','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00232','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00233','ET 4.2.6.5','4.2.6.5. Chamadas bloqueadas pelos mecanismos de defesa contra DoS/DDoS;').
clause_of('c046_2024_et_00233','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',233,'4.2.6.5. Chamadas bloqueadas pelos mecanismos de defesa contra DoS/DDoS;').
et_source_item('et_ocs_046_2024',233,'4.2.6.5').
et_source_location('et_ocs_046_2024',233,pages([46])).
et_specification('et_ocs_046_2024',233,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.5. Chamadas bloqueadas pelos mecanismos de defesa contra DoS/DDoS;').
et_provenance('c046_2024_et_00233','et_ocs_046_2024',paragraphs([233])).
et_provenance_page('c046_2024_et_00233','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00233','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00234','ET 4.2.6.6','4.2.6.6. Chamadas às APIs controladas sem informação de autenticação (por exemplo, sem header HTTP “Authorization” ou sem certificado de cliente mTLS);').
clause_of('c046_2024_et_00234','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',234,'4.2.6.6. Chamadas às APIs controladas sem informação de autenticação (por exemplo, sem header HTTP “Authorization” ou sem certificado de cliente mTLS);').
et_source_item('et_ocs_046_2024',234,'4.2.6.6').
et_source_location('et_ocs_046_2024',234,pages([46])).
et_specification('et_ocs_046_2024',234,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.6. Chamadas às APIs controladas sem informação de autenticação (por exemplo, sem header HTTP “Authorization” ou sem certificado de cliente mTLS);').
et_provenance('c046_2024_et_00234','et_ocs_046_2024',paragraphs([234])).
et_provenance_page('c046_2024_et_00234','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00234','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00235','ET 4.2.6.7','4.2.6.7. Chamadas à APIs, endpoints ou recursos não existentes, ou seja, não cadastra- dos na solução (HTTP 404);').
clause_of('c046_2024_et_00235','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',235,'4.2.6.7. Chamadas à APIs, endpoints ou recursos não existentes, ou seja, não cadastra- dos na solução (HTTP 404);').
et_source_item('et_ocs_046_2024',235,'4.2.6.7').
et_source_location('et_ocs_046_2024',235,pages([46])).
et_specification('et_ocs_046_2024',235,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.7. Chamadas à APIs, endpoints ou recursos não existentes, ou seja, não cadastra- dos na solução (HTTP 404);').
et_provenance('c046_2024_et_00235','et_ocs_046_2024',paragraphs([235])).
et_provenance_page('c046_2024_et_00235','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00235','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00236','ET 4.2.6.8','4.2.6.8. Chamadas mal construídas pelos clientes (HTTP 4xx);').
clause_of('c046_2024_et_00236','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',236,'4.2.6.8. Chamadas mal construídas pelos clientes (HTTP 4xx);').
et_source_item('et_ocs_046_2024',236,'4.2.6.8').
et_source_location('et_ocs_046_2024',236,pages([46])).
et_specification('et_ocs_046_2024',236,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.8. Chamadas mal construídas pelos clientes (HTTP 4xx);').
et_provenance('c046_2024_et_00236','et_ocs_046_2024',paragraphs([236])).
et_provenance_page('c046_2024_et_00236','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00236','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00237','ET 4.2.6.9','4.2.6.9. Chamadas para replicação dos registros de eventos capturados pela solução para o BNDES (Item 3.1.6 e Item 3.1.5.11).').
clause_of('c046_2024_et_00237','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',237,'4.2.6.9. Chamadas para replicação dos registros de eventos capturados pela solução para o BNDES (Item 3.1.6 e Item 3.1.5.11).').
et_source_item('et_ocs_046_2024',237,'4.2.6.9').
et_source_location('et_ocs_046_2024',237,pages([46])).
et_specification('et_ocs_046_2024',237,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.6.9. Chamadas para replicação dos registros de eventos capturados pela solução para o BNDES (Item 3.1.6 e Item 3.1.5.11).').
et_provenance('c046_2024_et_00237','et_ocs_046_2024',paragraphs([237])).
et_provenance_page('c046_2024_et_00237','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00237','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00238','ET 4.2.7','4.2.7. Os tratamentos relacionados às requisições listadas no Item 4.2.6, assim como os custos relativos a eles, serão considerados como parte do escopo do Serviço Com- plementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. VOLUMETRIA ESPERADA').
clause_of('c046_2024_et_00238','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',238,'4.2.7. Os tratamentos relacionados às requisições listadas no Item 4.2.6, assim como os custos relativos a eles, serão considerados como parte do escopo do Serviço Com- plementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. VOLUMETRIA ESPERADA').
et_source_item('et_ocs_046_2024',238,'4.2.7').
et_source_location('et_ocs_046_2024',238,pages([46])).
et_specification('et_ocs_046_2024',238,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.7. Os tratamentos relacionados às requisições listadas no Item 4.2.6, assim como os custos relativos a eles, serão considerados como parte do escopo do Serviço Com- plementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. VOLUMETRIA ESPERADA').
et_provenance('c046_2024_et_00238','et_ocs_046_2024',paragraphs([238])).
et_provenance_page('c046_2024_et_00238','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00238','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00239','ET 4.2.8','4.2.8. Nos itens seguintes será apresentada uma projeção de uso das APIs considerando o histórico recente de uso no ambiente corrente do BNDES e expectativas de uso futuro pelos clientes e parceiros do BNDES da nova solução contratada.').
clause_of('c046_2024_et_00239','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',239,'4.2.8. Nos itens seguintes será apresentada uma projeção de uso das APIs considerando o histórico recente de uso no ambiente corrente do BNDES e expectativas de uso futuro pelos clientes e parceiros do BNDES da nova solução contratada.').
et_source_item('et_ocs_046_2024',239,'4.2.8').
et_source_location('et_ocs_046_2024',239,pages([46])).
et_specification('et_ocs_046_2024',239,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.8. Nos itens seguintes será apresentada uma projeção de uso das APIs considerando o histórico recente de uso no ambiente corrente do BNDES e expectativas de uso futuro pelos clientes e parceiros do BNDES da nova solução contratada.').
et_provenance('c046_2024_et_00239','et_ocs_046_2024',paragraphs([239])).
et_provenance_page('c046_2024_et_00239','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00239','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00240','ET 4.2.8.1','4.2.8.1. A projeção abaixo possui apenas o intuito de facilitar o planejamento, dimensio- namento e precificação por parte da CONTRATADA. Não há qualquer compro- misso do BNDES com a sua materialização.').
clause_of('c046_2024_et_00240','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',240,'4.2.8.1. A projeção abaixo possui apenas o intuito de facilitar o planejamento, dimensio- namento e precificação por parte da CONTRATADA. Não há qualquer compro- misso do BNDES com a sua materialização.').
et_source_item('et_ocs_046_2024',240,'4.2.8.1').
et_source_location('et_ocs_046_2024',240,pages([46])).
et_specification('et_ocs_046_2024',240,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.8.1. A projeção abaixo possui apenas o intuito de facilitar o planejamento, dimensio- namento e precificação por parte da CONTRATADA. Não há qualquer compro- misso do BNDES com a sua materialização.').
et_provenance('c046_2024_et_00240','et_ocs_046_2024',paragraphs([240])).
et_provenance_page('c046_2024_et_00240','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00240','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00241','ET 4.2.9','4.2.9. Para as APIs Open Finance Brasil, o BNDES recebeu, em média, 15.000 requisições mensais de participantes do ecossistema, com pico de 50.000 requisições em um dos meses avaliados. A expectativa é que esses números se mantenham durante o período do contrato.').
clause_of('c046_2024_et_00241','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',241,'4.2.9. Para as APIs Open Finance Brasil, o BNDES recebeu, em média, 15.000 requisições mensais de participantes do ecossistema, com pico de 50.000 requisições em um dos meses avaliados. A expectativa é que esses números se mantenham durante o período do contrato.').
et_source_item('et_ocs_046_2024',241,'4.2.9').
et_source_location('et_ocs_046_2024',241,pages([46])).
et_specification('et_ocs_046_2024',241,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.9. Para as APIs Open Finance Brasil, o BNDES recebeu, em média, 15.000 requisições mensais de participantes do ecossistema, com pico de 50.000 requisições em um dos meses avaliados. A expectativa é que esses números se mantenham durante o período do contrato.').
et_provenance('c046_2024_et_00241','et_ocs_046_2024',paragraphs([241])).
et_provenance_page('c046_2024_et_00241','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00241','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00242','ET 4.2.9.1','4.2.9.1. Adicionalmente, o BNDES poderá implementar uma monitoração própria adicional (Item 3.3.16.3) a fim de verificar a disponibilidade apresentada pela CONTRA- TADA, em intervalos de tempo que julgar necessário;').
clause_of('c046_2024_et_00242','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',242,'4.2.9.1. Adicionalmente, o BNDES poderá implementar uma monitoração própria adicional (Item 3.3.16.3) a fim de verificar a disponibilidade apresentada pela CONTRA- TADA, em intervalos de tempo que julgar necessário;').
et_source_item('et_ocs_046_2024',242,'4.2.9.1').
et_source_location('et_ocs_046_2024',242,pages([46])).
et_specification('et_ocs_046_2024',242,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.9.1. Adicionalmente, o BNDES poderá implementar uma monitoração própria adicional (Item 3.3.16.3) a fim de verificar a disponibilidade apresentada pela CONTRA- TADA, em intervalos de tempo que julgar necessário;').
et_provenance('c046_2024_et_00242','et_ocs_046_2024',paragraphs([242])).
et_provenance_page('c046_2024_et_00242','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00242','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00243','ET 4.2.9.2','4.2.9.2. As requisições realizadas pelo BNDES serão consideradas como “requisições vá- lidas”, portanto, passíveis de cobrança conforme definido no Item 4.2.5.').
clause_of('c046_2024_et_00243','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',243,'4.2.9.2. As requisições realizadas pelo BNDES serão consideradas como “requisições vá- lidas”, portanto, passíveis de cobrança conforme definido no Item 4.2.5.').
et_source_item('et_ocs_046_2024',243,'4.2.9.2').
et_source_location('et_ocs_046_2024',243,pages([46])).
et_specification('et_ocs_046_2024',243,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.9.2. As requisições realizadas pelo BNDES serão consideradas como “requisições vá- lidas”, portanto, passíveis de cobrança conforme definido no Item 4.2.5.').
et_provenance('c046_2024_et_00243','et_ocs_046_2024',paragraphs([243])).
et_provenance_page('c046_2024_et_00243','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00243','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00244','ET 4.2.10','4.2.10. Para as APIs de negócio é considerado uma transição faseada dos clientes e parcei- ros para a nova solução contratada. Assim, há uma expectativa que seu uso médio mensal siga o seguinte padrão:').
clause_of('c046_2024_et_00244','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',244,'4.2.10. Para as APIs de negócio é considerado uma transição faseada dos clientes e parcei- ros para a nova solução contratada. Assim, há uma expectativa que seu uso médio mensal siga o seguinte padrão:').
et_source_item('et_ocs_046_2024',244,'4.2.10').
et_source_location('et_ocs_046_2024',244,pages([46])).
et_specification('et_ocs_046_2024',244,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.10. Para as APIs de negócio é considerado uma transição faseada dos clientes e parcei- ros para a nova solução contratada. Assim, há uma expectativa que seu uso médio mensal siga o seguinte padrão:').
et_provenance('c046_2024_et_00244','et_ocs_046_2024',paragraphs([244])).
et_provenance_page('c046_2024_et_00244','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00244','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00245','ET 4.2.10.1.1.000.000','4.2.10.1. 1.000.000 de requisições no primeiro ano;').
clause_of('c046_2024_et_00245','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',245,'4.2.10.1. 1.000.000 de requisições no primeiro ano;').
et_source_item('et_ocs_046_2024',245,'4.2.10.1.1.000.000').
et_source_location('et_ocs_046_2024',245,pages([46])).
et_specification('et_ocs_046_2024',245,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.10.1. 1.000.000 de requisições no primeiro ano;').
et_provenance('c046_2024_et_00245','et_ocs_046_2024',paragraphs([245])).
et_provenance_page('c046_2024_et_00245','et_ocs_046_2024',pages([46])).
et_clause_scope('c046_2024_et_00245','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00246','ET 4.2.10.2.5.000.000','4.2.10.2. 5.000.000 de requisições no segundo ano;').
clause_of('c046_2024_et_00246','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',246,'4.2.10.2. 5.000.000 de requisições no segundo ano;').
et_source_item('et_ocs_046_2024',246,'4.2.10.2.5.000.000').
et_source_location('et_ocs_046_2024',246,pages([47])).
et_specification('et_ocs_046_2024',246,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.10.2. 5.000.000 de requisições no segundo ano;').
et_provenance('c046_2024_et_00246','et_ocs_046_2024',paragraphs([246])).
et_provenance_page('c046_2024_et_00246','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00246','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00247','ET 4.2.10.3.7.500.000','4.2.10.3. 7.500.000 de requisições nos demais anos.').
clause_of('c046_2024_et_00247','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',247,'4.2.10.3. 7.500.000 de requisições nos demais anos.').
et_source_item('et_ocs_046_2024',247,'4.2.10.3.7.500.000').
et_source_location('et_ocs_046_2024',247,pages([47])).
et_specification('et_ocs_046_2024',247,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.2.10.3. 7.500.000 de requisições nos demais anos.').
et_provenance('c046_2024_et_00247','et_ocs_046_2024',paragraphs([247])).
et_provenance_page('c046_2024_et_00247','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00247','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00248','ET 4.3','4.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO e SERVICE DESK').
clause_of('c046_2024_et_00248','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',248,'4.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO e SERVICE DESK').
et_source_item('et_ocs_046_2024',248,'4.3').
et_source_location('et_ocs_046_2024',248,pages([47])).
et_specification('et_ocs_046_2024',248,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3. O SERVIÇO COMPLEMENTAR DE SUSTENTAÇÃO, SUPORTE TÉCNICO, MONITO- RAÇÃO e SERVICE DESK').
et_provenance('c046_2024_et_00248','et_ocs_046_2024',paragraphs([248])).
et_provenance_page('c046_2024_et_00248','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00248','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00249','ET 4.3.1','4.3.1. Assim como para o Serviço em Nuvem de Gerenciamento de APIs, após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
clause_of('c046_2024_et_00249','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',249,'4.3.1. Assim como para o Serviço em Nuvem de Gerenciamento de APIs, após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
et_source_item('et_ocs_046_2024',249,'4.3.1').
et_source_location('et_ocs_046_2024',249,pages([47])).
et_specification('et_ocs_046_2024',249,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.1. Assim como para o Serviço em Nuvem de Gerenciamento de APIs, após a emissão do Termo de Recebimento Definitivo do Serviço de Implantação e Integração inicia-se o Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
et_provenance('c046_2024_et_00249','et_ocs_046_2024',paragraphs([249])).
et_provenance_page('c046_2024_et_00249','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00249','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00250','ET 4.3.2','4.3.2. O pagamento para o serviço será um valor fixo mensal e após a prestação do serviço.').
clause_of('c046_2024_et_00250','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',250,'4.3.2. O pagamento para o serviço será um valor fixo mensal e após a prestação do serviço.').
et_source_item('et_ocs_046_2024',250,'4.3.2').
et_source_location('et_ocs_046_2024',250,pages([47])).
et_specification('et_ocs_046_2024',250,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.2. O pagamento para o serviço será um valor fixo mensal e após a prestação do serviço.').
et_provenance('c046_2024_et_00250','et_ocs_046_2024',paragraphs([250])).
et_provenance_page('c046_2024_et_00250','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00250','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00251','ET 4.3.3','4.3.3. A CONTRATADA deverá enviar um relatório mensal, relativo ao período da presta- ção do serviço, com:').
clause_of('c046_2024_et_00251','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',251,'4.3.3. A CONTRATADA deverá enviar um relatório mensal, relativo ao período da presta- ção do serviço, com:').
et_source_item('et_ocs_046_2024',251,'4.3.3').
et_source_location('et_ocs_046_2024',251,pages([47])).
et_specification('et_ocs_046_2024',251,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3. A CONTRATADA deverá enviar um relatório mensal, relativo ao período da presta- ção do serviço, com:').
et_provenance('c046_2024_et_00251','et_ocs_046_2024',paragraphs([251])).
et_provenance_page('c046_2024_et_00251','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00251','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00252','ET 4.3.3.1','4.3.3.1. Detalhamento do uso das APIs e endpoints que será considerado para a cobrança pelo Serviço em Nuvem de Gerenciamento de APIs;').
clause_of('c046_2024_et_00252','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',252,'4.3.3.1. Detalhamento do uso das APIs e endpoints que será considerado para a cobrança pelo Serviço em Nuvem de Gerenciamento de APIs;').
et_source_item('et_ocs_046_2024',252,'4.3.3.1').
et_source_location('et_ocs_046_2024',252,pages([47])).
et_specification('et_ocs_046_2024',252,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3.1. Detalhamento do uso das APIs e endpoints que será considerado para a cobrança pelo Serviço em Nuvem de Gerenciamento de APIs;').
et_provenance('c046_2024_et_00252','et_ocs_046_2024',paragraphs([252])).
et_provenance_page('c046_2024_et_00252','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00252','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00253','ET 4.3.3.2','4.3.3.2. Todos os chamados abertos e fechados no período (tanto criados pelo BNDES, quanto pelos usuários externos), data de abertura e de fechamento (se for o caso), status atualizado, severidade e tempo de execução, conforme contagem definida no Item 3.3.13;').
clause_of('c046_2024_et_00253','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',253,'4.3.3.2. Todos os chamados abertos e fechados no período (tanto criados pelo BNDES, quanto pelos usuários externos), data de abertura e de fechamento (se for o caso), status atualizado, severidade e tempo de execução, conforme contagem definida no Item 3.3.13;').
et_source_item('et_ocs_046_2024',253,'4.3.3.2').
et_source_location('et_ocs_046_2024',253,pages([47])).
et_specification('et_ocs_046_2024',253,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3.2. Todos os chamados abertos e fechados no período (tanto criados pelo BNDES, quanto pelos usuários externos), data de abertura e de fechamento (se for o caso), status atualizado, severidade e tempo de execução, conforme contagem definida no Item 3.3.13;').
et_provenance('c046_2024_et_00253','et_ocs_046_2024',paragraphs([253])).
et_provenance_page('c046_2024_et_00253','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00253','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00254','ET 4.3.3.3','4.3.3.3. Disponibilidade da solução apurada pela CONTRATADA, conforme Itens 3.3.17 e 3.3.20;').
clause_of('c046_2024_et_00254','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',254,'4.3.3.3. Disponibilidade da solução apurada pela CONTRATADA, conforme Itens 3.3.17 e 3.3.20;').
et_source_item('et_ocs_046_2024',254,'4.3.3.3').
et_source_location('et_ocs_046_2024',254,pages([47])).
et_specification('et_ocs_046_2024',254,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3.3. Disponibilidade da solução apurada pela CONTRATADA, conforme Itens 3.3.17 e 3.3.20;').
et_provenance('c046_2024_et_00254','et_ocs_046_2024',paragraphs([254])).
et_provenance_page('c046_2024_et_00254','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00254','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00255','ET 4.3.3.4','4.3.3.4. Vulnerabilidade identificadas, data de detecção, status e prazo estimado de cor- reção, conforme o Item 3.1.31.').
clause_of('c046_2024_et_00255','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',255,'4.3.3.4. Vulnerabilidade identificadas, data de detecção, status e prazo estimado de cor- reção, conforme o Item 3.1.31.').
et_source_item('et_ocs_046_2024',255,'4.3.3.4').
et_source_location('et_ocs_046_2024',255,pages([47])).
et_specification('et_ocs_046_2024',255,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','4.3.3.4. Vulnerabilidade identificadas, data de detecção, status e prazo estimado de cor- reção, conforme o Item 3.1.31.').
et_provenance('c046_2024_et_00255','et_ocs_046_2024',paragraphs([255])).
et_provenance_page('c046_2024_et_00255','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00255','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00256','ET 5','5. OBRIGAÇÕES E RESPONSABILIDADES DA CONTRATADA').
clause_of('c046_2024_et_00256','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',256,'5. OBRIGAÇÕES E RESPONSABILIDADES DA CONTRATADA').
et_source_item('et_ocs_046_2024',256,'5').
et_source_location('et_ocs_046_2024',256,pages([47])).
et_specification('et_ocs_046_2024',256,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5. OBRIGAÇÕES E RESPONSABILIDADES DA CONTRATADA').
et_provenance('c046_2024_et_00256','et_ocs_046_2024',paragraphs([256])).
et_provenance_page('c046_2024_et_00256','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00256','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00257','ET 5.1','5.1. Além de outras obrigações estabelecidas no Edital e nos seus demais anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da CONTRATADA:').
clause_of('c046_2024_et_00257','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',257,'5.1. Além de outras obrigações estabelecidas no Edital e nos seus demais anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da CONTRATADA:').
et_source_item('et_ocs_046_2024',257,'5.1').
et_source_location('et_ocs_046_2024',257,pages([47])).
et_specification('et_ocs_046_2024',257,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1. Além de outras obrigações estabelecidas no Edital e nos seus demais anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da CONTRATADA:').
et_provenance('c046_2024_et_00257','et_ocs_046_2024',paragraphs([257])).
et_provenance_page('c046_2024_et_00257','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00257','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00258','ET 5.1.1','5.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c046_2024_et_00258','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',258,'5.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_046_2024',258,'5.1.1').
et_source_location('et_ocs_046_2024',258,pages([47])).
et_specification('et_ocs_046_2024',258,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
et_provenance('c046_2024_et_00258','et_ocs_046_2024',paragraphs([258])).
et_provenance_page('c046_2024_et_00258','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00258','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00259','ET 5.1.2','5.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
clause_of('c046_2024_et_00259','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',259,'5.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
et_source_item('et_ocs_046_2024',259,'5.1.2').
et_source_location('et_ocs_046_2024',259,pages([47])).
et_specification('et_ocs_046_2024',259,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
et_provenance('c046_2024_et_00259','et_ocs_046_2024',paragraphs([259])).
et_provenance_page('c046_2024_et_00259','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00259','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00260','ET 5.1.3','5.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c046_2024_et_00260','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',260,'5.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
et_source_item('et_ocs_046_2024',260,'5.1.3').
et_source_location('et_ocs_046_2024',260,pages([47])).
et_specification('et_ocs_046_2024',260,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
et_provenance('c046_2024_et_00260','et_ocs_046_2024',paragraphs([260])).
et_provenance_page('c046_2024_et_00260','et_ocs_046_2024',pages([47])).
et_clause_scope('c046_2024_et_00260','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00261','ET 5.1.4','5.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c046_2024_et_00261','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',261,'5.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
et_source_item('et_ocs_046_2024',261,'5.1.4').
et_source_location('et_ocs_046_2024',261,pages([48])).
et_specification('et_ocs_046_2024',261,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
et_provenance('c046_2024_et_00261','et_ocs_046_2024',paragraphs([261])).
et_provenance_page('c046_2024_et_00261','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00261','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00262','ET 5.1.5','5.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indi- retamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
clause_of('c046_2024_et_00262','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',262,'5.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indi- retamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
et_source_item('et_ocs_046_2024',262,'5.1.5').
et_source_location('et_ocs_046_2024',262,pages([48])).
et_specification('et_ocs_046_2024',262,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indi- retamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da CONTRATADA a comprovação de sua regularidade;').
et_provenance('c046_2024_et_00262','et_ocs_046_2024',paragraphs([262])).
et_provenance_page('c046_2024_et_00262','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00262','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00263','ET 5.1.6','5.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c046_2024_et_00263','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',263,'5.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
et_source_item('et_ocs_046_2024',263,'5.1.6').
et_source_location('et_ocs_046_2024',263,pages([48])).
et_specification('et_ocs_046_2024',263,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
et_provenance('c046_2024_et_00263','et_ocs_046_2024',paragraphs([263])).
et_provenance_page('c046_2024_et_00263','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00263','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00264','ET 5.1.7','5.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a ade- quada execução do Contrato;').
clause_of('c046_2024_et_00264','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',264,'5.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a ade- quada execução do Contrato;').
et_source_item('et_ocs_046_2024',264,'5.1.7').
et_source_location('et_ocs_046_2024',264,pages([48])).
et_specification('et_ocs_046_2024',264,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a ade- quada execução do Contrato;').
et_provenance('c046_2024_et_00264','et_ocs_046_2024',paragraphs([264])).
et_provenance_page('c046_2024_et_00264','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00264','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00265','ET 5.1.8','5.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c046_2024_et_00265','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',265,'5.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
et_source_item('et_ocs_046_2024',265,'5.1.8').
et_source_location('et_ocs_046_2024',265,pages([48])).
et_specification('et_ocs_046_2024',265,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da CONTRATADA, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
et_provenance('c046_2024_et_00265','et_ocs_046_2024',paragraphs([265])).
et_provenance_page('c046_2024_et_00265','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00265','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00266','ET 5.1.9','5.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
clause_of('c046_2024_et_00266','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',266,'5.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
et_source_item('et_ocs_046_2024',266,'5.1.9').
et_source_location('et_ocs_046_2024',266,pages([48])).
et_specification('et_ocs_046_2024',266,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
et_provenance('c046_2024_et_00266','et_ocs_046_2024',paragraphs([266])).
et_provenance_page('c046_2024_et_00266','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00266','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00267','ET 5.1.10','5.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do Contrato, assegurando-se de que seus representantes le- gais e que todos os profissionais envolvidos na execução do objeto pautem seu com- portamento e sua atuação pelos princípios nele constantes;').
clause_of('c046_2024_et_00267','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',267,'5.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do Contrato, assegurando-se de que seus representantes le- gais e que todos os profissionais envolvidos na execução do objeto pautem seu com- portamento e sua atuação pelos princípios nele constantes;').
et_source_item('et_ocs_046_2024',267,'5.1.10').
et_source_location('et_ocs_046_2024',267,pages([48])).
et_specification('et_ocs_046_2024',267,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao Gestor do Contrato, assegurando-se de que seus representantes le- gais e que todos os profissionais envolvidos na execução do objeto pautem seu com- portamento e sua atuação pelos princípios nele constantes;').
et_provenance('c046_2024_et_00267','et_ocs_046_2024',paragraphs([267])).
et_provenance_page('c046_2024_et_00267','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00267','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00268','ET 5.1.11','5.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qual- quer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;').
clause_of('c046_2024_et_00268','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',268,'5.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qual- quer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;').
et_source_item('et_ocs_046_2024',268,'5.1.11').
et_source_location('et_ocs_046_2024',268,pages([48])).
et_specification('et_ocs_046_2024',268,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qual- quer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a CONTRATADA ser instada a intervir no processo;').
et_provenance('c046_2024_et_00268','et_ocs_046_2024',paragraphs([268])).
et_provenance_page('c046_2024_et_00268','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00268','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00269','ET 5.1.12','5.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderão ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores;').
clause_of('c046_2024_et_00269','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',269,'5.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderão ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores;').
et_source_item('et_ocs_046_2024',269,'5.1.12').
et_source_location('et_ocs_046_2024',269,pages([48])).
et_specification('et_ocs_046_2024',269,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderão ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores;').
et_provenance('c046_2024_et_00269','et_ocs_046_2024',paragraphs([269])).
et_provenance_page('c046_2024_et_00269','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00269','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00270','ET 5.1.13','5.1.13. Atender integralmente às Resoluções CMN nº 4.557, de 23 de fevereiro de 2017, e nº 4.606, de 19 de outubro de 2017, com as atualizações definidas pela Resolução CMN n° 5.076 de 18/5/2023, no tocante às obrigações da CONTRATADA na gestão de riscos para a prestação dos serviços contratados.').
clause_of('c046_2024_et_00270','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',270,'5.1.13. Atender integralmente às Resoluções CMN nº 4.557, de 23 de fevereiro de 2017, e nº 4.606, de 19 de outubro de 2017, com as atualizações definidas pela Resolução CMN n° 5.076 de 18/5/2023, no tocante às obrigações da CONTRATADA na gestão de riscos para a prestação dos serviços contratados.').
et_source_item('et_ocs_046_2024',270,'5.1.13').
et_source_location('et_ocs_046_2024',270,pages([48])).
et_specification('et_ocs_046_2024',270,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.13. Atender integralmente às Resoluções CMN nº 4.557, de 23 de fevereiro de 2017, e nº 4.606, de 19 de outubro de 2017, com as atualizações definidas pela Resolução CMN n° 5.076 de 18/5/2023, no tocante às obrigações da CONTRATADA na gestão de riscos para a prestação dos serviços contratados.').
et_provenance('c046_2024_et_00270','et_ocs_046_2024',paragraphs([270])).
et_provenance_page('c046_2024_et_00270','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00270','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00271','ET 5.1.14','5.1.14. A CONTRATADA deverá cumprir integralmente a legislação e regulamentações bra- sileiras em vigor, em especial, atendendo à Resolução CMN nº 4.893 de 26/02/2021 (que dispõe sobre políticas de segurança cibernética e sobre requisitos para contra- tação de serviços de processamento e armazenamento em nuvem), à Instrução Nor- mativa do BACEN nº 134 de 22/07/2021 (que dispõe sobre o manual de segurança para o Open Finance Brasil), à Instrução Normativa do GSI n° 5 de 30/08/2021 (que').
clause_of('c046_2024_et_00271','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',271,'5.1.14. A CONTRATADA deverá cumprir integralmente a legislação e regulamentações bra- sileiras em vigor, em especial, atendendo à Resolução CMN nº 4.893 de 26/02/2021 (que dispõe sobre políticas de segurança cibernética e sobre requisitos para contra- tação de serviços de processamento e armazenamento em nuvem), à Instrução Nor- mativa do BACEN nº 134 de 22/07/2021 (que dispõe sobre o manual de segurança para o Open Finance Brasil), à Instrução Normativa do GSI n° 5 de 30/08/2021 (que').
et_source_item('et_ocs_046_2024',271,'5.1.14').
et_source_location('et_ocs_046_2024',271,pages([48])).
et_specification('et_ocs_046_2024',271,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.14. A CONTRATADA deverá cumprir integralmente a legislação e regulamentações bra- sileiras em vigor, em especial, atendendo à Resolução CMN nº 4.893 de 26/02/2021 (que dispõe sobre políticas de segurança cibernética e sobre requisitos para contra- tação de serviços de processamento e armazenamento em nuvem), à Instrução Nor- mativa do BACEN nº 134 de 22/07/2021 (que dispõe sobre o manual de segurança para o Open Finance Brasil), à Instrução Normativa do GSI n° 5 de 30/08/2021 (que').
et_provenance('c046_2024_et_00271','et_ocs_046_2024',paragraphs([271])).
et_provenance_page('c046_2024_et_00271','et_ocs_046_2024',pages([48])).
et_clause_scope('c046_2024_et_00271','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00272','ET 5.1.14','dispõe sobre os requisitos mínimos de segurança da informação para utilização de soluções de computação em nuvem pelos órgãos e pelas entidades da administração pública federal) e suas respectivas atualizações.').
clause_of('c046_2024_et_00272','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',272,'dispõe sobre os requisitos mínimos de segurança da informação para utilização de soluções de computação em nuvem pelos órgãos e pelas entidades da administração pública federal) e suas respectivas atualizações.').
et_source_item('et_ocs_046_2024',272,'pagina_49').
et_source_location('et_ocs_046_2024',272,pages([49])).
et_specification('et_ocs_046_2024',272,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','dispõe sobre os requisitos mínimos de segurança da informação para utilização de soluções de computação em nuvem pelos órgãos e pelas entidades da administração pública federal) e suas respectivas atualizações.').
et_provenance('c046_2024_et_00272','et_ocs_046_2024',paragraphs([272])).
et_provenance_page('c046_2024_et_00272','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00272','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00273','ET 5.1.14.1','5.1.14.1. Em particular, para as APIs do Open Finance, a solução deverá seguir todas as recomendações e determinações presentes nas instruções normativas, resolu- ções, especificações, portarias e legislação pertinentes11.').
clause_of('c046_2024_et_00273','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',273,'5.1.14.1. Em particular, para as APIs do Open Finance, a solução deverá seguir todas as recomendações e determinações presentes nas instruções normativas, resolu- ções, especificações, portarias e legislação pertinentes11.').
et_source_item('et_ocs_046_2024',273,'5.1.14.1').
et_source_location('et_ocs_046_2024',273,pages([49])).
et_specification('et_ocs_046_2024',273,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.14.1. Em particular, para as APIs do Open Finance, a solução deverá seguir todas as recomendações e determinações presentes nas instruções normativas, resolu- ções, especificações, portarias e legislação pertinentes11.').
et_provenance('c046_2024_et_00273','et_ocs_046_2024',paragraphs([273])).
et_provenance_page('c046_2024_et_00273','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00273','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00274','ET 5.1.15','5.1.15. A CONTRATADA deverá dar acesso ao Banco Central do Brasil aos contratos e aos acordos firmados para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
clause_of('c046_2024_et_00274','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',274,'5.1.15. A CONTRATADA deverá dar acesso ao Banco Central do Brasil aos contratos e aos acordos firmados para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_source_item('et_ocs_046_2024',274,'5.1.15').
et_source_location('et_ocs_046_2024',274,pages([49])).
et_specification('et_ocs_046_2024',274,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.15. A CONTRATADA deverá dar acesso ao Banco Central do Brasil aos contratos e aos acordos firmados para a prestação de serviços, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamentos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso aos dados e às informações.').
et_provenance('c046_2024_et_00274','et_ocs_046_2024',paragraphs([274])).
et_provenance_page('c046_2024_et_00274','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00274','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00275','ET 5.1.16','5.1.16. A CONTRATADA deverá notificar o BNDES sobre a utilização de serviços terceiros relevantes para a prestação dos serviços contratados.').
clause_of('c046_2024_et_00275','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',275,'5.1.16. A CONTRATADA deverá notificar o BNDES sobre a utilização de serviços terceiros relevantes para a prestação dos serviços contratados.').
et_source_item('et_ocs_046_2024',275,'5.1.16').
et_source_location('et_ocs_046_2024',275,pages([49])).
et_specification('et_ocs_046_2024',275,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.16. A CONTRATADA deverá notificar o BNDES sobre a utilização de serviços terceiros relevantes para a prestação dos serviços contratados.').
et_provenance('c046_2024_et_00275','et_ocs_046_2024',paragraphs([275])).
et_provenance_page('c046_2024_et_00275','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00275','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00276','ET 5.1.17','5.1.17. Para o caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve:').
clause_of('c046_2024_et_00276','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',276,'5.1.17. Para o caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve:').
et_source_item('et_ocs_046_2024',276,'5.1.17').
et_source_location('et_ocs_046_2024',276,pages([49])).
et_specification('et_ocs_046_2024',276,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.17. Para o caso da decretação de regime de resolução do BNDES pelo Banco Central do Brasil, a CONTRATADA deve:').
et_provenance('c046_2024_et_00276','et_ocs_046_2024',paragraphs([276])).
et_provenance_page('c046_2024_et_00276','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00276','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00277','ET 5.1.17.1','5.1.17.1. Conceder pleno e irrestrito acesso do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamen- tos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em seu poder;').
clause_of('c046_2024_et_00277','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',277,'5.1.17.1. Conceder pleno e irrestrito acesso do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamen- tos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em seu poder;').
et_source_item('et_ocs_046_2024',277,'5.1.17.1').
et_source_location('et_ocs_046_2024',277,pages([49])).
et_specification('et_ocs_046_2024',277,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.17.1. Conceder pleno e irrestrito acesso do responsável pelo regime de resolução aos contratos, aos acordos, à documentação e às informações referentes aos serviços prestados, aos dados armazenados e às informações sobre seus processamen- tos, às cópias de segurança dos dados e das informações, bem como aos códigos de acesso que estejam em seu poder;').
et_provenance('c046_2024_et_00277','et_ocs_046_2024',paragraphs([277])).
et_provenance_page('c046_2024_et_00277','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00277','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00278','ET 5.1.17.2','5.1.17.2. Realizar a notificação prévia do responsável pelo regime de resolução sobre a intenção do provedor de serviços de computação em nuvem interromper a pres- tação de serviços, com pelo menos trinta dias de antecedência da data prevista para a interrupção.').
clause_of('c046_2024_et_00278','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',278,'5.1.17.2. Realizar a notificação prévia do responsável pelo regime de resolução sobre a intenção do provedor de serviços de computação em nuvem interromper a pres- tação de serviços, com pelo menos trinta dias de antecedência da data prevista para a interrupção.').
et_source_item('et_ocs_046_2024',278,'5.1.17.2').
et_source_location('et_ocs_046_2024',278,pages([49])).
et_specification('et_ocs_046_2024',278,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.17.2. Realizar a notificação prévia do responsável pelo regime de resolução sobre a intenção do provedor de serviços de computação em nuvem interromper a pres- tação de serviços, com pelo menos trinta dias de antecedência da data prevista para a interrupção.').
et_provenance('c046_2024_et_00278','et_ocs_046_2024',paragraphs([278])).
et_provenance_page('c046_2024_et_00278','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00278','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00279','ET 5.1.17.2.1','5.1.17.2.1. A CONTRATADA deverá aceitar eventual pedido de prazo adicional de trinta dias para a interrupção do serviço, feito pelo responsável pelo regime de reso- lução;').
clause_of('c046_2024_et_00279','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',279,'5.1.17.2.1. A CONTRATADA deverá aceitar eventual pedido de prazo adicional de trinta dias para a interrupção do serviço, feito pelo responsável pelo regime de reso- lução;').
et_source_item('et_ocs_046_2024',279,'5.1.17.2.1').
et_source_location('et_ocs_046_2024',279,pages([49])).
et_specification('et_ocs_046_2024',279,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.17.2.1. A CONTRATADA deverá aceitar eventual pedido de prazo adicional de trinta dias para a interrupção do serviço, feito pelo responsável pelo regime de reso- lução;').
et_provenance('c046_2024_et_00279','et_ocs_046_2024',paragraphs([279])).
et_provenance_page('c046_2024_et_00279','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00279','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00280','ET 5.1.17.2.2','5.1.17.2.2. A notificação prévia deverá ocorrer também na situação em que a interrupção for motivada por inadimplência do BNDES. 11 Ver: • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Instru%C3%A7%C3%A3o %20Normativa%20BCB&numero=305 • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Resolu%C3%A7%C3%A3 o%20CMN&numero=4893 • https://openbanking-brasil.github.io/specs-seguranca/ • https://www.in.gov.br/en/web/dou/-/portaria-n-9-de-15-de-marco-de-2018-7019179 • https://www.in.gov.br/en/web/dou/-/instrucao-normativa-n-5-de-30-de-agosto-de-2021-').
clause_of('c046_2024_et_00280','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',280,'5.1.17.2.2. A notificação prévia deverá ocorrer também na situação em que a interrupção for motivada por inadimplência do BNDES. 11 Ver: • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Instru%C3%A7%C3%A3o %20Normativa%20BCB&numero=305 • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Resolu%C3%A7%C3%A3 o%20CMN&numero=4893 • https://openbanking-brasil.github.io/specs-seguranca/ • https://www.in.gov.br/en/web/dou/-/portaria-n-9-de-15-de-marco-de-2018-7019179 • https://www.in.gov.br/en/web/dou/-/instrucao-normativa-n-5-de-30-de-agosto-de-2021-').
et_source_item('et_ocs_046_2024',280,'5.1.17.2.2').
et_source_location('et_ocs_046_2024',280,pages([49])).
et_specification('et_ocs_046_2024',280,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.17.2.2. A notificação prévia deverá ocorrer também na situação em que a interrupção for motivada por inadimplência do BNDES. 11 Ver: • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Instru%C3%A7%C3%A3o %20Normativa%20BCB&numero=305 • https://www.bcb.gov.br/estabilidadefinanceira/exibenormativo?tipo=Resolu%C3%A7%C3%A3 o%20CMN&numero=4893 • https://openbanking-brasil.github.io/specs-seguranca/ • https://www.in.gov.br/en/web/dou/-/portaria-n-9-de-15-de-marco-de-2018-7019179 • https://www.in.gov.br/en/web/dou/-/instrucao-normativa-n-5-de-30-de-agosto-de-2021-').
et_provenance('c046_2024_et_00280','et_ocs_046_2024',paragraphs([280])).
et_provenance_page('c046_2024_et_00280','et_ocs_046_2024',pages([49])).
et_clause_scope('c046_2024_et_00280','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00281','ET 5.1.18','5.1.18. A CONTRATADA deverá manter o BNDES permanentemente informado sobre even- tuais limitações que possam afetar a prestação dos serviços ou o cumprimento da legislação e da regulamentação em vigor.').
clause_of('c046_2024_et_00281','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',281,'5.1.18. A CONTRATADA deverá manter o BNDES permanentemente informado sobre even- tuais limitações que possam afetar a prestação dos serviços ou o cumprimento da legislação e da regulamentação em vigor.').
et_source_item('et_ocs_046_2024',281,'5.1.18').
et_source_location('et_ocs_046_2024',281,pages([50])).
et_specification('et_ocs_046_2024',281,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.18. A CONTRATADA deverá manter o BNDES permanentemente informado sobre even- tuais limitações que possam afetar a prestação dos serviços ou o cumprimento da legislação e da regulamentação em vigor.').
et_provenance('c046_2024_et_00281','et_ocs_046_2024',paragraphs([281])).
et_provenance_page('c046_2024_et_00281','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00281','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00282','ET 5.1.19','5.1.19. A CONTRATADA não terá qualquer direito de propriedade ou licença para usar, ven- der, explorar, copiar ou realizar qualquer uso secundário das informações do BNDES, nem sua propriedade intelectual, incluindo lista de fornecedores ou clientes, direitos autorais, marcas, nomes comerciais e segredos comerciais.').
clause_of('c046_2024_et_00282','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',282,'5.1.19. A CONTRATADA não terá qualquer direito de propriedade ou licença para usar, ven- der, explorar, copiar ou realizar qualquer uso secundário das informações do BNDES, nem sua propriedade intelectual, incluindo lista de fornecedores ou clientes, direitos autorais, marcas, nomes comerciais e segredos comerciais.').
et_source_item('et_ocs_046_2024',282,'5.1.19').
et_source_location('et_ocs_046_2024',282,pages([50])).
et_specification('et_ocs_046_2024',282,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.19. A CONTRATADA não terá qualquer direito de propriedade ou licença para usar, ven- der, explorar, copiar ou realizar qualquer uso secundário das informações do BNDES, nem sua propriedade intelectual, incluindo lista de fornecedores ou clientes, direitos autorais, marcas, nomes comerciais e segredos comerciais.').
et_provenance('c046_2024_et_00282','et_ocs_046_2024',paragraphs([282])).
et_provenance_page('c046_2024_et_00282','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00282','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00283','ET 5.1.20','5.1.20. Caso a CONTRATADA receba uma solicitação de acesso emitida por uma autori- dade governamental, do Brasil ou do exterior, aos dados do BNDES armazenados em decorrência do Contrato, a CONTRATADA deverá dar ciência imediata ao BNDES, ressalvadas as hipóteses legais de sigilo na investigação e desde que ex- pressamente exigido, por escrito, pela autoridade.').
clause_of('c046_2024_et_00283','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',283,'5.1.20. Caso a CONTRATADA receba uma solicitação de acesso emitida por uma autori- dade governamental, do Brasil ou do exterior, aos dados do BNDES armazenados em decorrência do Contrato, a CONTRATADA deverá dar ciência imediata ao BNDES, ressalvadas as hipóteses legais de sigilo na investigação e desde que ex- pressamente exigido, por escrito, pela autoridade.').
et_source_item('et_ocs_046_2024',283,'5.1.20').
et_source_location('et_ocs_046_2024',283,pages([50])).
et_specification('et_ocs_046_2024',283,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.20. Caso a CONTRATADA receba uma solicitação de acesso emitida por uma autori- dade governamental, do Brasil ou do exterior, aos dados do BNDES armazenados em decorrência do Contrato, a CONTRATADA deverá dar ciência imediata ao BNDES, ressalvadas as hipóteses legais de sigilo na investigação e desde que ex- pressamente exigido, por escrito, pela autoridade.').
et_provenance('c046_2024_et_00283','et_ocs_046_2024',paragraphs([283])).
et_provenance_page('c046_2024_et_00283','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00283','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00284','ET 5.1.21','5.1.21. A CONTRATADA não poderá, em hipótese alguma, armazenar qualquer informação do BNDES ou de seus clientes que não sejam estritamente necessários para o fun- cionamento da solução e atendimento às funcionalidades descritas por este docu- mento.').
clause_of('c046_2024_et_00284','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',284,'5.1.21. A CONTRATADA não poderá, em hipótese alguma, armazenar qualquer informação do BNDES ou de seus clientes que não sejam estritamente necessários para o fun- cionamento da solução e atendimento às funcionalidades descritas por este docu- mento.').
et_source_item('et_ocs_046_2024',284,'5.1.21').
et_source_location('et_ocs_046_2024',284,pages([50])).
et_specification('et_ocs_046_2024',284,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.21. A CONTRATADA não poderá, em hipótese alguma, armazenar qualquer informação do BNDES ou de seus clientes que não sejam estritamente necessários para o fun- cionamento da solução e atendimento às funcionalidades descritas por este docu- mento.').
et_provenance('c046_2024_et_00284','et_ocs_046_2024',paragraphs([284])).
et_provenance_page('c046_2024_et_00284','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00284','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00285','ET 5.1.22','5.1.22. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das infor- mações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura utilizada pela solução, da CONTRATADA ou de terceiros, fornecendo evidências da execução do pedido.').
clause_of('c046_2024_et_00285','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',285,'5.1.22. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das infor- mações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura utilizada pela solução, da CONTRATADA ou de terceiros, fornecendo evidências da execução do pedido.').
et_source_item('et_ocs_046_2024',285,'5.1.22').
et_source_location('et_ocs_046_2024',285,pages([50])).
et_specification('et_ocs_046_2024',285,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.22. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, realizar a remoção definitiva (de forma irrecuperável parcial ou totalmente) das infor- mações manejadas durante a prestação dos serviços que estejam armazenadas na infraestrutura utilizada pela solução, da CONTRATADA ou de terceiros, fornecendo evidências da execução do pedido.').
et_provenance('c046_2024_et_00285','et_ocs_046_2024',paragraphs([285])).
et_provenance_page('c046_2024_et_00285','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00285','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00286','ET 5.1.23','5.1.23. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante o período da presta- ção dos serviços contratados que estejam na infraestrutura utilizada pela solução.').
clause_of('c046_2024_et_00286','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',286,'5.1.23. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante o período da presta- ção dos serviços contratados que estejam na infraestrutura utilizada pela solução.').
et_source_item('et_ocs_046_2024',286,'5.1.23').
et_source_location('et_ocs_046_2024',286,pages([50])).
et_specification('et_ocs_046_2024',286,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','5.1.23. A CONTRATADA deverá, quando solicitada pelo BNDES e sem ônus para o BNDES, providenciar a exportação das informações manejadas durante o período da presta- ção dos serviços contratados que estejam na infraestrutura utilizada pela solução.').
et_provenance('c046_2024_et_00286','et_ocs_046_2024',paragraphs([286])).
et_provenance_page('c046_2024_et_00286','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00286','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00287','ET 6','6. AJUSTES DE PAGAMENTO').
clause_of('c046_2024_et_00287','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',287,'6. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_046_2024',287,'6').
et_source_location('et_ocs_046_2024',287,pages([50])).
et_specification('et_ocs_046_2024',287,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6. AJUSTES DE PAGAMENTO').
et_provenance('c046_2024_et_00287','et_ocs_046_2024',paragraphs([287])).
et_provenance_page('c046_2024_et_00287','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00287','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00288','ET 6.1','6.1. Na hipótese de a CONTRATADA infringir os prazos estabelecidos pelo Serviço de Im- plantação e Integração, descritos pelo Item 3.2, por motivos alheios ao BNDES, ficará sujeita a um desconto de 1% por dia de atraso sobre o valor do Serviço de Implantação e Integração.').
clause_of('c046_2024_et_00288','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',288,'6.1. Na hipótese de a CONTRATADA infringir os prazos estabelecidos pelo Serviço de Im- plantação e Integração, descritos pelo Item 3.2, por motivos alheios ao BNDES, ficará sujeita a um desconto de 1% por dia de atraso sobre o valor do Serviço de Implantação e Integração.').
et_source_item('et_ocs_046_2024',288,'6.1').
et_source_location('et_ocs_046_2024',288,pages([50])).
et_specification('et_ocs_046_2024',288,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.1. Na hipótese de a CONTRATADA infringir os prazos estabelecidos pelo Serviço de Im- plantação e Integração, descritos pelo Item 3.2, por motivos alheios ao BNDES, ficará sujeita a um desconto de 1% por dia de atraso sobre o valor do Serviço de Implantação e Integração.').
et_provenance('c046_2024_et_00288','et_ocs_046_2024',paragraphs([288])).
et_provenance_page('c046_2024_et_00288','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00288','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00289','ET 6.2','6.2. No caso de a solução contratada não vier a atender aos requisitos mínimos de disponi- bilidade definidos no Item 3.3.17 e Item 3.3.20, será realizado um desconto sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk de 1% a cada 0,1% abaixo do mínimo de disponibilidade requerido. O ajuste se aplicará cumulativamente tanto para o agregado mensal quanto trimestral (ou qualquer outro período que venha a ser atualizado pela governança do Open Finance Brasil), se o nível mínimo de disponibilidade for afetado nos dois índices no mesmo mês.').
clause_of('c046_2024_et_00289','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',289,'6.2. No caso de a solução contratada não vier a atender aos requisitos mínimos de disponi- bilidade definidos no Item 3.3.17 e Item 3.3.20, será realizado um desconto sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk de 1% a cada 0,1% abaixo do mínimo de disponibilidade requerido. O ajuste se aplicará cumulativamente tanto para o agregado mensal quanto trimestral (ou qualquer outro período que venha a ser atualizado pela governança do Open Finance Brasil), se o nível mínimo de disponibilidade for afetado nos dois índices no mesmo mês.').
et_source_item('et_ocs_046_2024',289,'6.2').
et_source_location('et_ocs_046_2024',289,pages([50])).
et_specification('et_ocs_046_2024',289,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.2. No caso de a solução contratada não vier a atender aos requisitos mínimos de disponi- bilidade definidos no Item 3.3.17 e Item 3.3.20, será realizado um desconto sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk de 1% a cada 0,1% abaixo do mínimo de disponibilidade requerido. O ajuste se aplicará cumulativamente tanto para o agregado mensal quanto trimestral (ou qualquer outro período que venha a ser atualizado pela governança do Open Finance Brasil), se o nível mínimo de disponibilidade for afetado nos dois índices no mesmo mês.').
et_provenance('c046_2024_et_00289','et_ocs_046_2024',paragraphs([289])).
et_provenance_page('c046_2024_et_00289','et_ocs_046_2024',pages([50])).
et_clause_scope('c046_2024_et_00289','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00290','ET 6.3','6.3. Na situação em que a Governança do Open Finance Brasil ou o Banco Central do Brasil notificar alguma inconformidade da solução contratada e a CONTRATADA não realizar os devidos ajustes na plataforma dentro do prazo estabelecido pela entidade ou pelo regulador, será aplicada um desconto de 5% mais um adicional de 0,5% por dia exce- dido sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
clause_of('c046_2024_et_00290','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',290,'6.3. Na situação em que a Governança do Open Finance Brasil ou o Banco Central do Brasil notificar alguma inconformidade da solução contratada e a CONTRATADA não realizar os devidos ajustes na plataforma dentro do prazo estabelecido pela entidade ou pelo regulador, será aplicada um desconto de 5% mais um adicional de 0,5% por dia exce- dido sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
et_source_item('et_ocs_046_2024',290,'6.3').
et_source_location('et_ocs_046_2024',290,pages([51])).
et_specification('et_ocs_046_2024',290,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.3. Na situação em que a Governança do Open Finance Brasil ou o Banco Central do Brasil notificar alguma inconformidade da solução contratada e a CONTRATADA não realizar os devidos ajustes na plataforma dentro do prazo estabelecido pela entidade ou pelo regulador, será aplicada um desconto de 5% mais um adicional de 0,5% por dia exce- dido sobre a fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk.').
et_provenance('c046_2024_et_00290','et_ocs_046_2024',paragraphs([290])).
et_provenance_page('c046_2024_et_00290','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00290','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00291','ET 6.4','6.4. Na hipótese de a CONTRATADA deixar de garantir os níveis para atendimento de cha- mados previsto no Item 3.3.13, por problemas alheios ao BNDES, ficará sujeita à apli- cação de desconto, conforme a tabela abaixo, calculado sobre o valor da fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. Severidade Desconto 1 0,5% por hora corrida 2 0,1% por hora corrida 3 0,05% por hora útil 4 0,01% por hora útil').
clause_of('c046_2024_et_00291','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',291,'6.4. Na hipótese de a CONTRATADA deixar de garantir os níveis para atendimento de cha- mados previsto no Item 3.3.13, por problemas alheios ao BNDES, ficará sujeita à apli- cação de desconto, conforme a tabela abaixo, calculado sobre o valor da fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. Severidade Desconto 1 0,5% por hora corrida 2 0,1% por hora corrida 3 0,05% por hora útil 4 0,01% por hora útil').
et_source_item('et_ocs_046_2024',291,'6.4').
et_source_location('et_ocs_046_2024',291,pages([51])).
et_specification('et_ocs_046_2024',291,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.4. Na hipótese de a CONTRATADA deixar de garantir os níveis para atendimento de cha- mados previsto no Item 3.3.13, por problemas alheios ao BNDES, ficará sujeita à apli- cação de desconto, conforme a tabela abaixo, calculado sobre o valor da fatura mensal do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk. Severidade Desconto 1 0,5% por hora corrida 2 0,1% por hora corrida 3 0,05% por hora útil 4 0,01% por hora útil').
et_provenance('c046_2024_et_00291','et_ocs_046_2024',paragraphs([291])).
et_provenance_page('c046_2024_et_00291','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00291','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00292','ET 6.5','6.5. Caso a CONTRATADA não envie as demonstrações requeridas nos Itens 3.1.39 e').
clause_of('c046_2024_et_00292','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',292,'6.5. Caso a CONTRATADA não envie as demonstrações requeridas nos Itens 3.1.39 e').
et_source_item('et_ocs_046_2024',292,'6.5').
et_source_location('et_ocs_046_2024',292,pages([51])).
et_specification('et_ocs_046_2024',292,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.5. Caso a CONTRATADA não envie as demonstrações requeridas nos Itens 3.1.39 e').
et_provenance('c046_2024_et_00292','et_ocs_046_2024',paragraphs([292])).
et_provenance_page('c046_2024_et_00292','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00292','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00293','ET 3.1.40','3.1.40, dentro dos prazos e periodicidades estabelecidos, será aplicado um desconto de 1% por dia excedido sobre a fatura mensal do Serviço Complementar de Sustenta- ção, Suporte Técnico, Monitoração e Service Desk.').
clause_of('c046_2024_et_00293','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',293,'3.1.40, dentro dos prazos e periodicidades estabelecidos, será aplicado um desconto de 1% por dia excedido sobre a fatura mensal do Serviço Complementar de Sustenta- ção, Suporte Técnico, Monitoração e Service Desk.').
et_source_item('et_ocs_046_2024',293,'3.1.40').
et_source_location('et_ocs_046_2024',293,pages([51])).
et_specification('et_ocs_046_2024',293,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','3.1.40, dentro dos prazos e periodicidades estabelecidos, será aplicado um desconto de 1% por dia excedido sobre a fatura mensal do Serviço Complementar de Sustenta- ção, Suporte Técnico, Monitoração e Service Desk.').
et_provenance('c046_2024_et_00293','et_ocs_046_2024',paragraphs([293])).
et_provenance_page('c046_2024_et_00293','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00293','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00294','ET 6.6','6.6. Em caso de frações de período estabelecidos nos itens anteriores, os descontos serão calculados proporcionalmente.').
clause_of('c046_2024_et_00294','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',294,'6.6. Em caso de frações de período estabelecidos nos itens anteriores, os descontos serão calculados proporcionalmente.').
et_source_item('et_ocs_046_2024',294,'6.6').
et_source_location('et_ocs_046_2024',294,pages([51])).
et_specification('et_ocs_046_2024',294,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.6. Em caso de frações de período estabelecidos nos itens anteriores, os descontos serão calculados proporcionalmente.').
et_provenance('c046_2024_et_00294','et_ocs_046_2024',paragraphs([294])).
et_provenance_page('c046_2024_et_00294','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00294','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00295','ET 6.7','6.7. Os tempos para início de atendimento ou solução definitiva e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c046_2024_et_00295','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',295,'6.7. Os tempos para início de atendimento ou solução definitiva e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_046_2024',295,'6.7').
et_source_location('et_ocs_046_2024',295,pages([51])).
et_specification('et_ocs_046_2024',295,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.7. Os tempos para início de atendimento ou solução definitiva e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c046_2024_et_00295','et_ocs_046_2024',paragraphs([295])).
et_provenance_page('c046_2024_et_00295','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00295','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00296','ET 6.8','6.8. Os descontos serão efetuados na fatura mensal correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último mês de vigência do Contrato, quando serão efetuados mediante aplicação de penalidade.').
clause_of('c046_2024_et_00296','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',296,'6.8. Os descontos serão efetuados na fatura mensal correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último mês de vigência do Contrato, quando serão efetuados mediante aplicação de penalidade.').
et_source_item('et_ocs_046_2024',296,'6.8').
et_source_location('et_ocs_046_2024',296,pages([51])).
et_specification('et_ocs_046_2024',296,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.8. Os descontos serão efetuados na fatura mensal correspondente à competência imedi- atamente posterior àquela da ocorrência de violação dos níveis de serviço, exceto se ocorrerem no último mês de vigência do Contrato, quando serão efetuados mediante aplicação de penalidade.').
et_provenance('c046_2024_et_00296','et_ocs_046_2024',paragraphs([296])).
et_provenance_page('c046_2024_et_00296','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00296','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00297','ET 6.9','6.9. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 7.').
clause_of('c046_2024_et_00297','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',297,'6.9. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 7.').
et_source_item('et_ocs_046_2024',297,'6.9').
et_source_location('et_ocs_046_2024',297,pages([51])).
et_specification('et_ocs_046_2024',297,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','6.9. Os descontos efetuados na fatura mensal do serviço serão limitados em 30% (trinta por cento) do valor da fatura. Na hipótese de a soma dos ajustes de pagamento exceder esse limite, além da aplicação de desconto de 30% (trinta por cento), a CONTRATADA estará sujeita às penalidades previstas no Item 7.').
et_provenance('c046_2024_et_00297','et_ocs_046_2024',paragraphs([297])).
et_provenance_page('c046_2024_et_00297','et_ocs_046_2024',pages([51])).
et_clause_scope('c046_2024_et_00297','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00298','ET 7','7. PENALIDADES').
clause_of('c046_2024_et_00298','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',298,'7. PENALIDADES').
et_source_item('et_ocs_046_2024',298,'7').
et_source_location('et_ocs_046_2024',298,pages([52])).
et_specification('et_ocs_046_2024',298,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7. PENALIDADES').
et_provenance('c046_2024_et_00298','et_ocs_046_2024',paragraphs([298])).
et_provenance_page('c046_2024_et_00298','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00298','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00299','ET 7.1','7.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obri- gação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c046_2024_et_00299','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',299,'7.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obri- gação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_046_2024',299,'7.1').
et_source_location('et_ocs_046_2024',299,pages([52])).
et_specification('et_ocs_046_2024',299,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obri- gação legal, bem como em caso de mora, sem motivo justificado, a CONTRATADA ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_provenance('c046_2024_et_00299','et_ocs_046_2024',paragraphs([299])).
et_provenance_page('c046_2024_et_00299','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00299','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00300','ET 7.1.1','7.1.1. Advertência;').
clause_of('c046_2024_et_00300','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',300,'7.1.1. Advertência;').
et_source_item('et_ocs_046_2024',300,'7.1.1').
et_source_location('et_ocs_046_2024',300,pages([52])).
et_specification('et_ocs_046_2024',300,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.1. Advertência;').
et_provenance('c046_2024_et_00300','et_ocs_046_2024',paragraphs([300])).
et_provenance_page('c046_2024_et_00300','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00300','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00301','ET 7.1.2','7.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previs- tos para descontos;').
clause_of('c046_2024_et_00301','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',301,'7.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previs- tos para descontos;').
et_source_item('et_ocs_046_2024',301,'7.1.2').
et_source_location('et_ocs_046_2024',301,pages([52])).
et_specification('et_ocs_046_2024',301,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previs- tos para descontos;').
et_provenance('c046_2024_et_00301','et_ocs_046_2024',paragraphs([301])).
et_provenance_page('c046_2024_et_00301','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00301','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00302','ET 7.1.3','7.1.3. Multa no valor da penalidade recebida pelo BNDES, limitada 10% (dez por cento) do valor global do Contrato, caso o banco receba alguma punição do Banco Central do Brasil pelo não cumprimento de alguma regulação ou determinação por conta de al- guma falha na solução contratada;').
clause_of('c046_2024_et_00302','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',302,'7.1.3. Multa no valor da penalidade recebida pelo BNDES, limitada 10% (dez por cento) do valor global do Contrato, caso o banco receba alguma punição do Banco Central do Brasil pelo não cumprimento de alguma regulação ou determinação por conta de al- guma falha na solução contratada;').
et_source_item('et_ocs_046_2024',302,'7.1.3').
et_source_location('et_ocs_046_2024',302,pages([52])).
et_specification('et_ocs_046_2024',302,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.3. Multa no valor da penalidade recebida pelo BNDES, limitada 10% (dez por cento) do valor global do Contrato, caso o banco receba alguma punição do Banco Central do Brasil pelo não cumprimento de alguma regulação ou determinação por conta de al- guma falha na solução contratada;').
et_provenance('c046_2024_et_00302','et_ocs_046_2024',paragraphs([302])).
et_provenance_page('c046_2024_et_00302','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00302','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00303','ET 7.1.4','7.1.4. Multa de até 20% (vinte por cento) caso a contratada não cumpra os prazos e requi- sitos, bem como não realize a execução da transição contratual conforme Seção 10;').
clause_of('c046_2024_et_00303','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',303,'7.1.4. Multa de até 20% (vinte por cento) caso a contratada não cumpra os prazos e requi- sitos, bem como não realize a execução da transição contratual conforme Seção 10;').
et_source_item('et_ocs_046_2024',303,'7.1.4').
et_source_location('et_ocs_046_2024',303,pages([52])).
et_specification('et_ocs_046_2024',303,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.4. Multa de até 20% (vinte por cento) caso a contratada não cumpra os prazos e requi- sitos, bem como não realize a execução da transição contratual conforme Seção 10;').
et_provenance('c046_2024_et_00303','et_ocs_046_2024',paragraphs([303])).
et_provenance_page('c046_2024_et_00303','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00303','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00304','ET 7.1.5','7.1.5. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
clause_of('c046_2024_et_00304','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',304,'7.1.5. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_source_item('et_ocs_046_2024',304,'7.1.5').
et_source_location('et_ocs_046_2024',304,pages([52])).
et_specification('et_ocs_046_2024',304,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.5. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_provenance('c046_2024_et_00304','et_ocs_046_2024',paragraphs([304])).
et_provenance_page('c046_2024_et_00304','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00304','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00305','ET 7.1.6','7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravi- dade da infração.').
clause_of('c046_2024_et_00305','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',305,'7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravi- dade da infração.').
et_source_item('et_ocs_046_2024',305,'7.1.6').
et_source_location('et_ocs_046_2024',305,pages([52])).
et_specification('et_ocs_046_2024',305,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravi- dade da infração.').
et_provenance('c046_2024_et_00305','et_ocs_046_2024',paragraphs([305])).
et_provenance_page('c046_2024_et_00305','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00305','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00306','ET 7.2','7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c046_2024_et_00306','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',306,'7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_046_2024',306,'7.2').
et_source_location('et_ocs_046_2024',306,pages([52])).
et_specification('et_ocs_046_2024',306,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_provenance('c046_2024_et_00306','et_ocs_046_2024',paragraphs([306])).
et_provenance_page('c046_2024_et_00306','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00306','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00307','ET 8','8. GARANTIAS CONTRATUAIS').
clause_of('c046_2024_et_00307','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',307,'8. GARANTIAS CONTRATUAIS').
et_source_item('et_ocs_046_2024',307,'8').
et_source_location('et_ocs_046_2024',307,pages([52])).
et_specification('et_ocs_046_2024',307,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','8. GARANTIAS CONTRATUAIS').
et_provenance('c046_2024_et_00307','et_ocs_046_2024',paragraphs([307])).
et_provenance_page('c046_2024_et_00307','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00307','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00308','ET 8.1','8.1. O Contratado deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A ga- rantia deverá cobrir todo o período de vigência contratual e que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c046_2024_et_00308','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',308,'8.1. O Contratado deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A ga- rantia deverá cobrir todo o período de vigência contratual e que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_source_item('et_ocs_046_2024',308,'8.1').
et_source_location('et_ocs_046_2024',308,pages([52])).
et_specification('et_ocs_046_2024',308,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','8.1. O Contratado deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A ga- rantia deverá cobrir todo o período de vigência contratual e que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_provenance('c046_2024_et_00308','et_ocs_046_2024',paragraphs([308])).
et_provenance_page('c046_2024_et_00308','et_ocs_046_2024',pages([52])).
et_clause_scope('c046_2024_et_00308','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00309','ET 9','9. VIGÊNCIA CONTRATUAL').
clause_of('c046_2024_et_00309','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',309,'9. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_046_2024',309,'9').
et_source_location('et_ocs_046_2024',309,pages([53])).
et_specification('et_ocs_046_2024',309,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','9. VIGÊNCIA CONTRATUAL').
et_provenance('c046_2024_et_00309','et_ocs_046_2024',paragraphs([309])).
et_provenance_page('c046_2024_et_00309','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00309','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00310','ET 9.1','9.1. O Contrato terá duração de 36 (trinta e seis) meses, com início na data de sua assina- tura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
clause_of('c046_2024_et_00310','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',310,'9.1. O Contrato terá duração de 36 (trinta e seis) meses, com início na data de sua assina- tura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
et_source_item('et_ocs_046_2024',310,'9.1').
et_source_location('et_ocs_046_2024',310,pages([53])).
et_specification('et_ocs_046_2024',310,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','9.1. O Contrato terá duração de 36 (trinta e seis) meses, com início na data de sua assina- tura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
et_provenance('c046_2024_et_00310','et_ocs_046_2024',paragraphs([310])).
et_provenance_page('c046_2024_et_00310','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00310','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00311','ET 10','10. TRANSIÇÃO CONTRATUAL').
clause_of('c046_2024_et_00311','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',311,'10. TRANSIÇÃO CONTRATUAL').
et_source_item('et_ocs_046_2024',311,'10').
et_source_location('et_ocs_046_2024',311,pages([53])).
et_specification('et_ocs_046_2024',311,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10. TRANSIÇÃO CONTRATUAL').
et_provenance('c046_2024_et_00311','et_ocs_046_2024',paragraphs([311])).
et_provenance_page('c046_2024_et_00311','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00311','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00312','ET 10.1','10.1. É de obrigação da CONTRATADA realizar as atividades necessárias para a realização da transição contratual com o objetivo de evitar prejuízo à continuidade dos serviços contratados, tais como a transferência de conhecimento, tecnologia, dados e documen- tação.').
clause_of('c046_2024_et_00312','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',312,'10.1. É de obrigação da CONTRATADA realizar as atividades necessárias para a realização da transição contratual com o objetivo de evitar prejuízo à continuidade dos serviços contratados, tais como a transferência de conhecimento, tecnologia, dados e documen- tação.').
et_source_item('et_ocs_046_2024',312,'10.1').
et_source_location('et_ocs_046_2024',312,pages([53])).
et_specification('et_ocs_046_2024',312,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.1. É de obrigação da CONTRATADA realizar as atividades necessárias para a realização da transição contratual com o objetivo de evitar prejuízo à continuidade dos serviços contratados, tais como a transferência de conhecimento, tecnologia, dados e documen- tação.').
et_provenance('c046_2024_et_00312','et_ocs_046_2024',paragraphs([312])).
et_provenance_page('c046_2024_et_00312','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00312','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00313','ET 10.2','10.2. Durante a transição contratual a CONTRATADA deve realizar e auxiliar a transferência dos dados armazenados para o novo prestador de serviço.').
clause_of('c046_2024_et_00313','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',313,'10.2. Durante a transição contratual a CONTRATADA deve realizar e auxiliar a transferência dos dados armazenados para o novo prestador de serviço.').
et_source_item('et_ocs_046_2024',313,'10.2').
et_source_location('et_ocs_046_2024',313,pages([53])).
et_specification('et_ocs_046_2024',313,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.2. Durante a transição contratual a CONTRATADA deve realizar e auxiliar a transferência dos dados armazenados para o novo prestador de serviço.').
et_provenance('c046_2024_et_00313','et_ocs_046_2024',paragraphs([313])).
et_provenance_page('c046_2024_et_00313','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00313','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00314','ET 10.2.1','10.2.1. Os dados a serem transferidos deverão ser entregues pela CONTRATADA em for- mato estruturado de código aberto (por exemplo, XML, JSON, CSV), com vistas a facilitar a migração das informações para outro provedor de serviços.').
clause_of('c046_2024_et_00314','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',314,'10.2.1. Os dados a serem transferidos deverão ser entregues pela CONTRATADA em for- mato estruturado de código aberto (por exemplo, XML, JSON, CSV), com vistas a facilitar a migração das informações para outro provedor de serviços.').
et_source_item('et_ocs_046_2024',314,'10.2.1').
et_source_location('et_ocs_046_2024',314,pages([53])).
et_specification('et_ocs_046_2024',314,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.2.1. Os dados a serem transferidos deverão ser entregues pela CONTRATADA em for- mato estruturado de código aberto (por exemplo, XML, JSON, CSV), com vistas a facilitar a migração das informações para outro provedor de serviços.').
et_provenance('c046_2024_et_00314','et_ocs_046_2024',paragraphs([314])).
et_provenance_page('c046_2024_et_00314','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00314','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00315','ET 10.3','10.3. Após a confirmação de transferência dos dados, a CONTRATADA se obriga a excluir todos dados armazenados, sem ônus para o BNDES, no prazo de até 5 dias após o pedido formal enviado pelo Gestor do Contrato, fornecendo evidências da execução do pedido.').
clause_of('c046_2024_et_00315','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',315,'10.3. Após a confirmação de transferência dos dados, a CONTRATADA se obriga a excluir todos dados armazenados, sem ônus para o BNDES, no prazo de até 5 dias após o pedido formal enviado pelo Gestor do Contrato, fornecendo evidências da execução do pedido.').
et_source_item('et_ocs_046_2024',315,'10.3').
et_source_location('et_ocs_046_2024',315,pages([53])).
et_specification('et_ocs_046_2024',315,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.3. Após a confirmação de transferência dos dados, a CONTRATADA se obriga a excluir todos dados armazenados, sem ônus para o BNDES, no prazo de até 5 dias após o pedido formal enviado pelo Gestor do Contrato, fornecendo evidências da execução do pedido.').
et_provenance('c046_2024_et_00315','et_ocs_046_2024',paragraphs([315])).
et_provenance_page('c046_2024_et_00315','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00315','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00316','ET 10.4','10.4. Os conhecimentos adquiridos durante a prestação dos serviços contratados que sejam relevantes para a continuidade do negócio devem ser disponibilizados ao BNDES ou a empresa por ela designada, em até 90 dias antes da finalização do Contrato.').
clause_of('c046_2024_et_00316','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',316,'10.4. Os conhecimentos adquiridos durante a prestação dos serviços contratados que sejam relevantes para a continuidade do negócio devem ser disponibilizados ao BNDES ou a empresa por ela designada, em até 90 dias antes da finalização do Contrato.').
et_source_item('et_ocs_046_2024',316,'10.4').
et_source_location('et_ocs_046_2024',316,pages([53])).
et_specification('et_ocs_046_2024',316,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.4. Os conhecimentos adquiridos durante a prestação dos serviços contratados que sejam relevantes para a continuidade do negócio devem ser disponibilizados ao BNDES ou a empresa por ela designada, em até 90 dias antes da finalização do Contrato.').
et_provenance('c046_2024_et_00316','et_ocs_046_2024',paragraphs([316])).
et_provenance_page('c046_2024_et_00316','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00316','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00317','ET 10.5','10.5. Para o planejamento da transição, um Plano de Transição deve ser enviado pela CON- TRATADA ao BNDES 180 dias antes do final do Contrato, contendo:').
clause_of('c046_2024_et_00317','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',317,'10.5. Para o planejamento da transição, um Plano de Transição deve ser enviado pela CON- TRATADA ao BNDES 180 dias antes do final do Contrato, contendo:').
et_source_item('et_ocs_046_2024',317,'10.5').
et_source_location('et_ocs_046_2024',317,pages([53])).
et_specification('et_ocs_046_2024',317,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.5. Para o planejamento da transição, um Plano de Transição deve ser enviado pela CON- TRATADA ao BNDES 180 dias antes do final do Contrato, contendo:').
et_provenance('c046_2024_et_00317','et_ocs_046_2024',paragraphs([317])).
et_provenance_page('c046_2024_et_00317','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00317','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00318','ET 10.5.1','10.5.1. Tarefas necessárias, responsáveis e prazos;').
clause_of('c046_2024_et_00318','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',318,'10.5.1. Tarefas necessárias, responsáveis e prazos;').
et_source_item('et_ocs_046_2024',318,'10.5.1').
et_source_location('et_ocs_046_2024',318,pages([53])).
et_specification('et_ocs_046_2024',318,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.5.1. Tarefas necessárias, responsáveis e prazos;').
et_provenance('c046_2024_et_00318','et_ocs_046_2024',paragraphs([318])).
et_provenance_page('c046_2024_et_00318','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00318','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00319','ET 10.5.2','10.5.2. Artefatos necessários;').
clause_of('c046_2024_et_00319','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',319,'10.5.2. Artefatos necessários;').
et_source_item('et_ocs_046_2024',319,'10.5.2').
et_source_location('et_ocs_046_2024',319,pages([53])).
et_specification('et_ocs_046_2024',319,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.5.2. Artefatos necessários;').
et_provenance('c046_2024_et_00319','et_ocs_046_2024',paragraphs([319])).
et_provenance_page('c046_2024_et_00319','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00319','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00320','ET 10.5.3','10.5.3. Pessoas e papéis envolvidos na transição;').
clause_of('c046_2024_et_00320','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',320,'10.5.3. Pessoas e papéis envolvidos na transição;').
et_source_item('et_ocs_046_2024',320,'10.5.3').
et_source_location('et_ocs_046_2024',320,pages([53])).
et_specification('et_ocs_046_2024',320,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.5.3. Pessoas e papéis envolvidos na transição;').
et_provenance('c046_2024_et_00320','et_ocs_046_2024',paragraphs([320])).
et_provenance_page('c046_2024_et_00320','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00320','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00321','ET 10.5.4','10.5.4. Riscos da transição.').
clause_of('c046_2024_et_00321','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',321,'10.5.4. Riscos da transição.').
et_source_item('et_ocs_046_2024',321,'10.5.4').
et_source_location('et_ocs_046_2024',321,pages([53])).
et_specification('et_ocs_046_2024',321,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.5.4. Riscos da transição.').
et_provenance('c046_2024_et_00321','et_ocs_046_2024',paragraphs([321])).
et_provenance_page('c046_2024_et_00321','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00321','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00322','ET 10.6','10.6. A execução do Plano de Transição, no tocante ao fornecimento de qualquer dado, in- formação, documentação e/ou recursos necessários à transição, será de responsabili- dade da CONTRATADA.').
clause_of('c046_2024_et_00322','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',322,'10.6. A execução do Plano de Transição, no tocante ao fornecimento de qualquer dado, in- formação, documentação e/ou recursos necessários à transição, será de responsabili- dade da CONTRATADA.').
et_source_item('et_ocs_046_2024',322,'10.6').
et_source_location('et_ocs_046_2024',322,pages([53])).
et_specification('et_ocs_046_2024',322,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','10.6. A execução do Plano de Transição, no tocante ao fornecimento de qualquer dado, in- formação, documentação e/ou recursos necessários à transição, será de responsabili- dade da CONTRATADA.').
et_provenance('c046_2024_et_00322','et_ocs_046_2024',paragraphs([322])).
et_provenance_page('c046_2024_et_00322','et_ocs_046_2024',pages([53])).
et_clause_scope('c046_2024_et_00322','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00323','ET 11','11. CONFIDENCIALIDADE').
clause_of('c046_2024_et_00323','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',323,'11. CONFIDENCIALIDADE').
et_source_item('et_ocs_046_2024',323,'11').
et_source_location('et_ocs_046_2024',323,pages([54])).
et_specification('et_ocs_046_2024',323,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','11. CONFIDENCIALIDADE').
et_provenance('c046_2024_et_00323','et_ocs_046_2024',paragraphs([323])).
et_provenance_page('c046_2024_et_00323','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00323','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00324','ET 11.1','11.1. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informa- ções de natureza sigilosa, direta ou indiretamente, em decorrência da execução do ob- jeto contratual, deverá manter o sigilo deles, bem como orientar os profissionais envol- vidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Cor- porativa de Segurança da Informação do BNDES.').
clause_of('c046_2024_et_00324','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',324,'11.1. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informa- ções de natureza sigilosa, direta ou indiretamente, em decorrência da execução do ob- jeto contratual, deverá manter o sigilo deles, bem como orientar os profissionais envol- vidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Cor- porativa de Segurança da Informação do BNDES.').
et_source_item('et_ocs_046_2024',324,'11.1').
et_source_location('et_ocs_046_2024',324,pages([54])).
et_specification('et_ocs_046_2024',324,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','11.1. Caso a CONTRATADA venha a ter acesso a dados, materiais, documentos e informa- ções de natureza sigilosa, direta ou indiretamente, em decorrência da execução do ob- jeto contratual, deverá manter o sigilo deles, bem como orientar os profissionais envol- vidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Cor- porativa de Segurança da Informação do BNDES.').
et_provenance('c046_2024_et_00324','et_ocs_046_2024',paragraphs([324])).
et_provenance_page('c046_2024_et_00324','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00324','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00325','ET 11.2','11.2. No caso de contratação pela CONTRATADA de terceiros para execução de serviços necessários à execução do Contrato, fica a CONTRATADA como única responsável pelo sigilo e confidencialidade das informações do BNDES ou de seus clientes que lhe tenham sido repassadas.').
clause_of('c046_2024_et_00325','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',325,'11.2. No caso de contratação pela CONTRATADA de terceiros para execução de serviços necessários à execução do Contrato, fica a CONTRATADA como única responsável pelo sigilo e confidencialidade das informações do BNDES ou de seus clientes que lhe tenham sido repassadas.').
et_source_item('et_ocs_046_2024',325,'11.2').
et_source_location('et_ocs_046_2024',325,pages([54])).
et_specification('et_ocs_046_2024',325,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','11.2. No caso de contratação pela CONTRATADA de terceiros para execução de serviços necessários à execução do Contrato, fica a CONTRATADA como única responsável pelo sigilo e confidencialidade das informações do BNDES ou de seus clientes que lhe tenham sido repassadas.').
et_provenance('c046_2024_et_00325','et_ocs_046_2024',paragraphs([325])).
et_provenance_page('c046_2024_et_00325','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00325','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00326','ET 11.3','11.3. A CONTRATADA só pode repassar informações do BNDES ou seus clientes a terceiros mediante expressa autorização do BNDES.').
clause_of('c046_2024_et_00326','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',326,'11.3. A CONTRATADA só pode repassar informações do BNDES ou seus clientes a terceiros mediante expressa autorização do BNDES.').
et_source_item('et_ocs_046_2024',326,'11.3').
et_source_location('et_ocs_046_2024',326,pages([54])).
et_specification('et_ocs_046_2024',326,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','11.3. A CONTRATADA só pode repassar informações do BNDES ou seus clientes a terceiros mediante expressa autorização do BNDES.').
et_provenance('c046_2024_et_00326','et_ocs_046_2024',paragraphs([326])).
et_provenance_page('c046_2024_et_00326','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00326','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00327','ET 12','12. REAJUSTE').
clause_of('c046_2024_et_00327','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',327,'12. REAJUSTE').
et_source_item('et_ocs_046_2024',327,'12').
et_source_location('et_ocs_046_2024',327,pages([54])).
et_specification('et_ocs_046_2024',327,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','12. REAJUSTE').
et_provenance('c046_2024_et_00327','et_ocs_046_2024',paragraphs([327])).
et_provenance_page('c046_2024_et_00327','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00327','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00328','ET 12.1','12.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Con- trato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c046_2024_et_00328','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',328,'12.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Con- trato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_046_2024',328,'12.1').
et_source_location('et_ocs_046_2024',328,pages([54])).
et_specification('et_ocs_046_2024',328,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','12.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela re- visão ou pelo reajuste, observados os limites e condições constantes da minuta de Con- trato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c046_2024_et_00328','et_ocs_046_2024',paragraphs([328])).
et_provenance_page('c046_2024_et_00328','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00328','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00329','ET 13','13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c046_2024_et_00329','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',329,'13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_046_2024',329,'13').
et_source_location('et_ocs_046_2024',329,pages([54])).
et_specification('et_ocs_046_2024',329,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c046_2024_et_00329','et_ocs_046_2024',paragraphs([329])).
et_provenance_page('c046_2024_et_00329','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00329','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00330','ET 13.1','13.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c046_2024_et_00330','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',330,'13.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_046_2024',330,'13.1').
et_source_location('et_ocs_046_2024',330,pages([54])).
et_specification('et_ocs_046_2024',330,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.1. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c046_2024_et_00330','et_ocs_046_2024',paragraphs([330])).
et_provenance_page('c046_2024_et_00330','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00330','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00331','ET 13.1.1','13.1.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e es- pecificações técnicas, em especial, de segurança;').
clause_of('c046_2024_et_00331','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',331,'13.1.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e es- pecificações técnicas, em especial, de segurança;').
et_source_item('et_ocs_046_2024',331,'13.1.1').
et_source_location('et_ocs_046_2024',331,pages([54])).
et_specification('et_ocs_046_2024',331,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.1.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e es- pecificações técnicas, em especial, de segurança;').
et_provenance('c046_2024_et_00331','et_ocs_046_2024',paragraphs([331])).
et_provenance_page('c046_2024_et_00331','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00331','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00332','ET 13.1.2','13.1.2. Planilha de preços preenchida, conforme modelo de planilha apresentada no Edital, disponibilizada em arquivo digital e no formato Excel;').
clause_of('c046_2024_et_00332','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',332,'13.1.2. Planilha de preços preenchida, conforme modelo de planilha apresentada no Edital, disponibilizada em arquivo digital e no formato Excel;').
et_source_item('et_ocs_046_2024',332,'13.1.2').
et_source_location('et_ocs_046_2024',332,pages([54])).
et_specification('et_ocs_046_2024',332,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.1.2. Planilha de preços preenchida, conforme modelo de planilha apresentada no Edital, disponibilizada em arquivo digital e no formato Excel;').
et_provenance('c046_2024_et_00332','et_ocs_046_2024',paragraphs([332])).
et_provenance_page('c046_2024_et_00332','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00332','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00333','ET 13.1.3','13.1.3. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido nos últimos 12 meses por um auditor reconhecido e independente, ates- tando conformidade da infraestrutura de nuvem utilizada pela solução com os pa- drões de segurança especificados.').
clause_of('c046_2024_et_00333','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',333,'13.1.3. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido nos últimos 12 meses por um auditor reconhecido e independente, ates- tando conformidade da infraestrutura de nuvem utilizada pela solução com os pa- drões de segurança especificados.').
et_source_item('et_ocs_046_2024',333,'13.1.3').
et_source_location('et_ocs_046_2024',333,pages([54])).
et_specification('et_ocs_046_2024',333,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.1.3. Relatório de auditoria SOC 2 (Service and Organization Controls 2), do tipo I e tipo II, emitido nos últimos 12 meses por um auditor reconhecido e independente, ates- tando conformidade da infraestrutura de nuvem utilizada pela solução com os pa- drões de segurança especificados.').
et_provenance('c046_2024_et_00333','et_ocs_046_2024',paragraphs([333])).
et_provenance_page('c046_2024_et_00333','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00333','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00334','ET 13.2','13.2. O Licitante deverá apresentar Planilha de Preços, observando o modelo disponibilizado junto com o Edital, contendo valores unitários e totais.').
clause_of('c046_2024_et_00334','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',334,'13.2. O Licitante deverá apresentar Planilha de Preços, observando o modelo disponibilizado junto com o Edital, contendo valores unitários e totais.').
et_source_item('et_ocs_046_2024',334,'13.2').
et_source_location('et_ocs_046_2024',334,pages([54])).
et_specification('et_ocs_046_2024',334,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.2. O Licitante deverá apresentar Planilha de Preços, observando o modelo disponibilizado junto com o Edital, contendo valores unitários e totais.').
et_provenance('c046_2024_et_00334','et_ocs_046_2024',paragraphs([334])).
et_provenance_page('c046_2024_et_00334','et_ocs_046_2024',pages([54])).
et_clause_scope('c046_2024_et_00334','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00335','ET 13.2.1','13.2.1. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of('c046_2024_et_00335','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',335,'13.2.1. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_046_2024',335,'13.2.1').
et_source_location('et_ocs_046_2024',335,pages([55])).
et_specification('et_ocs_046_2024',335,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.2.1. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_provenance('c046_2024_et_00335','et_ocs_046_2024',paragraphs([335])).
et_provenance_page('c046_2024_et_00335','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00335','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00336','ET 13.2.2','13.2.2. A proposta só será admitida caso os valores unitários sejam menores ou iguais aos dispostos abaixo. Serviço Quantidade Valor Unitário Meses Valor Total Gerenciamento APIs Open Finance Brasil 1.500.000 R$ 0,030800 36 R$ 1.663.200,00 Gerenciamento APIs de Negócio 8.000.000 R$ 0,0041355 36 R$ 1.191.024,00 Serviço de Implantação 1 R$ 158.757,77 1 R$ 158.757,77 Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service 1 R$ 28.419,34 36 R$ 1.023.096,24 Desk Valor Global para 36 Meses R$ 4.036.078,01').
clause_of('c046_2024_et_00336','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',336,'13.2.2. A proposta só será admitida caso os valores unitários sejam menores ou iguais aos dispostos abaixo. Serviço Quantidade Valor Unitário Meses Valor Total Gerenciamento APIs Open Finance Brasil 1.500.000 R$ 0,030800 36 R$ 1.663.200,00 Gerenciamento APIs de Negócio 8.000.000 R$ 0,0041355 36 R$ 1.191.024,00 Serviço de Implantação 1 R$ 158.757,77 1 R$ 158.757,77 Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service 1 R$ 28.419,34 36 R$ 1.023.096,24 Desk Valor Global para 36 Meses R$ 4.036.078,01').
et_source_item('et_ocs_046_2024',336,'13.2.2').
et_source_location('et_ocs_046_2024',336,pages([55])).
et_specification('et_ocs_046_2024',336,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.2.2. A proposta só será admitida caso os valores unitários sejam menores ou iguais aos dispostos abaixo. Serviço Quantidade Valor Unitário Meses Valor Total Gerenciamento APIs Open Finance Brasil 1.500.000 R$ 0,030800 36 R$ 1.663.200,00 Gerenciamento APIs de Negócio 8.000.000 R$ 0,0041355 36 R$ 1.191.024,00 Serviço de Implantação 1 R$ 158.757,77 1 R$ 158.757,77 Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service 1 R$ 28.419,34 36 R$ 1.023.096,24 Desk Valor Global para 36 Meses R$ 4.036.078,01').
et_provenance('c046_2024_et_00336','et_ocs_046_2024',paragraphs([336])).
et_provenance_page('c046_2024_et_00336','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00336','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00337','ET 13.3','13.3. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua proposta e de eventuais documentos a ela anexados.').
clause_of('c046_2024_et_00337','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',337,'13.3. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua proposta e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_046_2024',337,'13.3').
et_source_location('et_ocs_046_2024',337,pages([55])).
et_specification('et_ocs_046_2024',337,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','13.3. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua proposta e de eventuais documentos a ela anexados.').
et_provenance('c046_2024_et_00337','et_ocs_046_2024',paragraphs([337])).
et_provenance_page('c046_2024_et_00337','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00337','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00338','ET 14','14. DOCUMENTOS PARA HABILITAÇÃO').
clause_of('c046_2024_et_00338','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',338,'14. DOCUMENTOS PARA HABILITAÇÃO').
et_source_item('et_ocs_046_2024',338,'14').
et_source_location('et_ocs_046_2024',338,pages([55])).
et_specification('et_ocs_046_2024',338,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','14. DOCUMENTOS PARA HABILITAÇÃO').
et_provenance('c046_2024_et_00338','et_ocs_046_2024',paragraphs([338])).
et_provenance_page('c046_2024_et_00338','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00338','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00339','ET 14.1','14.1. A qualificação técnica será comprovada mediante apresentação de, pelo menos, um atestado de capacidade técnica, fornecido por pessoa jurídica de direito público ou pri- vado, que comprove que a LICITANTE preste ou tenha prestado o serviço em nuvem de gerenciamento de APIs Open Finance Brasil, com o perfil “transmissor de dados”.').
clause_of('c046_2024_et_00339','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',339,'14.1. A qualificação técnica será comprovada mediante apresentação de, pelo menos, um atestado de capacidade técnica, fornecido por pessoa jurídica de direito público ou pri- vado, que comprove que a LICITANTE preste ou tenha prestado o serviço em nuvem de gerenciamento de APIs Open Finance Brasil, com o perfil “transmissor de dados”.').
et_source_item('et_ocs_046_2024',339,'14.1').
et_source_location('et_ocs_046_2024',339,pages([55])).
et_specification('et_ocs_046_2024',339,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','14.1. A qualificação técnica será comprovada mediante apresentação de, pelo menos, um atestado de capacidade técnica, fornecido por pessoa jurídica de direito público ou pri- vado, que comprove que a LICITANTE preste ou tenha prestado o serviço em nuvem de gerenciamento de APIs Open Finance Brasil, com o perfil “transmissor de dados”.').
et_provenance('c046_2024_et_00339','et_ocs_046_2024',paragraphs([339])).
et_provenance_page('c046_2024_et_00339','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00339','general').
contract_clause('contrato_ocs_046_2024','c046_2024_et_00340','ET 14.1.1','14.1.1. A instância da solução oferecida pela LICITANTE ao cliente atestador deverá ter sido certificada pela certificadora oficial do Open Finance Brasil.').
clause_of('c046_2024_et_00340','contrato_ocs_046_2024').
et_source_paragraph('et_ocs_046_2024',340,'14.1.1. A instância da solução oferecida pela LICITANTE ao cliente atestador deverá ter sido certificada pela certificadora oficial do Open Finance Brasil.').
et_source_item('et_ocs_046_2024',340,'14.1.1').
et_source_location('et_ocs_046_2024',340,pages([55])).
et_specification('et_ocs_046_2024',340,'cloud_api_management_saas_support_monitoring_and_integration','documented_item','14.1.1. A instância da solução oferecida pela LICITANTE ao cliente atestador deverá ter sido certificada pela certificadora oficial do Open Finance Brasil.').
et_provenance('c046_2024_et_00340','et_ocs_046_2024',paragraphs([340])).
et_provenance_page('c046_2024_et_00340','et_ocs_046_2024',pages([55])).
et_clause_scope('c046_2024_et_00340','general').
et_document('et_ocs_046_2024','Contrato_OCS_046_2024.pdf','7c819a50ce281e73dc11c5eea10b26a85d2c9e87c17c86fd6a4bdd253d4ca3b4').
et_document_for_contract('et_ocs_046_2024','contrato_ocs_046_2024').
et_document_pdf_pages('et_ocs_046_2024',[23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55]).
et_document_link('et_ocs_046_2024','contrato_ocs_046_2024','c046_2024_main_00004').
annex_document_status('contrato_ocs_046_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_046_2024',2,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 56').
annex_source_unit('doc_ocs_046_2024',2,'page_57',[57],'DocuSign Envelope ID: 76BD16F8-EEAB-4B25-8B2B PREGÃO ELETRÔNICA Nº 017/2023 - BNDES LICITANTE: SENSEDIA S.A. CNPJ: 08.583.723/0001-72 ENDEREÇO: Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902 TELEFONE: (19) E-MAIL: contratos@sensedia.com ; @sensedia.com REPRESENTANTE LEGAL: Marcilio da Silva Oliveira NACIONALIDADE: ESTADO CIVIL:1- ■ PROFISSÃO: FUNÇÃO NA SOCIEDADE: Diretor de Operações RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: SENSEDIA S.A. CNPJ: 08.583.723/0001-72 ENDEREÇO: Rua Doutor Ricardo Benetton Martins, n° 1000, Prédio 3, Piso 01, Bairro Loteamento Parque II do Polo de Tecnologia de Campinas, na cidade de Campinas, SP, CEP 13086-902 DESCRIÇÃO DO OBJETO OFERTADO: Contratação de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES. IDENTIFICAÇÃO Razão Social SENSEDIA S.A. CNPJ 08.583.723/0001-72 Inscrição Estadual Isenta Inscrição Municipal 121.875-1 Rua Doutor Ricardo Benetton Martins, n° 1000 | Complemento: Prédio 3, Piso 01 | Bairro: Endereço Completo Loteamento Parque II do Polo de Tecnologia de Campinas | UF: SP | CEP: 13086-902 Telefone(s) (19) Responsável Marcilio da Silva Oliveira E-mail Responsável contratos@sensedia.com ; @sensedia.com Serviço de Implantação e Integração Valor Unitário (A) Serviço de Implantação e Integração com o Ambiente Tecnológico do BNDES R$ 36.457,89 Serviço de Sustentação, Suporte Técnico, Monitoração e Service Desk Valor Mensal (B) Serviço de Sustentação, Suporte Técnico, Monitoração e Service Desk R$ 7.234,67 Serviço em Nuvem de Gerenciamento de APIs Valor Unitário Valor Mensal APIs Open Finance Brasil (até 1.500.000 requisições) (C) Máximo (D) R$ 0,002023 R$ 3.034,49 Valor Unitário Valor Mensal APIs de Negócio (até 8.000.000 requisições) (E) Máximo (F) R$ 0,002023 R$ 16.183,93 Valor Global Máximo para 36 meses (G) R$ 988.768,98').
annex_source_unit('doc_ocs_046_2024',2,'page_58',[58],'DocuSign Envelope ID: 76BD16F8-EEAB-4B25-8B2B O Licitante Sensedia S.A. em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 988.768,98 (novecentos e oitenta e oito mil, setecentos e sessenta e oito reais e noventa e oito centavos) observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU , a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim , o Licitante SENSEDIA S.A. informa que a validade da presente proposta é de 60 dias. Rio de Janeiro, 04 de janeiro de 2024 Representante Legal do Licitante Marcilio da Silva Oliveira').
annex_document_status('contrato_ocs_046_2024',3,'contract_annex_document').
annex_source_unit('doc_ocs_046_2024',3,'page_59',[59],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 59').
annex_source_unit('doc_ocs_046_2024',3,'page_60',[60],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem uso da solução contratada, Diligência da Atraso na execução aplicação de do objeto contratual Contratada na penalidades e Contratada por culpa da execução contingenciament Contratada. contratual. o com uso da solução WSO2 Open Banking. Período sem uso Fatos retardadores ou da solução impeditivos da contratada, execução do Contrato aplicação de Planejamento próprios do risco penalidades e Contratada empresarial. ordinário da atividade contingenciament empresarial ou da o com uso da execução. solução WSO2 Open Banking. Período sem uso Cumprimento da solução pelo BNDES das Atraso na execução contratada e atividades do objeto contratual contingenciament BNDES necessárias a por culpa do BNDES. o com uso da regular execução solução WSO2 contratual. Open Banking. Risco Atinente Ao Tempo da Fatos retardadores ou Execução impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, Aumento do custo Revisão de BNDES bem como o do serviço. preço. retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Elaborado por: Revisado por: 60 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_046_2024',3,'page_61',[61],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de enquadramento tributário, em razão do resultado ou de Aumento ou mudança da atividade diminuição do Planejamento empresarial, bem Contratada lucro da tributário. como por erro da Contratada. Risco da Contratada na Atividade avaliação da hipótese Empresarial de incidência tributária. Aumento ou Previsão de Variação da inflação diminuição do Contratada reajuste. custo do serviço. Impossibilidade da Período sem uso Mapeamento realização do Serviço da solução dos requisitos de Implantação e contratada e técnicos para Integração com o contingenciament BNDES viabilização da ambiente tecnológico o com uso da execução do do BNDES por solução WSO2 serviço. limitações internas Open Banking. Impossibilidade da Período sem uso realização do Serviço da solução de Implantação e Diligência da contratada e Integração com o Contratada na contingenciament Contratada ambiente tecnológico execução o com uso da do BNDES por contratual. solução WSO2 limitações da Open Banking. Contratada Impossibilidade da BNDES não realização do Serviço atendendo a Abertura de Risco Técnico em Nuvem de regulamentação chamados de e/ou Operacional Gerenciamento de do Banco Central suporte e APIs ou do Serviço e cobrança aplicação de Contratada Complementar de indevida ao penalidades Sustentação, Suporte BNDES por previstas em Técnico, Monitoração serviços não contrato. e Service Desk realizados. BNDES não Inadequação da atendendo a Abertura de solução contratada regulamentação chamados de com as especificações do Banco Central suporte e e exigências do e cobrança aplicação de Contratada BACEN ou indevida ao penalidades governança do Open BNDES por previstas em Finance Brasil serviços não contrato. realizados. Definição de políticas, Informações procedimentos e sigilosas Vazamento de dados controles de acessíveis por do BNDES ou de seus segurança Contratada pessoas ou parceiros ou clientes mínimos e instituições não aplicação de autorizadas penalidades previstas em Elaborado por: Revisado por: 61 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_046_2024',3,'page_62',[62],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contrato Recebimento e tratamento de Implementação requisições acima dos das regras de limites pré-definidos Contratada não controle de por configuração poderá realizar a Contratada incorreta das políticas cobrança extra. fluxo de de controle de fluxo, requisições por parte da corretamente. Contratada Riscos Orçamentários Implementação BNDES deverá e revisão das Recebimento e regras de realizar o tratamento de controle de pagamento pela requisições acima dos fluxo de quantidade extra limites pré-definidos de requisições, requisições e BNDES por configuração considerando os monitoramento incorreta das políticas valores unitários do uso em de controle de fluxo, definidos em tempo real e por parte do BNDES Contrado. observando projeções Geração de Ressarcimento custos pela Responsabilização do trabalhistas e/ou BNDES por verbas Contratada, previdenciários ou retenção de trabalhistas e para o BNDES, Riscos pagamento e previdenciárias dos além de Trabalhista e compensação Contratada profissionais da eventuais Previdenciário com valores a Contratada alocados honorários na execução do esta devidos, da advocatícios, quantia objeto contratual. multas e verbas despendida pelo sucumbenciais. BNDES. Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de em valor menor ou Débito ou pagamento e Risco Tributário maior que o compensação crédito tributário e Fiscal (não necessário, ou ainda com valores a Contratada ou fiscal (não tributário). de ausência de esta devidos, da tributário). recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Elaborado por: Revisado por: 62 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_046_2024',3,'page_63',[63],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Majoração de alíquotas dos tributos Risco Tributário Aumento do valor Reequilíbrio incidentes sobre a BNDES e Fiscal total do contrato. contratual. prestação dos serviços objeto do contrato. Elaborado por: Revisado por: 63 Paulo Alipio Suderio Rodrigues Carlos Roberto Marques Júnior Frederico Henrique Argolo Analista de Sistemas Analista de Sistemas Gerente ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT ATI/DEGAT/GPLAT').
annex_document_status('contrato_ocs_046_2024',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_046_2024',4,'page_64',[64],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 64').
annex_source_unit('doc_ocs_046_2024',4,'page_65',[65],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - MINUTA DE TERMO DE CONFIDENCIALIDADE TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS SENSEDIA S.A., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 046/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 65').
annex_source_unit('doc_ocs_046_2024',4,'page_66',[66],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 046/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 046/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 046/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 66').
annex_source_unit('doc_ocs_046_2024',4,'page_67',[67],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 046/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 67').
annex_source_unit('doc_ocs_046_2024',4,'page_68',[68],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 046/2024. DE ACORDO, _______________________________________ RESPONSÁVEL 68').
annex_document_status('contrato_ocs_046_2024',5,'template_only').
annex_source_unit('doc_ocs_046_2024',5,'page_69',[69],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS 69').
annex_source_unit('doc_ocs_046_2024',5,'page_70',[70],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 046/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 70').
annex_source_unit('doc_ocs_046_2024',5,'page_71',[71],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 046/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 046/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 046/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 71').
annex_source_unit('doc_ocs_046_2024',5,'page_72',[72],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 046/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 2024. RESPONSÁVEL 72').
document_unit_parent('c046_2024_norm_0001','c046_2024_main_00004').
contract_provenance('c046_2024_norm_0001','doc_ocs_046_2024',paragraphs([4])).
contract_provenance_page('c046_2024_norm_0001','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c046_2024_norm_0001','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0001','duty_to_act','c046_2024_provider','perform_contracted_service','none','general').
contract_action_target('c046_2024_norm_0001','perform_contracted_service','cloud_api_management_saas_support_monitoring_and_integration').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c046_2024_lm_0001','duty_to_act').
instance_of('c046_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0001','c046_2024_norm_0001').
legal_moment_bearer('c046_2024_lm_0001','c046_2024_provider').
legal_moment_action('c046_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c046_2024_lm_0001','none').
legal_moment_part_of_agreement('c046_2024_lm_0001','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0001','duty_to_act','c046_2024_provider','perform_contracted_service').
document_unit_parent('c046_2024_norm_0002','c046_2024_main_00151').
contract_provenance('c046_2024_norm_0002','doc_ocs_046_2024',paragraphs([151])).
contract_provenance_page('c046_2024_norm_0002','doc_ocs_046_2024',pages([17])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Carlos Roberto Marques Junior, que atualmente exerce a função de coordenador de equipe de aplicações da ATI/DEGAT/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c046_2024_norm_0002','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0002','right_to_action','c046_2024_customer','audit_contract_execution','none','general').
contract_action_target('c046_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c046_2024_lm_0002','right_to_action').
instance_of('c046_2024_lm_0002','sc_entitlement').
legal_moment_source('c046_2024_lm_0002','c046_2024_norm_0002').
legal_moment_bearer('c046_2024_lm_0002','c046_2024_customer').
legal_moment_action('c046_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c046_2024_lm_0002','none').
legal_moment_part_of_agreement('c046_2024_lm_0002','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0002','right_to_action','c046_2024_customer','audit_contract_execution').
document_unit_parent('c046_2024_norm_0003','c046_2024_main_00126').
contract_provenance('c046_2024_norm_0003','doc_ocs_046_2024',paragraphs([126])).
contract_provenance_page('c046_2024_norm_0003','doc_ocs_046_2024',pages([14])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c046_2024_norm_0003','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0003','duty_to_act','c046_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c046_2024_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c046_2024_lm_0003','duty_to_act').
instance_of('c046_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0003','c046_2024_norm_0003').
legal_moment_bearer('c046_2024_lm_0003','c046_2024_provider').
legal_moment_action('c046_2024_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c046_2024_lm_0003','none').
legal_moment_part_of_agreement('c046_2024_lm_0003','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0003','duty_to_act','c046_2024_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c046_2024_norm_0004','c046_2024_main_00105').
contract_provenance('c046_2024_norm_0004','doc_ocs_046_2024',paragraphs([105])).
contract_provenance_page('c046_2024_norm_0004','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c046_2024_norm_0004','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0004','duty_to_act','c046_2024_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c046_2024_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c046_2024_lm_0004','duty_to_act').
instance_of('c046_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0004','c046_2024_norm_0004').
legal_moment_bearer('c046_2024_lm_0004','c046_2024_provider').
legal_moment_action('c046_2024_lm_0004','return_customer_resources').
legal_moment_condition('c046_2024_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c046_2024_lm_0004','contrato_ocs_046_2024').
document_unit_parent('c046_2024_norm_0005','c046_2024_main_00105').
contract_provenance('c046_2024_norm_0005','doc_ocs_046_2024',paragraphs([105])).
contract_provenance_page('c046_2024_norm_0005','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c046_2024_norm_0005','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0005','duty_to_act','c046_2024_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c046_2024_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c046_2024_lm_0005','duty_to_act').
instance_of('c046_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0005','c046_2024_norm_0005').
legal_moment_bearer('c046_2024_lm_0005','c046_2024_provider').
legal_moment_action('c046_2024_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c046_2024_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c046_2024_lm_0005','contrato_ocs_046_2024').
document_unit_parent('c046_2024_norm_0006','c046_2024_main_00105').
contract_provenance('c046_2024_norm_0006','doc_ocs_046_2024',paragraphs([105])).
contract_provenance_page('c046_2024_norm_0006','doc_ocs_046_2024',pages([11])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato.').
clause_of('c046_2024_norm_0006','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0006','duty_to_act','c046_2024_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c046_2024_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c046_2024_lm_0006','duty_to_act').
instance_of('c046_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0006','c046_2024_norm_0006').
legal_moment_bearer('c046_2024_lm_0006','c046_2024_provider').
legal_moment_action('c046_2024_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c046_2024_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c046_2024_lm_0006','contrato_ocs_046_2024').
document_unit_parent('c046_2024_norm_0007','c046_2024_main_00004').
contract_provenance('c046_2024_norm_0007','doc_ocs_046_2024',paragraphs([4])).
contract_provenance_page('c046_2024_norm_0007','doc_ocs_046_2024',pages([1])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0007','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de Solução em Nuvem para Gerenciamento de APIs, no modelo Software como Serviço (SaaS - Software as a Service), do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk da solução e do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 017/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c046_2024_norm_0007','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0007','duty_to_act','c046_2024_provider','provide_technical_support','none','general').
contract_action_target('c046_2024_norm_0007','provide_technical_support','contracted_technical_support').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c046_2024_lm_0007','duty_to_act').
instance_of('c046_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0007','c046_2024_norm_0007').
legal_moment_bearer('c046_2024_lm_0007','c046_2024_provider').
legal_moment_action('c046_2024_lm_0007','provide_technical_support').
legal_moment_condition('c046_2024_lm_0007','none').
legal_moment_part_of_agreement('c046_2024_lm_0007','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0007','duty_to_act','c046_2024_provider','provide_technical_support').
document_unit_parent('c046_2024_norm_0008','c046_2024_et_00032').
et_provenance('c046_2024_norm_0008','et_ocs_046_2024',paragraphs([32])).
et_provenance_page('c046_2024_norm_0008','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_norm_0008','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0008','ET 3.1.1','3.1.1. A CONTRATADA deverá oferecer uma solução em nuvem, no modelo Software as a Service (SaaS), para gerenciamento das APIs do BNDES, tanto as de negócio quanto as do Open Finance Brasil.').
clause_of('c046_2024_norm_0008','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0008','duty_to_act','c046_2024_provider','provide_cloud_api_management_saas','none','general').
et_action_target('c046_2024_norm_0008','provide_cloud_api_management_saas','customer_api_management_solution').
action_type('provide_cloud_api_management_saas').
action_label('provide_cloud_api_management_saas','provide cloud api management saas').
instance_of('c046_2024_lm_0008','duty_to_act').
instance_of('c046_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0008','c046_2024_norm_0008').
legal_moment_bearer('c046_2024_lm_0008','c046_2024_provider').
legal_moment_action('c046_2024_lm_0008','provide_cloud_api_management_saas').
legal_moment_condition('c046_2024_lm_0008','none').
legal_moment_part_of_agreement('c046_2024_lm_0008','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0008','duty_to_act','c046_2024_provider','provide_cloud_api_management_saas').
document_unit_parent('c046_2024_norm_0009','c046_2024_et_00033').
et_provenance('c046_2024_norm_0009','et_ocs_046_2024',paragraphs([33])).
et_provenance_page('c046_2024_norm_0009','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_norm_0009','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0009','ET 3.1.2','3.1.2. Deverá ser disponibilizado para o BNDES três instâncias da solução (também refe- renciado por este documento como “ambientes”) distintas e isoladas entre si, porém idênticas do ponto de vista de funcionalidades e modo de uso. Uma delas será utili- zada como produção, onde requisições e dados reais dos clientes do BNDES serão trafegados; as duas demais serão para desenvolvimento e homologação das APIs.').
clause_of('c046_2024_norm_0009','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0009','duty_to_act','c046_2024_provider','provide_separate_production_development_test_instances','none','general').
et_action_target('c046_2024_norm_0009','provide_separate_production_development_test_instances','customer_api_management_solution').
action_type('provide_separate_production_development_test_instances').
action_label('provide_separate_production_development_test_instances','provide separate production development test instances').
instance_of('c046_2024_lm_0009','duty_to_act').
instance_of('c046_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0009','c046_2024_norm_0009').
legal_moment_bearer('c046_2024_lm_0009','c046_2024_provider').
legal_moment_action('c046_2024_lm_0009','provide_separate_production_development_test_instances').
legal_moment_condition('c046_2024_lm_0009','none').
legal_moment_part_of_agreement('c046_2024_lm_0009','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0009','duty_to_act','c046_2024_provider','provide_separate_production_development_test_instances').
document_unit_parent('c046_2024_norm_0010','c046_2024_et_00036').
et_provenance('c046_2024_norm_0010','et_ocs_046_2024',paragraphs([36])).
et_provenance_page('c046_2024_norm_0010','et_ocs_046_2024',pages([27])).
et_clause_scope('c046_2024_norm_0010','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0010','ET 3.1.4','3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021.').
clause_of('c046_2024_norm_0010','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0010','duty_to_act','c046_2024_provider','host_cloud_api_management_solution_in_domestic_datacenters','none','general').
et_action_target('c046_2024_norm_0010','host_cloud_api_management_solution_in_domestic_datacenters','customer_api_management_solution').
action_type('host_cloud_api_management_solution_in_domestic_datacenters').
action_label('host_cloud_api_management_solution_in_domestic_datacenters','host cloud api management solution in domestic datacenters').
instance_of('c046_2024_lm_0010','duty_to_act').
instance_of('c046_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0010','c046_2024_norm_0010').
legal_moment_bearer('c046_2024_lm_0010','c046_2024_provider').
legal_moment_action('c046_2024_lm_0010','host_cloud_api_management_solution_in_domestic_datacenters').
legal_moment_condition('c046_2024_lm_0010','none').
legal_moment_part_of_agreement('c046_2024_lm_0010','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0010','duty_to_act','c046_2024_provider','host_cloud_api_management_solution_in_domestic_datacenters').
document_unit_parent('c046_2024_norm_0011','c046_2024_et_00051').
et_provenance('c046_2024_norm_0011','et_ocs_046_2024',paragraphs([51])).
et_provenance_page('c046_2024_norm_0011','et_ocs_046_2024',pages([30])).
et_clause_scope('c046_2024_norm_0011','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0011','ET 3.1.6','3.1.6. Todos os eventos gerados e registrados pela solução devem ser retidos por, pelo menos, 180 dias e serão extraídos pelo BNDES via APIs administrativas. A solução deverá oferecer um mecanismo eficiente para essa extração. Seja via API REST (polling) ou via filas/notificações. Não haverá limites a quantidade de registros que poderão ser armazenados, consultados ou transmitidos nesse período.').
clause_of('c046_2024_norm_0011','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0011','duty_to_act','c046_2024_provider','custody_logs','none','general').
et_action_target('c046_2024_norm_0011','custody_logs','customer_logs').
action_type('custody_logs').
action_label('custody_logs','custody logs').
instance_of('c046_2024_lm_0011','duty_to_act').
instance_of('c046_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0011','c046_2024_norm_0011').
legal_moment_bearer('c046_2024_lm_0011','c046_2024_provider').
legal_moment_action('c046_2024_lm_0011','custody_logs').
legal_moment_condition('c046_2024_lm_0011','none').
legal_moment_part_of_agreement('c046_2024_lm_0011','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0011','duty_to_act','c046_2024_provider','custody_logs').
document_unit_parent('c046_2024_norm_0012','c046_2024_et_00062').
document_unit_parent('c046_2024_norm_0012','c046_2024_et_00067').
et_provenance('c046_2024_norm_0012','et_ocs_046_2024',paragraphs([62,67])).
et_provenance_page('c046_2024_norm_0012','et_ocs_046_2024',pages([31])).
et_clause_scope('c046_2024_norm_0012','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0012','ET 3.1.12 / 3.1.16 – requisições transacionais e operações de crédito','3.1.12. Para as APIs de dados abertos e transacionais, a solução deverá atuar apenas como um intermediário, aplicando todas as políticas de segurança e eventuais transforma- ções de dados ou “enriquecimento” de informações nas requisições (como, por exemplo, adição de cabeçalho HTTP para identificação de transação). 3.1.16. Devido às características de negócio, na corrente data, o BNDES necessita oferecer apenas um conjunto restrito das APIs do Open Finance Brasil, a saber: • Consentimentos; • Registro e Gerenciamento Dinâmico de Aplicações (DCR/DCM); • Dados Cadastrais (apenas para pessoa jurídica); • Operações de Crédito – Financiamento; • Resources; • Admins; 4 Ver https://openfinancebrasil.atlassian.net/wiki/spaces/OF/overview').
clause_of('c046_2024_norm_0012','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0012','duty_to_act','c046_2024_provider','process_financial_data','none','general').
et_action_target('c046_2024_norm_0012','process_financial_data','customer_financial_data').
action_type('process_financial_data').
action_label('process_financial_data','process financial data').
instance_of('c046_2024_lm_0012','duty_to_act').
instance_of('c046_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0012','c046_2024_norm_0012').
legal_moment_bearer('c046_2024_lm_0012','c046_2024_provider').
legal_moment_action('c046_2024_lm_0012','process_financial_data').
legal_moment_condition('c046_2024_lm_0012','none').
legal_moment_part_of_agreement('c046_2024_lm_0012','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0012','duty_to_act','c046_2024_provider','process_financial_data').
document_unit_parent('c046_2024_norm_0013','c046_2024_et_00083').
et_provenance('c046_2024_norm_0013','et_ocs_046_2024',paragraphs([83])).
et_provenance_page('c046_2024_norm_0013','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_norm_0013','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0013','ET 3.1.25','3.1.25. A CONTRATADA deverá executar periodicamente varreduras automatizadas de vul- nerabilidades de segurança e aplicação de correções de segurança nos componen- tes da solução.').
clause_of('c046_2024_norm_0013','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0013','duty_to_act','c046_2024_provider','scan_and_remediate_solution_vulnerabilities','none','general').
et_action_target('c046_2024_norm_0013','scan_and_remediate_solution_vulnerabilities','customer_api_management_solution').
action_type('scan_and_remediate_solution_vulnerabilities').
action_label('scan_and_remediate_solution_vulnerabilities','scan and remediate solution vulnerabilities').
instance_of('c046_2024_lm_0013','duty_to_act').
instance_of('c046_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0013','c046_2024_norm_0013').
legal_moment_bearer('c046_2024_lm_0013','c046_2024_provider').
legal_moment_action('c046_2024_lm_0013','scan_and_remediate_solution_vulnerabilities').
legal_moment_condition('c046_2024_lm_0013','none').
legal_moment_part_of_agreement('c046_2024_lm_0013','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0013','duty_to_act','c046_2024_provider','scan_and_remediate_solution_vulnerabilities').
document_unit_parent('c046_2024_norm_0014','c046_2024_et_00084').
et_provenance('c046_2024_norm_0014','et_ocs_046_2024',paragraphs([84])).
et_provenance_page('c046_2024_norm_0014','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_norm_0014','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0014','ET 3.1.26','3.1.26. A CONTRATADA deverá implementar mecanismos automáticos para proteção, de- tecção e tratamento de vazamento de dados que estiverem sob sua custódia.').
clause_of('c046_2024_norm_0014','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0014','duty_to_act','c046_2024_provider','implement_data_leakage_protection','none','general').
et_action_target('c046_2024_norm_0014','implement_data_leakage_protection','customer_api_management_solution').
action_type('implement_data_leakage_protection').
action_label('implement_data_leakage_protection','implement data leakage protection').
instance_of('c046_2024_lm_0014','duty_to_act').
instance_of('c046_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0014','c046_2024_norm_0014').
legal_moment_bearer('c046_2024_lm_0014','c046_2024_provider').
legal_moment_action('c046_2024_lm_0014','implement_data_leakage_protection').
legal_moment_condition('c046_2024_lm_0014','none').
legal_moment_part_of_agreement('c046_2024_lm_0014','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0014','duty_to_act','c046_2024_provider','implement_data_leakage_protection').
document_unit_parent('c046_2024_norm_0015','c046_2024_et_00085').
et_provenance('c046_2024_norm_0015','et_ocs_046_2024',paragraphs([85])).
et_provenance_page('c046_2024_norm_0015','et_ocs_046_2024',pages([33])).
et_clause_scope('c046_2024_norm_0015','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0015','ET 3.1.27','3.1.27. A solução deverá estar protegida por protocolos, monitoração e mecanismos auto- máticos e/ou manuais (providos pela equipe técnica da CONTRATADA) para defesa contra ataques de negação de serviços (DoS ou DDoS).').
clause_of('c046_2024_norm_0015','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0015','duty_to_act','c046_2024_provider','monitor_and_protect_service_against_denial_of_service','none','general').
et_action_target('c046_2024_norm_0015','monitor_and_protect_service_against_denial_of_service','customer_api_management_solution').
action_type('monitor_and_protect_service_against_denial_of_service').
action_label('monitor_and_protect_service_against_denial_of_service','monitor and protect service against denial of service').
instance_of('c046_2024_lm_0015','duty_to_act').
instance_of('c046_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0015','c046_2024_norm_0015').
legal_moment_bearer('c046_2024_lm_0015','c046_2024_provider').
legal_moment_action('c046_2024_lm_0015','monitor_and_protect_service_against_denial_of_service').
legal_moment_condition('c046_2024_lm_0015','none').
legal_moment_part_of_agreement('c046_2024_lm_0015','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0015','duty_to_act','c046_2024_provider','monitor_and_protect_service_against_denial_of_service').
document_unit_parent('c046_2024_norm_0016','c046_2024_et_00115').
et_provenance('c046_2024_norm_0016','et_ocs_046_2024',paragraphs([115])).
et_provenance_page('c046_2024_norm_0016','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_norm_0016','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0016','ET 3.1.37','3.1.37. A solução deverá armazenar com segurança as chaves privadas do BNDES, inclu- indo aquelas utilizadas para comunicação segura (TLS) com os clientes da solução; entre a solução e a infraestrutura do BNDES; e as chaves de assinatura e encriptação de objetos (JWKS).').
clause_of('c046_2024_norm_0016','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0016','duty_to_act','c046_2024_provider','custody_cryptographic_keys','none','general').
et_action_target('c046_2024_norm_0016','custody_cryptographic_keys','customer_cryptographic_keys').
action_type('custody_cryptographic_keys').
action_label('custody_cryptographic_keys','custody cryptographic keys').
instance_of('c046_2024_lm_0016','duty_to_act').
instance_of('c046_2024_lm_0016','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0016','c046_2024_norm_0016').
legal_moment_bearer('c046_2024_lm_0016','c046_2024_provider').
legal_moment_action('c046_2024_lm_0016','custody_cryptographic_keys').
legal_moment_condition('c046_2024_lm_0016','none').
legal_moment_part_of_agreement('c046_2024_lm_0016','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0016','duty_to_act','c046_2024_provider','custody_cryptographic_keys').
document_unit_parent('c046_2024_norm_0017','c046_2024_et_00120').
et_provenance('c046_2024_norm_0017','et_ocs_046_2024',paragraphs([120])).
et_provenance_page('c046_2024_norm_0017','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_norm_0017','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0017','ET 3.1.37.3','3.1.37.3. O mecanismo escolhido deverá garantir que apenas os funcionários do BNDES tenham permissão de leitura, edição e remoção das chaves privadas;').
clause_of('c046_2024_norm_0017','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0017','duty_to_act','c046_2024_provider','restrict_private_key_read_edit_delete_to_customer_staff','none','general').
et_action_target('c046_2024_norm_0017','restrict_private_key_read_edit_delete_to_customer_staff','customer_cryptographic_keys').
action_type('restrict_private_key_read_edit_delete_to_customer_staff').
action_label('restrict_private_key_read_edit_delete_to_customer_staff','restrict private key read edit delete to customer staff').
instance_of('c046_2024_lm_0017','duty_to_act').
instance_of('c046_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0017','c046_2024_norm_0017').
legal_moment_bearer('c046_2024_lm_0017','c046_2024_provider').
legal_moment_action('c046_2024_lm_0017','restrict_private_key_read_edit_delete_to_customer_staff').
legal_moment_condition('c046_2024_lm_0017','none').
legal_moment_part_of_agreement('c046_2024_lm_0017','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0017','duty_to_act','c046_2024_provider','restrict_private_key_read_edit_delete_to_customer_staff').
document_unit_parent('c046_2024_norm_0018','c046_2024_et_00121').
et_provenance('c046_2024_norm_0018','et_ocs_046_2024',paragraphs([121])).
et_provenance_page('c046_2024_norm_0018','et_ocs_046_2024',pages([36])).
et_clause_scope('c046_2024_norm_0018','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0018','ET 3.1.37.4','3.1.37.4. Todo acesso de leitura, edição ou remoção das chaves privadas do BNDES de- verão ser registradas em logs específicos e com acesso de leitura pela equipe técnica do BNDES.').
clause_of('c046_2024_norm_0018','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0018','duty_to_act','c046_2024_provider','record_private_key_access_logs','none','general').
et_action_target('c046_2024_norm_0018','record_private_key_access_logs','customer_logs').
action_type('record_private_key_access_logs').
action_label('record_private_key_access_logs','record private key access logs').
instance_of('c046_2024_lm_0018','duty_to_act').
instance_of('c046_2024_lm_0018','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0018','c046_2024_norm_0018').
legal_moment_bearer('c046_2024_lm_0018','c046_2024_provider').
legal_moment_action('c046_2024_lm_0018','record_private_key_access_logs').
legal_moment_condition('c046_2024_lm_0018','none').
legal_moment_part_of_agreement('c046_2024_lm_0018','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0018','duty_to_act','c046_2024_provider','record_private_key_access_logs').
document_unit_parent('c046_2024_norm_0019','c046_2024_et_00036').
document_unit_parent('c046_2024_norm_0019','c046_2024_et_00122').
et_provenance('c046_2024_norm_0019','et_ocs_046_2024',paragraphs([36,122])).
et_provenance_page('c046_2024_norm_0019','et_ocs_046_2024',pages([27,36])).
et_clause_scope('c046_2024_norm_0019','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0019','ET 3.1.4 / 3.1.38','3.1.4. Todos os componentes da solução deverão executar em data centers localizados em território nacional, incluindo eventuais réplicas e cópias de segurança, conforme IN do GSI nº 5, de 30/08/2021. 3.1.38. A solução contratada deverá armazenar os dados corporativos do BNDES com a utilização de criptografia a fim de mitigar o risco de acesso indevido por terceiros.').
clause_of('c046_2024_norm_0019','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0019','duty_to_act','c046_2024_provider','host_customer_data','none','general').
et_action_target('c046_2024_norm_0019','host_customer_data','customer_data').
action_type('host_customer_data').
action_label('host_customer_data','host customer data').
instance_of('c046_2024_lm_0019','duty_to_act').
instance_of('c046_2024_lm_0019','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0019','c046_2024_norm_0019').
legal_moment_bearer('c046_2024_lm_0019','c046_2024_provider').
legal_moment_action('c046_2024_lm_0019','host_customer_data').
legal_moment_condition('c046_2024_lm_0019','none').
legal_moment_part_of_agreement('c046_2024_lm_0019','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0019','duty_to_act','c046_2024_provider','host_customer_data').
document_unit_parent('c046_2024_norm_0020','c046_2024_et_00107').
et_provenance('c046_2024_norm_0020','et_ocs_046_2024',paragraphs([107])).
et_provenance_page('c046_2024_norm_0020','et_ocs_046_2024',pages([35])).
et_clause_scope('c046_2024_norm_0020','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0020','ET 3.1.34','3.1.34. A CONTRATADA deverá manter a solução tecnologicamente atualizada em todos os seus componentes (sistema operacional, plataformas, aplicações, bancos de da- dos etc.), principalmente quando houver vulnerabilidade ou exploração conhecida com severidade CVSS (Common Vulnerability Scoring System) “crítica” ou “alta”.').
clause_of('c046_2024_norm_0020','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0020','duty_to_act','c046_2024_provider','maintain_and_update_all_contracted_solution_components','none','general').
et_action_target('c046_2024_norm_0020','maintain_and_update_all_contracted_solution_components','customer_api_management_solution').
action_type('maintain_and_update_all_contracted_solution_components').
action_label('maintain_and_update_all_contracted_solution_components','maintain and update all contracted solution components').
instance_of('c046_2024_lm_0020','duty_to_act').
instance_of('c046_2024_lm_0020','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0020','c046_2024_norm_0020').
legal_moment_bearer('c046_2024_lm_0020','c046_2024_provider').
legal_moment_action('c046_2024_lm_0020','maintain_and_update_all_contracted_solution_components').
legal_moment_condition('c046_2024_lm_0020','none').
legal_moment_part_of_agreement('c046_2024_lm_0020','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0020','duty_to_act','c046_2024_provider','maintain_and_update_all_contracted_solution_components').
document_unit_parent('c046_2024_norm_0021','c046_2024_et_00153').
et_provenance('c046_2024_norm_0021','et_ocs_046_2024',paragraphs([153])).
et_provenance_page('c046_2024_norm_0021','et_ocs_046_2024',pages([39])).
et_clause_scope('c046_2024_norm_0021','general').
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0021','ET 3.2.10.1','3.2.10.1. O BNDES ficará responsável pela extração dos dados existentes nas plataformas que serão substituídas, sendo a CONTRATADA responsável em apoiar a equipe técnica do BNDES na transformação desses dados para o padrão esperado pela solução contratada, assim como em todas as atividades para sua inclusão;').
clause_of('c046_2024_norm_0021','contrato_ocs_046_2024').
et_legal_relation('c046_2024_norm_0021','duty_to_act','c046_2024_provider','support_data_transformation_and_import','none','general').
et_action_target('c046_2024_norm_0021','support_data_transformation_and_import','customer_api_management_data').
action_type('support_data_transformation_and_import').
action_label('support_data_transformation_and_import','support data transformation and import').
instance_of('c046_2024_lm_0021','duty_to_act').
instance_of('c046_2024_lm_0021','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0021','c046_2024_norm_0021').
legal_moment_bearer('c046_2024_lm_0021','c046_2024_provider').
legal_moment_action('c046_2024_lm_0021','support_data_transformation_and_import').
legal_moment_condition('c046_2024_lm_0021','none').
legal_moment_part_of_agreement('c046_2024_lm_0021','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0021','duty_to_act','c046_2024_provider','support_data_transformation_and_import').
document_unit_parent('c046_2024_norm_0022','c046_2024_main_00166').
contract_provenance('c046_2024_norm_0022','doc_ocs_046_2024',paragraphs([166])).
contract_provenance_page('c046_2024_norm_0022','doc_ocs_046_2024',pages([18])).
contract_clause('contrato_ocs_046_2024','c046_2024_norm_0022','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c046_2024_norm_0022','contrato_ocs_046_2024').
contract_legal_relation('c046_2024_norm_0022','duty_to_omit','c046_2024_provider','subcontract_contracted_services','none','general').
contract_action_target('c046_2024_norm_0022','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c046_2024_lm_0022','duty_to_omit').
instance_of('c046_2024_lm_0022','hsp_burden_or_lack').
legal_moment_source('c046_2024_lm_0022','c046_2024_norm_0022').
legal_moment_bearer('c046_2024_lm_0022','c046_2024_provider').
legal_moment_action('c046_2024_lm_0022','subcontract_contracted_services').
legal_moment_condition('c046_2024_lm_0022','none').
legal_moment_part_of_agreement('c046_2024_lm_0022','contrato_ocs_046_2024').
legal_relation_instance('c046_2024_norm_0022','duty_to_omit','c046_2024_provider','subcontract_contracted_services').
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem uso da solução contratada, aplicação de penalidades e contingenciament o com uso da solução WSO2 Open Banking.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_046_2024_001','doc_ocs_046_2024',60,107).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem uso da solução contratada, aplicação de penalidades e contingenciament o com uso da solução WSO2 Open Banking.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_046_2024_002','doc_ocs_046_2024',60,108).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem uso da solução contratada e contingenciament o com uso da solução WSO2 Open Banking.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_046_2024_003','doc_ocs_046_2024',60,112).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_046_2024_004','doc_ocs_046_2024',60,120).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_046_2024_005','doc_ocs_046_2024',61,101).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_006','Risco da Atividade Empresarial','Variação da inflação','Aumento ou diminuição do custo do serviço.','Previsão de reajuste.','Contratada').
contract_risk_allocation_source('risk_046_2024_006','doc_ocs_046_2024',61,106).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_007','Risco Técnico e/ou Operacional','Impossibilidade da realização do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES por limitações internas','Período sem uso da solução contratada e contingenciament o com uso da solução WSO2 Open Banking.','Mapeamento dos requisitos técnicos para viabilização da execução do serviço.','BNDES').
contract_risk_allocation_source('risk_046_2024_007','doc_ocs_046_2024',61,107).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_008','Risco Técnico e/ou Operacional','Impossibilidade da realização do Serviço de Implantação e Integração com o ambiente tecnológico do BNDES por limitações da Contratada','Período sem uso da solução contratada e contingenciament o com uso da solução WSO2 Open Banking.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_046_2024_008','doc_ocs_046_2024',61,108).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_009','Risco Técnico e/ou Operacional','Impossibilidade da realização do Serviço em Nuvem de Gerenciamento de APIs ou do Serviço Complementar de Sustentação, Suporte Técnico, Monitoração e Service Desk','BNDES não atendendo a regulamentação do Banco Central e cobrança indevida ao BNDES por serviços não realizados.','Abertura de chamados de suporte e aplicação de penalidades previstas em contrato.','Contratada').
contract_risk_allocation_source('risk_046_2024_009','doc_ocs_046_2024',61,109).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_010','Risco Técnico e/ou Operacional','Inadequação da solução contratada com as especificações e exigências do BACEN ou governança do Open Finance Brasil','BNDES não atendendo a regulamentação do Banco Central e cobrança indevida ao BNDES por serviços não realizados.','Abertura de chamados de suporte e aplicação de penalidades previstas em contrato.','Contratada').
contract_risk_allocation_source('risk_046_2024_010','doc_ocs_046_2024',61,117).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_011','Risco Técnico e/ou Operacional','Vazamento de dados do BNDES ou de seus parceiros ou clientes','Informações sigilosas acessíveis por pessoas ou instituições não autorizadas','Definição de políticas, procedimentos e controles de segurança mínimos e aplicação de penalidades previstas em','Contratada').
contract_risk_allocation_source('risk_046_2024_011','doc_ocs_046_2024',61,119).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_012','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_046_2024_012','doc_ocs_046_2024',62,107).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_013','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_046_2024_013','doc_ocs_046_2024',62,112).
contract_risk_allocation('contrato_ocs_046_2024','risk_046_2024_014','Risco Tributário e Fiscal (não tributário)','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES').
contract_risk_allocation_source('risk_046_2024_014','doc_ocs_046_2024',63,101).
