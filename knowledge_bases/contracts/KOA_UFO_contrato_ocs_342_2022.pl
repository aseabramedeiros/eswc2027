% FKM – Contrato OCS 342/2022 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_342_2022.pdf; SHA-256 9202aaf92b43dddde6c81182700812549e81548fb0408c8c36739451800ab986
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% ABox independente; fontes, unidades e posições jurídicas do próprio documento.
% Escopo: spectrum_protect_subscription_and_support. Texto nativo e, quando indicado, OCR.
% TBox integral, sem extensão; posições jurídicas não equivalem a sua execução.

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

% ===== ABox documental =====
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_342_2022','Contrato_OCS_342_2022.pdf','9202aaf92b43dddde6c81182700812549e81548fb0408c8c36739451800ab986',58).
fkm_document_for_contract('doc_ocs_342_2022','contrato_ocs_342_2022').
source_page('doc_ocs_342_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 342/2022 CONTRATO SAP Nº 4400005303 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80.420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38), Itajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 044/2022 - BNDES, autorizado em 02/12/2022, por intermédio da IP ATI/DESET nº 034/2022, de 30/11/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 044/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. 1 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.078.091,76 (dois milhões, setenta e oito mil, noventa e um reais e setenta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; 4 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 5 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações 6 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. 7 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 103.904,59 (cento e três mil, novecentos e quatro reais e cinquenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de 8 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. 9 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 10 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; 11 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: 12 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; 13 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. 14 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. 15 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Marcelo Pinto do Nascimento, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. Na ausência do gestor do contrato, Marcelo Pinto do Nascimento, um dos três nomes a seguir será designado como seu substituto e informado ao Preposto: Fabrício dos Anjos Silva, Leonardo Ferreira Moura ou Otávio Frederico da Costa Roma Scheidegger, todos Analistas de Sistemas lotados na ATI/DESET/GPRO; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: 16 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e 17 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 18 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de 19 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 20 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. Rio de Janeiro, 11 de janeiro de 2023. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: _______________________________ _______________________________ 21 Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
source_page('doc_ocs_342_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 22').
source_page('doc_ocs_342_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Contratação do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, destinada à proteção de dados. 2. CONSIDERAÇÕES GERAIS 2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES. 2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato. 2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada. 2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato. 2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada. 2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES e fazer a priorização do atendimento junto ao Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 23').
source_page('doc_ocs_342_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 fabricante. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. 2.7. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato. 3. DESCRIÇÃO DO OBJETO 3.1. Quantidade: 3.1.1. O BNDES possui licenças perpétuas na modalidade de PVUs (Processor Value Unit), nas quantidades, apresentadas no quadro abaixo, por módulos. Quantidade de pacotes de 10 Módulo PVU’s IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) – Spectrum 11220 Protect EE IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) – Spectrum 4024 Protect for DB IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) – 1320 Spectrum Protect for ERP 294 (Ano1) IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail 238 (Ano 2) IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) – Spectrum 7908 Protect for VE 3.1.2. O serviço de atualização e suporte técnico deverá ser prestado para a totalidade das licenças do quadro do item 3.1.1. Vale ressaltar que em relação ao IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 24').
source_page('doc_ocs_342_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 – Spectrum Protect for Mail, o serviço de atualização e suporte será prestado para 294 pacotes no período do 1º ao 12º mês; e para 238 pacotes no período do 13º ao 24º mês, cabendo aos licitantes precificarem anualmente, de acordo com o quantitativo de pacotes de cada ano, o valor do serviço para esta licença. 3.1.2.1. A prestação do serviço de suporte e atualização ocorrerá inicialmente por 24 meses, com possibilidade de renovações sucessivas até 60 meses. 3.1.3. As licenças do IBM Spectrum Protect podem estar sendo utilizadas pelo BNDES na modalidade de Full-Capacity, onde o hardware do servidor HOST onde as máquinas virtuais estão alocadas é utilizado para a contabilização de PVUs, ou na modalidade de Sub-Capacity, onde a soma do hardware virtual alocado para cada Máquina Virtual em funcionamento no HOST é utilizada para a contabilização de PVUs. 3.2. Serviço de atualização: 3.2.1. A Contratada deverá disponibilizar, durante toda a vigência do Contrato, acesso ao sítio web do fabricante com informações atualizadas sobre os seguintes assuntos: 3.2.1.1. Descobertas de erros (bugs) nos softwares licenciados, com informação de versões afetadas; 3.2.1.2. Lançamentos de correções (patches) dos produtos com disponibilidade de download das correções pelo BNDES sem ônus adicionais; e 3.2.1.3. Informações atualizadas sobre o lançamento de novas versões dos softwares licenciados, com disponibilidade de download dos pacotes de instalação pelo BNDES sem ônus adicionais. 3.2.2. Caberá unicamente ao BNDES a decisão de atualizar a versão da solução, com intuito de corrigir falhas no software ou obter novas funcionalidades disponibilizadas pelo fabricante. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 25').
source_page('doc_ocs_342_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.2.3. O BNDES terá o direito de uso perpétuo de todas as funcionalidades disponíveis nas versões disponibilizadas pelo fabricante até o término do Contrato, mesmo aquelas as quais tenha direito de instalação, mas que ainda não estejam instaladas na infraestrutura do BNDES quando do encerramento do Contrato. 3.3. Serviço de suporte técnico 3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato. 3.3.2. O serviço envolverá a realização das seguintes atividades, necessárias para garantir a operação contínua dos softwares: 3.3.2.1. Resolução de dúvidas e esclarecimentos relativos à instalação, utilização e configuração das funcionalidades do ambiente dos softwares; 3.3.2.2. Resolução de problemas de desempenho do ambiente dos softwares; e 3.3.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades. 3.3.3. O serviço deverá ser prestado por telefone e/ou por meio da Internet, com o uso de sítio web específico para abertura e acompanhamento de chamados. 3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 26').
source_page('doc_ocs_342_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados. 3.3.5. O idioma utilizado no atendimento deverá ser, preferencialmente, o português brasileiro. 3.3.6. O serviço deverá disponibilizar canais para abertura e acompanhamento de chamados em tempo integral, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados, nas modalidades Internet e telefone. 3.3.7. O BNDES poderá efetuar um número ilimitado de chamados de suporte durante a vigência do Contrato para suprir suas necessidades de utilização dos softwares. 3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial. 4. PROPOSTA DE PREÇO 4.1. O Licitante deverá apresentar planilha de preços que indique os valores unitários, anuais e totais e global, conforme modelo constante a seguir: Valor unitário Quantidade de (anual por Módulo pacotes (de 10 Valor Anual (R$) Anos Valor Total pacotes de 10 PVUs) PVUs) (R$) IBM Spectrum Protect Extended Edition 10 Processor Value Units A0 11220 A1 = A0 x 11220 2 A = A1 x 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Databases 10 Processor Value B0 4024 B1 = B0 x 4024 2 B = B1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) C0 1320 C1 = C0 x 1320 2 C = C1 x 2 Annual SW Subscription & Support Renewal Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 27').
source_page('doc_ocs_342_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IBM Spectrum Protect for Mail 10 Ano 1 - 294 D1 = D0 x 294 1 Processor Value Units (PVUs) D0 D = D1 + D2 Annual SW Subscription & Ano 2 - 238 D2 = D0 x 238 1 Support Renewal IBM Spectrum Protect for Virtual Environments 10 Processor Value E0 7908 E1 = E0 x 7908 2 E = E1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal Ano 1: A1 + B1 + C1 + D1 + E1 Valores Totais A+B+C+D+E Ano 2: A1 + B1 + C1 + D2 + E1 4.2. As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. 4.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de sua abertura. 4.4. Os valores deverão ser cotados levando-se em consideração todos os recursos necessários para atendimento destas Especificações Técnicas e exigências contidas no Edital e seus anexos. 4.5. Caberá à equipe do BNDES responsável pela análise técnica das propostas a validação dos cálculos apresentados pela Licitante. Em caso de incorreções, a equipe técnica apresentará ao Pregoeiro ou à Comissão, dependendo da modalidade de licitação que vier a ser adotada, os cálculos corretos, obtidos a partir dos valores unitários cotados. 4.6. Nos preços cotados, deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos incidentes e demais despesas necessárias à adequada execução do Contrato. 5. REQUISITOS PARA ACEITAÇÃO DA(S) PROPOSTA(S) 5.1.1. Serão exigidos, minimamente, para aceitação da proposta, a apresentação de: Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 28').
source_page('doc_ocs_342_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.1.1.1. Planilha de Preços, elaborada conforme o disposto no item 4.1; 5.1.1.2. Declaração de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade); 5.1.1.3. Caso o licitante não seja o próprio fabricante da suíte de software IBM Spectrum Protect, deverá ser apresentada, ainda, declaração da própria Licitante de que pertence ao quadro de parceiros ou distribuidores do fabricante, sendo, portanto, autorizada a prestar o serviço objeto desta contratação, conforme modelo de declaração constante do Edital. Caso o BNDES julgue necessário, poderá realizar diligência junto à fabricante, visando à comprovação de autenticidade das informações prestadas. 6. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO 6.1. Os serviços serão prestados de forma remota pela Contratada. Em caso de atendimento presencial, considerar os endereços descritos a seguir: 6.1.1. Avenida República do Chile, 100, Centro, Rio de Janeiro, RJ; 6.1.2. Estrada dos Bandeirantes, 10.916, Vargem Pequena, Rio de Janeiro, RJ 6.2. O contrato terá vigência de 24 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses. 6.3. A prestação do serviço de atualização e suporte técnico deve se iniciar após a assinatura do contrato, considerando que: 6.3.1. O Contratado deve ativar o serviço em até 15 dias corridos contados da solicitação do BNDES, e apresentar a Prova de Titularidade (Poe) emitida pela IBM para a Subscrição e Suporte (S&S) pelo prazo de 1 (um) ano aos produtos descritos na seção 3. 6.3.2. Após a ativação do serviço, no início de cada um dos anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 29').
source_page('doc_ocs_342_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. 6.3.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela IBM, ficando a critério do BNDES a comprovação junto à IBM. 6.3.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de atualização e suporte técnico. 6.4. A Contratada deverá disponibilizar, em até 10 (dez) dias úteis, a partir da assinatura do Contrato, por meio eletrônico: 6.4.1. Procedimento completo para acesso a informações atualizadas sobre descoberta de erros (bugs) nos softwares licenciados, para download de correções (patch) dos produtos e para download de pacotes de instalação e atualização, em todas as versões ainda suportadas pelo fabricante, de todos os pacotes licenciados para o BNDES listados no item 3.1.1, com o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senha de acesso. 6.4.2. Procedimento completo para abertura e acompanhamento de chamados de suporte incluindo o número de telefone, o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senhas de acesso. 6.5. Caso o prazo de 10 (dez) dias úteis definido no item 6.4 não seja atendido, a Contratada estará sujeita à penalidade descrita na seção 8. 6.6. No ato das entregas descritas nos itens 6.4.1 e 6.4.2, o objeto será recebido provisoriamente mediante emissão pelo BNDES do Termo de Recebimento Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 30').
source_page('doc_ocs_342_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Provisório. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: 6.6.1. A Contratada será convocada a efetuar os ajustes em até 10 (dez) dias úteis, a contar da data da convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade; 6.6.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e 6.6.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. 6.7. Verificado o atendimento das especificações, condições e obrigações previstas nesta Especificação Técnica, no Contrato e seus demais Anexos, o BNDES receberá definitivamente o objeto, em até 10 (dez) dias úteis, a contar do recebimento provisório, através da emissão do Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: 6.7.1. Constitui condição indispensável para a realização dos pagamentos previstos no Contrato; 6.7.2. Não exclui a responsabilidade da Contratada por vícios revelados posteriormente, nem pela garantia dos produtos entregues e/ou dos serviços realizados. 7. NÍVEIS MÍNIMOS DE SERVIÇO E AJUSTES DE PAGAMENTO 7.1. Níveis mínimos de serviço. 7.1.1. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade. A Contratada deverá respeitar os seguintes níveis mínimos de serviço: Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 31').
source_page('doc_ocs_342_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Severidade Descrição Resumida Tempo de Reação - Serviço inoperante, não sendo possível realizar nenhuma operação de backup ou restore. 2 (duas) horas 1 (Crítica) - Falha disseminada comprometendo a (disponibilidade 24x7) operação de parte considerável do serviço; - Degradação elevada que impede a realização do serviço de backup diário de 2 (Alta) 2 (duas) horas comerciais todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha localizada que compromete a operação de parte reduzida do serviço; 3 (Média) - Degradação que não impede a 2 (duas) horas comerciais realização do serviço de backup diário de todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha em funcionalidade que não impede a execução do serviço; 4 (Baixa) 2 (duas) horas comerciais - Degradação que não impede a realização do serviço; - Consulta técnica. 7.1.1.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática; 7.1.1.2. Deverá ser considerado como disponibilidade 24x7 o atendimento 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados. 7.1.1.3. Deverá ser considerado como disponibilidade em horário comercial o período compreendido em dias úteis entre 09:00 e 18:00 do horário de Brasília. 7.1.2. A Contratada deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 32').
source_page('doc_ocs_342_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 severidade, data e hora da abertura do chamado, data e hora da resposta da Contratada (tempo de reação) e indicação de nível de serviço atendido ou não. 7.1.3. A Contratada deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive os sistemas eletrônicos que os registrem. 7.2. Ajustes de pagamento 7.2.1. Na hipótese da Contratada, por problemas alheios ao BNDES, deixar de garantir os níveis de serviço mínimos previstos no item 7.1, ficará sujeita à aplicação dos seguintes descontos na fatura anual do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte), calculados sobre o valor dela: Percentual de desconto por Severidade hora excedente para início do atendimento 1 (Crítica) 0,5% por hora corrida 2 (Alta) 0,2% por hora comercial 3 (Média) 0,05% por hora comercial 4 (Baixa) 0,02% por hora comercial 7.2.2. Os percentuais de desconto estipulados na tabela do item 7.2.1 serão aplicados por hora excedente aos prazos estabelecidos no item 7.1, sobre a parcela anual do serviço. 7.2.3. Em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente. 7.2.4. Os tempos e, consequentemente, seus descontos serão contabilizados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 33').
source_page('doc_ocs_342_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.2.5. Os descontos serão efetuados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência da violação dos níveis de serviço. 7.2.6. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 7.2.7. Os descontos serão limitados a 15% (quinze por cento) do valor da fatura anual. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um ano, além da aplicação de tais ajustes, a Contratada estará sujeita às penalidades previstas na seção 8. 8. PENALIDADES 8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: 8.1.1. Advertência; 8.1.2. Multa de 0,5% por dia ocorrido de atraso na ativação do serviço de atualização e suporte técnico junto à IBM, aplicada sobre o valor da parcela anual, limitada a 10% do valor global do contrato. 8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de obrigações contratuais, e; 8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 34').
source_page('doc_ocs_342_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 9. VIGÊNCIA CONTRATUAL 9.1. O Contrato terá duração de 24 (vinte e quatro) meses, com início na data de sua assinatura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses. 10. VALOR MÁXIMO ESTIMADO PARA A CONTRATAÇÃO 10.1. O valor global máximo estimado para a contratação é de R$ 2.353.641,60 (dois milhões, trezentos e cinquenta e três, seiscentos e quarenta e um reais e sessenta centavos), sendo respeitados os valores máximos por item, a saber: 10.2. Devem ser observados os valores unitários máximos e global descritos na tabela seguir: Valor unitário Valor Global estimado Item Qtde. Anos anual estimado R$ R$ IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) Annual SWSubscription & Support Renewal 11.220 2 33,35 784.374,00 IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 4.024 2 86,08 692.771,84 IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 1.320 2 176,00 464.640,00 IBM Spectrum Protect for 294 1 Mail 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 238 1 96,52 51.348,64 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 35').
source_page('doc_ocs_342_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 7.908 2 25,07 396.507,12 TOTAL 2.353.641,60 11. CONDIÇÕES DE PAGAMENTO 11.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo: 11.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES; 11.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES; 11.2. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada. 11.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamento, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 36').
source_page('doc_ocs_342_2022',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 12. EQUILÍBRIO ECONÔMICO-FINANCEIRO 12.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 12.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES. 13. GARANTIA CONTRATUAL 13.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 14. CONFIDENCIALIDADE 14.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 37').
source_page('doc_ocs_342_2022',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 15.1. Além de outras obrigações estabelecidas no Edital e nos seus demais Anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada: 15.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; 15.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES; 15.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; 15.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato; 15.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade; 15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato; 15.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato; 15.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 38').
source_page('doc_ocs_342_2022',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; 15.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato; 15.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes; 15.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade- secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo; 15.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores. Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto Paes Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0 39').
source_page('doc_ocs_342_2022',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 40').
source_page('doc_ocs_342_2022',41,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR PREGÃO ELETRÔNICO PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social – BNDES A presente proposta tem como objeto o fornecimento dos itens abaixo discriminados, de acordo com as especificações constantes no Edital do PREGÃO ELETRÔNICO Nº 044/2022: Descrição do objeto: Contratação do serviço de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect. 1. DADOS DA PROPONENTE: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA ENDEREÇO: ROD. ANTONIO HEIL, 6250 - KM 06 GALPAOC MODULO 38 CIDADE: ITAJAI CEP: 88.318-112 ESTADO: SC FONE/FAX DA EMPRESA: 41 2118-7035 FONE/FAX DO REPRESENTANTE: 41 2118-7001 / 41 2118-7016/7035 CNPJ Nº: 07.268.152/0004-61 E-MAIL: governo@vsdata.com.br / bruno.teixeira@vsdata.com.br 2. RESPONSÁVEL PELA ASSINATURA DO CONTRATO / PREPOSTO: o contrato: Nome: JULIO EDUARDO COSTA SANTOS Cargo: PRESIDENTE Documento de Identidade: no Órgão Expedidor: UF: RG 296.868 1 /SSP-PR CPF 089.063.609-59 Nacionalidade: Brasileiro Profissão: Empresário Estado Civil: Divorciado').
source_page('doc_ocs_342_2022',42,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: Valor Quantidade unitário de (anual por Módulo pacotes (de Valor Anual (R$) Anos Valor Total pacotes 10 de 10 PVUs) PVUs) (R$) IBM Spectrum Protect Extended Edition 10 Processor R$ 565.263,60 Value Units R$ 25,19 11220 R$ 282.631,80 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Databases 10 Processor Value R$ 86,02 R$ 346.144,48 R$ 692.288,96 4024 2 Units (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Enterprise Resource Planning 10 R$ 156,39 R$ 206.434,80 R$ 412.869,60 Processor Value Units 1320 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect R$ 28.194,60 for Mail 10 Ano 1 - 294 1 Processor Value Units R$ 95,90 R$ 51.018,80 (PVUs) Annual SW Subscription & Ano 2 - 238 R$ 22.824,20 1 Support Renewal IBM Spectrum Protect for Virtual Environments 10 Processor Value R$ 22,55 R$ 178.325,40 R$ 356.650,80 7908 2 Units (PVUs) Annual SW Subscription & Support Renewal Valores Ano 1: R$ 1.041.731,08 R$ 2.078.091,76 Totais Ano 2: R$ 1.036.360,68').
source_page('doc_ocs_342_2022',43,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 4. LINKS DE ACESSO PÚBLICO COM DESCRIÇÃO INTEGRAL DAS CARACTERÍSTICAS TÉCNICAS DO PRODUTO COTADO: https://www.ibm.com/common/ssi/ShowDoc.wss?docURL=/common/ssi/rep_sm/8/897/ENUS5725- W98/index.html (MARCA: IBM) 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessenta) dias, a contar da data da abertura da sessão pública deste pregão eletrônico. B) Prazo de Entrega da solução: 10 dias, contados a partir do primeiro dia útil subsequente à assinatura do Contrato. C) Prazo de Pagamento: De acordo com o edital e seus respectivos anexos. D) Prazo de garantia do produto: De acordo com o edital e seus respectivos anexos.. E) Declaramos que os preços acima indicados contemplam todos os custos diretos e indiretos incorridos na data de apresentação desta proposta incluindo, entre outros: tributos, encargos sociais, salários, recolhimentos previdenciários, fiscais, trabalhistas, materiais, transportes, despesas administrativas, seguro, frete, lucro e todos os custos pertinentes ao fornecimento contratado. F) Declaramos que os preços são fixos e irreajustáveis. G) Declaramos sob as penas da lei, que os produtos ofertados acima, bem como as condições de suporte e garantia atendem a todas as especificações exigidas neste anexo e instrumento convocatório, em sua integra. H) Declaramos: incluídas nos preços cotados todas as despesas com impostos, taxas, fretes, e quaisquer outras que venham a incidir. I) Declaração: Declaramos de forma expressa que temos plena ciência do conteúdo do Edital e Anexo(s), e que atendemos a todas as condições estabelecidas para o presente Pregão; J) Concordamos com todas as exigências do Edital; K) Declaramos que esta proposta foi elaborada de forma independente. L) Declaramos que não obtivemos vantagens comerciais junto ao fabricante (registro de oportunidade). M) Declaramos que pertencemos ao quadro de parceiros do fabricante, sendo, portanto, autorizados a prestar o serviço objeto desta contratação, conforme modelo de declaração constante do Edital.').
source_page('doc_ocs_342_2022',44,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 6. CONTAS BANCÁRIAS: VSDATA FILIAL SC BANCO CNPJ AGÊNCIA C/C ITAÚ 07.268.152/0004-61 0548 78012-1 BANCO DO BRASIL 07.268.152/0004-61 3406-1 5832-7 CAIXA 07.268.152/0004-61 4267 405224-0 DADOS DA EMPRESA: Dados para Correspondência (envio de contrato, atas, ofício, empenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Rua Visconde do Rio Branco, 1310 - 5º Andar – Centro - CEP. 80.420-210 – Curitiba – PR. Setor de Licitação. Tel.: (41) 2118-7035 - E-mail: governo@vsdata.com.br ITAJAI-SC, 22 de DEZEMBRO de 2022. JULIO EDUARDO Assinado de forma digital COSTA por JULIO EDUARDO COSTA SANTOS:08906360959 SANTOS:08906360 Dados: 2022.12.22 10:11:52 959 -03''00'' _________________________________________ VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS Presidente Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
source_page('doc_ocs_342_2022',45,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR DECLARAÇÃO Ao, BNDES - BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL PREGÃO ELETRÔNICO Nº 044/2022 – BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ sob nº 07.268.152/0004-61, por intermédio de seu representante legal infra-assinado, DECLARA, que pertence ao quadro de parceiros e distribuidores do fabricante do software IBM Spectrum Protect, sendo, portanto, autorizada a comercializar o serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) para o referido software. ITAJAI-SC, 22 de dezembro de 2022. JULIO EDUARDO Assinado de forma digital COSTA por JULIO EDUARDO COSTA SANTOS:08906360959 SANTOS:08906360 Dados: 2022.12.22 10:19:09 959 -03''00'' VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS RG n° 296.868-1 / SSP-PR CPF n° 089.063.609-59 Presidente.').
source_page('doc_ocs_342_2022',46,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao, BNDES - BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL PREGÃO ELETRÔNICO Nº 044/2022 – BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ sob nº 07.268.152/0004-61, por intermédio de seu representante legal infra-assinado, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES), declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação.').
source_page('doc_ocs_342_2022',47,'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020), declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. ITAJAI-SC, 22 de dezembro de 2022. JULIO EDUARDO Assinado de forma digital por JULIO EDUARDO COSTA COSTA SANTOS:0890636 SANTOS:08906360959 Dados: 2022.12.22 0959 10:19:30 -03''00'' VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS RG n° 296.868-1 / SSP-PR CPF n° 089.063.609-59 Presidente.').
source_page('doc_ocs_342_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 48').
source_page('doc_ocs_342_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo ATI/DESET Página 49 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
source_page('doc_ocs_342_2022',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Inobservância da política Pagamento por licenças de 01. Planejamento da área de TI comercial do fabricante nas serviço de suporte técnico não do BNDES para realizar a ações técnicas de redução do utilizado, ou quantitativo redução do ambiente Notes de ambiente Notes. insuficiente deste serviço para o acordo com os prazos conector IBM Spectrum Protect contratuais e respectivas for Mail. reduções no quantitativo deste componente. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. ATI/DESET Página 50 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
source_page('doc_ocs_342_2022',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 51 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
source_page('doc_ocs_342_2022',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET Página 52 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
source_page('doc_ocs_342_2022',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE 53').
source_page('doc_ocs_342_2022',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 342/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 54').
source_page('doc_ocs_342_2022',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 342/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 342/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 342/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 55').
source_page('doc_ocs_342_2022',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 342/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 56').
source_page('doc_ocs_342_2022',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 342/2022. DE ACORDO, Rio de Janeiro, 11 de janeiro de 2023. _______________________________________ RESPONSÁVEL 57').
source_page('doc_ocs_342_2022',58,'Lista de Assinaturas Sistema SMD / Trâmite: 91244').
instance_of('contrato_ocs_342_2022','legal_service_agreement').
contract('contrato_ocs_342_2022').
instance_of('c342_2022_provider','agent').
plays_role('c342_2022_provider','hired_service_provider_role','contrato_ocs_342_2022').
instance_of('c342_2022_customer','agent').
plays_role('c342_2022_customer','service_customer_role','contrato_ocs_342_2022').
contract_metadata('contrato_ocs_342_2022','numero_ocs','342/2022').
contract_metadata_source('contrato_ocs_342_2022','numero_ocs','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','numero_sap','4400005303').
contract_metadata_source('contrato_ocs_342_2022','numero_sap','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_342_2022','contratante','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','contratado','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_metadata_source('contrato_ocs_342_2022','contratado','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_342_2022','tipo_contrato','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','escopo','spectrum_protect_subscription_and_support').
contract_metadata_source('contrato_ocs_342_2022','escopo','doc_ocs_342_2022',1).
contract_metadata('contrato_ocs_342_2022','valor_maximo_centavos_brl',207809176).
contract_metadata_source('contrato_ocs_342_2022','valor_maximo_centavos_brl','doc_ocs_342_2022',3).
onboarding_scope('doc_ocs_342_2022',pages(1,21),'contract_body').
onboarding_scope('doc_ocs_342_2022',pages(22,39),'technical_specification').
et_document('et_ocs_342_2022','Contrato_OCS_342_2022.pdf','9202aaf92b43dddde6c81182700812549e81548fb0408c8c36739451800ab986').
et_document_title('et_ocs_342_2022','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_342_2022','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_342_2022','contrato_ocs_342_2022').
et_document_pdf_pages('et_ocs_342_2022',[22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]).
contract_source_unit('doc_ocs_342_2022',1,'preamble','CONTRATO OCS Nº 342/2022 CONTRATO SAP Nº 4400005303 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80.420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38), Itajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 044/2022 - BNDES, autorizado em 02/12/2022, por intermédio da IP ATI/DESET nº 034/2022, de 30/11/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_342_2022',1,[1]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0001','Preâmbulo','CONTRATO OCS Nº 342/2022 CONTRATO SAP Nº 4400005303 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede em Curitiba, Paraná, na rua Visconde do Rio Branco, nº 1310, 5º andar, CEP 80.420-210, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e com filial na Rodovia Antonio Heil, 6250 (KM 06 GALPAOC MODULO 38), Itajaí, Santa Catarina, CEP 88318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 044/2022 - BNDES, autorizado em 02/12/2022, por intermédio da IP ATI/DESET nº 034/2022, de 30/11/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c342_2022_body_0001','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0001','doc_ocs_342_2022',paragraphs([1])).
contract_provenance_page('c342_2022_body_0001','doc_ocs_342_2022',pages([1])).
contract_source_unit('doc_ocs_342_2022',2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 044/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_342_2022',2,[1]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 044/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c342_2022_body_0002','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0002','doc_ocs_342_2022',paragraphs([2])).
contract_provenance_page('c342_2022_body_0002','doc_ocs_342_2022',pages([1])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 044/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c342_2022_norm_0001','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0001','doc_ocs_342_2022',paragraphs([2])).
contract_provenance_page('c342_2022_norm_0001','doc_ocs_342_2022',pages([1])).
document_unit_parent('c342_2022_norm_0001','c342_2022_body_0002').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
contract_legal_relation('c342_2022_norm_0001','duty_to_act','c342_2022_provider','provide_technical_support','none','general').
contract_action_target('c342_2022_norm_0001','provide_technical_support','customer_systems').
instance_of('c342_2022_lm_0001','duty_to_act').
instance_of('c342_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0001','c342_2022_norm_0001').
legal_moment_bearer('c342_2022_lm_0001','c342_2022_provider').
legal_moment_action('c342_2022_lm_0001','provide_technical_support').
legal_moment_condition('c342_2022_lm_0001','none').
legal_moment_part_of_agreement('c342_2022_lm_0001','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0001','duty_to_act','c342_2022_provider','provide_technical_support').
contract_source_unit('doc_ocs_342_2022',3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',3,[1]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0003','CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0003','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0003','doc_ocs_342_2022',paragraphs([3])).
contract_provenance_page('c342_2022_body_0003','doc_ocs_342_2022',pages([1])).
contract_source_unit('doc_ocs_342_2022',4,'2.Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_342_2022',4,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0004','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c342_2022_body_0004','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0004','doc_ocs_342_2022',paragraphs([4])).
contract_provenance_page('c342_2022_body_0004','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',5,'2.Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_342_2022',5,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0005','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c342_2022_body_0005','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0005','doc_ocs_342_2022',paragraphs([5])).
contract_provenance_page('c342_2022_body_0005','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',6,'2.Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_342_2022',6,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0006','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
clause_of('c342_2022_body_0006','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0006','doc_ocs_342_2022',paragraphs([6])).
contract_provenance_page('c342_2022_body_0006','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',7,'2.Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_342_2022',7,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0007','CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c342_2022_body_0007','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0007','doc_ocs_342_2022',paragraphs([7])).
contract_provenance_page('c342_2022_body_0007','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',8,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_342_2022',8,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0008','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c342_2022_body_0008','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0008','doc_ocs_342_2022',paragraphs([8])).
contract_provenance_page('c342_2022_body_0008','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',9,'4.cap','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_342_2022',9,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0009','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c342_2022_body_0009','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0009','doc_ocs_342_2022',paragraphs([9])).
contract_provenance_page('c342_2022_body_0009','doc_ocs_342_2022',pages([2])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0002','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c342_2022_norm_0002','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0002','doc_ocs_342_2022',paragraphs([9])).
contract_provenance_page('c342_2022_norm_0002','doc_ocs_342_2022',pages([2])).
document_unit_parent('c342_2022_norm_0002','c342_2022_body_0009').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c342_2022_norm_0002','duty_to_act','c342_2022_provider','meet_contract_service_levels','none','general').
contract_action_target('c342_2022_norm_0002','meet_contract_service_levels','contracted_scope').
instance_of('c342_2022_lm_0002','duty_to_act').
instance_of('c342_2022_lm_0002','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0002','c342_2022_norm_0002').
legal_moment_bearer('c342_2022_lm_0002','c342_2022_provider').
legal_moment_action('c342_2022_lm_0002','meet_contract_service_levels').
legal_moment_condition('c342_2022_lm_0002','none').
legal_moment_part_of_agreement('c342_2022_lm_0002','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0002','duty_to_act','c342_2022_provider','meet_contract_service_levels').
contract_source_unit('doc_ocs_342_2022',10,'4.Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_342_2022',10,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0010','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c342_2022_body_0010','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0010','doc_ocs_342_2022',paragraphs([10])).
contract_provenance_page('c342_2022_body_0010','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',11,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',11,[2]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0011','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor ou da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0011','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0011','doc_ocs_342_2022',paragraphs([11])).
contract_provenance_page('c342_2022_body_0011','doc_ocs_342_2022',pages([2])).
contract_source_unit('doc_ocs_342_2022',12,'6.cap','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.078.091,76 (dois milhões, setenta e oito mil, noventa e um reais e setenta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_342_2022',12,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0012','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.078.091,76 (dois milhões, setenta e oito mil, noventa e um reais e setenta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c342_2022_body_0012','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0012','doc_ocs_342_2022',paragraphs([12])).
contract_provenance_page('c342_2022_body_0012','doc_ocs_342_2022',pages([3])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0003','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.078.091,76 (dois milhões, setenta e oito mil, noventa e um reais e setenta e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c342_2022_norm_0003','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0003','doc_ocs_342_2022',paragraphs([12])).
contract_provenance_page('c342_2022_norm_0003','doc_ocs_342_2022',pages([3])).
document_unit_parent('c342_2022_norm_0003','c342_2022_body_0012').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c342_2022_norm_0003','duty_to_act','c342_2022_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c342_2022_norm_0003','pay_contract_price','contract_price').
instance_of('c342_2022_lm_0003','duty_to_act').
instance_of('c342_2022_lm_0003','sc_burden_or_lack').
legal_moment_source('c342_2022_lm_0003','c342_2022_norm_0003').
legal_moment_bearer('c342_2022_lm_0003','c342_2022_customer').
legal_moment_action('c342_2022_lm_0003','pay_contract_price').
legal_moment_condition('c342_2022_lm_0003','after_contract_performance').
legal_moment_part_of_agreement('c342_2022_lm_0003','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',13,'6.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_342_2022',13,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0013','CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c342_2022_body_0013','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0013','doc_ocs_342_2022',paragraphs([13])).
contract_provenance_page('c342_2022_body_0013','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',14,'6.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_342_2022',14,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0014','CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c342_2022_body_0014','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0014','doc_ocs_342_2022',paragraphs([14])).
contract_provenance_page('c342_2022_body_0014','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',15,'6.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_342_2022',15,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0015','CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c342_2022_body_0015','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0015','doc_ocs_342_2022',paragraphs([15])).
contract_provenance_page('c342_2022_body_0015','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',16,'6.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_342_2022',16,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0016','CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c342_2022_body_0016','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0016','doc_ocs_342_2022',paragraphs([16])).
contract_provenance_page('c342_2022_body_0016','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',17,'7.cap','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_342_2022',17,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0017','CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c342_2022_body_0017','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0017','doc_ocs_342_2022',paragraphs([17])).
contract_provenance_page('c342_2022_body_0017','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',18,'7.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',18,[3]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0018','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0018','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0018','doc_ocs_342_2022',paragraphs([18])).
contract_provenance_page('c342_2022_body_0018','doc_ocs_342_2022',pages([3])).
contract_source_unit('doc_ocs_342_2022',19,'7.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_342_2022',19,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0019','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c342_2022_body_0019','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0019','doc_ocs_342_2022',paragraphs([19])).
contract_provenance_page('c342_2022_body_0019','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',20,'7.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_342_2022',20,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0020','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c342_2022_body_0020','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0020','doc_ocs_342_2022',paragraphs([20])).
contract_provenance_page('c342_2022_body_0020','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',21,'7.Parágrafo Quarto','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_342_2022',21,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0021','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c342_2022_body_0021','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0021','doc_ocs_342_2022',paragraphs([21])).
contract_provenance_page('c342_2022_body_0021','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',22,'7.Parágrafo Quinto','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_342_2022',22,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0022','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c342_2022_body_0022','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0022','doc_ocs_342_2022',paragraphs([22])).
contract_provenance_page('c342_2022_body_0022','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',23,'7.Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_342_2022',23,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0023','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c342_2022_body_0023','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0023','doc_ocs_342_2022',paragraphs([23])).
contract_provenance_page('c342_2022_body_0023','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',24,'7.Parágrafo Sexto.I','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_342_2022',24,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0024','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – I','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c342_2022_body_0024','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0024','doc_ocs_342_2022',paragraphs([24])).
contract_provenance_page('c342_2022_body_0024','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',25,'7.Parágrafo Sexto.II','II. número SAP do Contrato;').
contract_source_location('doc_ocs_342_2022',25,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0025','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – II','II. número SAP do Contrato;').
clause_of('c342_2022_body_0025','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0025','doc_ocs_342_2022',paragraphs([25])).
contract_provenance_page('c342_2022_body_0025','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',26,'7.Parágrafo Sexto.III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_342_2022',26,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0026','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c342_2022_body_0026','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0026','doc_ocs_342_2022',paragraphs([26])).
contract_provenance_page('c342_2022_body_0026','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',27,'7.Parágrafo Sexto.IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_342_2022',27,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0027','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c342_2022_body_0027','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0027','doc_ocs_342_2022',paragraphs([27])).
contract_provenance_page('c342_2022_body_0027','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',28,'7.Parágrafo Sexto.V','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_342_2022',28,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0028','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – V','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c342_2022_body_0028','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0028','doc_ocs_342_2022',paragraphs([28])).
contract_provenance_page('c342_2022_body_0028','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',29,'7.Parágrafo Sexto.VI','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_342_2022',29,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0029','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VI','VI. período de referência da execução do objeto;').
clause_of('c342_2022_body_0029','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0029','doc_ocs_342_2022',paragraphs([29])).
contract_provenance_page('c342_2022_body_0029','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',30,'7.Parágrafo Sexto.VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_342_2022',30,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0030','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c342_2022_body_0030','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0030','doc_ocs_342_2022',paragraphs([30])).
contract_provenance_page('c342_2022_body_0030','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',31,'7.Parágrafo Sexto.VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_342_2022',31,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0031','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c342_2022_body_0031','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0031','doc_ocs_342_2022',paragraphs([31])).
contract_provenance_page('c342_2022_body_0031','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',32,'7.Parágrafo Sexto.IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',32,[4]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0032','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0032','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0032','doc_ocs_342_2022',paragraphs([32])).
contract_provenance_page('c342_2022_body_0032','doc_ocs_342_2022',pages([4])).
contract_source_unit('doc_ocs_342_2022',33,'7.Parágrafo Sexto.X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_342_2022',33,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0033','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c342_2022_body_0033','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0033','doc_ocs_342_2022',paragraphs([33])).
contract_provenance_page('c342_2022_body_0033','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',34,'7.Parágrafo Sexto.XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_342_2022',34,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0034','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c342_2022_body_0034','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0034','doc_ocs_342_2022',paragraphs([34])).
contract_provenance_page('c342_2022_body_0034','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',35,'7.Parágrafo Sexto.XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_342_2022',35,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0035','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c342_2022_body_0035','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0035','doc_ocs_342_2022',paragraphs([35])).
contract_provenance_page('c342_2022_body_0035','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',36,'7.Parágrafo Sexto.XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_342_2022',36,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0036','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c342_2022_body_0036','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0036','doc_ocs_342_2022',paragraphs([36])).
contract_provenance_page('c342_2022_body_0036','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',37,'7.Parágrafo Sexto.XIV','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_342_2022',37,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0037','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XIV','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c342_2022_body_0037','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0037','doc_ocs_342_2022',paragraphs([37])).
contract_provenance_page('c342_2022_body_0037','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',38,'7.Parágrafo Sexto.XV','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_342_2022',38,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0038','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XV','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c342_2022_body_0038','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0038','doc_ocs_342_2022',paragraphs([38])).
contract_provenance_page('c342_2022_body_0038','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',39,'7.Parágrafo Sétimo','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_342_2022',39,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0039','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c342_2022_body_0039','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0039','doc_ocs_342_2022',paragraphs([39])).
contract_provenance_page('c342_2022_body_0039','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',40,'7.Parágrafo Oitavo','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_342_2022',40,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0040','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c342_2022_body_0040','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0040','doc_ocs_342_2022',paragraphs([40])).
contract_provenance_page('c342_2022_body_0040','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',41,'7.Parágrafo Nono','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_342_2022',41,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0041','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c342_2022_body_0041','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0041','doc_ocs_342_2022',paragraphs([41])).
contract_provenance_page('c342_2022_body_0041','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',42,'7.Parágrafo Décimo','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_342_2022',42,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0042','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c342_2022_body_0042','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0042','doc_ocs_342_2022',paragraphs([42])).
contract_provenance_page('c342_2022_body_0042','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',43,'7.Parágrafo Décimo.I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_342_2022',43,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0043','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c342_2022_body_0043','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0043','doc_ocs_342_2022',paragraphs([43])).
contract_provenance_page('c342_2022_body_0043','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',44,'7.Parágrafo Décimo.II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_342_2022',44,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0044','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c342_2022_body_0044','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0044','doc_ocs_342_2022',paragraphs([44])).
contract_provenance_page('c342_2022_body_0044','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',45,'7.Parágrafo Décimo.III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',45,[5]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0045','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0045','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0045','doc_ocs_342_2022',paragraphs([45])).
contract_provenance_page('c342_2022_body_0045','doc_ocs_342_2022',pages([5])).
contract_source_unit('doc_ocs_342_2022',46,'7.Parágrafo Décimo.IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_342_2022',46,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0046','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c342_2022_body_0046','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0046','doc_ocs_342_2022',paragraphs([46])).
contract_provenance_page('c342_2022_body_0046','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',47,'7.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_342_2022',47,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0047','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c342_2022_body_0047','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0047','doc_ocs_342_2022',paragraphs([47])).
contract_provenance_page('c342_2022_body_0047','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',48,'7.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_342_2022',48,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0048','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c342_2022_body_0048','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0048','doc_ocs_342_2022',paragraphs([48])).
contract_provenance_page('c342_2022_body_0048','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',49,'7.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_342_2022',49,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0049','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c342_2022_body_0049','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0049','doc_ocs_342_2022',paragraphs([49])).
contract_provenance_page('c342_2022_body_0049','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',50,'7.Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_342_2022',50,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0050','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c342_2022_body_0050','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0050','doc_ocs_342_2022',paragraphs([50])).
contract_provenance_page('c342_2022_body_0050','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',51,'8.cap','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_342_2022',51,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c342_2022_body_0051','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0051','doc_ocs_342_2022',paragraphs([51])).
contract_provenance_page('c342_2022_body_0051','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',52,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_342_2022',52,[6]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 22/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c342_2022_body_0052','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0052','doc_ocs_342_2022',paragraphs([52])).
contract_provenance_page('c342_2022_body_0052','doc_ocs_342_2022',pages([6])).
contract_source_unit('doc_ocs_342_2022',53,'8.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_342_2022',53,[6,7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c342_2022_body_0053','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0053','doc_ocs_342_2022',paragraphs([53])).
contract_provenance_page('c342_2022_body_0053','doc_ocs_342_2022',pages([6,7])).
contract_source_unit('doc_ocs_342_2022',54,'8.Parágrafo Segundo.I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_342_2022',54,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c342_2022_body_0054','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0054','doc_ocs_342_2022',paragraphs([54])).
contract_provenance_page('c342_2022_body_0054','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',55,'8.Parágrafo Segundo.II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_342_2022',55,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c342_2022_body_0055','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0055','doc_ocs_342_2022',paragraphs([55])).
contract_provenance_page('c342_2022_body_0055','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',56,'8.Parágrafo Segundo.III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_342_2022',56,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c342_2022_body_0056','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0056','doc_ocs_342_2022',paragraphs([56])).
contract_provenance_page('c342_2022_body_0056','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',57,'8.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_342_2022',57,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c342_2022_body_0057','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0057','doc_ocs_342_2022',paragraphs([57])).
contract_provenance_page('c342_2022_body_0057','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',58,'8.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_342_2022',58,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c342_2022_body_0058','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0058','doc_ocs_342_2022',paragraphs([58])).
contract_provenance_page('c342_2022_body_0058','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',59,'8.Parágrafo Quarto.I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_342_2022',59,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c342_2022_body_0059','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0059','doc_ocs_342_2022',paragraphs([59])).
contract_provenance_page('c342_2022_body_0059','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',60,'8.Parágrafo Quarto.II','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_342_2022',60,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c342_2022_body_0060','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0060','doc_ocs_342_2022',paragraphs([60])).
contract_provenance_page('c342_2022_body_0060','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',61,'8.Parágrafo Quarto.III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_342_2022',61,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c342_2022_body_0061','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0061','doc_ocs_342_2022',paragraphs([61])).
contract_provenance_page('c342_2022_body_0061','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',62,'8.Parágrafo Quarto.IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',62,[7]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0062','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0062','doc_ocs_342_2022',paragraphs([62])).
contract_provenance_page('c342_2022_body_0062','doc_ocs_342_2022',pages([7])).
contract_source_unit('doc_ocs_342_2022',63,'8.Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_342_2022',63,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c342_2022_body_0063','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0063','doc_ocs_342_2022',paragraphs([63])).
contract_provenance_page('c342_2022_body_0063','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',64,'8.Parágrafo Quinto.I','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_342_2022',64,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c342_2022_body_0064','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0064','doc_ocs_342_2022',paragraphs([64])).
contract_provenance_page('c342_2022_body_0064','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',65,'8.Parágrafo Quinto.II','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_342_2022',65,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c342_2022_body_0065','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0065','doc_ocs_342_2022',paragraphs([65])).
contract_provenance_page('c342_2022_body_0065','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',66,'8.Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_342_2022',66,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c342_2022_body_0066','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0066','doc_ocs_342_2022',paragraphs([66])).
contract_provenance_page('c342_2022_body_0066','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',67,'9.cap','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_342_2022',67,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0067','CLÁUSULA NONA – MATRIZ DE RISCOS','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c342_2022_body_0067','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0067','doc_ocs_342_2022',paragraphs([67])).
contract_provenance_page('c342_2022_body_0067','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',68,'9.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_342_2022',68,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0068','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c342_2022_body_0068','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0068','doc_ocs_342_2022',paragraphs([68])).
contract_provenance_page('c342_2022_body_0068','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',69,'9.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_342_2022',69,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0069','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c342_2022_body_0069','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0069','doc_ocs_342_2022',paragraphs([69])).
contract_provenance_page('c342_2022_body_0069','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',70,'10.cap','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 103.904,59 (cento e três mil, novecentos e quatro reais e cinquenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_342_2022',70,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 103.904,59 (cento e três mil, novecentos e quatro reais e cinquenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c342_2022_body_0070','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0070','doc_ocs_342_2022',paragraphs([70])).
contract_provenance_page('c342_2022_body_0070','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',71,'10.cap.I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_342_2022',71,[8]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c342_2022_body_0071','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0071','doc_ocs_342_2022',paragraphs([71])).
contract_provenance_page('c342_2022_body_0071','doc_ocs_342_2022',pages([8])).
contract_source_unit('doc_ocs_342_2022',72,'10.cap.II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_342_2022',72,[8,9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c342_2022_body_0072','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0072','doc_ocs_342_2022',paragraphs([72])).
contract_provenance_page('c342_2022_body_0072','doc_ocs_342_2022',pages([8,9])).
contract_source_unit('doc_ocs_342_2022',73,'10.cap.a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_342_2022',73,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c342_2022_body_0073','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0073','doc_ocs_342_2022',paragraphs([73])).
contract_provenance_page('c342_2022_body_0073','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',74,'10.cap.a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_342_2022',74,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c342_2022_body_0074','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0074','doc_ocs_342_2022',paragraphs([74])).
contract_provenance_page('c342_2022_body_0074','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',75,'10.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_342_2022',75,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c342_2022_body_0075','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0075','doc_ocs_342_2022',paragraphs([75])).
contract_provenance_page('c342_2022_body_0075','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',76,'10.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_342_2022',76,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c342_2022_body_0076','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0076','doc_ocs_342_2022',paragraphs([76])).
contract_provenance_page('c342_2022_body_0076','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',77,'10.cap.III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_342_2022',77,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c342_2022_body_0077','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0077','doc_ocs_342_2022',paragraphs([77])).
contract_provenance_page('c342_2022_body_0077','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',78,'10.cap.a)','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_342_2022',78,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c342_2022_body_0078','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0078','doc_ocs_342_2022',paragraphs([78])).
contract_provenance_page('c342_2022_body_0078','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',79,'10.cap.a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location('doc_ocs_342_2022',79,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of('c342_2022_body_0079','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0079','doc_ocs_342_2022',paragraphs([79])).
contract_provenance_page('c342_2022_body_0079','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',80,'10.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_342_2022',80,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c342_2022_body_0080','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0080','doc_ocs_342_2022',paragraphs([80])).
contract_provenance_page('c342_2022_body_0080','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',81,'10.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_342_2022',81,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c342_2022_body_0081','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0081','doc_ocs_342_2022',paragraphs([81])).
contract_provenance_page('c342_2022_body_0081','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',82,'10.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_342_2022',82,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c342_2022_body_0082','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0082','doc_ocs_342_2022',paragraphs([82])).
contract_provenance_page('c342_2022_body_0082','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',83,'10.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_342_2022',83,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c342_2022_body_0083','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0083','doc_ocs_342_2022',paragraphs([83])).
contract_provenance_page('c342_2022_body_0083','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',84,'10.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',84,[9]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0084','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0084','doc_ocs_342_2022',paragraphs([84])).
contract_provenance_page('c342_2022_body_0084','doc_ocs_342_2022',pages([9])).
contract_source_unit('doc_ocs_342_2022',85,'10.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_342_2022',85,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c342_2022_body_0085','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0085','doc_ocs_342_2022',paragraphs([85])).
contract_provenance_page('c342_2022_body_0085','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',86,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_342_2022',86,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c342_2022_body_0086','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0086','doc_ocs_342_2022',paragraphs([86])).
contract_provenance_page('c342_2022_body_0086','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',87,'11.cap.I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_342_2022',87,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c342_2022_body_0087','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0087','doc_ocs_342_2022',paragraphs([87])).
contract_provenance_page('c342_2022_body_0087','doc_ocs_342_2022',pages([10])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c342_2022_norm_0004','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0004','doc_ocs_342_2022',paragraphs([87])).
contract_provenance_page('c342_2022_norm_0004','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0004','c342_2022_body_0087').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c342_2022_norm_0004','duty_to_act','c342_2022_provider','maintain_qualification_requirements','none','general').
contract_action_target('c342_2022_norm_0004','maintain_qualification_requirements','contract_qualification').
instance_of('c342_2022_lm_0004','duty_to_act').
instance_of('c342_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0004','c342_2022_norm_0004').
legal_moment_bearer('c342_2022_lm_0004','c342_2022_provider').
legal_moment_action('c342_2022_lm_0004','maintain_qualification_requirements').
legal_moment_condition('c342_2022_lm_0004','none').
legal_moment_part_of_agreement('c342_2022_lm_0004','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0004','duty_to_act','c342_2022_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_342_2022',88,'11.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_342_2022',88,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c342_2022_body_0088','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0088','doc_ocs_342_2022',paragraphs([88])).
contract_provenance_page('c342_2022_body_0088','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',89,'11.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_342_2022',89,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c342_2022_body_0089','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0089','doc_ocs_342_2022',paragraphs([89])).
contract_provenance_page('c342_2022_body_0089','doc_ocs_342_2022',pages([10])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c342_2022_norm_0005','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0005','doc_ocs_342_2022',paragraphs([89])).
contract_provenance_page('c342_2022_norm_0005','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0005','c342_2022_body_0089').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c342_2022_norm_0005','duty_to_act','c342_2022_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c342_2022_norm_0005','remedy_defective_contract_object','contracted_scope').
instance_of('c342_2022_lm_0005','duty_to_act').
instance_of('c342_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0005','c342_2022_norm_0005').
legal_moment_bearer('c342_2022_lm_0005','c342_2022_provider').
legal_moment_action('c342_2022_lm_0005','remedy_defective_contract_object').
legal_moment_condition('c342_2022_lm_0005','if_defect_found').
legal_moment_part_of_agreement('c342_2022_lm_0005','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',90,'11.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_342_2022',90,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c342_2022_body_0090','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0090','doc_ocs_342_2022',paragraphs([90])).
contract_provenance_page('c342_2022_body_0090','doc_ocs_342_2022',pages([10])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c342_2022_norm_0006','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0006','doc_ocs_342_2022',paragraphs([90])).
contract_provenance_page('c342_2022_norm_0006','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0006','c342_2022_body_0090').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c342_2022_norm_0006','duty_to_act','c342_2022_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c342_2022_norm_0006','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c342_2022_lm_0006','duty_to_act').
instance_of('c342_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0006','c342_2022_norm_0006').
legal_moment_bearer('c342_2022_lm_0006','c342_2022_provider').
legal_moment_action('c342_2022_lm_0006','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c342_2022_lm_0006','if_damage_caused').
legal_moment_part_of_agreement('c342_2022_lm_0006','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',91,'11.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_342_2022',91,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c342_2022_body_0091','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0091','doc_ocs_342_2022',paragraphs([91])).
contract_provenance_page('c342_2022_body_0091','doc_ocs_342_2022',pages([10])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0007','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c342_2022_norm_0007','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0007','doc_ocs_342_2022',paragraphs([91])).
contract_provenance_page('c342_2022_norm_0007','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0007','c342_2022_body_0091').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c342_2022_norm_0007','duty_to_act','c342_2022_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c342_2022_norm_0007','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c342_2022_lm_0007','duty_to_act').
instance_of('c342_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0007','c342_2022_norm_0007').
legal_moment_bearer('c342_2022_lm_0007','c342_2022_provider').
legal_moment_action('c342_2022_lm_0007','pay_applicable_taxes_and_charges').
legal_moment_condition('c342_2022_lm_0007','none').
legal_moment_part_of_agreement('c342_2022_lm_0007','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0007','duty_to_act','c342_2022_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_342_2022',92,'11.cap.VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_342_2022',92,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c342_2022_body_0092','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0092','doc_ocs_342_2022',paragraphs([92])).
contract_provenance_page('c342_2022_body_0092','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',93,'11.cap.VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_342_2022',93,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c342_2022_body_0093','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0093','doc_ocs_342_2022',paragraphs([93])).
contract_provenance_page('c342_2022_body_0093','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',94,'11.cap.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_342_2022',94,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c342_2022_body_0094','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0094','doc_ocs_342_2022',paragraphs([94])).
contract_provenance_page('c342_2022_body_0094','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',95,'11.cap.b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_342_2022',95,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c342_2022_body_0095','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0095','doc_ocs_342_2022',paragraphs([95])).
contract_provenance_page('c342_2022_body_0095','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',96,'11.cap.VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_342_2022',96,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c342_2022_body_0096','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0096','doc_ocs_342_2022',paragraphs([96])).
contract_provenance_page('c342_2022_body_0096','doc_ocs_342_2022',pages([10])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0008','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c342_2022_norm_0008','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0008','doc_ocs_342_2022',paragraphs([96])).
contract_provenance_page('c342_2022_norm_0008','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0008','c342_2022_body_0096').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c342_2022_norm_0008','duty_to_act','c342_2022_provider','allow_customer_inspection','none','general').
contract_action_target('c342_2022_norm_0008','allow_customer_inspection','contract_execution').
instance_of('c342_2022_lm_0008','duty_to_act').
instance_of('c342_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0008','c342_2022_norm_0008').
legal_moment_bearer('c342_2022_lm_0008','c342_2022_provider').
legal_moment_action('c342_2022_lm_0008','allow_customer_inspection').
legal_moment_condition('c342_2022_lm_0008','none').
legal_moment_part_of_agreement('c342_2022_lm_0008','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0008','duty_to_act','c342_2022_provider','allow_customer_inspection').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0009','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c342_2022_norm_0009','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0009','doc_ocs_342_2022',paragraphs([96])).
contract_provenance_page('c342_2022_norm_0009','doc_ocs_342_2022',pages([10])).
document_unit_parent('c342_2022_norm_0009','c342_2022_body_0096').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c342_2022_norm_0009','right_to_action','c342_2022_customer','audit_contract_execution','none','general').
contract_action_target('c342_2022_norm_0009','audit_contract_execution','contract_execution').
instance_of('c342_2022_lm_0009','right_to_action').
instance_of('c342_2022_lm_0009','sc_entitlement').
legal_moment_source('c342_2022_lm_0009','c342_2022_norm_0009').
legal_moment_bearer('c342_2022_lm_0009','c342_2022_customer').
legal_moment_action('c342_2022_lm_0009','audit_contract_execution').
legal_moment_condition('c342_2022_lm_0009','none').
legal_moment_part_of_agreement('c342_2022_lm_0009','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0009','right_to_action','c342_2022_customer','audit_contract_execution').
contract_source_unit('doc_ocs_342_2022',97,'11.cap.IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',97,[10]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0097','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0097','doc_ocs_342_2022',paragraphs([97])).
contract_provenance_page('c342_2022_body_0097','doc_ocs_342_2022',pages([10])).
contract_source_unit('doc_ocs_342_2022',98,'11.cap.X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_342_2022',98,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c342_2022_body_0098','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0098','doc_ocs_342_2022',paragraphs([98])).
contract_provenance_page('c342_2022_body_0098','doc_ocs_342_2022',pages([11])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0010','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c342_2022_norm_0010','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0010','doc_ocs_342_2022',paragraphs([98])).
contract_provenance_page('c342_2022_norm_0010','doc_ocs_342_2022',pages([11])).
document_unit_parent('c342_2022_norm_0010','c342_2022_body_0098').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c342_2022_norm_0010','duty_to_act','c342_2022_provider','appoint_contract_representative','none','general').
contract_action_target('c342_2022_norm_0010','appoint_contract_representative','contract_management').
instance_of('c342_2022_lm_0010','duty_to_act').
instance_of('c342_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0010','c342_2022_norm_0010').
legal_moment_bearer('c342_2022_lm_0010','c342_2022_provider').
legal_moment_action('c342_2022_lm_0010','appoint_contract_representative').
legal_moment_condition('c342_2022_lm_0010','none').
legal_moment_part_of_agreement('c342_2022_lm_0010','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0010','duty_to_act','c342_2022_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_342_2022',99,'11.cap.XI','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_342_2022',99,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c342_2022_body_0099','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0099','doc_ocs_342_2022',paragraphs([99])).
contract_provenance_page('c342_2022_body_0099','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',100,'11.cap.a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_342_2022',100,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c342_2022_body_0100','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0100','doc_ocs_342_2022',paragraphs([100])).
contract_provenance_page('c342_2022_body_0100','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',101,'11.cap.XII','XII. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
contract_source_location('doc_ocs_342_2022',101,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XII','XII. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
clause_of('c342_2022_body_0101','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0101','doc_ocs_342_2022',paragraphs([101])).
contract_provenance_page('c342_2022_body_0101','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',102,'11.cap.XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_342_2022',102,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c342_2022_body_0102','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0102','doc_ocs_342_2022',paragraphs([102])).
contract_provenance_page('c342_2022_body_0102','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',103,'11.cap.XIV','XIV. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_342_2022',103,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c342_2022_body_0103','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0103','doc_ocs_342_2022',paragraphs([103])).
contract_provenance_page('c342_2022_body_0103','doc_ocs_342_2022',pages([11])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0011','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c342_2022_norm_0011','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0011','doc_ocs_342_2022',paragraphs([103])).
contract_provenance_page('c342_2022_norm_0011','doc_ocs_342_2022',pages([11])).
document_unit_parent('c342_2022_norm_0011','c342_2022_body_0103').
action_type('inform_professionals_of_bank_secrecy_protection').
action_label('inform_professionals_of_bank_secrecy_protection','inform professionals of bank secrecy protection').
contract_legal_relation('c342_2022_norm_0011','duty_to_act','c342_2022_provider','inform_professionals_of_bank_secrecy_protection','none','general').
contract_action_target('c342_2022_norm_0011','inform_professionals_of_bank_secrecy_protection','customer_bank_secrecy_information').
instance_of('c342_2022_lm_0011','duty_to_act').
instance_of('c342_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0011','c342_2022_norm_0011').
legal_moment_bearer('c342_2022_lm_0011','c342_2022_provider').
legal_moment_action('c342_2022_lm_0011','inform_professionals_of_bank_secrecy_protection').
legal_moment_condition('c342_2022_lm_0011','none').
legal_moment_part_of_agreement('c342_2022_lm_0011','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0011','duty_to_act','c342_2022_provider','inform_professionals_of_bank_secrecy_protection').
contract_source_unit('doc_ocs_342_2022',104,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_342_2022',104,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c342_2022_body_0104','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0104','doc_ocs_342_2022',paragraphs([104])).
contract_provenance_page('c342_2022_body_0104','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',105,'12.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_342_2022',105,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c342_2022_body_0105','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0105','doc_ocs_342_2022',paragraphs([105])).
contract_provenance_page('c342_2022_body_0105','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',106,'12.Parágrafo Primeiro.I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_342_2022',106,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c342_2022_body_0106','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0106','doc_ocs_342_2022',paragraphs([106])).
contract_provenance_page('c342_2022_body_0106','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',107,'12.Parágrafo Primeiro.II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',107,[11]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0107','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0107','doc_ocs_342_2022',paragraphs([107])).
contract_provenance_page('c342_2022_body_0107','doc_ocs_342_2022',pages([11])).
contract_source_unit('doc_ocs_342_2022',108,'12.Parágrafo Primeiro.III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_342_2022',108,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c342_2022_body_0108','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0108','doc_ocs_342_2022',paragraphs([108])).
contract_provenance_page('c342_2022_body_0108','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',109,'12.Parágrafo Primeiro.IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_342_2022',109,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c342_2022_body_0109','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0109','doc_ocs_342_2022',paragraphs([109])).
contract_provenance_page('c342_2022_body_0109','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',110,'12.Parágrafo Primeiro.V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_342_2022',110,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c342_2022_body_0110','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0110','doc_ocs_342_2022',paragraphs([110])).
contract_provenance_page('c342_2022_body_0110','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',111,'12.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_342_2022',111,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c342_2022_body_0111','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0111','doc_ocs_342_2022',paragraphs([111])).
contract_provenance_page('c342_2022_body_0111','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',112,'12.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_342_2022',112,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c342_2022_body_0112','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0112','doc_ocs_342_2022',paragraphs([112])).
contract_provenance_page('c342_2022_body_0112','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',113,'12.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_342_2022',113,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c342_2022_body_0113','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0113','doc_ocs_342_2022',paragraphs([113])).
contract_provenance_page('c342_2022_body_0113','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',114,'12.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_342_2022',114,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c342_2022_body_0114','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0114','doc_ocs_342_2022',paragraphs([114])).
contract_provenance_page('c342_2022_body_0114','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',115,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',115,[12]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0115','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0115','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0115','doc_ocs_342_2022',paragraphs([115])).
contract_provenance_page('c342_2022_body_0115','doc_ocs_342_2022',pages([12])).
contract_source_unit('doc_ocs_342_2022',116,'13.cap.I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_342_2022',116,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0116','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c342_2022_body_0116','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0116','doc_ocs_342_2022',paragraphs([116])).
contract_provenance_page('c342_2022_body_0116','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0012','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c342_2022_norm_0012','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0012','doc_ocs_342_2022',paragraphs([116])).
contract_provenance_page('c342_2022_norm_0012','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0012','c342_2022_body_0116').
action_type('comply_with_customer_information_security_policy').
action_label('comply_with_customer_information_security_policy','comply with customer information security policy').
contract_legal_relation('c342_2022_norm_0012','duty_to_act','c342_2022_provider','comply_with_customer_information_security_policy','none','general').
contract_action_target('c342_2022_norm_0012','comply_with_customer_information_security_policy','customer_information_security_policy').
instance_of('c342_2022_lm_0012','duty_to_act').
instance_of('c342_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0012','c342_2022_norm_0012').
legal_moment_bearer('c342_2022_lm_0012','c342_2022_provider').
legal_moment_action('c342_2022_lm_0012','comply_with_customer_information_security_policy').
legal_moment_condition('c342_2022_lm_0012','none').
legal_moment_part_of_agreement('c342_2022_lm_0012','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0012','duty_to_act','c342_2022_provider','comply_with_customer_information_security_policy').
contract_source_unit('doc_ocs_342_2022',117,'13.cap.II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_342_2022',117,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c342_2022_body_0117','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0117','doc_ocs_342_2022',paragraphs([117])).
contract_provenance_page('c342_2022_body_0117','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0013','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c342_2022_norm_0013','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0013','doc_ocs_342_2022',paragraphs([117])).
contract_provenance_page('c342_2022_norm_0013','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0013','c342_2022_body_0117').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c342_2022_norm_0013','duty_to_omit','c342_2022_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c342_2022_norm_0013','access_confidential_information_without_written_authorization','customer_confidential_data').
instance_of('c342_2022_lm_0013','duty_to_omit').
instance_of('c342_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0013','c342_2022_norm_0013').
legal_moment_bearer('c342_2022_lm_0013','c342_2022_provider').
legal_moment_action('c342_2022_lm_0013','access_confidential_information_without_written_authorization').
legal_moment_condition('c342_2022_lm_0013','none').
legal_moment_part_of_agreement('c342_2022_lm_0013','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0013','duty_to_omit','c342_2022_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0014','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c342_2022_norm_0014','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0014','doc_ocs_342_2022',paragraphs([117])).
contract_provenance_page('c342_2022_norm_0014','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0014','c342_2022_body_0117').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c342_2022_norm_0014','permission_to_act','c342_2022_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c342_2022_norm_0014','access_confidential_information','customer_confidential_data').
instance_of('c342_2022_lm_0014','permission_to_act').
instance_of('c342_2022_lm_0014','hsp_entitlement').
legal_moment_source('c342_2022_lm_0014','c342_2022_norm_0014').
legal_moment_bearer('c342_2022_lm_0014','c342_2022_provider').
legal_moment_action('c342_2022_lm_0014','access_confidential_information').
legal_moment_condition('c342_2022_lm_0014','subject_to_customer_approval').
legal_moment_part_of_agreement('c342_2022_lm_0014','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',118,'13.cap.III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_342_2022',118,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c342_2022_body_0118','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0118','doc_ocs_342_2022',paragraphs([118])).
contract_provenance_page('c342_2022_body_0118','doc_ocs_342_2022',pages([13])).
contract_source_unit('doc_ocs_342_2022',119,'13.cap.a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_342_2022',119,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c342_2022_body_0119','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0119','doc_ocs_342_2022',paragraphs([119])).
contract_provenance_page('c342_2022_body_0119','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0015','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c342_2022_norm_0015','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0015','doc_ocs_342_2022',paragraphs([119])).
contract_provenance_page('c342_2022_norm_0015','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0015','c342_2022_body_0119').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c342_2022_norm_0015','duty_to_act','c342_2022_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c342_2022_norm_0015','maintain_confidentiality','customer_confidential_data').
instance_of('c342_2022_lm_0015','duty_to_act').
instance_of('c342_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0015','c342_2022_norm_0015').
legal_moment_bearer('c342_2022_lm_0015','c342_2022_provider').
legal_moment_action('c342_2022_lm_0015','maintain_confidentiality').
legal_moment_condition('c342_2022_lm_0015','if_accessed').
legal_moment_part_of_agreement('c342_2022_lm_0015','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',120,'13.cap.b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_342_2022',120,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c342_2022_body_0120','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0120','doc_ocs_342_2022',paragraphs([120])).
contract_provenance_page('c342_2022_body_0120','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0016','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c342_2022_norm_0016','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0016','doc_ocs_342_2022',paragraphs([120])).
contract_provenance_page('c342_2022_norm_0016','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0016','c342_2022_body_0120').
action_type('restrict_confidential_information_access_to_assigned_staff').
action_label('restrict_confidential_information_access_to_assigned_staff','restrict confidential information access to assigned staff').
contract_legal_relation('c342_2022_norm_0016','duty_to_act','c342_2022_provider','restrict_confidential_information_access_to_assigned_staff','if_accessed','general').
contract_action_target('c342_2022_norm_0016','restrict_confidential_information_access_to_assigned_staff','customer_confidential_data').
instance_of('c342_2022_lm_0016','duty_to_act').
instance_of('c342_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0016','c342_2022_norm_0016').
legal_moment_bearer('c342_2022_lm_0016','c342_2022_provider').
legal_moment_action('c342_2022_lm_0016','restrict_confidential_information_access_to_assigned_staff').
legal_moment_condition('c342_2022_lm_0016','if_accessed').
legal_moment_part_of_agreement('c342_2022_lm_0016','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',121,'13.cap.c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_342_2022',121,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c342_2022_body_0121','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0121','doc_ocs_342_2022',paragraphs([121])).
contract_provenance_page('c342_2022_body_0121','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0017','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c342_2022_norm_0017','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0017','doc_ocs_342_2022',paragraphs([121])).
contract_provenance_page('c342_2022_norm_0017','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0017','c342_2022_body_0121').
action_type('report_confidentiality_violation').
action_label('report_confidentiality_violation','report confidentiality violation').
contract_legal_relation('c342_2022_norm_0017','duty_to_act','c342_2022_provider','report_confidentiality_violation','if_violation_occurs','general').
contract_action_target('c342_2022_norm_0017','report_confidentiality_violation','customer_confidential_data').
instance_of('c342_2022_lm_0017','duty_to_act').
instance_of('c342_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0017','c342_2022_norm_0017').
legal_moment_bearer('c342_2022_lm_0017','c342_2022_provider').
legal_moment_action('c342_2022_lm_0017','report_confidentiality_violation').
legal_moment_condition('c342_2022_lm_0017','if_violation_occurs').
legal_moment_part_of_agreement('c342_2022_lm_0017','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',122,'13.cap.IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e').
contract_source_location('doc_ocs_342_2022',122,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e').
clause_of('c342_2022_body_0122','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0122','doc_ocs_342_2022',paragraphs([122])).
contract_provenance_page('c342_2022_body_0122','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0018','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; e').
clause_of('c342_2022_norm_0018','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0018','doc_ocs_342_2022',paragraphs([122])).
contract_provenance_page('c342_2022_norm_0018','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0018','c342_2022_body_0122').
action_type('return_customer_materials').
action_label('return_customer_materials','return customer materials').
contract_legal_relation('c342_2022_norm_0018','duty_to_act','c342_2022_provider','return_customer_materials','at_contract_end','general').
contract_action_target('c342_2022_norm_0018','return_customer_materials','customer_materials').
instance_of('c342_2022_lm_0018','duty_to_act').
instance_of('c342_2022_lm_0018','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0018','c342_2022_norm_0018').
legal_moment_bearer('c342_2022_lm_0018','c342_2022_provider').
legal_moment_action('c342_2022_lm_0018','return_customer_materials').
legal_moment_condition('c342_2022_lm_0018','at_contract_end').
legal_moment_part_of_agreement('c342_2022_lm_0018','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',123,'13.cap.V','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_342_2022',123,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c342_2022_body_0123','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0123','doc_ocs_342_2022',paragraphs([123])).
contract_provenance_page('c342_2022_body_0123','doc_ocs_342_2022',pages([13])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0019','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c342_2022_norm_0019','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0019','doc_ocs_342_2022',paragraphs([123])).
contract_provenance_page('c342_2022_norm_0019','doc_ocs_342_2022',pages([13])).
document_unit_parent('c342_2022_norm_0019','c342_2022_body_0123').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c342_2022_norm_0019','duty_to_act','c342_2022_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c342_2022_norm_0019','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c342_2022_lm_0019','duty_to_act').
instance_of('c342_2022_lm_0019','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0019','c342_2022_norm_0019').
legal_moment_bearer('c342_2022_lm_0019','c342_2022_provider').
legal_moment_action('c342_2022_lm_0019','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c342_2022_lm_0019','none').
legal_moment_part_of_agreement('c342_2022_lm_0019','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0019','duty_to_act','c342_2022_provider','comply_with_signed_representative_confidentiality_term').
contract_source_unit('doc_ocs_342_2022',124,'14.cap','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_342_2022',124,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c342_2022_body_0124','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0124','doc_ocs_342_2022',paragraphs([124])).
contract_provenance_page('c342_2022_body_0124','doc_ocs_342_2022',pages([13])).
contract_source_unit('doc_ocs_342_2022',125,'14.cap.I','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_342_2022',125,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – I','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c342_2022_body_0125','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0125','doc_ocs_342_2022',paragraphs([125])).
contract_provenance_page('c342_2022_body_0125','doc_ocs_342_2022',pages([13])).
contract_source_unit('doc_ocs_342_2022',126,'14.cap.II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',126,[13]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0126','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0126','doc_ocs_342_2022',paragraphs([126])).
contract_provenance_page('c342_2022_body_0126','doc_ocs_342_2022',pages([13])).
contract_source_unit('doc_ocs_342_2022',127,'14.cap.III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_342_2022',127,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c342_2022_body_0127','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0127','doc_ocs_342_2022',paragraphs([127])).
contract_provenance_page('c342_2022_body_0127','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',128,'14.cap.IV','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_342_2022',128,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IV','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c342_2022_body_0128','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0128','doc_ocs_342_2022',paragraphs([128])).
contract_provenance_page('c342_2022_body_0128','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',129,'14.cap.V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_342_2022',129,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c342_2022_body_0129','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0129','doc_ocs_342_2022',paragraphs([129])).
contract_provenance_page('c342_2022_body_0129','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',130,'14.cap.VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_342_2022',130,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c342_2022_body_0130','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0130','doc_ocs_342_2022',paragraphs([130])).
contract_provenance_page('c342_2022_body_0130','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',131,'14.cap.VII','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_342_2022',131,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VII','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c342_2022_body_0131','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0131','doc_ocs_342_2022',paragraphs([131])).
contract_provenance_page('c342_2022_body_0131','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',132,'14.cap.VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_342_2022',132,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c342_2022_body_0132','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0132','doc_ocs_342_2022',paragraphs([132])).
contract_provenance_page('c342_2022_body_0132','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',133,'14.cap.IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_342_2022',133,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c342_2022_body_0133','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0133','doc_ocs_342_2022',paragraphs([133])).
contract_provenance_page('c342_2022_body_0133','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',134,'14.cap.X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_342_2022',134,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c342_2022_body_0134','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0134','doc_ocs_342_2022',paragraphs([134])).
contract_provenance_page('c342_2022_body_0134','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',135,'14.cap.XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_342_2022',135,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c342_2022_body_0135','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0135','doc_ocs_342_2022',paragraphs([135])).
contract_provenance_page('c342_2022_body_0135','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',136,'14.cap.XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',136,[14]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0136','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0136','doc_ocs_342_2022',paragraphs([136])).
contract_provenance_page('c342_2022_body_0136','doc_ocs_342_2022',pages([14])).
contract_source_unit('doc_ocs_342_2022',137,'14.cap.XIII','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_342_2022',137,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIII','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c342_2022_body_0137','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0137','doc_ocs_342_2022',paragraphs([137])).
contract_provenance_page('c342_2022_body_0137','doc_ocs_342_2022',pages([15])).
contract_source_unit('doc_ocs_342_2022',138,'14.cap.XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_342_2022',138,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c342_2022_body_0138','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0138','doc_ocs_342_2022',paragraphs([138])).
contract_provenance_page('c342_2022_body_0138','doc_ocs_342_2022',pages([15])).
contract_source_unit('doc_ocs_342_2022',139,'14.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_342_2022',139,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c342_2022_body_0139','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0139','doc_ocs_342_2022',paragraphs([139])).
contract_provenance_page('c342_2022_body_0139','doc_ocs_342_2022',pages([15])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0020','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c342_2022_norm_0020','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0020','doc_ocs_342_2022',paragraphs([139])).
contract_provenance_page('c342_2022_norm_0020','doc_ocs_342_2022',pages([15])).
document_unit_parent('c342_2022_norm_0020','c342_2022_body_0139').
action_type('comply_with_processor_obligations').
action_label('comply_with_processor_obligations','comply with processor obligations').
contract_legal_relation('c342_2022_norm_0020','duty_to_act','c342_2022_provider','comply_with_processor_obligations','if_processing_occurs','general').
contract_action_target('c342_2022_norm_0020','comply_with_processor_obligations','personal_data').
instance_of('c342_2022_lm_0020','duty_to_act').
instance_of('c342_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0020','c342_2022_norm_0020').
legal_moment_bearer('c342_2022_lm_0020','c342_2022_provider').
legal_moment_action('c342_2022_lm_0020','comply_with_processor_obligations').
legal_moment_condition('c342_2022_lm_0020','if_processing_occurs').
legal_moment_part_of_agreement('c342_2022_lm_0020','contrato_ocs_342_2022').
contract_source_unit('doc_ocs_342_2022',140,'14.Parágrafo Segundo','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_342_2022',140,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c342_2022_body_0140','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0140','doc_ocs_342_2022',paragraphs([140])).
contract_provenance_page('c342_2022_body_0140','doc_ocs_342_2022',pages([15])).
contract_source_unit('doc_ocs_342_2022',141,'14.Parágrafo Terceiro','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_342_2022',141,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c342_2022_body_0141','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0141','doc_ocs_342_2022',paragraphs([141])).
contract_provenance_page('c342_2022_body_0141','doc_ocs_342_2022',pages([15])).
contract_source_unit('doc_ocs_342_2022',142,'14.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',142,[15]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0142','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0142','doc_ocs_342_2022',paragraphs([142])).
contract_provenance_page('c342_2022_body_0142','doc_ocs_342_2022',pages([15])).
contract_source_unit('doc_ocs_342_2022',143,'14.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_342_2022',143,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c342_2022_body_0143','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0143','doc_ocs_342_2022',paragraphs([143])).
contract_provenance_page('c342_2022_body_0143','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',144,'14.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_342_2022',144,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c342_2022_body_0144','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0144','doc_ocs_342_2022',paragraphs([144])).
contract_provenance_page('c342_2022_body_0144','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',145,'15.cap','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_342_2022',145,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c342_2022_body_0145','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0145','doc_ocs_342_2022',paragraphs([145])).
contract_provenance_page('c342_2022_body_0145','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',146,'15.cap.I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_342_2022',146,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c342_2022_body_0146','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0146','doc_ocs_342_2022',paragraphs([146])).
contract_provenance_page('c342_2022_body_0146','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',147,'15.cap.II','II. designar, como Gestor do Contrato, Marcelo Pinto do Nascimento, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_342_2022',147,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – II','II. designar, como Gestor do Contrato, Marcelo Pinto do Nascimento, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c342_2022_body_0147','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0147','doc_ocs_342_2022',paragraphs([147])).
contract_provenance_page('c342_2022_body_0147','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',148,'15.cap.III','III. Na ausência do gestor do contrato, Marcelo Pinto do Nascimento, um dos três nomes a seguir será designado como seu substituto e informado ao Preposto: Fabrício dos Anjos Silva, Leonardo Ferreira Moura ou Otávio Frederico da Costa Roma Scheidegger, todos Analistas de Sistemas lotados na ATI/DESET/GPRO;').
contract_source_location('doc_ocs_342_2022',148,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – III','III. Na ausência do gestor do contrato, Marcelo Pinto do Nascimento, um dos três nomes a seguir será designado como seu substituto e informado ao Preposto: Fabrício dos Anjos Silva, Leonardo Ferreira Moura ou Otávio Frederico da Costa Roma Scheidegger, todos Analistas de Sistemas lotados na ATI/DESET/GPRO;').
clause_of('c342_2022_body_0148','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0148','doc_ocs_342_2022',paragraphs([148])).
contract_provenance_page('c342_2022_body_0148','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',149,'15.cap.IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_342_2022',149,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c342_2022_body_0149','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0149','doc_ocs_342_2022',paragraphs([149])).
contract_provenance_page('c342_2022_body_0149','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',150,'15.cap.V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_342_2022',150,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c342_2022_body_0150','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0150','doc_ocs_342_2022',paragraphs([150])).
contract_provenance_page('c342_2022_body_0150','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',151,'15.cap.VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_342_2022',151,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c342_2022_body_0151','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0151','doc_ocs_342_2022',paragraphs([151])).
contract_provenance_page('c342_2022_body_0151','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',152,'15.cap.VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_342_2022',152,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c342_2022_body_0152','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0152','doc_ocs_342_2022',paragraphs([152])).
contract_provenance_page('c342_2022_body_0152','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',153,'15.cap.VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_342_2022',153,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c342_2022_body_0153','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0153','doc_ocs_342_2022',paragraphs([153])).
contract_provenance_page('c342_2022_body_0153','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',154,'15.cap.IX','IX. comunicar ao CONTRATADO, por escrito: Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',154,[16]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IX','IX. comunicar ao CONTRATADO, por escrito: Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0154','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0154','doc_ocs_342_2022',paragraphs([154])).
contract_provenance_page('c342_2022_body_0154','doc_ocs_342_2022',pages([16])).
contract_source_unit('doc_ocs_342_2022',155,'15.cap.a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_342_2022',155,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c342_2022_body_0155','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0155','doc_ocs_342_2022',paragraphs([155])).
contract_provenance_page('c342_2022_body_0155','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',156,'15.cap.b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_342_2022',156,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c342_2022_body_0156','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0156','doc_ocs_342_2022',paragraphs([156])).
contract_provenance_page('c342_2022_body_0156','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',157,'15.cap.c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_342_2022',157,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c342_2022_body_0157','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0157','doc_ocs_342_2022',paragraphs([157])).
contract_provenance_page('c342_2022_body_0157','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',158,'16.cap','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_342_2022',158,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0158','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c342_2022_body_0158','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0158','doc_ocs_342_2022',paragraphs([158])).
contract_provenance_page('c342_2022_body_0158','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',159,'16.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_342_2022',159,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c342_2022_body_0159','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0159','doc_ocs_342_2022',paragraphs([159])).
contract_provenance_page('c342_2022_body_0159','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',160,'16.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_342_2022',160,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0160','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c342_2022_body_0160','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0160','doc_ocs_342_2022',paragraphs([160])).
contract_provenance_page('c342_2022_body_0160','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',161,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_342_2022',161,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0161','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c342_2022_body_0161','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0161','doc_ocs_342_2022',paragraphs([161])).
contract_provenance_page('c342_2022_body_0161','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',162,'17.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_342_2022',162,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0162','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c342_2022_body_0162','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0162','doc_ocs_342_2022',paragraphs([162])).
contract_provenance_page('c342_2022_body_0162','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',163,'17.Parágrafo Primeiro.I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',163,[17]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0163','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0163','doc_ocs_342_2022',paragraphs([163])).
contract_provenance_page('c342_2022_body_0163','doc_ocs_342_2022',pages([17])).
contract_source_unit('doc_ocs_342_2022',164,'17.Parágrafo Primeiro.II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_342_2022',164,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c342_2022_body_0164','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0164','doc_ocs_342_2022',paragraphs([164])).
contract_provenance_page('c342_2022_body_0164','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',165,'17.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_342_2022',165,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c342_2022_body_0165','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0165','doc_ocs_342_2022',paragraphs([165])).
contract_provenance_page('c342_2022_body_0165','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',166,'17.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_342_2022',166,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c342_2022_body_0166','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0166','doc_ocs_342_2022',paragraphs([166])).
contract_provenance_page('c342_2022_body_0166','doc_ocs_342_2022',pages([18])).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0021','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c342_2022_norm_0021','contrato_ocs_342_2022').
contract_provenance('c342_2022_norm_0021','doc_ocs_342_2022',paragraphs([166])).
contract_provenance_page('c342_2022_norm_0021','doc_ocs_342_2022',pages([18])).
document_unit_parent('c342_2022_norm_0021','c342_2022_body_0166').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c342_2022_norm_0021','duty_to_omit','c342_2022_provider','subcontract_contract_execution','none','general').
contract_action_target('c342_2022_norm_0021','subcontract_contract_execution','contracted_scope').
instance_of('c342_2022_lm_0021','duty_to_omit').
instance_of('c342_2022_lm_0021','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0021','c342_2022_norm_0021').
legal_moment_bearer('c342_2022_lm_0021','c342_2022_provider').
legal_moment_action('c342_2022_lm_0021','subcontract_contract_execution').
legal_moment_condition('c342_2022_lm_0021','none').
legal_moment_part_of_agreement('c342_2022_lm_0021','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0021','duty_to_omit','c342_2022_provider','subcontract_contract_execution').
contract_source_unit('doc_ocs_342_2022',167,'18.cap','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_342_2022',167,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c342_2022_body_0167','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0167','doc_ocs_342_2022',paragraphs([167])).
contract_provenance_page('c342_2022_body_0167','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',168,'18.cap.I','I. advertência;').
contract_source_location('doc_ocs_342_2022',168,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – I','I. advertência;').
clause_of('c342_2022_body_0168','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0168','doc_ocs_342_2022',paragraphs([168])).
contract_provenance_page('c342_2022_body_0168','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',169,'18.cap.II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_342_2022',169,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c342_2022_body_0169','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0169','doc_ocs_342_2022',paragraphs([169])).
contract_provenance_page('c342_2022_body_0169','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',170,'18.cap.III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_342_2022',170,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c342_2022_body_0170','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0170','doc_ocs_342_2022',paragraphs([170])).
contract_provenance_page('c342_2022_body_0170','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',171,'18.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_342_2022',171,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c342_2022_body_0171','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0171','doc_ocs_342_2022',paragraphs([171])).
contract_provenance_page('c342_2022_body_0171','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',172,'18.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_342_2022',172,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c342_2022_body_0172','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0172','doc_ocs_342_2022',paragraphs([172])).
contract_provenance_page('c342_2022_body_0172','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',173,'18.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_342_2022',173,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c342_2022_body_0173','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0173','doc_ocs_342_2022',paragraphs([173])).
contract_provenance_page('c342_2022_body_0173','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',174,'18.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_342_2022',174,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c342_2022_body_0174','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0174','doc_ocs_342_2022',paragraphs([174])).
contract_provenance_page('c342_2022_body_0174','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',175,'18.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',175,[18]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0175','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0175','doc_ocs_342_2022',paragraphs([175])).
contract_provenance_page('c342_2022_body_0175','doc_ocs_342_2022',pages([18])).
contract_source_unit('doc_ocs_342_2022',176,'18.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_342_2022',176,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c342_2022_body_0176','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0176','doc_ocs_342_2022',paragraphs([176])).
contract_provenance_page('c342_2022_body_0176','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',177,'18.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_342_2022',177,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c342_2022_body_0177','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0177','doc_ocs_342_2022',paragraphs([177])).
contract_provenance_page('c342_2022_body_0177','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',178,'18.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_342_2022',178,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c342_2022_body_0178','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0178','doc_ocs_342_2022',paragraphs([178])).
contract_provenance_page('c342_2022_body_0178','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',179,'18.Parágrafo Oitavo.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_342_2022',179,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c342_2022_body_0179','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0179','doc_ocs_342_2022',paragraphs([179])).
contract_provenance_page('c342_2022_body_0179','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',180,'18.Parágrafo Oitavo.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_342_2022',180,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c342_2022_body_0180','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0180','doc_ocs_342_2022',paragraphs([180])).
contract_provenance_page('c342_2022_body_0180','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',181,'18.Parágrafo Oitavo.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_342_2022',181,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c342_2022_body_0181','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0181','doc_ocs_342_2022',paragraphs([181])).
contract_provenance_page('c342_2022_body_0181','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',182,'19.cap','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_342_2022',182,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0182','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c342_2022_body_0182','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0182','doc_ocs_342_2022',paragraphs([182])).
contract_provenance_page('c342_2022_body_0182','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',183,'19.cap.I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_342_2022',183,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0183','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c342_2022_body_0183','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0183','doc_ocs_342_2022',paragraphs([183])).
contract_provenance_page('c342_2022_body_0183','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',184,'19.cap.II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_342_2022',184,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c342_2022_body_0184','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0184','doc_ocs_342_2022',paragraphs([184])).
contract_provenance_page('c342_2022_body_0184','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',185,'19.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_342_2022',185,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c342_2022_body_0185','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0185','doc_ocs_342_2022',paragraphs([185])).
contract_provenance_page('c342_2022_body_0185','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',186,'19.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_342_2022',186,[19]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c342_2022_body_0186','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0186','doc_ocs_342_2022',paragraphs([186])).
contract_provenance_page('c342_2022_body_0186','doc_ocs_342_2022',pages([19])).
contract_source_unit('doc_ocs_342_2022',187,'19.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_342_2022',187,[19,20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c342_2022_body_0187','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0187','doc_ocs_342_2022',paragraphs([187])).
contract_provenance_page('c342_2022_body_0187','doc_ocs_342_2022',pages([19,20])).
contract_source_unit('doc_ocs_342_2022',188,'20.cap','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_342_2022',188,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c342_2022_body_0188','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0188','doc_ocs_342_2022',paragraphs([188])).
contract_provenance_page('c342_2022_body_0188','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',189,'20.cap.I','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_342_2022',189,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c342_2022_body_0189','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0189','doc_ocs_342_2022',paragraphs([189])).
contract_provenance_page('c342_2022_body_0189','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',190,'20.cap.II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_342_2022',190,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c342_2022_body_0190','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0190','doc_ocs_342_2022',paragraphs([190])).
contract_provenance_page('c342_2022_body_0190','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',191,'20.cap.III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_342_2022',191,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c342_2022_body_0191','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0191','doc_ocs_342_2022',paragraphs([191])).
contract_provenance_page('c342_2022_body_0191','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',192,'20.cap.IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_342_2022',192,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c342_2022_body_0192','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0192','doc_ocs_342_2022',paragraphs([192])).
contract_provenance_page('c342_2022_body_0192','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',193,'20.cap.V','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_342_2022',193,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – V','V. quando for decretada a falência do CONTRATADO;').
clause_of('c342_2022_body_0193','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0193','doc_ocs_342_2022',paragraphs([193])).
contract_provenance_page('c342_2022_body_0193','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',194,'20.cap.VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_342_2022',194,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c342_2022_body_0194','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0194','doc_ocs_342_2022',paragraphs([194])).
contract_provenance_page('c342_2022_body_0194','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',195,'20.cap.VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_342_2022',195,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c342_2022_body_0195','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0195','doc_ocs_342_2022',paragraphs([195])).
contract_provenance_page('c342_2022_body_0195','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',196,'20.cap.VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_342_2022',196,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c342_2022_body_0196','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0196','doc_ocs_342_2022',paragraphs([196])).
contract_provenance_page('c342_2022_body_0196','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',197,'20.cap.IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_342_2022',197,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c342_2022_body_0197','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0197','doc_ocs_342_2022',paragraphs([197])).
contract_provenance_page('c342_2022_body_0197','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',198,'20.cap.X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_342_2022',198,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c342_2022_body_0198','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0198','doc_ocs_342_2022',paragraphs([198])).
contract_provenance_page('c342_2022_body_0198','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',199,'20.cap.XI','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_342_2022',199,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XI','XI. em razão da dissolução do CONTRATADO;').
clause_of('c342_2022_body_0199','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0199','doc_ocs_342_2022',paragraphs([199])).
contract_provenance_page('c342_2022_body_0199','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',200,'20.cap.XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_342_2022',200,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c342_2022_body_0200','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0200','doc_ocs_342_2022',paragraphs([200])).
contract_provenance_page('c342_2022_body_0200','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',201,'20.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_342_2022',201,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c342_2022_body_0201','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0201','doc_ocs_342_2022',paragraphs([201])).
contract_provenance_page('c342_2022_body_0201','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',202,'20.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',202,[20]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0202','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0202','doc_ocs_342_2022',paragraphs([202])).
contract_provenance_page('c342_2022_body_0202','doc_ocs_342_2022',pages([20])).
contract_source_unit('doc_ocs_342_2022',203,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_342_2022',203,[21]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0203','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c342_2022_body_0203','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0203','doc_ocs_342_2022',paragraphs([203])).
contract_provenance_page('c342_2022_body_0203','doc_ocs_342_2022',pages([21])).
contract_source_unit('doc_ocs_342_2022',204,'21.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade').
contract_source_location('doc_ocs_342_2022',204,[21]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0204','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade').
clause_of('c342_2022_body_0204','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0204','doc_ocs_342_2022',paragraphs([204])).
contract_provenance_page('c342_2022_body_0204','doc_ocs_342_2022',pages([21])).
contract_source_unit('doc_ocs_342_2022',205,'21.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_342_2022',205,[21]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c342_2022_body_0205','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0205','doc_ocs_342_2022',paragraphs([205])).
contract_provenance_page('c342_2022_body_0205','doc_ocs_342_2022',pages([21])).
contract_source_unit('doc_ocs_342_2022',206,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. Rio de Janeiro, 11 de janeiro de 2023. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: _______________________________ _______________________________ Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_342_2022',206,[21]).
contract_clause('contrato_ocs_342_2022','c342_2022_body_0206','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. Rio de Janeiro, 11 de janeiro de 2023. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: _______________________________ _______________________________ Contrato OCS nº 342/2022 Contratante: BNDES Contratado: VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c342_2022_body_0206','contrato_ocs_342_2022').
contract_provenance('c342_2022_body_0206','doc_ocs_342_2022',paragraphs([206])).
contract_provenance_page('c342_2022_body_0206','doc_ocs_342_2022',pages([21])).
et_document_link('et_ocs_342_2022','contrato_ocs_342_2022','c342_2022_body_0002').
et_source_paragraph('et_ocs_342_2022',1,'ANEXO I – TERMO DE REFERÊNCIA ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_342_2022',1,'preamble').
et_source_location('et_ocs_342_2022',1,pages([22,23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0001','Anexo I – título','ANEXO I – TERMO DE REFERÊNCIA ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c342_2022_et_0001','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0001','et_ocs_342_2022',paragraphs([1])).
et_provenance_page('c342_2022_et_0001','et_ocs_342_2022',pages([22,23])).
et_specification('et_ocs_342_2022',1,'spectrum_protect_subscription_and_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA ANEXO I – TERMO DE REFERÊNCIA').
et_source_paragraph('et_ocs_342_2022',2,'1. OBJETO').
et_source_item('et_ocs_342_2022',2,'1').
et_source_location('et_ocs_342_2022',2,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c342_2022_et_0002','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0002','et_ocs_342_2022',paragraphs([2])).
et_provenance_page('c342_2022_et_0002','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',2,'spectrum_protect_subscription_and_support','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_342_2022',3,'1.1. Contratação do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, destinada à proteção de dados.').
et_source_item('et_ocs_342_2022',3,'1.1').
et_source_location('et_ocs_342_2022',3,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0003','Anexo I – item 1.1','1.1. Contratação do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, destinada à proteção de dados.').
clause_of('c342_2022_et_0003','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0003','et_ocs_342_2022',paragraphs([3])).
et_provenance_page('c342_2022_et_0003','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',3,'spectrum_protect_subscription_and_support','documented_item','1.1. Contratação do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, destinada à proteção de dados.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0022','Anexo I – item 1.1','1.1. Contratação do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect, destinada à proteção de dados.').
clause_of('c342_2022_norm_0022','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0022','et_ocs_342_2022',paragraphs([3])).
et_provenance_page('c342_2022_norm_0022','et_ocs_342_2022',pages([23])).
document_unit_parent('c342_2022_norm_0022','c342_2022_et_0003').
et_legal_relation('c342_2022_norm_0022','duty_to_act','c342_2022_provider','provide_technical_support','none','general').
et_action_target('c342_2022_norm_0022','provide_technical_support','customer_systems').
et_clause_scope('c342_2022_norm_0022','general').
instance_of('c342_2022_lm_0022','duty_to_act').
instance_of('c342_2022_lm_0022','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0022','c342_2022_norm_0022').
legal_moment_bearer('c342_2022_lm_0022','c342_2022_provider').
legal_moment_action('c342_2022_lm_0022','provide_technical_support').
legal_moment_condition('c342_2022_lm_0022','none').
legal_moment_part_of_agreement('c342_2022_lm_0022','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0022','duty_to_act','c342_2022_provider','provide_technical_support').
et_source_paragraph('et_ocs_342_2022',4,'2. CONSIDERAÇÕES GERAIS').
et_source_item('et_ocs_342_2022',4,'2').
et_source_location('et_ocs_342_2022',4,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0004','Anexo I – item 2','2. CONSIDERAÇÕES GERAIS').
clause_of('c342_2022_et_0004','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0004','et_ocs_342_2022',paragraphs([4])).
et_provenance_page('c342_2022_et_0004','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',4,'spectrum_protect_subscription_and_support','documented_item','2. CONSIDERAÇÕES GERAIS').
et_source_paragraph('et_ocs_342_2022',5,'2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
et_source_item('et_ocs_342_2022',5,'2.1').
et_source_location('et_ocs_342_2022',5,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0005','Anexo I – item 2.1','2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
clause_of('c342_2022_et_0005','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0005','et_ocs_342_2022',paragraphs([5])).
et_provenance_page('c342_2022_et_0005','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',5,'spectrum_protect_subscription_and_support','documented_item','2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0023','Anexo I – item 2.1','2.1. As especificações descritas ao longo deste Anexo representam os requisitos essenciais exigidos pelo BNDES, cabendo à Contratada o fornecimento de todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus adicionais para o BNDES, recursos adicionais e até mesmo superiores, desde que não haja prejuízo de nenhuma das funcionalidades especificadas e mediante prévia autorização do BNDES.').
clause_of('c342_2022_norm_0023','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0023','et_ocs_342_2022',paragraphs([5])).
et_provenance_page('c342_2022_norm_0023','et_ocs_342_2022',pages([23])).
document_unit_parent('c342_2022_norm_0023','c342_2022_et_0005').
action_type('supply_resources_to_meet_contract_specifications').
action_label('supply_resources_to_meet_contract_specifications','supply resources to meet contract specifications').
et_legal_relation('c342_2022_norm_0023','duty_to_act','c342_2022_provider','supply_resources_to_meet_contract_specifications','none','general').
et_action_target('c342_2022_norm_0023','supply_resources_to_meet_contract_specifications','contracted_scope').
et_clause_scope('c342_2022_norm_0023','general').
instance_of('c342_2022_lm_0023','duty_to_act').
instance_of('c342_2022_lm_0023','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0023','c342_2022_norm_0023').
legal_moment_bearer('c342_2022_lm_0023','c342_2022_provider').
legal_moment_action('c342_2022_lm_0023','supply_resources_to_meet_contract_specifications').
legal_moment_condition('c342_2022_lm_0023','none').
legal_moment_part_of_agreement('c342_2022_lm_0023','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0023','duty_to_act','c342_2022_provider','supply_resources_to_meet_contract_specifications').
et_source_paragraph('et_ocs_342_2022',6,'2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
et_source_item('et_ocs_342_2022',6,'2.2').
et_source_location('et_ocs_342_2022',6,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0006','Anexo I – item 2.2','2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
clause_of('c342_2022_et_0006','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0006','et_ocs_342_2022',paragraphs([6])).
et_provenance_page('c342_2022_et_0006','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',6,'spectrum_protect_subscription_and_support','documented_item','2.2. Deverão estar inclusos no valor total do contrato e nos pagamentos feitos pelo BNDES à Contratada, todos os tributos, contribuições fiscais e parafiscais, previdenciárias e encargos trabalhistas, bem como quaisquer outras despesas necessárias à adequada execução do contrato.').
et_source_paragraph('et_ocs_342_2022',7,'2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
et_source_item('et_ocs_342_2022',7,'2.3').
et_source_location('et_ocs_342_2022',7,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0007','Anexo I – item 2.3','2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
clause_of('c342_2022_et_0007','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0007','et_ocs_342_2022',paragraphs([7])).
et_provenance_page('c342_2022_et_0007','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',7,'spectrum_protect_subscription_and_support','documented_item','2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0024','Anexo I – item 2.3','2.3. Todos os custos de mão de obra, tributos e serviços necessários para execução do contrato serão de responsabilidade da Contratada.').
clause_of('c342_2022_norm_0024','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0024','et_ocs_342_2022',paragraphs([7])).
et_provenance_page('c342_2022_norm_0024','et_ocs_342_2022',pages([23])).
document_unit_parent('c342_2022_norm_0024','c342_2022_et_0007').
action_type('bear_labor_tax_and_service_costs').
action_label('bear_labor_tax_and_service_costs','bear labor tax and service costs').
et_legal_relation('c342_2022_norm_0024','duty_to_act','c342_2022_provider','bear_labor_tax_and_service_costs','none','general').
et_action_target('c342_2022_norm_0024','bear_labor_tax_and_service_costs','contracted_scope').
et_clause_scope('c342_2022_norm_0024','general').
instance_of('c342_2022_lm_0024','duty_to_act').
instance_of('c342_2022_lm_0024','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0024','c342_2022_norm_0024').
legal_moment_bearer('c342_2022_lm_0024','c342_2022_provider').
legal_moment_action('c342_2022_lm_0024','bear_labor_tax_and_service_costs').
legal_moment_condition('c342_2022_lm_0024','none').
legal_moment_part_of_agreement('c342_2022_lm_0024','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0024','duty_to_act','c342_2022_provider','bear_labor_tax_and_service_costs').
et_source_paragraph('et_ocs_342_2022',8,'2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato.').
et_source_item('et_ocs_342_2022',8,'2.4').
et_source_location('et_ocs_342_2022',8,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0008','Anexo I – item 2.4','2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato.').
clause_of('c342_2022_et_0008','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0008','et_ocs_342_2022',paragraphs([8])).
et_provenance_page('c342_2022_et_0008','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',8,'spectrum_protect_subscription_and_support','documented_item','2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0025','Anexo I – item 2.4','2.4. A Contratada deverá disponibilizar todas as informações necessárias para que o corpo técnico do BNDES possa fazer o acompanhamento do contrato.').
clause_of('c342_2022_norm_0025','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0025','et_ocs_342_2022',paragraphs([8])).
et_provenance_page('c342_2022_norm_0025','et_ocs_342_2022',pages([23])).
document_unit_parent('c342_2022_norm_0025','c342_2022_et_0008').
action_type('provide_information_for_contract_monitoring').
action_label('provide_information_for_contract_monitoring','provide information for contract monitoring').
et_legal_relation('c342_2022_norm_0025','duty_to_act','c342_2022_provider','provide_information_for_contract_monitoring','none','general').
et_action_target('c342_2022_norm_0025','provide_information_for_contract_monitoring','contract_execution').
et_clause_scope('c342_2022_norm_0025','general').
instance_of('c342_2022_lm_0025','duty_to_act').
instance_of('c342_2022_lm_0025','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0025','c342_2022_norm_0025').
legal_moment_bearer('c342_2022_lm_0025','c342_2022_provider').
legal_moment_action('c342_2022_lm_0025','provide_information_for_contract_monitoring').
legal_moment_condition('c342_2022_lm_0025','none').
legal_moment_part_of_agreement('c342_2022_lm_0025','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0025','duty_to_act','c342_2022_provider','provide_information_for_contract_monitoring').
et_source_paragraph('et_ocs_342_2022',9,'2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
et_source_item('et_ocs_342_2022',9,'2.5').
et_source_location('et_ocs_342_2022',9,pages([23])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0009','Anexo I – item 2.5','2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
clause_of('c342_2022_et_0009','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0009','et_ocs_342_2022',paragraphs([9])).
et_provenance_page('c342_2022_et_0009','et_ocs_342_2022',pages([23])).
et_specification('et_ocs_342_2022',9,'spectrum_protect_subscription_and_support','documented_item','2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0026','Anexo I – item 2.5','2.5. O BNDES, a qualquer momento, poderá realizar diligências complementares para a comprovação dos recursos fornecidos pela Contratada.').
clause_of('c342_2022_norm_0026','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0026','et_ocs_342_2022',paragraphs([9])).
et_provenance_page('c342_2022_norm_0026','et_ocs_342_2022',pages([23])).
document_unit_parent('c342_2022_norm_0026','c342_2022_et_0009').
action_type('perform_complementary_verification').
action_label('perform_complementary_verification','perform complementary verification').
et_legal_relation('c342_2022_norm_0026','permission_to_act','c342_2022_customer','perform_complementary_verification','none','general').
et_action_target('c342_2022_norm_0026','perform_complementary_verification','contracted_scope').
et_clause_scope('c342_2022_norm_0026','general').
instance_of('c342_2022_lm_0026','permission_to_act').
instance_of('c342_2022_lm_0026','sc_entitlement').
legal_moment_source('c342_2022_lm_0026','c342_2022_norm_0026').
legal_moment_bearer('c342_2022_lm_0026','c342_2022_customer').
legal_moment_action('c342_2022_lm_0026','perform_complementary_verification').
legal_moment_condition('c342_2022_lm_0026','none').
legal_moment_part_of_agreement('c342_2022_lm_0026','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0026','permission_to_act','c342_2022_customer','perform_complementary_verification').
et_source_paragraph('et_ocs_342_2022',10,'2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES e fazer a priorização do atendimento junto ao fabricante. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
et_source_item('et_ocs_342_2022',10,'2.6').
et_source_location('et_ocs_342_2022',10,pages([23,24])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0010','Anexo I – item 2.6','2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES e fazer a priorização do atendimento junto ao fabricante. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c342_2022_et_0010','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0010','et_ocs_342_2022',paragraphs([10])).
et_provenance_page('c342_2022_et_0010','et_ocs_342_2022',pages([23,24])).
et_specification('et_ocs_342_2022',10,'spectrum_protect_subscription_and_support','documented_item','2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES e fazer a priorização do atendimento junto ao fabricante. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0027','Anexo I – item 2.6','2.6. A Contratada deverá designar um preposto perante o BNDES, para o tratamento de assuntos relativos à execução dos serviços contratados. Este profissional também será o responsável por acompanhar as solicitações de assistência técnica abertas pelo BNDES e fazer a priorização do atendimento junto ao fabricante. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c342_2022_norm_0027','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0027','et_ocs_342_2022',paragraphs([10])).
et_provenance_page('c342_2022_norm_0027','et_ocs_342_2022',pages([23,24])).
document_unit_parent('c342_2022_norm_0027','c342_2022_et_0010').
action_type('appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer').
action_label('appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer','appoint representative to manage support requests and prioritize with manufacturer').
et_legal_relation('c342_2022_norm_0027','duty_to_act','c342_2022_provider','appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer','none','general').
et_action_target('c342_2022_norm_0027','appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer','contracted_technical_support').
et_clause_scope('c342_2022_norm_0027','general').
instance_of('c342_2022_lm_0027','duty_to_act').
instance_of('c342_2022_lm_0027','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0027','c342_2022_norm_0027').
legal_moment_bearer('c342_2022_lm_0027','c342_2022_provider').
legal_moment_action('c342_2022_lm_0027','appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer').
legal_moment_condition('c342_2022_lm_0027','none').
legal_moment_part_of_agreement('c342_2022_lm_0027','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0027','duty_to_act','c342_2022_provider','appoint_representative_to_manage_support_requests_and_prioritize_with_manufacturer').
et_source_paragraph('et_ocs_342_2022',11,'2.7. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
et_source_item('et_ocs_342_2022',11,'2.7').
et_source_location('et_ocs_342_2022',11,pages([24])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0011','Anexo I – item 2.7','2.7. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
clause_of('c342_2022_et_0011','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0011','et_ocs_342_2022',paragraphs([11])).
et_provenance_page('c342_2022_et_0011','et_ocs_342_2022',pages([24])).
et_specification('et_ocs_342_2022',11,'spectrum_protect_subscription_and_support','documented_item','2.7. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0028','Anexo I – item 2.7','2.7. O BNDES poderá solicitar reuniões mensais com o preposto, de forma presencial ou remota, em comum acordo, com a finalidade de tratar questões referentes ao Contrato.').
clause_of('c342_2022_norm_0028','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0028','et_ocs_342_2022',paragraphs([11])).
et_provenance_page('c342_2022_norm_0028','et_ocs_342_2022',pages([24])).
document_unit_parent('c342_2022_norm_0028','c342_2022_et_0011').
action_type('request_monthly_meeting_with_representative').
action_label('request_monthly_meeting_with_representative','request monthly meeting with representative').
et_legal_relation('c342_2022_norm_0028','permission_to_act','c342_2022_customer','request_monthly_meeting_with_representative','by_mutual_agreement','general').
et_action_target('c342_2022_norm_0028','request_monthly_meeting_with_representative','contract_management').
et_clause_scope('c342_2022_norm_0028','general').
instance_of('c342_2022_lm_0028','permission_to_act').
instance_of('c342_2022_lm_0028','sc_entitlement').
legal_moment_source('c342_2022_lm_0028','c342_2022_norm_0028').
legal_moment_bearer('c342_2022_lm_0028','c342_2022_customer').
legal_moment_action('c342_2022_lm_0028','request_monthly_meeting_with_representative').
legal_moment_condition('c342_2022_lm_0028','by_mutual_agreement').
legal_moment_part_of_agreement('c342_2022_lm_0028','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',12,'3. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_342_2022',12,'3').
et_source_location('et_ocs_342_2022',12,pages([24])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0012','Anexo I – item 3','3. DESCRIÇÃO DO OBJETO').
clause_of('c342_2022_et_0012','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0012','et_ocs_342_2022',paragraphs([12])).
et_provenance_page('c342_2022_et_0012','et_ocs_342_2022',pages([24])).
et_specification('et_ocs_342_2022',12,'spectrum_protect_subscription_and_support','documented_item','3. DESCRIÇÃO DO OBJETO').
et_source_paragraph('et_ocs_342_2022',13,'3.1. Quantidade:').
et_source_item('et_ocs_342_2022',13,'3.1').
et_source_location('et_ocs_342_2022',13,pages([24])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0013','Anexo I – item 3.1','3.1. Quantidade:').
clause_of('c342_2022_et_0013','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0013','et_ocs_342_2022',paragraphs([13])).
et_provenance_page('c342_2022_et_0013','et_ocs_342_2022',pages([24])).
et_specification('et_ocs_342_2022',13,'spectrum_protect_subscription_and_support','documented_item','3.1. Quantidade:').
et_source_paragraph('et_ocs_342_2022',14,'3.1.1. O BNDES possui licenças perpétuas na modalidade de PVUs (Processor Value Unit), nas quantidades, apresentadas no quadro abaixo, por módulos. Quantidade de pacotes de 10 Módulo PVU’s IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) – Spectrum 11220 Protect EE IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) – Spectrum 4024 Protect for DB IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) – 1320 Spectrum Protect for ERP 294 (Ano1) IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail 238 (Ano 2) IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) – Spectrum 7908 Protect for VE').
et_source_item('et_ocs_342_2022',14,'3.1.1').
et_source_location('et_ocs_342_2022',14,pages([24])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0014','Anexo I – item 3.1.1','3.1.1. O BNDES possui licenças perpétuas na modalidade de PVUs (Processor Value Unit), nas quantidades, apresentadas no quadro abaixo, por módulos. Quantidade de pacotes de 10 Módulo PVU’s IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) – Spectrum 11220 Protect EE IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) – Spectrum 4024 Protect for DB IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) – 1320 Spectrum Protect for ERP 294 (Ano1) IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail 238 (Ano 2) IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) – Spectrum 7908 Protect for VE').
clause_of('c342_2022_et_0014','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0014','et_ocs_342_2022',paragraphs([14])).
et_provenance_page('c342_2022_et_0014','et_ocs_342_2022',pages([24])).
et_specification('et_ocs_342_2022',14,'spectrum_protect_subscription_and_support','documented_item','3.1.1. O BNDES possui licenças perpétuas na modalidade de PVUs (Processor Value Unit), nas quantidades, apresentadas no quadro abaixo, por módulos. Quantidade de pacotes de 10 Módulo PVU’s IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) – Spectrum 11220 Protect EE IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) – Spectrum 4024 Protect for DB IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) – 1320 Spectrum Protect for ERP 294 (Ano1) IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail 238 (Ano 2) IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) – Spectrum 7908 Protect for VE').
et_source_paragraph('et_ocs_342_2022',15,'3.1.2. O serviço de atualização e suporte técnico deverá ser prestado para a totalidade das licenças do quadro do item 3.1.1. Vale ressaltar que em relação ao IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail, o serviço de atualização e suporte será prestado para 294 pacotes no período do 1º ao 12º mês; e para 238 pacotes no período do 13º ao 24º mês, cabendo aos licitantes precificarem anualmente, de acordo com o quantitativo de pacotes de cada ano, o valor do serviço para esta licença.').
et_source_item('et_ocs_342_2022',15,'3.1.2').
et_source_location('et_ocs_342_2022',15,pages([24,25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0015','Anexo I – item 3.1.2','3.1.2. O serviço de atualização e suporte técnico deverá ser prestado para a totalidade das licenças do quadro do item 3.1.1. Vale ressaltar que em relação ao IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail, o serviço de atualização e suporte será prestado para 294 pacotes no período do 1º ao 12º mês; e para 238 pacotes no período do 13º ao 24º mês, cabendo aos licitantes precificarem anualmente, de acordo com o quantitativo de pacotes de cada ano, o valor do serviço para esta licença.').
clause_of('c342_2022_et_0015','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0015','et_ocs_342_2022',paragraphs([15])).
et_provenance_page('c342_2022_et_0015','et_ocs_342_2022',pages([24,25])).
et_specification('et_ocs_342_2022',15,'spectrum_protect_subscription_and_support','documented_item','3.1.2. O serviço de atualização e suporte técnico deverá ser prestado para a totalidade das licenças do quadro do item 3.1.1. Vale ressaltar que em relação ao IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail, o serviço de atualização e suporte será prestado para 294 pacotes no período do 1º ao 12º mês; e para 238 pacotes no período do 13º ao 24º mês, cabendo aos licitantes precificarem anualmente, de acordo com o quantitativo de pacotes de cada ano, o valor do serviço para esta licença.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0029','Anexo I – item 3.1.2','3.1.2. O serviço de atualização e suporte técnico deverá ser prestado para a totalidade das licenças do quadro do item 3.1.1. Vale ressaltar que em relação ao IBM Spectrum Protect for Mail 10 Processor Value Units (PVUs) – Spectrum Protect for Mail, o serviço de atualização e suporte será prestado para 294 pacotes no período do 1º ao 12º mês; e para 238 pacotes no período do 13º ao 24º mês, cabendo aos licitantes precificarem anualmente, de acordo com o quantitativo de pacotes de cada ano, o valor do serviço para esta licença.').
clause_of('c342_2022_norm_0029','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0029','et_ocs_342_2022',paragraphs([15])).
et_provenance_page('c342_2022_norm_0029','et_ocs_342_2022',pages([24,25])).
document_unit_parent('c342_2022_norm_0029','c342_2022_et_0015').
action_type('provide_update_and_support_for_all_listed_licenses').
action_label('provide_update_and_support_for_all_listed_licenses','provide update and support for all listed licenses').
et_legal_relation('c342_2022_norm_0029','duty_to_act','c342_2022_provider','provide_update_and_support_for_all_listed_licenses','none','general').
et_action_target('c342_2022_norm_0029','provide_update_and_support_for_all_listed_licenses','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0029','general').
instance_of('c342_2022_lm_0029','duty_to_act').
instance_of('c342_2022_lm_0029','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0029','c342_2022_norm_0029').
legal_moment_bearer('c342_2022_lm_0029','c342_2022_provider').
legal_moment_action('c342_2022_lm_0029','provide_update_and_support_for_all_listed_licenses').
legal_moment_condition('c342_2022_lm_0029','none').
legal_moment_part_of_agreement('c342_2022_lm_0029','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0029','duty_to_act','c342_2022_provider','provide_update_and_support_for_all_listed_licenses').
et_source_paragraph('et_ocs_342_2022',16,'3.1.2.1. A prestação do serviço de suporte e atualização ocorrerá inicialmente por 24 meses, com possibilidade de renovações sucessivas até 60 meses.').
et_source_item('et_ocs_342_2022',16,'3.1.2.1').
et_source_location('et_ocs_342_2022',16,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0016','Anexo I – item 3.1.2.1','3.1.2.1. A prestação do serviço de suporte e atualização ocorrerá inicialmente por 24 meses, com possibilidade de renovações sucessivas até 60 meses.').
clause_of('c342_2022_et_0016','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0016','et_ocs_342_2022',paragraphs([16])).
et_provenance_page('c342_2022_et_0016','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',16,'spectrum_protect_subscription_and_support','documented_item','3.1.2.1. A prestação do serviço de suporte e atualização ocorrerá inicialmente por 24 meses, com possibilidade de renovações sucessivas até 60 meses.').
et_source_paragraph('et_ocs_342_2022',17,'3.1.3. As licenças do IBM Spectrum Protect podem estar sendo utilizadas pelo BNDES na modalidade de Full-Capacity, onde o hardware do servidor HOST onde as máquinas virtuais estão alocadas é utilizado para a contabilização de PVUs, ou na modalidade de Sub-Capacity, onde a soma do hardware virtual alocado para cada Máquina Virtual em funcionamento no HOST é utilizada para a contabilização de PVUs.').
et_source_item('et_ocs_342_2022',17,'3.1.3').
et_source_location('et_ocs_342_2022',17,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0017','Anexo I – item 3.1.3','3.1.3. As licenças do IBM Spectrum Protect podem estar sendo utilizadas pelo BNDES na modalidade de Full-Capacity, onde o hardware do servidor HOST onde as máquinas virtuais estão alocadas é utilizado para a contabilização de PVUs, ou na modalidade de Sub-Capacity, onde a soma do hardware virtual alocado para cada Máquina Virtual em funcionamento no HOST é utilizada para a contabilização de PVUs.').
clause_of('c342_2022_et_0017','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0017','et_ocs_342_2022',paragraphs([17])).
et_provenance_page('c342_2022_et_0017','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',17,'spectrum_protect_subscription_and_support','documented_item','3.1.3. As licenças do IBM Spectrum Protect podem estar sendo utilizadas pelo BNDES na modalidade de Full-Capacity, onde o hardware do servidor HOST onde as máquinas virtuais estão alocadas é utilizado para a contabilização de PVUs, ou na modalidade de Sub-Capacity, onde a soma do hardware virtual alocado para cada Máquina Virtual em funcionamento no HOST é utilizada para a contabilização de PVUs.').
et_source_paragraph('et_ocs_342_2022',18,'3.2. Serviço de atualização:').
et_source_item('et_ocs_342_2022',18,'3.2').
et_source_location('et_ocs_342_2022',18,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0018','Anexo I – item 3.2','3.2. Serviço de atualização:').
clause_of('c342_2022_et_0018','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0018','et_ocs_342_2022',paragraphs([18])).
et_provenance_page('c342_2022_et_0018','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',18,'spectrum_protect_subscription_and_support','documented_item','3.2. Serviço de atualização:').
et_source_paragraph('et_ocs_342_2022',19,'3.2.1. A Contratada deverá disponibilizar, durante toda a vigência do Contrato, acesso ao sítio web do fabricante com informações atualizadas sobre os seguintes assuntos:').
et_source_item('et_ocs_342_2022',19,'3.2.1').
et_source_location('et_ocs_342_2022',19,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0019','Anexo I – item 3.2.1','3.2.1. A Contratada deverá disponibilizar, durante toda a vigência do Contrato, acesso ao sítio web do fabricante com informações atualizadas sobre os seguintes assuntos:').
clause_of('c342_2022_et_0019','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0019','et_ocs_342_2022',paragraphs([19])).
et_provenance_page('c342_2022_et_0019','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',19,'spectrum_protect_subscription_and_support','documented_item','3.2.1. A Contratada deverá disponibilizar, durante toda a vigência do Contrato, acesso ao sítio web do fabricante com informações atualizadas sobre os seguintes assuntos:').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0030','Anexo I – item 3.2.1','3.2.1. A Contratada deverá disponibilizar, durante toda a vigência do Contrato, acesso ao sítio web do fabricante com informações atualizadas sobre os seguintes assuntos:').
clause_of('c342_2022_norm_0030','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0030','et_ocs_342_2022',paragraphs([19])).
et_provenance_page('c342_2022_norm_0030','et_ocs_342_2022',pages([25])).
document_unit_parent('c342_2022_norm_0030','c342_2022_et_0019').
action_type('make_manufacturer_information_site_available').
action_label('make_manufacturer_information_site_available','make manufacturer information site available').
et_legal_relation('c342_2022_norm_0030','duty_to_act','c342_2022_provider','make_manufacturer_information_site_available','none','general').
et_action_target('c342_2022_norm_0030','make_manufacturer_information_site_available','manufacturer_support_portal').
et_clause_scope('c342_2022_norm_0030','general').
instance_of('c342_2022_lm_0030','duty_to_act').
instance_of('c342_2022_lm_0030','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0030','c342_2022_norm_0030').
legal_moment_bearer('c342_2022_lm_0030','c342_2022_provider').
legal_moment_action('c342_2022_lm_0030','make_manufacturer_information_site_available').
legal_moment_condition('c342_2022_lm_0030','none').
legal_moment_part_of_agreement('c342_2022_lm_0030','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0030','duty_to_act','c342_2022_provider','make_manufacturer_information_site_available').
et_source_paragraph('et_ocs_342_2022',20,'3.2.1.1. Descobertas de erros (bugs) nos softwares licenciados, com informação de versões afetadas;').
et_source_item('et_ocs_342_2022',20,'3.2.1.1').
et_source_location('et_ocs_342_2022',20,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0020','Anexo I – item 3.2.1.1','3.2.1.1. Descobertas de erros (bugs) nos softwares licenciados, com informação de versões afetadas;').
clause_of('c342_2022_et_0020','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0020','et_ocs_342_2022',paragraphs([20])).
et_provenance_page('c342_2022_et_0020','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',20,'spectrum_protect_subscription_and_support','documented_item','3.2.1.1. Descobertas de erros (bugs) nos softwares licenciados, com informação de versões afetadas;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0031','Anexo I – item 3.2.1.1','3.2.1.1. Descobertas de erros (bugs) nos softwares licenciados, com informação de versões afetadas;').
clause_of('c342_2022_norm_0031','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0031','et_ocs_342_2022',paragraphs([20])).
et_provenance_page('c342_2022_norm_0031','et_ocs_342_2022',pages([25])).
document_unit_parent('c342_2022_norm_0031','c342_2022_et_0020').
action_type('provide_information_on_discovered_bugs').
action_label('provide_information_on_discovered_bugs','provide information on discovered bugs').
et_legal_relation('c342_2022_norm_0031','duty_to_act','c342_2022_provider','provide_information_on_discovered_bugs','none','general').
et_action_target('c342_2022_norm_0031','provide_information_on_discovered_bugs','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0031','general').
instance_of('c342_2022_lm_0031','duty_to_act').
instance_of('c342_2022_lm_0031','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0031','c342_2022_norm_0031').
legal_moment_bearer('c342_2022_lm_0031','c342_2022_provider').
legal_moment_action('c342_2022_lm_0031','provide_information_on_discovered_bugs').
legal_moment_condition('c342_2022_lm_0031','none').
legal_moment_part_of_agreement('c342_2022_lm_0031','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0031','duty_to_act','c342_2022_provider','provide_information_on_discovered_bugs').
et_source_paragraph('et_ocs_342_2022',21,'3.2.1.2. Lançamentos de correções (patches) dos produtos com disponibilidade de download das correções pelo BNDES sem ônus adicionais; e').
et_source_item('et_ocs_342_2022',21,'3.2.1.2').
et_source_location('et_ocs_342_2022',21,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0021','Anexo I – item 3.2.1.2','3.2.1.2. Lançamentos de correções (patches) dos produtos com disponibilidade de download das correções pelo BNDES sem ônus adicionais; e').
clause_of('c342_2022_et_0021','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0021','et_ocs_342_2022',paragraphs([21])).
et_provenance_page('c342_2022_et_0021','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',21,'spectrum_protect_subscription_and_support','documented_item','3.2.1.2. Lançamentos de correções (patches) dos produtos com disponibilidade de download das correções pelo BNDES sem ônus adicionais; e').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0032','Anexo I – item 3.2.1.2','3.2.1.2. Lançamentos de correções (patches) dos produtos com disponibilidade de download das correções pelo BNDES sem ônus adicionais; e').
clause_of('c342_2022_norm_0032','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0032','et_ocs_342_2022',paragraphs([21])).
et_provenance_page('c342_2022_norm_0032','et_ocs_342_2022',pages([25])).
document_unit_parent('c342_2022_norm_0032','c342_2022_et_0021').
action_type('make_product_patches_available_for_customer_download').
action_label('make_product_patches_available_for_customer_download','make product patches available for customer download').
et_legal_relation('c342_2022_norm_0032','duty_to_act','c342_2022_provider','make_product_patches_available_for_customer_download','none','general').
et_action_target('c342_2022_norm_0032','make_product_patches_available_for_customer_download','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0032','general').
instance_of('c342_2022_lm_0032','duty_to_act').
instance_of('c342_2022_lm_0032','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0032','c342_2022_norm_0032').
legal_moment_bearer('c342_2022_lm_0032','c342_2022_provider').
legal_moment_action('c342_2022_lm_0032','make_product_patches_available_for_customer_download').
legal_moment_condition('c342_2022_lm_0032','none').
legal_moment_part_of_agreement('c342_2022_lm_0032','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0032','duty_to_act','c342_2022_provider','make_product_patches_available_for_customer_download').
et_source_paragraph('et_ocs_342_2022',22,'3.2.1.3. Informações atualizadas sobre o lançamento de novas versões dos softwares licenciados, com disponibilidade de download dos pacotes de instalação pelo BNDES sem ônus adicionais.').
et_source_item('et_ocs_342_2022',22,'3.2.1.3').
et_source_location('et_ocs_342_2022',22,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0022','Anexo I – item 3.2.1.3','3.2.1.3. Informações atualizadas sobre o lançamento de novas versões dos softwares licenciados, com disponibilidade de download dos pacotes de instalação pelo BNDES sem ônus adicionais.').
clause_of('c342_2022_et_0022','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0022','et_ocs_342_2022',paragraphs([22])).
et_provenance_page('c342_2022_et_0022','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',22,'spectrum_protect_subscription_and_support','documented_item','3.2.1.3. Informações atualizadas sobre o lançamento de novas versões dos softwares licenciados, com disponibilidade de download dos pacotes de instalação pelo BNDES sem ônus adicionais.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0033','Anexo I – item 3.2.1.3','3.2.1.3. Informações atualizadas sobre o lançamento de novas versões dos softwares licenciados, com disponibilidade de download dos pacotes de instalação pelo BNDES sem ônus adicionais.').
clause_of('c342_2022_norm_0033','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0033','et_ocs_342_2022',paragraphs([22])).
et_provenance_page('c342_2022_norm_0033','et_ocs_342_2022',pages([25])).
document_unit_parent('c342_2022_norm_0033','c342_2022_et_0022').
action_type('make_new_versions_and_installation_packages_available_for_customer_download').
action_label('make_new_versions_and_installation_packages_available_for_customer_download','make new versions and installation packages available for customer download').
et_legal_relation('c342_2022_norm_0033','duty_to_act','c342_2022_provider','make_new_versions_and_installation_packages_available_for_customer_download','none','general').
et_action_target('c342_2022_norm_0033','make_new_versions_and_installation_packages_available_for_customer_download','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0033','general').
instance_of('c342_2022_lm_0033','duty_to_act').
instance_of('c342_2022_lm_0033','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0033','c342_2022_norm_0033').
legal_moment_bearer('c342_2022_lm_0033','c342_2022_provider').
legal_moment_action('c342_2022_lm_0033','make_new_versions_and_installation_packages_available_for_customer_download').
legal_moment_condition('c342_2022_lm_0033','none').
legal_moment_part_of_agreement('c342_2022_lm_0033','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0033','duty_to_act','c342_2022_provider','make_new_versions_and_installation_packages_available_for_customer_download').
et_source_paragraph('et_ocs_342_2022',23,'3.2.2. Caberá unicamente ao BNDES a decisão de atualizar a versão da solução, com intuito de corrigir falhas no software ou obter novas funcionalidades disponibilizadas pelo fabricante.').
et_source_item('et_ocs_342_2022',23,'3.2.2').
et_source_location('et_ocs_342_2022',23,pages([25])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0023','Anexo I – item 3.2.2','3.2.2. Caberá unicamente ao BNDES a decisão de atualizar a versão da solução, com intuito de corrigir falhas no software ou obter novas funcionalidades disponibilizadas pelo fabricante.').
clause_of('c342_2022_et_0023','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0023','et_ocs_342_2022',paragraphs([23])).
et_provenance_page('c342_2022_et_0023','et_ocs_342_2022',pages([25])).
et_specification('et_ocs_342_2022',23,'spectrum_protect_subscription_and_support','documented_item','3.2.2. Caberá unicamente ao BNDES a decisão de atualizar a versão da solução, com intuito de corrigir falhas no software ou obter novas funcionalidades disponibilizadas pelo fabricante.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0034','Anexo I – item 3.2.2','3.2.2. Caberá unicamente ao BNDES a decisão de atualizar a versão da solução, com intuito de corrigir falhas no software ou obter novas funcionalidades disponibilizadas pelo fabricante.').
clause_of('c342_2022_norm_0034','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0034','et_ocs_342_2022',paragraphs([23])).
et_provenance_page('c342_2022_norm_0034','et_ocs_342_2022',pages([25])).
document_unit_parent('c342_2022_norm_0034','c342_2022_et_0023').
action_type('decide_whether_to_update_solution').
action_label('decide_whether_to_update_solution','decide whether to update solution').
et_legal_relation('c342_2022_norm_0034','power','c342_2022_customer','decide_whether_to_update_solution','none','general').
et_action_target('c342_2022_norm_0034','decide_whether_to_update_solution','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0034','general').
instance_of('c342_2022_lm_0034','power').
instance_of('c342_2022_lm_0034','sc_entitlement').
legal_moment_source('c342_2022_lm_0034','c342_2022_norm_0034').
legal_moment_bearer('c342_2022_lm_0034','c342_2022_customer').
legal_moment_action('c342_2022_lm_0034','decide_whether_to_update_solution').
legal_moment_condition('c342_2022_lm_0034','none').
legal_moment_part_of_agreement('c342_2022_lm_0034','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0034','power','c342_2022_customer','decide_whether_to_update_solution').
et_source_paragraph('et_ocs_342_2022',24,'3.2.3. O BNDES terá o direito de uso perpétuo de todas as funcionalidades disponíveis nas versões disponibilizadas pelo fabricante até o término do Contrato, mesmo aquelas as quais tenha direito de instalação, mas que ainda não estejam instaladas na infraestrutura do BNDES quando do encerramento do Contrato.').
et_source_item('et_ocs_342_2022',24,'3.2.3').
et_source_location('et_ocs_342_2022',24,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0024','Anexo I – item 3.2.3','3.2.3. O BNDES terá o direito de uso perpétuo de todas as funcionalidades disponíveis nas versões disponibilizadas pelo fabricante até o término do Contrato, mesmo aquelas as quais tenha direito de instalação, mas que ainda não estejam instaladas na infraestrutura do BNDES quando do encerramento do Contrato.').
clause_of('c342_2022_et_0024','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0024','et_ocs_342_2022',paragraphs([24])).
et_provenance_page('c342_2022_et_0024','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',24,'spectrum_protect_subscription_and_support','documented_item','3.2.3. O BNDES terá o direito de uso perpétuo de todas as funcionalidades disponíveis nas versões disponibilizadas pelo fabricante até o término do Contrato, mesmo aquelas as quais tenha direito de instalação, mas que ainda não estejam instaladas na infraestrutura do BNDES quando do encerramento do Contrato.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0035','Anexo I – item 3.2.3','3.2.3. O BNDES terá o direito de uso perpétuo de todas as funcionalidades disponíveis nas versões disponibilizadas pelo fabricante até o término do Contrato, mesmo aquelas as quais tenha direito de instalação, mas que ainda não estejam instaladas na infraestrutura do BNDES quando do encerramento do Contrato.').
clause_of('c342_2022_norm_0035','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0035','et_ocs_342_2022',paragraphs([24])).
et_provenance_page('c342_2022_norm_0035','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0035','c342_2022_et_0024').
action_type('use_software_features_perpetually').
action_label('use_software_features_perpetually','use software features perpetually').
et_legal_relation('c342_2022_norm_0035','right_to_action','c342_2022_customer','use_software_features_perpetually','after_contract_end','general').
et_action_target('c342_2022_norm_0035','use_software_features_perpetually','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0035','general').
instance_of('c342_2022_lm_0035','right_to_action').
instance_of('c342_2022_lm_0035','sc_entitlement').
legal_moment_source('c342_2022_lm_0035','c342_2022_norm_0035').
legal_moment_bearer('c342_2022_lm_0035','c342_2022_customer').
legal_moment_action('c342_2022_lm_0035','use_software_features_perpetually').
legal_moment_condition('c342_2022_lm_0035','after_contract_end').
legal_moment_part_of_agreement('c342_2022_lm_0035','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',25,'3.3. Serviço de suporte técnico').
et_source_item('et_ocs_342_2022',25,'3.3').
et_source_location('et_ocs_342_2022',25,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0025','Anexo I – item 3.3','3.3. Serviço de suporte técnico').
clause_of('c342_2022_et_0025','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0025','et_ocs_342_2022',paragraphs([25])).
et_provenance_page('c342_2022_et_0025','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',25,'spectrum_protect_subscription_and_support','documented_item','3.3. Serviço de suporte técnico').
et_source_paragraph('et_ocs_342_2022',26,'3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato.').
et_source_item('et_ocs_342_2022',26,'3.3.1').
et_source_location('et_ocs_342_2022',26,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0026','Anexo I – item 3.3.1','3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato.').
clause_of('c342_2022_et_0026','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0026','et_ocs_342_2022',paragraphs([26])).
et_provenance_page('c342_2022_et_0026','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',26,'spectrum_protect_subscription_and_support','documented_item','3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0036','Anexo I – item 3.3.1','3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato.').
clause_of('c342_2022_norm_0036','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0036','et_ocs_342_2022',paragraphs([26])).
et_provenance_page('c342_2022_norm_0036','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0036','c342_2022_et_0026').
action_type('provide_support_via_official_manufacturer_channels').
action_label('provide_support_via_official_manufacturer_channels','provide support via official manufacturer channels').
et_legal_relation('c342_2022_norm_0036','permission_to_act','c342_2022_provider','provide_support_via_official_manufacturer_channels','none','general').
et_action_target('c342_2022_norm_0036','provide_support_via_official_manufacturer_channels','contracted_technical_support').
et_clause_scope('c342_2022_norm_0036','general').
instance_of('c342_2022_lm_0036','permission_to_act').
instance_of('c342_2022_lm_0036','hsp_entitlement').
legal_moment_source('c342_2022_lm_0036','c342_2022_norm_0036').
legal_moment_bearer('c342_2022_lm_0036','c342_2022_provider').
legal_moment_action('c342_2022_lm_0036','provide_support_via_official_manufacturer_channels').
legal_moment_condition('c342_2022_lm_0036','none').
legal_moment_part_of_agreement('c342_2022_lm_0036','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0036','permission_to_act','c342_2022_provider','provide_support_via_official_manufacturer_channels').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0037','Anexo I – item 3.3.1','3.3.1. É facultado que o serviço de suporte técnico seja prestado pela contratada através da utilização dos canais oficiais de suporte do fabricante do software. Neste caso será de responsabilidade da Contratada manter operacional a permissão de acesso aos canais oficiais de suporte do fabricante do software durante todo o período do contrato. Esta opção não exime a responsabilidade da Contratada pelo cumprimento de todas as cláusulas do Contrato.').
clause_of('c342_2022_norm_0037','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0037','et_ocs_342_2022',paragraphs([26])).
et_provenance_page('c342_2022_norm_0037','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0037','c342_2022_et_0026').
action_type('maintain_access_to_manufacturer_support_channels').
action_label('maintain_access_to_manufacturer_support_channels','maintain access to manufacturer support channels').
et_legal_relation('c342_2022_norm_0037','duty_to_act','c342_2022_provider','maintain_access_to_manufacturer_support_channels','if_manufacturer_support_option_used','general').
et_action_target('c342_2022_norm_0037','maintain_access_to_manufacturer_support_channels','manufacturer_support_portal').
et_clause_scope('c342_2022_norm_0037','general').
instance_of('c342_2022_lm_0037','duty_to_act').
instance_of('c342_2022_lm_0037','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0037','c342_2022_norm_0037').
legal_moment_bearer('c342_2022_lm_0037','c342_2022_provider').
legal_moment_action('c342_2022_lm_0037','maintain_access_to_manufacturer_support_channels').
legal_moment_condition('c342_2022_lm_0037','if_manufacturer_support_option_used').
legal_moment_part_of_agreement('c342_2022_lm_0037','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',27,'3.3.2. O serviço envolverá a realização das seguintes atividades, necessárias para garantir a operação contínua dos softwares:').
et_source_item('et_ocs_342_2022',27,'3.3.2').
et_source_location('et_ocs_342_2022',27,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0027','Anexo I – item 3.3.2','3.3.2. O serviço envolverá a realização das seguintes atividades, necessárias para garantir a operação contínua dos softwares:').
clause_of('c342_2022_et_0027','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0027','et_ocs_342_2022',paragraphs([27])).
et_provenance_page('c342_2022_et_0027','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',27,'spectrum_protect_subscription_and_support','documented_item','3.3.2. O serviço envolverá a realização das seguintes atividades, necessárias para garantir a operação contínua dos softwares:').
et_source_paragraph('et_ocs_342_2022',28,'3.3.2.1. Resolução de dúvidas e esclarecimentos relativos à instalação, utilização e configuração das funcionalidades do ambiente dos softwares;').
et_source_item('et_ocs_342_2022',28,'3.3.2.1').
et_source_location('et_ocs_342_2022',28,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0028','Anexo I – item 3.3.2.1','3.3.2.1. Resolução de dúvidas e esclarecimentos relativos à instalação, utilização e configuração das funcionalidades do ambiente dos softwares;').
clause_of('c342_2022_et_0028','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0028','et_ocs_342_2022',paragraphs([28])).
et_provenance_page('c342_2022_et_0028','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',28,'spectrum_protect_subscription_and_support','documented_item','3.3.2.1. Resolução de dúvidas e esclarecimentos relativos à instalação, utilização e configuração das funcionalidades do ambiente dos softwares;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0038','Anexo I – item 3.3.2.1','3.3.2.1. Resolução de dúvidas e esclarecimentos relativos à instalação, utilização e configuração das funcionalidades do ambiente dos softwares;').
clause_of('c342_2022_norm_0038','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0038','et_ocs_342_2022',paragraphs([28])).
et_provenance_page('c342_2022_norm_0038','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0038','c342_2022_et_0028').
action_type('clarify_software_installation_use_and_configuration').
action_label('clarify_software_installation_use_and_configuration','clarify software installation use and configuration').
et_legal_relation('c342_2022_norm_0038','duty_to_act','c342_2022_provider','clarify_software_installation_use_and_configuration','none','general').
et_action_target('c342_2022_norm_0038','clarify_software_installation_use_and_configuration','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0038','general').
instance_of('c342_2022_lm_0038','duty_to_act').
instance_of('c342_2022_lm_0038','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0038','c342_2022_norm_0038').
legal_moment_bearer('c342_2022_lm_0038','c342_2022_provider').
legal_moment_action('c342_2022_lm_0038','clarify_software_installation_use_and_configuration').
legal_moment_condition('c342_2022_lm_0038','none').
legal_moment_part_of_agreement('c342_2022_lm_0038','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0038','duty_to_act','c342_2022_provider','clarify_software_installation_use_and_configuration').
et_source_paragraph('et_ocs_342_2022',29,'3.3.2.2. Resolução de problemas de desempenho do ambiente dos softwares; e').
et_source_item('et_ocs_342_2022',29,'3.3.2.2').
et_source_location('et_ocs_342_2022',29,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0029','Anexo I – item 3.3.2.2','3.3.2.2. Resolução de problemas de desempenho do ambiente dos softwares; e').
clause_of('c342_2022_et_0029','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0029','et_ocs_342_2022',paragraphs([29])).
et_provenance_page('c342_2022_et_0029','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',29,'spectrum_protect_subscription_and_support','documented_item','3.3.2.2. Resolução de problemas de desempenho do ambiente dos softwares; e').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0039','Anexo I – item 3.3.2.2','3.3.2.2. Resolução de problemas de desempenho do ambiente dos softwares; e').
clause_of('c342_2022_norm_0039','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0039','et_ocs_342_2022',paragraphs([29])).
et_provenance_page('c342_2022_norm_0039','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0039','c342_2022_et_0029').
action_type('resolve_software_performance_problems').
action_label('resolve_software_performance_problems','resolve software performance problems').
et_legal_relation('c342_2022_norm_0039','duty_to_act','c342_2022_provider','resolve_software_performance_problems','none','general').
et_action_target('c342_2022_norm_0039','resolve_software_performance_problems','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0039','general').
instance_of('c342_2022_lm_0039','duty_to_act').
instance_of('c342_2022_lm_0039','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0039','c342_2022_norm_0039').
legal_moment_bearer('c342_2022_lm_0039','c342_2022_provider').
legal_moment_action('c342_2022_lm_0039','resolve_software_performance_problems').
legal_moment_condition('c342_2022_lm_0039','none').
legal_moment_part_of_agreement('c342_2022_lm_0039','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0039','duty_to_act','c342_2022_provider','resolve_software_performance_problems').
et_source_paragraph('et_ocs_342_2022',30,'3.3.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades.').
et_source_item('et_ocs_342_2022',30,'3.3.2.3').
et_source_location('et_ocs_342_2022',30,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0030','Anexo I – item 3.3.2.3','3.3.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades.').
clause_of('c342_2022_et_0030','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0030','et_ocs_342_2022',paragraphs([30])).
et_provenance_page('c342_2022_et_0030','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',30,'spectrum_protect_subscription_and_support','documented_item','3.3.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0040','Anexo I – item 3.3.2.3','3.3.2.3. Resolução de problemas dos softwares que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das suas funcionalidades.').
clause_of('c342_2022_norm_0040','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0040','et_ocs_342_2022',paragraphs([30])).
et_provenance_page('c342_2022_norm_0040','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0040','c342_2022_et_0030').
action_type('resolve_problems_limiting_or_preventing_customer_application_execution').
action_label('resolve_problems_limiting_or_preventing_customer_application_execution','resolve problems limiting or preventing customer application execution').
et_legal_relation('c342_2022_norm_0040','duty_to_act','c342_2022_provider','resolve_problems_limiting_or_preventing_customer_application_execution','none','general').
et_action_target('c342_2022_norm_0040','resolve_problems_limiting_or_preventing_customer_application_execution','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0040','general').
instance_of('c342_2022_lm_0040','duty_to_act').
instance_of('c342_2022_lm_0040','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0040','c342_2022_norm_0040').
legal_moment_bearer('c342_2022_lm_0040','c342_2022_provider').
legal_moment_action('c342_2022_lm_0040','resolve_problems_limiting_or_preventing_customer_application_execution').
legal_moment_condition('c342_2022_lm_0040','none').
legal_moment_part_of_agreement('c342_2022_lm_0040','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0040','duty_to_act','c342_2022_provider','resolve_problems_limiting_or_preventing_customer_application_execution').
et_source_paragraph('et_ocs_342_2022',31,'3.3.3. O serviço deverá ser prestado por telefone e/ou por meio da Internet, com o uso de sítio web específico para abertura e acompanhamento de chamados.').
et_source_item('et_ocs_342_2022',31,'3.3.3').
et_source_location('et_ocs_342_2022',31,pages([26])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0031','Anexo I – item 3.3.3','3.3.3. O serviço deverá ser prestado por telefone e/ou por meio da Internet, com o uso de sítio web específico para abertura e acompanhamento de chamados.').
clause_of('c342_2022_et_0031','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0031','et_ocs_342_2022',paragraphs([31])).
et_provenance_page('c342_2022_et_0031','et_ocs_342_2022',pages([26])).
et_specification('et_ocs_342_2022',31,'spectrum_protect_subscription_and_support','documented_item','3.3.3. O serviço deverá ser prestado por telefone e/ou por meio da Internet, com o uso de sítio web específico para abertura e acompanhamento de chamados.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0041','Anexo I – item 3.3.3','3.3.3. O serviço deverá ser prestado por telefone e/ou por meio da Internet, com o uso de sítio web específico para abertura e acompanhamento de chamados.').
clause_of('c342_2022_norm_0041','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0041','et_ocs_342_2022',paragraphs([31])).
et_provenance_page('c342_2022_norm_0041','et_ocs_342_2022',pages([26])).
document_unit_parent('c342_2022_norm_0041','c342_2022_et_0031').
action_type('provide_remote_support_via_phone_or_internet').
action_label('provide_remote_support_via_phone_or_internet','provide remote support via phone or internet').
et_legal_relation('c342_2022_norm_0041','duty_to_act','c342_2022_provider','provide_remote_support_via_phone_or_internet','none','general').
et_action_target('c342_2022_norm_0041','provide_remote_support_via_phone_or_internet','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0041','general').
instance_of('c342_2022_lm_0041','duty_to_act').
instance_of('c342_2022_lm_0041','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0041','c342_2022_norm_0041').
legal_moment_bearer('c342_2022_lm_0041','c342_2022_provider').
legal_moment_action('c342_2022_lm_0041','provide_remote_support_via_phone_or_internet').
legal_moment_condition('c342_2022_lm_0041','none').
legal_moment_part_of_agreement('c342_2022_lm_0041','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0041','duty_to_act','c342_2022_provider','provide_remote_support_via_phone_or_internet').
et_source_paragraph('et_ocs_342_2022',32,'3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados.').
et_source_item('et_ocs_342_2022',32,'3.3.4').
et_source_location('et_ocs_342_2022',32,pages([26,27])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0032','Anexo I – item 3.3.4','3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados.').
clause_of('c342_2022_et_0032','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0032','et_ocs_342_2022',paragraphs([32])).
et_provenance_page('c342_2022_et_0032','et_ocs_342_2022',pages([26,27])).
et_specification('et_ocs_342_2022',32,'spectrum_protect_subscription_and_support','documented_item','3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0042','Anexo I – item 3.3.4','3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados.').
clause_of('c342_2022_norm_0042','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0042','et_ocs_342_2022',paragraphs([32])).
et_provenance_page('c342_2022_norm_0042','et_ocs_342_2022',pages([26,27])).
document_unit_parent('c342_2022_norm_0042','c342_2022_et_0032').
action_type('use_email_during_ticket_treatment').
action_label('use_email_during_ticket_treatment','use email during ticket treatment').
et_legal_relation('c342_2022_norm_0042','permission_to_act','c342_2022_provider','use_email_during_ticket_treatment','after_ticket_opened','general').
et_action_target('c342_2022_norm_0042','use_email_during_ticket_treatment','contracted_technical_support').
et_clause_scope('c342_2022_norm_0042','general').
instance_of('c342_2022_lm_0042','permission_to_act').
instance_of('c342_2022_lm_0042','hsp_entitlement').
legal_moment_source('c342_2022_lm_0042','c342_2022_norm_0042').
legal_moment_bearer('c342_2022_lm_0042','c342_2022_provider').
legal_moment_action('c342_2022_lm_0042','use_email_during_ticket_treatment').
legal_moment_condition('c342_2022_lm_0042','after_ticket_opened').
legal_moment_part_of_agreement('c342_2022_lm_0042','contrato_ocs_342_2022').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0043','Anexo I – item 3.3.4','3.3.4. O recurso de correio eletrônico (e-mail) poderá ser utilizado durante o tratamento dos chamados para troca de mensagens entre o BNDES e os técnicos resolvedores, mas não poderá ser utilizado para abertura dos chamados.').
clause_of('c342_2022_norm_0043','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0043','et_ocs_342_2022',paragraphs([32])).
et_provenance_page('c342_2022_norm_0043','et_ocs_342_2022',pages([26,27])).
document_unit_parent('c342_2022_norm_0043','c342_2022_et_0032').
action_type('open_support_ticket_by_email').
action_label('open_support_ticket_by_email','open support ticket by email').
et_legal_relation('c342_2022_norm_0043','duty_to_omit','c342_2022_customer','open_support_ticket_by_email','none','general').
et_action_target('c342_2022_norm_0043','open_support_ticket_by_email','contracted_technical_support').
et_clause_scope('c342_2022_norm_0043','general').
instance_of('c342_2022_lm_0043','duty_to_omit').
instance_of('c342_2022_lm_0043','sc_burden_or_lack').
legal_moment_source('c342_2022_lm_0043','c342_2022_norm_0043').
legal_moment_bearer('c342_2022_lm_0043','c342_2022_customer').
legal_moment_action('c342_2022_lm_0043','open_support_ticket_by_email').
legal_moment_condition('c342_2022_lm_0043','none').
legal_moment_part_of_agreement('c342_2022_lm_0043','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0043','duty_to_omit','c342_2022_customer','open_support_ticket_by_email').
et_source_paragraph('et_ocs_342_2022',33,'3.3.5. O idioma utilizado no atendimento deverá ser, preferencialmente, o português brasileiro.').
et_source_item('et_ocs_342_2022',33,'3.3.5').
et_source_location('et_ocs_342_2022',33,pages([27])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0033','Anexo I – item 3.3.5','3.3.5. O idioma utilizado no atendimento deverá ser, preferencialmente, o português brasileiro.').
clause_of('c342_2022_et_0033','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0033','et_ocs_342_2022',paragraphs([33])).
et_provenance_page('c342_2022_et_0033','et_ocs_342_2022',pages([27])).
et_specification('et_ocs_342_2022',33,'spectrum_protect_subscription_and_support','documented_item','3.3.5. O idioma utilizado no atendimento deverá ser, preferencialmente, o português brasileiro.').
et_source_paragraph('et_ocs_342_2022',34,'3.3.6. O serviço deverá disponibilizar canais para abertura e acompanhamento de chamados em tempo integral, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados, nas modalidades Internet e telefone.').
et_source_item('et_ocs_342_2022',34,'3.3.6').
et_source_location('et_ocs_342_2022',34,pages([27])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0034','Anexo I – item 3.3.6','3.3.6. O serviço deverá disponibilizar canais para abertura e acompanhamento de chamados em tempo integral, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados, nas modalidades Internet e telefone.').
clause_of('c342_2022_et_0034','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0034','et_ocs_342_2022',paragraphs([34])).
et_provenance_page('c342_2022_et_0034','et_ocs_342_2022',pages([27])).
et_specification('et_ocs_342_2022',34,'spectrum_protect_subscription_and_support','documented_item','3.3.6. O serviço deverá disponibilizar canais para abertura e acompanhamento de chamados em tempo integral, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados, nas modalidades Internet e telefone.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0044','Anexo I – item 3.3.6','3.3.6. O serviço deverá disponibilizar canais para abertura e acompanhamento de chamados em tempo integral, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados, nas modalidades Internet e telefone.').
clause_of('c342_2022_norm_0044','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0044','et_ocs_342_2022',paragraphs([34])).
et_provenance_page('c342_2022_norm_0044','et_ocs_342_2022',pages([27])).
document_unit_parent('c342_2022_norm_0044','c342_2022_et_0034').
action_type('provide_support_ticket_channels_24x7').
action_label('provide_support_ticket_channels_24x7','provide support ticket channels 24x7').
et_legal_relation('c342_2022_norm_0044','duty_to_act','c342_2022_provider','provide_support_ticket_channels_24x7','none','general').
et_action_target('c342_2022_norm_0044','provide_support_ticket_channels_24x7','contracted_technical_support').
et_clause_scope('c342_2022_norm_0044','general').
instance_of('c342_2022_lm_0044','duty_to_act').
instance_of('c342_2022_lm_0044','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0044','c342_2022_norm_0044').
legal_moment_bearer('c342_2022_lm_0044','c342_2022_provider').
legal_moment_action('c342_2022_lm_0044','provide_support_ticket_channels_24x7').
legal_moment_condition('c342_2022_lm_0044','none').
legal_moment_part_of_agreement('c342_2022_lm_0044','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0044','duty_to_act','c342_2022_provider','provide_support_ticket_channels_24x7').
et_source_paragraph('et_ocs_342_2022',35,'3.3.7. O BNDES poderá efetuar um número ilimitado de chamados de suporte durante a vigência do Contrato para suprir suas necessidades de utilização dos softwares.').
et_source_item('et_ocs_342_2022',35,'3.3.7').
et_source_location('et_ocs_342_2022',35,pages([27])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0035','Anexo I – item 3.3.7','3.3.7. O BNDES poderá efetuar um número ilimitado de chamados de suporte durante a vigência do Contrato para suprir suas necessidades de utilização dos softwares.').
clause_of('c342_2022_et_0035','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0035','et_ocs_342_2022',paragraphs([35])).
et_provenance_page('c342_2022_et_0035','et_ocs_342_2022',pages([27])).
et_specification('et_ocs_342_2022',35,'spectrum_protect_subscription_and_support','documented_item','3.3.7. O BNDES poderá efetuar um número ilimitado de chamados de suporte durante a vigência do Contrato para suprir suas necessidades de utilização dos softwares.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0045','Anexo I – item 3.3.7','3.3.7. O BNDES poderá efetuar um número ilimitado de chamados de suporte durante a vigência do Contrato para suprir suas necessidades de utilização dos softwares.').
clause_of('c342_2022_norm_0045','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0045','et_ocs_342_2022',paragraphs([35])).
et_provenance_page('c342_2022_norm_0045','et_ocs_342_2022',pages([27])).
document_unit_parent('c342_2022_norm_0045','c342_2022_et_0035').
action_type('open_unlimited_support_tickets').
action_label('open_unlimited_support_tickets','open unlimited support tickets').
et_legal_relation('c342_2022_norm_0045','right_to_action','c342_2022_customer','open_unlimited_support_tickets','none','general').
et_action_target('c342_2022_norm_0045','open_unlimited_support_tickets','contracted_technical_support').
et_clause_scope('c342_2022_norm_0045','general').
instance_of('c342_2022_lm_0045','right_to_action').
instance_of('c342_2022_lm_0045','sc_entitlement').
legal_moment_source('c342_2022_lm_0045','c342_2022_norm_0045').
legal_moment_bearer('c342_2022_lm_0045','c342_2022_customer').
legal_moment_action('c342_2022_lm_0045','open_unlimited_support_tickets').
legal_moment_condition('c342_2022_lm_0045','none').
legal_moment_part_of_agreement('c342_2022_lm_0045','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0045','right_to_action','c342_2022_customer','open_unlimited_support_tickets').
et_source_paragraph('et_ocs_342_2022',36,'3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial.').
et_source_item('et_ocs_342_2022',36,'3.3.8').
et_source_location('et_ocs_342_2022',36,pages([27])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0036','Anexo I – item 3.3.8','3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial.').
clause_of('c342_2022_et_0036','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0036','et_ocs_342_2022',paragraphs([36])).
et_provenance_page('c342_2022_et_0036','et_ocs_342_2022',pages([27])).
et_specification('et_ocs_342_2022',36,'spectrum_protect_subscription_and_support','documented_item','3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0046','Anexo I – item 3.3.8','3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial.').
clause_of('c342_2022_norm_0046','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0046','et_ocs_342_2022',paragraphs([36])).
et_provenance_page('c342_2022_norm_0046','et_ocs_342_2022',pages([27])).
document_unit_parent('c342_2022_norm_0046','c342_2022_et_0036').
action_type('use_remote_access_from_external_networks').
action_label('use_remote_access_from_external_networks','use remote access from external networks').
et_legal_relation('c342_2022_norm_0046','permission_to_act','c342_2022_provider','use_remote_access_from_external_networks','subject_to_customer_approval','general').
et_action_target('c342_2022_norm_0046','use_remote_access_from_external_networks','customer_it_resources').
et_clause_scope('c342_2022_norm_0046','general').
instance_of('c342_2022_lm_0046','permission_to_act').
instance_of('c342_2022_lm_0046','hsp_entitlement').
legal_moment_source('c342_2022_lm_0046','c342_2022_norm_0046').
legal_moment_bearer('c342_2022_lm_0046','c342_2022_provider').
legal_moment_action('c342_2022_lm_0046','use_remote_access_from_external_networks').
legal_moment_condition('c342_2022_lm_0046','subject_to_customer_approval').
legal_moment_part_of_agreement('c342_2022_lm_0046','contrato_ocs_342_2022').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0047','Anexo I – item 3.3.8','3.3.8. Para a execução do serviço de assistência técnica, a critério do BNDES, poderá ser utilizado acesso remoto a partir de redes externas ao BNDES. Em caso de interesse da Contratada, o BNDES, poderá autorizar o atendimento técnico presencial.').
clause_of('c342_2022_norm_0047','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0047','et_ocs_342_2022',paragraphs([36])).
et_provenance_page('c342_2022_norm_0047','et_ocs_342_2022',pages([27])).
document_unit_parent('c342_2022_norm_0047','c342_2022_et_0036').
action_type('provide_on_site_technical_support').
action_label('provide_on_site_technical_support','provide on site technical support').
et_legal_relation('c342_2022_norm_0047','permission_to_act','c342_2022_provider','provide_on_site_technical_support','subject_to_customer_approval','general').
et_action_target('c342_2022_norm_0047','provide_on_site_technical_support','customer_systems').
et_clause_scope('c342_2022_norm_0047','general').
instance_of('c342_2022_lm_0047','permission_to_act').
instance_of('c342_2022_lm_0047','hsp_entitlement').
legal_moment_source('c342_2022_lm_0047','c342_2022_norm_0047').
legal_moment_bearer('c342_2022_lm_0047','c342_2022_provider').
legal_moment_action('c342_2022_lm_0047','provide_on_site_technical_support').
legal_moment_condition('c342_2022_lm_0047','subject_to_customer_approval').
legal_moment_part_of_agreement('c342_2022_lm_0047','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',37,'4. PROPOSTA DE PREÇO').
et_source_item('et_ocs_342_2022',37,'4').
et_source_location('et_ocs_342_2022',37,pages([27])).
et_tender_requirement('et_ocs_342_2022',37,'4. PROPOSTA DE PREÇO').
et_source_paragraph('et_ocs_342_2022',38,'4.1. O Licitante deverá apresentar planilha de preços que indique os valores unitários, anuais e totais e global, conforme modelo constante a seguir: Valor unitário Quantidade de (anual por Módulo pacotes (de 10 Valor Anual (R$) Anos Valor Total pacotes de 10 PVUs) PVUs) (R$) IBM Spectrum Protect Extended Edition 10 Processor Value Units A0 11220 A1 = A0 x 11220 2 A = A1 x 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Databases 10 Processor Value B0 4024 B1 = B0 x 4024 2 B = B1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) C0 1320 C1 = C0 x 1320 2 C = C1 x 2 Annual SW Subscription & Support Renewal IBM Spectrum Protect for Mail 10 Ano 1 - 294 D1 = D0 x 294 1 Processor Value Units (PVUs) D0 D = D1 + D2 Annual SW Subscription & Ano 2 - 238 D2 = D0 x 238 1 Support Renewal IBM Spectrum Protect for Virtual Environments 10 Processor Value E0 7908 E1 = E0 x 7908 2 E = E1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal Ano 1: A1 + B1 + C1 + D1 + E1 Valores Totais A+B+C+D+E Ano 2: A1 + B1 + C1 + D2 + E1').
et_source_item('et_ocs_342_2022',38,'4.1').
et_source_location('et_ocs_342_2022',38,pages([27,28])).
et_tender_requirement('et_ocs_342_2022',38,'4.1. O Licitante deverá apresentar planilha de preços que indique os valores unitários, anuais e totais e global, conforme modelo constante a seguir: Valor unitário Quantidade de (anual por Módulo pacotes (de 10 Valor Anual (R$) Anos Valor Total pacotes de 10 PVUs) PVUs) (R$) IBM Spectrum Protect Extended Edition 10 Processor Value Units A0 11220 A1 = A0 x 11220 2 A = A1 x 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Databases 10 Processor Value B0 4024 B1 = B0 x 4024 2 B = B1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) C0 1320 C1 = C0 x 1320 2 C = C1 x 2 Annual SW Subscription & Support Renewal IBM Spectrum Protect for Mail 10 Ano 1 - 294 D1 = D0 x 294 1 Processor Value Units (PVUs) D0 D = D1 + D2 Annual SW Subscription & Ano 2 - 238 D2 = D0 x 238 1 Support Renewal IBM Spectrum Protect for Virtual Environments 10 Processor Value E0 7908 E1 = E0 x 7908 2 E = E1 x 2 Units (PVUs) Annual SW Subscription & Support Renewal Ano 1: A1 + B1 + C1 + D1 + E1 Valores Totais A+B+C+D+E Ano 2: A1 + B1 + C1 + D2 + E1').
et_source_paragraph('et_ocs_342_2022',39,'4.2. As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_source_item('et_ocs_342_2022',39,'4.2').
et_source_location('et_ocs_342_2022',39,pages([28])).
et_tender_requirement('et_ocs_342_2022',39,'4.2. As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_source_paragraph('et_ocs_342_2022',40,'4.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de sua abertura.').
et_source_item('et_ocs_342_2022',40,'4.3').
et_source_location('et_ocs_342_2022',40,pages([28])).
et_tender_requirement('et_ocs_342_2022',40,'4.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de sua abertura.').
et_source_paragraph('et_ocs_342_2022',41,'4.4. Os valores deverão ser cotados levando-se em consideração todos os recursos necessários para atendimento destas Especificações Técnicas e exigências contidas no Edital e seus anexos.').
et_source_item('et_ocs_342_2022',41,'4.4').
et_source_location('et_ocs_342_2022',41,pages([28])).
et_tender_requirement('et_ocs_342_2022',41,'4.4. Os valores deverão ser cotados levando-se em consideração todos os recursos necessários para atendimento destas Especificações Técnicas e exigências contidas no Edital e seus anexos.').
et_source_paragraph('et_ocs_342_2022',42,'4.5. Caberá à equipe do BNDES responsável pela análise técnica das propostas a validação dos cálculos apresentados pela Licitante. Em caso de incorreções, a equipe técnica apresentará ao Pregoeiro ou à Comissão, dependendo da modalidade de licitação que vier a ser adotada, os cálculos corretos, obtidos a partir dos valores unitários cotados.').
et_source_item('et_ocs_342_2022',42,'4.5').
et_source_location('et_ocs_342_2022',42,pages([28])).
et_tender_requirement('et_ocs_342_2022',42,'4.5. Caberá à equipe do BNDES responsável pela análise técnica das propostas a validação dos cálculos apresentados pela Licitante. Em caso de incorreções, a equipe técnica apresentará ao Pregoeiro ou à Comissão, dependendo da modalidade de licitação que vier a ser adotada, os cálculos corretos, obtidos a partir dos valores unitários cotados.').
et_source_paragraph('et_ocs_342_2022',43,'4.6. Nos preços cotados, deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos incidentes e demais despesas necessárias à adequada execução do Contrato.').
et_source_item('et_ocs_342_2022',43,'4.6').
et_source_location('et_ocs_342_2022',43,pages([28])).
et_tender_requirement('et_ocs_342_2022',43,'4.6. Nos preços cotados, deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos incidentes e demais despesas necessárias à adequada execução do Contrato.').
et_source_paragraph('et_ocs_342_2022',44,'5. REQUISITOS PARA ACEITAÇÃO DA(S) PROPOSTA(S)').
et_source_item('et_ocs_342_2022',44,'5').
et_source_location('et_ocs_342_2022',44,pages([28])).
et_tender_requirement('et_ocs_342_2022',44,'5. REQUISITOS PARA ACEITAÇÃO DA(S) PROPOSTA(S)').
et_source_paragraph('et_ocs_342_2022',45,'5.1.1. Serão exigidos, minimamente, para aceitação da proposta, a apresentação de:').
et_source_item('et_ocs_342_2022',45,'5.1.1').
et_source_location('et_ocs_342_2022',45,pages([28])).
et_tender_requirement('et_ocs_342_2022',45,'5.1.1. Serão exigidos, minimamente, para aceitação da proposta, a apresentação de:').
et_source_paragraph('et_ocs_342_2022',46,'5.1.1.1. Planilha de Preços, elaborada conforme o disposto no item 4.1;').
et_source_item('et_ocs_342_2022',46,'5.1.1.1').
et_source_location('et_ocs_342_2022',46,pages([29])).
et_tender_requirement('et_ocs_342_2022',46,'5.1.1.1. Planilha de Preços, elaborada conforme o disposto no item 4.1;').
et_source_paragraph('et_ocs_342_2022',47,'5.1.1.2. Declaração de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade);').
et_source_item('et_ocs_342_2022',47,'5.1.1.2').
et_source_location('et_ocs_342_2022',47,pages([29])).
et_tender_requirement('et_ocs_342_2022',47,'5.1.1.2. Declaração de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade);').
et_source_paragraph('et_ocs_342_2022',48,'5.1.1.3. Caso o licitante não seja o próprio fabricante da suíte de software IBM Spectrum Protect, deverá ser apresentada, ainda, declaração da própria Licitante de que pertence ao quadro de parceiros ou distribuidores do fabricante, sendo, portanto, autorizada a prestar o serviço objeto desta contratação, conforme modelo de declaração constante do Edital. Caso o BNDES julgue necessário, poderá realizar diligência junto à fabricante, visando à comprovação de autenticidade das informações prestadas.').
et_source_item('et_ocs_342_2022',48,'5.1.1.3').
et_source_location('et_ocs_342_2022',48,pages([29])).
et_tender_requirement('et_ocs_342_2022',48,'5.1.1.3. Caso o licitante não seja o próprio fabricante da suíte de software IBM Spectrum Protect, deverá ser apresentada, ainda, declaração da própria Licitante de que pertence ao quadro de parceiros ou distribuidores do fabricante, sendo, portanto, autorizada a prestar o serviço objeto desta contratação, conforme modelo de declaração constante do Edital. Caso o BNDES julgue necessário, poderá realizar diligência junto à fabricante, visando à comprovação de autenticidade das informações prestadas.').
et_source_paragraph('et_ocs_342_2022',49,'6. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_source_item('et_ocs_342_2022',49,'6').
et_source_location('et_ocs_342_2022',49,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0049','Anexo I – item 6','6. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
clause_of('c342_2022_et_0049','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0049','et_ocs_342_2022',paragraphs([49])).
et_provenance_page('c342_2022_et_0049','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',49,'spectrum_protect_subscription_and_support','documented_item','6. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_source_paragraph('et_ocs_342_2022',50,'6.1. Os serviços serão prestados de forma remota pela Contratada. Em caso de atendimento presencial, considerar os endereços descritos a seguir:').
et_source_item('et_ocs_342_2022',50,'6.1').
et_source_location('et_ocs_342_2022',50,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0050','Anexo I – item 6.1','6.1. Os serviços serão prestados de forma remota pela Contratada. Em caso de atendimento presencial, considerar os endereços descritos a seguir:').
clause_of('c342_2022_et_0050','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0050','et_ocs_342_2022',paragraphs([50])).
et_provenance_page('c342_2022_et_0050','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',50,'spectrum_protect_subscription_and_support','documented_item','6.1. Os serviços serão prestados de forma remota pela Contratada. Em caso de atendimento presencial, considerar os endereços descritos a seguir:').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0048','Anexo I – item 6.1','6.1. Os serviços serão prestados de forma remota pela Contratada. Em caso de atendimento presencial, considerar os endereços descritos a seguir:').
clause_of('c342_2022_norm_0048','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0048','et_ocs_342_2022',paragraphs([50])).
et_provenance_page('c342_2022_norm_0048','et_ocs_342_2022',pages([29])).
document_unit_parent('c342_2022_norm_0048','c342_2022_et_0050').
action_type('provide_remote_technical_support').
action_label('provide_remote_technical_support','provide remote technical support').
et_legal_relation('c342_2022_norm_0048','duty_to_act','c342_2022_provider','provide_remote_technical_support','none','general').
et_action_target('c342_2022_norm_0048','provide_remote_technical_support','customer_spectrum_protect_software').
et_clause_scope('c342_2022_norm_0048','general').
instance_of('c342_2022_lm_0048','duty_to_act').
instance_of('c342_2022_lm_0048','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0048','c342_2022_norm_0048').
legal_moment_bearer('c342_2022_lm_0048','c342_2022_provider').
legal_moment_action('c342_2022_lm_0048','provide_remote_technical_support').
legal_moment_condition('c342_2022_lm_0048','none').
legal_moment_part_of_agreement('c342_2022_lm_0048','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0048','duty_to_act','c342_2022_provider','provide_remote_technical_support').
et_source_paragraph('et_ocs_342_2022',51,'6.1.1. Avenida República do Chile, 100, Centro, Rio de Janeiro, RJ;').
et_source_item('et_ocs_342_2022',51,'6.1.1').
et_source_location('et_ocs_342_2022',51,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0051','Anexo I – item 6.1.1','6.1.1. Avenida República do Chile, 100, Centro, Rio de Janeiro, RJ;').
clause_of('c342_2022_et_0051','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0051','et_ocs_342_2022',paragraphs([51])).
et_provenance_page('c342_2022_et_0051','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',51,'spectrum_protect_subscription_and_support','documented_item','6.1.1. Avenida República do Chile, 100, Centro, Rio de Janeiro, RJ;').
et_source_paragraph('et_ocs_342_2022',52,'6.1.2. Estrada dos Bandeirantes, 10.916, Vargem Pequena, Rio de Janeiro, RJ').
et_source_item('et_ocs_342_2022',52,'6.1.2').
et_source_location('et_ocs_342_2022',52,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0052','Anexo I – item 6.1.2','6.1.2. Estrada dos Bandeirantes, 10.916, Vargem Pequena, Rio de Janeiro, RJ').
clause_of('c342_2022_et_0052','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0052','et_ocs_342_2022',paragraphs([52])).
et_provenance_page('c342_2022_et_0052','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',52,'spectrum_protect_subscription_and_support','documented_item','6.1.2. Estrada dos Bandeirantes, 10.916, Vargem Pequena, Rio de Janeiro, RJ').
et_source_paragraph('et_ocs_342_2022',53,'6.2. O contrato terá vigência de 24 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses.').
et_source_item('et_ocs_342_2022',53,'6.2').
et_source_location('et_ocs_342_2022',53,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0053','Anexo I – item 6.2','6.2. O contrato terá vigência de 24 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses.').
clause_of('c342_2022_et_0053','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0053','et_ocs_342_2022',paragraphs([53])).
et_provenance_page('c342_2022_et_0053','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',53,'spectrum_protect_subscription_and_support','documented_item','6.2. O contrato terá vigência de 24 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses.').
et_source_paragraph('et_ocs_342_2022',54,'6.3. A prestação do serviço de atualização e suporte técnico deve se iniciar após a assinatura do contrato, considerando que:').
et_source_item('et_ocs_342_2022',54,'6.3').
et_source_location('et_ocs_342_2022',54,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0054','Anexo I – item 6.3','6.3. A prestação do serviço de atualização e suporte técnico deve se iniciar após a assinatura do contrato, considerando que:').
clause_of('c342_2022_et_0054','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0054','et_ocs_342_2022',paragraphs([54])).
et_provenance_page('c342_2022_et_0054','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',54,'spectrum_protect_subscription_and_support','documented_item','6.3. A prestação do serviço de atualização e suporte técnico deve se iniciar após a assinatura do contrato, considerando que:').
et_source_paragraph('et_ocs_342_2022',55,'6.3.1. O Contratado deve ativar o serviço em até 15 dias corridos contados da solicitação do BNDES, e apresentar a Prova de Titularidade (Poe) emitida pela IBM para a Subscrição e Suporte (S&S) pelo prazo de 1 (um) ano aos produtos descritos na seção 3.').
et_source_item('et_ocs_342_2022',55,'6.3.1').
et_source_location('et_ocs_342_2022',55,pages([29])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0055','Anexo I – item 6.3.1','6.3.1. O Contratado deve ativar o serviço em até 15 dias corridos contados da solicitação do BNDES, e apresentar a Prova de Titularidade (Poe) emitida pela IBM para a Subscrição e Suporte (S&S) pelo prazo de 1 (um) ano aos produtos descritos na seção 3.').
clause_of('c342_2022_et_0055','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0055','et_ocs_342_2022',paragraphs([55])).
et_provenance_page('c342_2022_et_0055','et_ocs_342_2022',pages([29])).
et_specification('et_ocs_342_2022',55,'spectrum_protect_subscription_and_support','documented_item','6.3.1. O Contratado deve ativar o serviço em até 15 dias corridos contados da solicitação do BNDES, e apresentar a Prova de Titularidade (Poe) emitida pela IBM para a Subscrição e Suporte (S&S) pelo prazo de 1 (um) ano aos produtos descritos na seção 3.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0049','Anexo I – item 6.3.1','6.3.1. O Contratado deve ativar o serviço em até 15 dias corridos contados da solicitação do BNDES, e apresentar a Prova de Titularidade (Poe) emitida pela IBM para a Subscrição e Suporte (S&S) pelo prazo de 1 (um) ano aos produtos descritos na seção 3.').
clause_of('c342_2022_norm_0049','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0049','et_ocs_342_2022',paragraphs([55])).
et_provenance_page('c342_2022_norm_0049','et_ocs_342_2022',pages([29])).
document_unit_parent('c342_2022_norm_0049','c342_2022_et_0055').
action_type('activate_manufacturer_support_and_present_proof_of_entitlement').
action_label('activate_manufacturer_support_and_present_proof_of_entitlement','activate manufacturer support and present proof of entitlement').
et_legal_relation('c342_2022_norm_0049','duty_to_act','c342_2022_provider','activate_manufacturer_support_and_present_proof_of_entitlement','upon_customer_request','general').
et_action_target('c342_2022_norm_0049','activate_manufacturer_support_and_present_proof_of_entitlement','customer_spectrum_protect_subscription').
et_clause_scope('c342_2022_norm_0049','general').
instance_of('c342_2022_lm_0049','duty_to_act').
instance_of('c342_2022_lm_0049','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0049','c342_2022_norm_0049').
legal_moment_bearer('c342_2022_lm_0049','c342_2022_provider').
legal_moment_action('c342_2022_lm_0049','activate_manufacturer_support_and_present_proof_of_entitlement').
legal_moment_condition('c342_2022_lm_0049','upon_customer_request').
legal_moment_part_of_agreement('c342_2022_lm_0049','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',56,'6.3.2. Após a ativação do serviço, no início de cada um dos anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
et_source_item('et_ocs_342_2022',56,'6.3.2').
et_source_location('et_ocs_342_2022',56,pages([29,30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0056','Anexo I – item 6.3.2','6.3.2. Após a ativação do serviço, no início de cada um dos anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c342_2022_et_0056','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0056','et_ocs_342_2022',paragraphs([56])).
et_provenance_page('c342_2022_et_0056','et_ocs_342_2022',pages([29,30])).
et_specification('et_ocs_342_2022',56,'spectrum_protect_subscription_and_support','documented_item','6.3.2. Após a ativação do serviço, no início de cada um dos anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0050','Anexo I – item 6.3.2','6.3.2. Após a ativação do serviço, no início de cada um dos anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c342_2022_norm_0050','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0050','et_ocs_342_2022',paragraphs([56])).
et_provenance_page('c342_2022_norm_0050','et_ocs_342_2022',pages([29,30])).
document_unit_parent('c342_2022_norm_0050','c342_2022_et_0056').
action_type('issue_provisional_acceptance').
action_label('issue_provisional_acceptance','issue provisional acceptance').
et_legal_relation('c342_2022_norm_0050','duty_to_act','c342_2022_customer','issue_provisional_acceptance','after_annual_activation','general').
et_action_target('c342_2022_norm_0050','issue_provisional_acceptance','contracted_scope').
et_clause_scope('c342_2022_norm_0050','general').
instance_of('c342_2022_lm_0050','duty_to_act').
instance_of('c342_2022_lm_0050','sc_burden_or_lack').
legal_moment_source('c342_2022_lm_0050','c342_2022_norm_0050').
legal_moment_bearer('c342_2022_lm_0050','c342_2022_customer').
legal_moment_action('c342_2022_lm_0050','issue_provisional_acceptance').
legal_moment_condition('c342_2022_lm_0050','after_annual_activation').
legal_moment_part_of_agreement('c342_2022_lm_0050','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',57,'6.3.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela IBM, ficando a critério do BNDES a comprovação junto à IBM.').
et_source_item('et_ocs_342_2022',57,'6.3.3').
et_source_location('et_ocs_342_2022',57,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0057','Anexo I – item 6.3.3','6.3.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela IBM, ficando a critério do BNDES a comprovação junto à IBM.').
clause_of('c342_2022_et_0057','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0057','et_ocs_342_2022',paragraphs([57])).
et_provenance_page('c342_2022_et_0057','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',57,'spectrum_protect_subscription_and_support','documented_item','6.3.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela IBM, ficando a critério do BNDES a comprovação junto à IBM.').
et_source_paragraph('et_ocs_342_2022',58,'6.3.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de atualização e suporte técnico.').
et_source_item('et_ocs_342_2022',58,'6.3.4').
et_source_location('et_ocs_342_2022',58,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0058','Anexo I – item 6.3.4','6.3.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de atualização e suporte técnico.').
clause_of('c342_2022_et_0058','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0058','et_ocs_342_2022',paragraphs([58])).
et_provenance_page('c342_2022_et_0058','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',58,'spectrum_protect_subscription_and_support','documented_item','6.3.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de atualização e suporte técnico.').
et_source_paragraph('et_ocs_342_2022',59,'6.4. A Contratada deverá disponibilizar, em até 10 (dez) dias úteis, a partir da assinatura do Contrato, por meio eletrônico:').
et_source_item('et_ocs_342_2022',59,'6.4').
et_source_location('et_ocs_342_2022',59,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0059','Anexo I – item 6.4','6.4. A Contratada deverá disponibilizar, em até 10 (dez) dias úteis, a partir da assinatura do Contrato, por meio eletrônico:').
clause_of('c342_2022_et_0059','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0059','et_ocs_342_2022',paragraphs([59])).
et_provenance_page('c342_2022_et_0059','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',59,'spectrum_protect_subscription_and_support','documented_item','6.4. A Contratada deverá disponibilizar, em até 10 (dez) dias úteis, a partir da assinatura do Contrato, por meio eletrônico:').
et_source_paragraph('et_ocs_342_2022',60,'6.4.1. Procedimento completo para acesso a informações atualizadas sobre descoberta de erros (bugs) nos softwares licenciados, para download de correções (patch) dos produtos e para download de pacotes de instalação e atualização, em todas as versões ainda suportadas pelo fabricante, de todos os pacotes licenciados para o BNDES listados no item 3.1.1, com o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senha de acesso.').
et_source_item('et_ocs_342_2022',60,'6.4.1').
et_source_location('et_ocs_342_2022',60,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0060','Anexo I – item 6.4.1','6.4.1. Procedimento completo para acesso a informações atualizadas sobre descoberta de erros (bugs) nos softwares licenciados, para download de correções (patch) dos produtos e para download de pacotes de instalação e atualização, em todas as versões ainda suportadas pelo fabricante, de todos os pacotes licenciados para o BNDES listados no item 3.1.1, com o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senha de acesso.').
clause_of('c342_2022_et_0060','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0060','et_ocs_342_2022',paragraphs([60])).
et_provenance_page('c342_2022_et_0060','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',60,'spectrum_protect_subscription_and_support','documented_item','6.4.1. Procedimento completo para acesso a informações atualizadas sobre descoberta de erros (bugs) nos softwares licenciados, para download de correções (patch) dos produtos e para download de pacotes de instalação e atualização, em todas as versões ainda suportadas pelo fabricante, de todos os pacotes licenciados para o BNDES listados no item 3.1.1, com o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senha de acesso.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0051','Anexo I – item 6.4.1','6.4.1. Procedimento completo para acesso a informações atualizadas sobre descoberta de erros (bugs) nos softwares licenciados, para download de correções (patch) dos produtos e para download de pacotes de instalação e atualização, em todas as versões ainda suportadas pelo fabricante, de todos os pacotes licenciados para o BNDES listados no item 3.1.1, com o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senha de acesso.').
clause_of('c342_2022_norm_0051','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0051','et_ocs_342_2022',paragraphs([60])).
et_provenance_page('c342_2022_norm_0051','et_ocs_342_2022',pages([30])).
document_unit_parent('c342_2022_norm_0051','c342_2022_et_0060').
action_type('provide_procedures_and_credentials_for_manufacturer_download_portal').
action_label('provide_procedures_and_credentials_for_manufacturer_download_portal','provide procedures and credentials for manufacturer download portal').
et_legal_relation('c342_2022_norm_0051','duty_to_act','c342_2022_provider','provide_procedures_and_credentials_for_manufacturer_download_portal','none','general').
et_action_target('c342_2022_norm_0051','provide_procedures_and_credentials_for_manufacturer_download_portal','manufacturer_support_portal').
et_clause_scope('c342_2022_norm_0051','general').
instance_of('c342_2022_lm_0051','duty_to_act').
instance_of('c342_2022_lm_0051','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0051','c342_2022_norm_0051').
legal_moment_bearer('c342_2022_lm_0051','c342_2022_provider').
legal_moment_action('c342_2022_lm_0051','provide_procedures_and_credentials_for_manufacturer_download_portal').
legal_moment_condition('c342_2022_lm_0051','none').
legal_moment_part_of_agreement('c342_2022_lm_0051','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0051','duty_to_act','c342_2022_provider','provide_procedures_and_credentials_for_manufacturer_download_portal').
et_source_paragraph('et_ocs_342_2022',61,'6.4.2. Procedimento completo para abertura e acompanhamento de chamados de suporte incluindo o número de telefone, o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senhas de acesso.').
et_source_item('et_ocs_342_2022',61,'6.4.2').
et_source_location('et_ocs_342_2022',61,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0061','Anexo I – item 6.4.2','6.4.2. Procedimento completo para abertura e acompanhamento de chamados de suporte incluindo o número de telefone, o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senhas de acesso.').
clause_of('c342_2022_et_0061','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0061','et_ocs_342_2022',paragraphs([61])).
et_provenance_page('c342_2022_et_0061','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',61,'spectrum_protect_subscription_and_support','documented_item','6.4.2. Procedimento completo para abertura e acompanhamento de chamados de suporte incluindo o número de telefone, o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senhas de acesso.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0052','Anexo I – item 6.4.2','6.4.2. Procedimento completo para abertura e acompanhamento de chamados de suporte incluindo o número de telefone, o endereço eletrônico via web e, no mínimo, 1 (um) identificador e respectiva senhas de acesso.').
clause_of('c342_2022_norm_0052','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0052','et_ocs_342_2022',paragraphs([61])).
et_provenance_page('c342_2022_norm_0052','et_ocs_342_2022',pages([30])).
document_unit_parent('c342_2022_norm_0052','c342_2022_et_0061').
action_type('provide_procedures_and_credentials_for_support_ticket_portal').
action_label('provide_procedures_and_credentials_for_support_ticket_portal','provide procedures and credentials for support ticket portal').
et_legal_relation('c342_2022_norm_0052','duty_to_act','c342_2022_provider','provide_procedures_and_credentials_for_support_ticket_portal','none','general').
et_action_target('c342_2022_norm_0052','provide_procedures_and_credentials_for_support_ticket_portal','manufacturer_support_portal').
et_clause_scope('c342_2022_norm_0052','general').
instance_of('c342_2022_lm_0052','duty_to_act').
instance_of('c342_2022_lm_0052','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0052','c342_2022_norm_0052').
legal_moment_bearer('c342_2022_lm_0052','c342_2022_provider').
legal_moment_action('c342_2022_lm_0052','provide_procedures_and_credentials_for_support_ticket_portal').
legal_moment_condition('c342_2022_lm_0052','none').
legal_moment_part_of_agreement('c342_2022_lm_0052','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0052','duty_to_act','c342_2022_provider','provide_procedures_and_credentials_for_support_ticket_portal').
et_source_paragraph('et_ocs_342_2022',62,'6.5. Caso o prazo de 10 (dez) dias úteis definido no item 6.4 não seja atendido, a Contratada estará sujeita à penalidade descrita na seção 8.').
et_source_item('et_ocs_342_2022',62,'6.5').
et_source_location('et_ocs_342_2022',62,pages([30])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0062','Anexo I – item 6.5','6.5. Caso o prazo de 10 (dez) dias úteis definido no item 6.4 não seja atendido, a Contratada estará sujeita à penalidade descrita na seção 8.').
clause_of('c342_2022_et_0062','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0062','et_ocs_342_2022',paragraphs([62])).
et_provenance_page('c342_2022_et_0062','et_ocs_342_2022',pages([30])).
et_specification('et_ocs_342_2022',62,'spectrum_protect_subscription_and_support','documented_item','6.5. Caso o prazo de 10 (dez) dias úteis definido no item 6.4 não seja atendido, a Contratada estará sujeita à penalidade descrita na seção 8.').
et_source_paragraph('et_ocs_342_2022',63,'6.6. No ato das entregas descritas nos itens 6.4.1 e 6.4.2, o objeto será recebido provisoriamente mediante emissão pelo BNDES do Termo de Recebimento Provisório. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_source_item('et_ocs_342_2022',63,'6.6').
et_source_location('et_ocs_342_2022',63,pages([30,31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0063','Anexo I – item 6.6','6.6. No ato das entregas descritas nos itens 6.4.1 e 6.4.2, o objeto será recebido provisoriamente mediante emissão pelo BNDES do Termo de Recebimento Provisório. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
clause_of('c342_2022_et_0063','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0063','et_ocs_342_2022',paragraphs([63])).
et_provenance_page('c342_2022_et_0063','et_ocs_342_2022',pages([30,31])).
et_specification('et_ocs_342_2022',63,'spectrum_protect_subscription_and_support','documented_item','6.6. No ato das entregas descritas nos itens 6.4.1 e 6.4.2, o objeto será recebido provisoriamente mediante emissão pelo BNDES do Termo de Recebimento Provisório. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_source_paragraph('et_ocs_342_2022',64,'6.6.1. A Contratada será convocada a efetuar os ajustes em até 10 (dez) dias úteis, a contar da data da convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_source_item('et_ocs_342_2022',64,'6.6.1').
et_source_location('et_ocs_342_2022',64,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0064','Anexo I – item 6.6.1','6.6.1. A Contratada será convocada a efetuar os ajustes em até 10 (dez) dias úteis, a contar da data da convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
clause_of('c342_2022_et_0064','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0064','et_ocs_342_2022',paragraphs([64])).
et_provenance_page('c342_2022_et_0064','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',64,'spectrum_protect_subscription_and_support','documented_item','6.6.1. A Contratada será convocada a efetuar os ajustes em até 10 (dez) dias úteis, a contar da data da convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0053','Anexo I – item 6.6.1','6.6.1. A Contratada será convocada a efetuar os ajustes em até 10 (dez) dias úteis, a contar da data da convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
clause_of('c342_2022_norm_0053','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0053','et_ocs_342_2022',paragraphs([64])).
et_provenance_page('c342_2022_norm_0053','et_ocs_342_2022',pages([31])).
document_unit_parent('c342_2022_norm_0053','c342_2022_et_0064').
action_type('remedy_nonconformity').
action_label('remedy_nonconformity','remedy nonconformity').
et_legal_relation('c342_2022_norm_0053','duty_to_act','c342_2022_provider','remedy_nonconformity','upon_customer_notice','general').
et_action_target('c342_2022_norm_0053','remedy_nonconformity','contracted_scope').
et_clause_scope('c342_2022_norm_0053','general').
instance_of('c342_2022_lm_0053','duty_to_act').
instance_of('c342_2022_lm_0053','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0053','c342_2022_norm_0053').
legal_moment_bearer('c342_2022_lm_0053','c342_2022_provider').
legal_moment_action('c342_2022_lm_0053','remedy_nonconformity').
legal_moment_condition('c342_2022_lm_0053','upon_customer_notice').
legal_moment_part_of_agreement('c342_2022_lm_0053','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',65,'6.6.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_source_item('et_ocs_342_2022',65,'6.6.2').
et_source_location('et_ocs_342_2022',65,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0065','Anexo I – item 6.6.2','6.6.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
clause_of('c342_2022_et_0065','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0065','et_ocs_342_2022',paragraphs([65])).
et_provenance_page('c342_2022_et_0065','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',65,'spectrum_protect_subscription_and_support','documented_item','6.6.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_source_paragraph('et_ocs_342_2022',66,'6.6.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_source_item('et_ocs_342_2022',66,'6.6.3').
et_source_location('et_ocs_342_2022',66,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0066','Anexo I – item 6.6.3','6.6.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
clause_of('c342_2022_et_0066','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0066','et_ocs_342_2022',paragraphs([66])).
et_provenance_page('c342_2022_et_0066','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',66,'spectrum_protect_subscription_and_support','documented_item','6.6.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_source_paragraph('et_ocs_342_2022',67,'6.7. Verificado o atendimento das especificações, condições e obrigações previstas nesta Especificação Técnica, no Contrato e seus demais Anexos, o BNDES receberá definitivamente o objeto, em até 10 (dez) dias úteis, a contar do recebimento provisório, através da emissão do Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
et_source_item('et_ocs_342_2022',67,'6.7').
et_source_location('et_ocs_342_2022',67,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0067','Anexo I – item 6.7','6.7. Verificado o atendimento das especificações, condições e obrigações previstas nesta Especificação Técnica, no Contrato e seus demais Anexos, o BNDES receberá definitivamente o objeto, em até 10 (dez) dias úteis, a contar do recebimento provisório, através da emissão do Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
clause_of('c342_2022_et_0067','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0067','et_ocs_342_2022',paragraphs([67])).
et_provenance_page('c342_2022_et_0067','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',67,'spectrum_protect_subscription_and_support','documented_item','6.7. Verificado o atendimento das especificações, condições e obrigações previstas nesta Especificação Técnica, no Contrato e seus demais Anexos, o BNDES receberá definitivamente o objeto, em até 10 (dez) dias úteis, a contar do recebimento provisório, através da emissão do Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0054','Anexo I – item 6.7','6.7. Verificado o atendimento das especificações, condições e obrigações previstas nesta Especificação Técnica, no Contrato e seus demais Anexos, o BNDES receberá definitivamente o objeto, em até 10 (dez) dias úteis, a contar do recebimento provisório, através da emissão do Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
clause_of('c342_2022_norm_0054','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0054','et_ocs_342_2022',paragraphs([67])).
et_provenance_page('c342_2022_norm_0054','et_ocs_342_2022',pages([31])).
document_unit_parent('c342_2022_norm_0054','c342_2022_et_0067').
action_type('issue_definitive_acceptance').
action_label('issue_definitive_acceptance','issue definitive acceptance').
et_legal_relation('c342_2022_norm_0054','duty_to_act','c342_2022_customer','issue_definitive_acceptance','if_specifications_met','general').
et_action_target('c342_2022_norm_0054','issue_definitive_acceptance','contracted_scope').
et_clause_scope('c342_2022_norm_0054','general').
instance_of('c342_2022_lm_0054','duty_to_act').
instance_of('c342_2022_lm_0054','sc_burden_or_lack').
legal_moment_source('c342_2022_lm_0054','c342_2022_norm_0054').
legal_moment_bearer('c342_2022_lm_0054','c342_2022_customer').
legal_moment_action('c342_2022_lm_0054','issue_definitive_acceptance').
legal_moment_condition('c342_2022_lm_0054','if_specifications_met').
legal_moment_part_of_agreement('c342_2022_lm_0054','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',68,'6.7.1. Constitui condição indispensável para a realização dos pagamentos previstos no Contrato;').
et_source_item('et_ocs_342_2022',68,'6.7.1').
et_source_location('et_ocs_342_2022',68,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0068','Anexo I – item 6.7.1','6.7.1. Constitui condição indispensável para a realização dos pagamentos previstos no Contrato;').
clause_of('c342_2022_et_0068','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0068','et_ocs_342_2022',paragraphs([68])).
et_provenance_page('c342_2022_et_0068','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',68,'spectrum_protect_subscription_and_support','documented_item','6.7.1. Constitui condição indispensável para a realização dos pagamentos previstos no Contrato;').
et_source_paragraph('et_ocs_342_2022',69,'6.7.2. Não exclui a responsabilidade da Contratada por vícios revelados posteriormente, nem pela garantia dos produtos entregues e/ou dos serviços realizados.').
et_source_item('et_ocs_342_2022',69,'6.7.2').
et_source_location('et_ocs_342_2022',69,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0069','Anexo I – item 6.7.2','6.7.2. Não exclui a responsabilidade da Contratada por vícios revelados posteriormente, nem pela garantia dos produtos entregues e/ou dos serviços realizados.').
clause_of('c342_2022_et_0069','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0069','et_ocs_342_2022',paragraphs([69])).
et_provenance_page('c342_2022_et_0069','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',69,'spectrum_protect_subscription_and_support','documented_item','6.7.2. Não exclui a responsabilidade da Contratada por vícios revelados posteriormente, nem pela garantia dos produtos entregues e/ou dos serviços realizados.').
et_source_paragraph('et_ocs_342_2022',70,'7. NÍVEIS MÍNIMOS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_342_2022',70,'7').
et_source_location('et_ocs_342_2022',70,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0070','Anexo I – item 7','7. NÍVEIS MÍNIMOS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c342_2022_et_0070','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0070','et_ocs_342_2022',paragraphs([70])).
et_provenance_page('c342_2022_et_0070','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',70,'spectrum_protect_subscription_and_support','documented_item','7. NÍVEIS MÍNIMOS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_paragraph('et_ocs_342_2022',71,'7.1. Níveis mínimos de serviço.').
et_source_item('et_ocs_342_2022',71,'7.1').
et_source_location('et_ocs_342_2022',71,pages([31])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0071','Anexo I – item 7.1','7.1. Níveis mínimos de serviço.').
clause_of('c342_2022_et_0071','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0071','et_ocs_342_2022',paragraphs([71])).
et_provenance_page('c342_2022_et_0071','et_ocs_342_2022',pages([31])).
et_specification('et_ocs_342_2022',71,'spectrum_protect_subscription_and_support','documented_item','7.1. Níveis mínimos de serviço.').
et_source_paragraph('et_ocs_342_2022',72,'7.1.1. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade. A Contratada deverá respeitar os seguintes níveis mínimos de serviço: Severidade Descrição Resumida Tempo de Reação - Serviço inoperante, não sendo possível realizar nenhuma operação de backup ou restore. 2 (duas) horas 1 (Crítica) - Falha disseminada comprometendo a (disponibilidade 24x7) operação de parte considerável do serviço; - Degradação elevada que impede a realização do serviço de backup diário de 2 (Alta) 2 (duas) horas comerciais todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha localizada que compromete a operação de parte reduzida do serviço; 3 (Média) - Degradação que não impede a 2 (duas) horas comerciais realização do serviço de backup diário de todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha em funcionalidade que não impede a execução do serviço; 4 (Baixa) 2 (duas) horas comerciais - Degradação que não impede a realização do serviço; - Consulta técnica.').
et_source_item('et_ocs_342_2022',72,'7.1.1').
et_source_location('et_ocs_342_2022',72,pages([31,32])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0072','Anexo I – item 7.1.1','7.1.1. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade. A Contratada deverá respeitar os seguintes níveis mínimos de serviço: Severidade Descrição Resumida Tempo de Reação - Serviço inoperante, não sendo possível realizar nenhuma operação de backup ou restore. 2 (duas) horas 1 (Crítica) - Falha disseminada comprometendo a (disponibilidade 24x7) operação de parte considerável do serviço; - Degradação elevada que impede a realização do serviço de backup diário de 2 (Alta) 2 (duas) horas comerciais todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha localizada que compromete a operação de parte reduzida do serviço; 3 (Média) - Degradação que não impede a 2 (duas) horas comerciais realização do serviço de backup diário de todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha em funcionalidade que não impede a execução do serviço; 4 (Baixa) 2 (duas) horas comerciais - Degradação que não impede a realização do serviço; - Consulta técnica.').
clause_of('c342_2022_et_0072','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0072','et_ocs_342_2022',paragraphs([72])).
et_provenance_page('c342_2022_et_0072','et_ocs_342_2022',pages([31,32])).
et_specification('et_ocs_342_2022',72,'spectrum_protect_subscription_and_support','documented_item','7.1.1. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade. A Contratada deverá respeitar os seguintes níveis mínimos de serviço: Severidade Descrição Resumida Tempo de Reação - Serviço inoperante, não sendo possível realizar nenhuma operação de backup ou restore. 2 (duas) horas 1 (Crítica) - Falha disseminada comprometendo a (disponibilidade 24x7) operação de parte considerável do serviço; - Degradação elevada que impede a realização do serviço de backup diário de 2 (Alta) 2 (duas) horas comerciais todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha localizada que compromete a operação de parte reduzida do serviço; 3 (Média) - Degradação que não impede a 2 (duas) horas comerciais realização do serviço de backup diário de todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha em funcionalidade que não impede a execução do serviço; 4 (Baixa) 2 (duas) horas comerciais - Degradação que não impede a realização do serviço; - Consulta técnica.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0055','Anexo I – item 7.1.1','7.1.1. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade. A Contratada deverá respeitar os seguintes níveis mínimos de serviço: Severidade Descrição Resumida Tempo de Reação - Serviço inoperante, não sendo possível realizar nenhuma operação de backup ou restore. 2 (duas) horas 1 (Crítica) - Falha disseminada comprometendo a (disponibilidade 24x7) operação de parte considerável do serviço; - Degradação elevada que impede a realização do serviço de backup diário de 2 (Alta) 2 (duas) horas comerciais todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha localizada que compromete a operação de parte reduzida do serviço; 3 (Média) - Degradação que não impede a 2 (duas) horas comerciais realização do serviço de backup diário de todo o ambiente dentro de uma janela de 24 (vinte e quatro) horas. - Falha em funcionalidade que não impede a execução do serviço; 4 (Baixa) 2 (duas) horas comerciais - Degradação que não impede a realização do serviço; - Consulta técnica.').
clause_of('c342_2022_norm_0055','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0055','et_ocs_342_2022',paragraphs([72])).
et_provenance_page('c342_2022_norm_0055','et_ocs_342_2022',pages([31,32])).
document_unit_parent('c342_2022_norm_0055','c342_2022_et_0072').
action_type('observe_service_levels_for_ticket_severity').
action_label('observe_service_levels_for_ticket_severity','observe service levels for ticket severity').
et_legal_relation('c342_2022_norm_0055','duty_to_act','c342_2022_provider','observe_service_levels_for_ticket_severity','none','general').
et_action_target('c342_2022_norm_0055','observe_service_levels_for_ticket_severity','contracted_technical_support').
et_clause_scope('c342_2022_norm_0055','general').
instance_of('c342_2022_lm_0055','duty_to_act').
instance_of('c342_2022_lm_0055','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0055','c342_2022_norm_0055').
legal_moment_bearer('c342_2022_lm_0055','c342_2022_provider').
legal_moment_action('c342_2022_lm_0055','observe_service_levels_for_ticket_severity').
legal_moment_condition('c342_2022_lm_0055','none').
legal_moment_part_of_agreement('c342_2022_lm_0055','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0055','duty_to_act','c342_2022_provider','observe_service_levels_for_ticket_severity').
et_source_paragraph('et_ocs_342_2022',73,'7.1.1.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática;').
et_source_item('et_ocs_342_2022',73,'7.1.1.1').
et_source_location('et_ocs_342_2022',73,pages([32])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0073','Anexo I – item 7.1.1.1','7.1.1.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática;').
clause_of('c342_2022_et_0073','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0073','et_ocs_342_2022',paragraphs([73])).
et_provenance_page('c342_2022_et_0073','et_ocs_342_2022',pages([32])).
et_specification('et_ocs_342_2022',73,'spectrum_protect_subscription_and_support','documented_item','7.1.1.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática;').
et_source_paragraph('et_ocs_342_2022',74,'7.1.1.2. Deverá ser considerado como disponibilidade 24x7 o atendimento 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados.').
et_source_item('et_ocs_342_2022',74,'7.1.1.2').
et_source_location('et_ocs_342_2022',74,pages([32])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0074','Anexo I – item 7.1.1.2','7.1.1.2. Deverá ser considerado como disponibilidade 24x7 o atendimento 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados.').
clause_of('c342_2022_et_0074','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0074','et_ocs_342_2022',paragraphs([74])).
et_provenance_page('c342_2022_et_0074','et_ocs_342_2022',pages([32])).
et_specification('et_ocs_342_2022',74,'spectrum_protect_subscription_and_support','documented_item','7.1.1.2. Deverá ser considerado como disponibilidade 24x7 o atendimento 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados.').
et_source_paragraph('et_ocs_342_2022',75,'7.1.1.3. Deverá ser considerado como disponibilidade em horário comercial o período compreendido em dias úteis entre 09:00 e 18:00 do horário de Brasília.').
et_source_item('et_ocs_342_2022',75,'7.1.1.3').
et_source_location('et_ocs_342_2022',75,pages([32])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0075','Anexo I – item 7.1.1.3','7.1.1.3. Deverá ser considerado como disponibilidade em horário comercial o período compreendido em dias úteis entre 09:00 e 18:00 do horário de Brasília.').
clause_of('c342_2022_et_0075','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0075','et_ocs_342_2022',paragraphs([75])).
et_provenance_page('c342_2022_et_0075','et_ocs_342_2022',pages([32])).
et_specification('et_ocs_342_2022',75,'spectrum_protect_subscription_and_support','documented_item','7.1.1.3. Deverá ser considerado como disponibilidade em horário comercial o período compreendido em dias úteis entre 09:00 e 18:00 do horário de Brasília.').
et_source_paragraph('et_ocs_342_2022',76,'7.1.2. A Contratada deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da Contratada (tempo de reação) e indicação de nível de serviço atendido ou não.').
et_source_item('et_ocs_342_2022',76,'7.1.2').
et_source_location('et_ocs_342_2022',76,pages([32,33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0076','Anexo I – item 7.1.2','7.1.2. A Contratada deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da Contratada (tempo de reação) e indicação de nível de serviço atendido ou não.').
clause_of('c342_2022_et_0076','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0076','et_ocs_342_2022',paragraphs([76])).
et_provenance_page('c342_2022_et_0076','et_ocs_342_2022',pages([32,33])).
et_specification('et_ocs_342_2022',76,'spectrum_protect_subscription_and_support','documented_item','7.1.2. A Contratada deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da Contratada (tempo de reação) e indicação de nível de serviço atendido ou não.').
et_source_paragraph('et_ocs_342_2022',77,'7.1.3. A Contratada deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive os sistemas eletrônicos que os registrem.').
et_source_item('et_ocs_342_2022',77,'7.1.3').
et_source_location('et_ocs_342_2022',77,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0077','Anexo I – item 7.1.3','7.1.3. A Contratada deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive os sistemas eletrônicos que os registrem.').
clause_of('c342_2022_et_0077','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0077','et_ocs_342_2022',paragraphs([77])).
et_provenance_page('c342_2022_et_0077','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',77,'spectrum_protect_subscription_and_support','documented_item','7.1.3. A Contratada deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive os sistemas eletrônicos que os registrem.').
et_source_paragraph('et_ocs_342_2022',78,'7.2. Ajustes de pagamento').
et_source_item('et_ocs_342_2022',78,'7.2').
et_source_location('et_ocs_342_2022',78,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0078','Anexo I – item 7.2','7.2. Ajustes de pagamento').
clause_of('c342_2022_et_0078','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0078','et_ocs_342_2022',paragraphs([78])).
et_provenance_page('c342_2022_et_0078','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',78,'spectrum_protect_subscription_and_support','documented_item','7.2. Ajustes de pagamento').
et_source_paragraph('et_ocs_342_2022',79,'7.2.1. Na hipótese da Contratada, por problemas alheios ao BNDES, deixar de garantir os níveis de serviço mínimos previstos no item 7.1, ficará sujeita à aplicação dos seguintes descontos na fatura anual do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte), calculados sobre o valor dela: Percentual de desconto por Severidade hora excedente para início do atendimento 1 (Crítica) 0,5% por hora corrida 2 (Alta) 0,2% por hora comercial 3 (Média) 0,05% por hora comercial 4 (Baixa) 0,02% por hora comercial').
et_source_item('et_ocs_342_2022',79,'7.2.1').
et_source_location('et_ocs_342_2022',79,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0079','Anexo I – item 7.2.1','7.2.1. Na hipótese da Contratada, por problemas alheios ao BNDES, deixar de garantir os níveis de serviço mínimos previstos no item 7.1, ficará sujeita à aplicação dos seguintes descontos na fatura anual do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte), calculados sobre o valor dela: Percentual de desconto por Severidade hora excedente para início do atendimento 1 (Crítica) 0,5% por hora corrida 2 (Alta) 0,2% por hora comercial 3 (Média) 0,05% por hora comercial 4 (Baixa) 0,02% por hora comercial').
clause_of('c342_2022_et_0079','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0079','et_ocs_342_2022',paragraphs([79])).
et_provenance_page('c342_2022_et_0079','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',79,'spectrum_protect_subscription_and_support','documented_item','7.2.1. Na hipótese da Contratada, por problemas alheios ao BNDES, deixar de garantir os níveis de serviço mínimos previstos no item 7.1, ficará sujeita à aplicação dos seguintes descontos na fatura anual do serviço de atualização e suporte técnico (S&S – Subscrição e Suporte), calculados sobre o valor dela: Percentual de desconto por Severidade hora excedente para início do atendimento 1 (Crítica) 0,5% por hora corrida 2 (Alta) 0,2% por hora comercial 3 (Média) 0,05% por hora comercial 4 (Baixa) 0,02% por hora comercial').
et_source_paragraph('et_ocs_342_2022',80,'7.2.2. Os percentuais de desconto estipulados na tabela do item 7.2.1 serão aplicados por hora excedente aos prazos estabelecidos no item 7.1, sobre a parcela anual do serviço.').
et_source_item('et_ocs_342_2022',80,'7.2.2').
et_source_location('et_ocs_342_2022',80,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0080','Anexo I – item 7.2.2','7.2.2. Os percentuais de desconto estipulados na tabela do item 7.2.1 serão aplicados por hora excedente aos prazos estabelecidos no item 7.1, sobre a parcela anual do serviço.').
clause_of('c342_2022_et_0080','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0080','et_ocs_342_2022',paragraphs([80])).
et_provenance_page('c342_2022_et_0080','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',80,'spectrum_protect_subscription_and_support','documented_item','7.2.2. Os percentuais de desconto estipulados na tabela do item 7.2.1 serão aplicados por hora excedente aos prazos estabelecidos no item 7.1, sobre a parcela anual do serviço.').
et_source_paragraph('et_ocs_342_2022',81,'7.2.3. Em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_item('et_ocs_342_2022',81,'7.2.3').
et_source_location('et_ocs_342_2022',81,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0081','Anexo I – item 7.2.3','7.2.3. Em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
clause_of('c342_2022_et_0081','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0081','et_ocs_342_2022',paragraphs([81])).
et_provenance_page('c342_2022_et_0081','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',81,'spectrum_protect_subscription_and_support','documented_item','7.2.3. Em caso de frações de hora, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_paragraph('et_ocs_342_2022',82,'7.2.4. Os tempos e, consequentemente, seus descontos serão contabilizados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_342_2022',82,'7.2.4').
et_source_location('et_ocs_342_2022',82,pages([33])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0082','Anexo I – item 7.2.4','7.2.4. Os tempos e, consequentemente, seus descontos serão contabilizados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c342_2022_et_0082','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0082','et_ocs_342_2022',paragraphs([82])).
et_provenance_page('c342_2022_et_0082','et_ocs_342_2022',pages([33])).
et_specification('et_ocs_342_2022',82,'spectrum_protect_subscription_and_support','documented_item','7.2.4. Os tempos e, consequentemente, seus descontos serão contabilizados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_paragraph('et_ocs_342_2022',83,'7.2.5. Os descontos serão efetuados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência da violação dos níveis de serviço.').
et_source_item('et_ocs_342_2022',83,'7.2.5').
et_source_location('et_ocs_342_2022',83,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0083','Anexo I – item 7.2.5','7.2.5. Os descontos serão efetuados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência da violação dos níveis de serviço.').
clause_of('c342_2022_et_0083','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0083','et_ocs_342_2022',paragraphs([83])).
et_provenance_page('c342_2022_et_0083','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',83,'spectrum_protect_subscription_and_support','documented_item','7.2.5. Os descontos serão efetuados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência da violação dos níveis de serviço.').
et_source_paragraph('et_ocs_342_2022',84,'7.2.6. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_item('et_ocs_342_2022',84,'7.2.6').
et_source_location('et_ocs_342_2022',84,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0084','Anexo I – item 7.2.6','7.2.6. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of('c342_2022_et_0084','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0084','et_ocs_342_2022',paragraphs([84])).
et_provenance_page('c342_2022_et_0084','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',84,'spectrum_protect_subscription_and_support','documented_item','7.2.6. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_paragraph('et_ocs_342_2022',85,'7.2.7. Os descontos serão limitados a 15% (quinze por cento) do valor da fatura anual. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um ano, além da aplicação de tais ajustes, a Contratada estará sujeita às penalidades previstas na seção 8.').
et_source_item('et_ocs_342_2022',85,'7.2.7').
et_source_location('et_ocs_342_2022',85,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0085','Anexo I – item 7.2.7','7.2.7. Os descontos serão limitados a 15% (quinze por cento) do valor da fatura anual. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um ano, além da aplicação de tais ajustes, a Contratada estará sujeita às penalidades previstas na seção 8.').
clause_of('c342_2022_et_0085','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0085','et_ocs_342_2022',paragraphs([85])).
et_provenance_page('c342_2022_et_0085','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',85,'spectrum_protect_subscription_and_support','documented_item','7.2.7. Os descontos serão limitados a 15% (quinze por cento) do valor da fatura anual. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um ano, além da aplicação de tais ajustes, a Contratada estará sujeita às penalidades previstas na seção 8.').
et_source_paragraph('et_ocs_342_2022',86,'8. PENALIDADES').
et_source_item('et_ocs_342_2022',86,'8').
et_source_location('et_ocs_342_2022',86,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0086','Anexo I – item 8','8. PENALIDADES').
clause_of('c342_2022_et_0086','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0086','et_ocs_342_2022',paragraphs([86])).
et_provenance_page('c342_2022_et_0086','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',86,'spectrum_protect_subscription_and_support','documented_item','8. PENALIDADES').
et_source_paragraph('et_ocs_342_2022',87,'8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_342_2022',87,'8.1').
et_source_location('et_ocs_342_2022',87,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0087','Anexo I – item 8.1','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c342_2022_et_0087','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0087','et_ocs_342_2022',paragraphs([87])).
et_provenance_page('c342_2022_et_0087','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',87,'spectrum_protect_subscription_and_support','documented_item','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_paragraph('et_ocs_342_2022',88,'8.1.1. Advertência;').
et_source_item('et_ocs_342_2022',88,'8.1.1').
et_source_location('et_ocs_342_2022',88,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0088','Anexo I – item 8.1.1','8.1.1. Advertência;').
clause_of('c342_2022_et_0088','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0088','et_ocs_342_2022',paragraphs([88])).
et_provenance_page('c342_2022_et_0088','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',88,'spectrum_protect_subscription_and_support','documented_item','8.1.1. Advertência;').
et_source_paragraph('et_ocs_342_2022',89,'8.1.2. Multa de 0,5% por dia ocorrido de atraso na ativação do serviço de atualização e suporte técnico junto à IBM, aplicada sobre o valor da parcela anual, limitada a 10% do valor global do contrato.').
et_source_item('et_ocs_342_2022',89,'8.1.2').
et_source_location('et_ocs_342_2022',89,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0089','Anexo I – item 8.1.2','8.1.2. Multa de 0,5% por dia ocorrido de atraso na ativação do serviço de atualização e suporte técnico junto à IBM, aplicada sobre o valor da parcela anual, limitada a 10% do valor global do contrato.').
clause_of('c342_2022_et_0089','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0089','et_ocs_342_2022',paragraphs([89])).
et_provenance_page('c342_2022_et_0089','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',89,'spectrum_protect_subscription_and_support','documented_item','8.1.2. Multa de 0,5% por dia ocorrido de atraso na ativação do serviço de atualização e suporte técnico junto à IBM, aplicada sobre o valor da parcela anual, limitada a 10% do valor global do contrato.').
et_source_paragraph('et_ocs_342_2022',90,'8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de obrigações contratuais, e;').
et_source_item('et_ocs_342_2022',90,'8.1.3').
et_source_location('et_ocs_342_2022',90,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0090','Anexo I – item 8.1.3','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de obrigações contratuais, e;').
clause_of('c342_2022_et_0090','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0090','et_ocs_342_2022',paragraphs([90])).
et_provenance_page('c342_2022_et_0090','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',90,'spectrum_protect_subscription_and_support','documented_item','8.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do descumprimento de obrigações contratuais, e;').
et_source_paragraph('et_ocs_342_2022',91,'8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_342_2022',91,'8.1.4').
et_source_location('et_ocs_342_2022',91,pages([34])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0091','Anexo I – item 8.1.4','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c342_2022_et_0091','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0091','et_ocs_342_2022',paragraphs([91])).
et_provenance_page('c342_2022_et_0091','et_ocs_342_2022',pages([34])).
et_specification('et_ocs_342_2022',91,'spectrum_protect_subscription_and_support','documented_item','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_source_paragraph('et_ocs_342_2022',92,'8.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_342_2022',92,'8.2').
et_source_location('et_ocs_342_2022',92,pages([35])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0092','Anexo I – item 8.2','8.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c342_2022_et_0092','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0092','et_ocs_342_2022',paragraphs([92])).
et_provenance_page('c342_2022_et_0092','et_ocs_342_2022',pages([35])).
et_specification('et_ocs_342_2022',92,'spectrum_protect_subscription_and_support','documented_item','8.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_paragraph('et_ocs_342_2022',93,'9. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_342_2022',93,'9').
et_source_location('et_ocs_342_2022',93,pages([35])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0093','Anexo I – item 9','9. VIGÊNCIA CONTRATUAL').
clause_of('c342_2022_et_0093','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0093','et_ocs_342_2022',paragraphs([93])).
et_provenance_page('c342_2022_et_0093','et_ocs_342_2022',pages([35])).
et_specification('et_ocs_342_2022',93,'spectrum_protect_subscription_and_support','documented_item','9. VIGÊNCIA CONTRATUAL').
et_source_paragraph('et_ocs_342_2022',94,'9.1. O Contrato terá duração de 24 (vinte e quatro) meses, com início na data de sua assinatura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
et_source_item('et_ocs_342_2022',94,'9.1').
et_source_location('et_ocs_342_2022',94,pages([35])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0094','Anexo I – item 9.1','9.1. O Contrato terá duração de 24 (vinte e quatro) meses, com início na data de sua assinatura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
clause_of('c342_2022_et_0094','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0094','et_ocs_342_2022',paragraphs([94])).
et_provenance_page('c342_2022_et_0094','et_ocs_342_2022',pages([35])).
et_specification('et_ocs_342_2022',94,'spectrum_protect_subscription_and_support','documented_item','9.1. O Contrato terá duração de 24 (vinte e quatro) meses, com início na data de sua assinatura, com possibilidade de prorrogações sucessivas até o limite de 60 (sessenta) meses.').
et_source_paragraph('et_ocs_342_2022',95,'10. VALOR MÁXIMO ESTIMADO PARA A CONTRATAÇÃO').
et_source_item('et_ocs_342_2022',95,'10').
et_source_location('et_ocs_342_2022',95,pages([35])).
et_tender_requirement('et_ocs_342_2022',95,'10. VALOR MÁXIMO ESTIMADO PARA A CONTRATAÇÃO').
et_source_paragraph('et_ocs_342_2022',96,'10.1. O valor global máximo estimado para a contratação é de R$ 2.353.641,60 (dois milhões, trezentos e cinquenta e três, seiscentos e quarenta e um reais e sessenta centavos), sendo respeitados os valores máximos por item, a saber:').
et_source_item('et_ocs_342_2022',96,'10.1').
et_source_location('et_ocs_342_2022',96,pages([35])).
et_tender_requirement('et_ocs_342_2022',96,'10.1. O valor global máximo estimado para a contratação é de R$ 2.353.641,60 (dois milhões, trezentos e cinquenta e três, seiscentos e quarenta e um reais e sessenta centavos), sendo respeitados os valores máximos por item, a saber:').
et_source_paragraph('et_ocs_342_2022',97,'10.2. Devem ser observados os valores unitários máximos e global descritos na tabela seguir: Valor unitário Valor Global estimado Item Qtde. Anos anual estimado R$ R$ IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) Annual SWSubscription & Support Renewal 11.220 2 33,35 784.374,00 IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 4.024 2 86,08 692.771,84 IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 1.320 2 176,00 464.640,00 IBM Spectrum Protect for 294 1 Mail 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 238 1 96,52 51.348,64 IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 7.908 2 25,07 396.507,12 TOTAL 2.353.641,60').
et_source_item('et_ocs_342_2022',97,'10.2').
et_source_location('et_ocs_342_2022',97,pages([35,36])).
et_tender_requirement('et_ocs_342_2022',97,'10.2. Devem ser observados os valores unitários máximos e global descritos na tabela seguir: Valor unitário Valor Global estimado Item Qtde. Anos anual estimado R$ R$ IBM Spectrum Protect Extended Edition 10 Processor Value Units (PVUs) Annual SWSubscription & Support Renewal 11.220 2 33,35 784.374,00 IBM Spectrum Protect for Databases 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 4.024 2 86,08 692.771,84 IBM Spectrum Protect for Enterprise Resource Planning 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 1.320 2 176,00 464.640,00 IBM Spectrum Protect for 294 1 Mail 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 238 1 96,52 51.348,64 IBM Spectrum Protect for Virtual Environments 10 Processor Value Units (PVUs) Annual SW Subscription & Support Renewal 7.908 2 25,07 396.507,12 TOTAL 2.353.641,60').
et_source_paragraph('et_ocs_342_2022',98,'11. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_342_2022',98,'11').
et_source_location('et_ocs_342_2022',98,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0098','Anexo I – item 11','11. CONDIÇÕES DE PAGAMENTO').
clause_of('c342_2022_et_0098','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0098','et_ocs_342_2022',paragraphs([98])).
et_provenance_page('c342_2022_et_0098','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',98,'spectrum_protect_subscription_and_support','documented_item','11. CONDIÇÕES DE PAGAMENTO').
et_source_paragraph('et_ocs_342_2022',99,'11.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
et_source_item('et_ocs_342_2022',99,'11.1').
et_source_location('et_ocs_342_2022',99,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0099','Anexo I – item 11.1','11.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
clause_of('c342_2022_et_0099','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0099','et_ocs_342_2022',paragraphs([99])).
et_provenance_page('c342_2022_et_0099','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',99,'spectrum_protect_subscription_and_support','documented_item','11.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
et_source_paragraph('et_ocs_342_2022',100,'11.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
et_source_item('et_ocs_342_2022',100,'11.1.1').
et_source_location('et_ocs_342_2022',100,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0100','Anexo I – item 11.1.1','11.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
clause_of('c342_2022_et_0100','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0100','et_ocs_342_2022',paragraphs([100])).
et_provenance_page('c342_2022_et_0100','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',100,'spectrum_protect_subscription_and_support','documented_item','11.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
et_source_paragraph('et_ocs_342_2022',101,'11.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
et_source_item('et_ocs_342_2022',101,'11.1.2').
et_source_location('et_ocs_342_2022',101,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0101','Anexo I – item 11.1.2','11.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
clause_of('c342_2022_et_0101','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0101','et_ocs_342_2022',paragraphs([101])).
et_provenance_page('c342_2022_et_0101','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',101,'spectrum_protect_subscription_and_support','documented_item','11.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
et_source_paragraph('et_ocs_342_2022',102,'11.2. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
et_source_item('et_ocs_342_2022',102,'11.2').
et_source_location('et_ocs_342_2022',102,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0102','Anexo I – item 11.2','11.2. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
clause_of('c342_2022_et_0102','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0102','et_ocs_342_2022',paragraphs([102])).
et_provenance_page('c342_2022_et_0102','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',102,'spectrum_protect_subscription_and_support','documented_item','11.2. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela Contratada.').
et_source_paragraph('et_ocs_342_2022',103,'11.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamento, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_source_item('et_ocs_342_2022',103,'11.3').
et_source_location('et_ocs_342_2022',103,pages([36])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0103','Anexo I – item 11.3','11.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamento, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
clause_of('c342_2022_et_0103','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0103','et_ocs_342_2022',paragraphs([103])).
et_provenance_page('c342_2022_et_0103','et_ocs_342_2022',pages([36])).
et_specification('et_ocs_342_2022',103,'spectrum_protect_subscription_and_support','documented_item','11.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamento, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_source_paragraph('et_ocs_342_2022',104,'12. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_342_2022',104,'12').
et_source_location('et_ocs_342_2022',104,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0104','Anexo I – item 12','12. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c342_2022_et_0104','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0104','et_ocs_342_2022',paragraphs([104])).
et_provenance_page('c342_2022_et_0104','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',104,'spectrum_protect_subscription_and_support','documented_item','12. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_paragraph('et_ocs_342_2022',105,'12.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_342_2022',105,'12.1').
et_source_location('et_ocs_342_2022',105,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0105','Anexo I – item 12.1','12.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
clause_of('c342_2022_et_0105','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0105','et_ocs_342_2022',paragraphs([105])).
et_provenance_page('c342_2022_et_0105','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',105,'spectrum_protect_subscription_and_support','documented_item','12.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_paragraph('et_ocs_342_2022',106,'12.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_source_item('et_ocs_342_2022',106,'12.2').
et_source_location('et_ocs_342_2022',106,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0106','Anexo I – item 12.2','12.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
clause_of('c342_2022_et_0106','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0106','et_ocs_342_2022',paragraphs([106])).
et_provenance_page('c342_2022_et_0106','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',106,'spectrum_protect_subscription_and_support','documented_item','12.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_source_paragraph('et_ocs_342_2022',107,'13. GARANTIA CONTRATUAL').
et_source_item('et_ocs_342_2022',107,'13').
et_source_location('et_ocs_342_2022',107,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0107','Anexo I – item 13','13. GARANTIA CONTRATUAL').
clause_of('c342_2022_et_0107','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0107','et_ocs_342_2022',paragraphs([107])).
et_provenance_page('c342_2022_et_0107','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',107,'spectrum_protect_subscription_and_support','documented_item','13. GARANTIA CONTRATUAL').
et_source_paragraph('et_ocs_342_2022',108,'13.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_source_item('et_ocs_342_2022',108,'13.1').
et_source_location('et_ocs_342_2022',108,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0108','Anexo I – item 13.1','13.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c342_2022_et_0108','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0108','et_ocs_342_2022',paragraphs([108])).
et_provenance_page('c342_2022_et_0108','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',108,'spectrum_protect_subscription_and_support','documented_item','13.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0056','Anexo I – item 13.1','13.1. A Contratada deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% (cinco por cento) do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c342_2022_norm_0056','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0056','et_ocs_342_2022',paragraphs([108])).
et_provenance_page('c342_2022_norm_0056','et_ocs_342_2022',pages([37])).
document_unit_parent('c342_2022_norm_0056','c342_2022_et_0108').
action_type('provide_contract_performance_guarantee').
action_label('provide_contract_performance_guarantee','provide contract performance guarantee').
et_legal_relation('c342_2022_norm_0056','duty_to_act','c342_2022_provider','provide_contract_performance_guarantee','none','general').
et_action_target('c342_2022_norm_0056','provide_contract_performance_guarantee','contract_performance_guarantee').
et_clause_scope('c342_2022_norm_0056','general').
instance_of('c342_2022_lm_0056','duty_to_act').
instance_of('c342_2022_lm_0056','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0056','c342_2022_norm_0056').
legal_moment_bearer('c342_2022_lm_0056','c342_2022_provider').
legal_moment_action('c342_2022_lm_0056','provide_contract_performance_guarantee').
legal_moment_condition('c342_2022_lm_0056','none').
legal_moment_part_of_agreement('c342_2022_lm_0056','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0056','duty_to_act','c342_2022_provider','provide_contract_performance_guarantee').
et_source_paragraph('et_ocs_342_2022',109,'14. CONFIDENCIALIDADE').
et_source_item('et_ocs_342_2022',109,'14').
et_source_location('et_ocs_342_2022',109,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0109','Anexo I – item 14','14. CONFIDENCIALIDADE').
clause_of('c342_2022_et_0109','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0109','et_ocs_342_2022',paragraphs([109])).
et_provenance_page('c342_2022_et_0109','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',109,'spectrum_protect_subscription_and_support','documented_item','14. CONFIDENCIALIDADE').
et_source_paragraph('et_ocs_342_2022',110,'14.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
et_source_item('et_ocs_342_2022',110,'14.1').
et_source_location('et_ocs_342_2022',110,pages([37])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0110','Anexo I – item 14.1','14.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c342_2022_et_0110','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0110','et_ocs_342_2022',paragraphs([110])).
et_provenance_page('c342_2022_et_0110','et_ocs_342_2022',pages([37])).
et_specification('et_ocs_342_2022',110,'spectrum_protect_subscription_and_support','documented_item','14.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0057','Anexo I – item 14.1','14.1. Caso a Contratada venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c342_2022_norm_0057','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0057','et_ocs_342_2022',paragraphs([110])).
et_provenance_page('c342_2022_norm_0057','et_ocs_342_2022',pages([37])).
document_unit_parent('c342_2022_norm_0057','c342_2022_et_0110').
action_type('maintain_confidentiality_and_instruct_assigned_professionals').
action_label('maintain_confidentiality_and_instruct_assigned_professionals','maintain confidentiality and instruct assigned professionals').
et_legal_relation('c342_2022_norm_0057','duty_to_act','c342_2022_provider','maintain_confidentiality_and_instruct_assigned_professionals','if_accessed','general').
et_action_target('c342_2022_norm_0057','maintain_confidentiality_and_instruct_assigned_professionals','customer_confidential_data').
et_clause_scope('c342_2022_norm_0057','general').
instance_of('c342_2022_lm_0057','duty_to_act').
instance_of('c342_2022_lm_0057','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0057','c342_2022_norm_0057').
legal_moment_bearer('c342_2022_lm_0057','c342_2022_provider').
legal_moment_action('c342_2022_lm_0057','maintain_confidentiality_and_instruct_assigned_professionals').
legal_moment_condition('c342_2022_lm_0057','if_accessed').
legal_moment_part_of_agreement('c342_2022_lm_0057','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',111,'15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_342_2022',111,'15').
et_source_location('et_ocs_342_2022',111,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0111','Anexo I – item 15','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c342_2022_et_0111','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0111','et_ocs_342_2022',paragraphs([111])).
et_provenance_page('c342_2022_et_0111','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',111,'spectrum_protect_subscription_and_support','documented_item','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_paragraph('et_ocs_342_2022',112,'15.1. Além de outras obrigações estabelecidas no Edital e nos seus demais Anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
et_source_item('et_ocs_342_2022',112,'15.1').
et_source_location('et_ocs_342_2022',112,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0112','Anexo I – item 15.1','15.1. Além de outras obrigações estabelecidas no Edital e nos seus demais Anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
clause_of('c342_2022_et_0112','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0112','et_ocs_342_2022',paragraphs([112])).
et_provenance_page('c342_2022_et_0112','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',112,'spectrum_protect_subscription_and_support','documented_item','15.1. Além de outras obrigações estabelecidas no Edital e nos seus demais Anexos, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei nº 13.303/2016, constituem obrigações da Contratada:').
et_source_paragraph('et_ocs_342_2022',113,'15.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_342_2022',113,'15.1.1').
et_source_location('et_ocs_342_2022',113,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0113','Anexo I – item 15.1.1','15.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c342_2022_et_0113','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0113','et_ocs_342_2022',paragraphs([113])).
et_provenance_page('c342_2022_et_0113','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',113,'spectrum_protect_subscription_and_support','documented_item','15.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0058','Anexo I – item 15.1.1','15.1.1. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c342_2022_norm_0058','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0058','et_ocs_342_2022',paragraphs([113])).
et_provenance_page('c342_2022_norm_0058','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0058','c342_2022_et_0113').
et_legal_relation('c342_2022_norm_0058','duty_to_act','c342_2022_provider','maintain_qualification_requirements','none','general').
et_action_target('c342_2022_norm_0058','maintain_qualification_requirements','contract_qualification').
et_clause_scope('c342_2022_norm_0058','general').
instance_of('c342_2022_lm_0058','duty_to_act').
instance_of('c342_2022_lm_0058','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0058','c342_2022_norm_0058').
legal_moment_bearer('c342_2022_lm_0058','c342_2022_provider').
legal_moment_action('c342_2022_lm_0058','maintain_qualification_requirements').
legal_moment_condition('c342_2022_lm_0058','none').
legal_moment_part_of_agreement('c342_2022_lm_0058','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0058','duty_to_act','c342_2022_provider','maintain_qualification_requirements').
et_source_paragraph('et_ocs_342_2022',114,'15.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
et_source_item('et_ocs_342_2022',114,'15.1.2').
et_source_location('et_ocs_342_2022',114,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0114','Anexo I – item 15.1.2','15.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
clause_of('c342_2022_et_0114','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0114','et_ocs_342_2022',paragraphs([114])).
et_provenance_page('c342_2022_et_0114','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',114,'spectrum_protect_subscription_and_support','documented_item','15.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0059','Anexo I – item 15.1.2','15.1.2. Comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES;').
clause_of('c342_2022_norm_0059','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0059','et_ocs_342_2022',paragraphs([114])).
et_provenance_page('c342_2022_norm_0059','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0059','c342_2022_et_0114').
action_type('communicate_penalty_precluding_contracting').
action_label('communicate_penalty_precluding_contracting','communicate penalty precluding contracting').
et_legal_relation('c342_2022_norm_0059','duty_to_act','c342_2022_provider','communicate_penalty_precluding_contracting','if_penalty_imposed','general').
et_action_target('c342_2022_norm_0059','communicate_penalty_precluding_contracting','contract_qualification').
et_clause_scope('c342_2022_norm_0059','general').
instance_of('c342_2022_lm_0059','duty_to_act').
instance_of('c342_2022_lm_0059','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0059','c342_2022_norm_0059').
legal_moment_bearer('c342_2022_lm_0059','c342_2022_provider').
legal_moment_action('c342_2022_lm_0059','communicate_penalty_precluding_contracting').
legal_moment_condition('c342_2022_lm_0059','if_penalty_imposed').
legal_moment_part_of_agreement('c342_2022_lm_0059','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',115,'15.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
et_source_item('et_ocs_342_2022',115,'15.1.3').
et_source_location('et_ocs_342_2022',115,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0115','Anexo I – item 15.1.3','15.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c342_2022_et_0115','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0115','et_ocs_342_2022',paragraphs([115])).
et_provenance_page('c342_2022_et_0115','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',115,'spectrum_protect_subscription_and_support','documented_item','15.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0060','Anexo I – item 15.1.3','15.1.3. Reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c342_2022_norm_0060','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0060','et_ocs_342_2022',paragraphs([115])).
et_provenance_page('c342_2022_norm_0060','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0060','c342_2022_et_0115').
et_legal_relation('c342_2022_norm_0060','duty_to_act','c342_2022_provider','remedy_defective_contract_object','if_defect_found','general').
et_action_target('c342_2022_norm_0060','remedy_defective_contract_object','contracted_scope').
et_clause_scope('c342_2022_norm_0060','general').
instance_of('c342_2022_lm_0060','duty_to_act').
instance_of('c342_2022_lm_0060','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0060','c342_2022_norm_0060').
legal_moment_bearer('c342_2022_lm_0060','c342_2022_provider').
legal_moment_action('c342_2022_lm_0060','remedy_defective_contract_object').
legal_moment_condition('c342_2022_lm_0060','if_defect_found').
legal_moment_part_of_agreement('c342_2022_lm_0060','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',116,'15.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
et_source_item('et_ocs_342_2022',116,'15.1.4').
et_source_location('et_ocs_342_2022',116,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0116','Anexo I – item 15.1.4','15.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
clause_of('c342_2022_et_0116','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0116','et_ocs_342_2022',paragraphs([116])).
et_provenance_page('c342_2022_et_0116','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',116,'spectrum_protect_subscription_and_support','documented_item','15.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0061','Anexo I – item 15.1.4','15.1.4. Reparar todos os danos e prejuízos causados ao BNDES, decorrentes de sua culpa ou dolo, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do gestor do contrato;').
clause_of('c342_2022_norm_0061','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0061','et_ocs_342_2022',paragraphs([116])).
et_provenance_page('c342_2022_norm_0061','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0061','c342_2022_et_0116').
action_type('repair_damage_caused_to_customer').
action_label('repair_damage_caused_to_customer','repair damage caused to customer').
et_legal_relation('c342_2022_norm_0061','duty_to_act','c342_2022_provider','repair_damage_caused_to_customer','if_damage_due_to_fault_or_intent','general').
et_action_target('c342_2022_norm_0061','repair_damage_caused_to_customer','customer_assets').
et_clause_scope('c342_2022_norm_0061','general').
instance_of('c342_2022_lm_0061','duty_to_act').
instance_of('c342_2022_lm_0061','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0061','c342_2022_norm_0061').
legal_moment_bearer('c342_2022_lm_0061','c342_2022_provider').
legal_moment_action('c342_2022_lm_0061','repair_damage_caused_to_customer').
legal_moment_condition('c342_2022_lm_0061','if_damage_due_to_fault_or_intent').
legal_moment_part_of_agreement('c342_2022_lm_0061','contrato_ocs_342_2022').
et_source_paragraph('et_ocs_342_2022',117,'15.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
et_source_item('et_ocs_342_2022',117,'15.1.5').
et_source_location('et_ocs_342_2022',117,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0117','Anexo I – item 15.1.5','15.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
clause_of('c342_2022_et_0117','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0117','et_ocs_342_2022',paragraphs([117])).
et_provenance_page('c342_2022_et_0117','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',117,'spectrum_protect_subscription_and_support','documented_item','15.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0062','Anexo I – item 15.1.5','15.1.5. Pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto do Contrato, podendo o BNDES, a qualquer momento, exigir da Contratada a comprovação de sua regularidade;').
clause_of('c342_2022_norm_0062','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0062','et_ocs_342_2022',paragraphs([117])).
et_provenance_page('c342_2022_norm_0062','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0062','c342_2022_et_0117').
et_legal_relation('c342_2022_norm_0062','duty_to_act','c342_2022_provider','pay_applicable_taxes_and_charges','none','general').
et_action_target('c342_2022_norm_0062','pay_applicable_taxes_and_charges','contracted_scope').
et_clause_scope('c342_2022_norm_0062','general').
instance_of('c342_2022_lm_0062','duty_to_act').
instance_of('c342_2022_lm_0062','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0062','c342_2022_norm_0062').
legal_moment_bearer('c342_2022_lm_0062','c342_2022_provider').
legal_moment_action('c342_2022_lm_0062','pay_applicable_taxes_and_charges').
legal_moment_condition('c342_2022_lm_0062','none').
legal_moment_part_of_agreement('c342_2022_lm_0062','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0062','duty_to_act','c342_2022_provider','pay_applicable_taxes_and_charges').
et_source_paragraph('et_ocs_342_2022',118,'15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
et_source_item('et_ocs_342_2022',118,'15.1.6').
et_source_location('et_ocs_342_2022',118,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0118','Anexo I – item 15.1.6','15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
clause_of('c342_2022_et_0118','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0118','et_ocs_342_2022',paragraphs([118])).
et_provenance_page('c342_2022_et_0118','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',118,'spectrum_protect_subscription_and_support','documented_item','15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0063','Anexo I – item 15.1.6','15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
clause_of('c342_2022_norm_0063','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0063','et_ocs_342_2022',paragraphs([118])).
et_provenance_page('c342_2022_norm_0063','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0063','c342_2022_et_0118').
et_legal_relation('c342_2022_norm_0063','duty_to_act','c342_2022_provider','allow_customer_inspection','none','general').
et_action_target('c342_2022_norm_0063','allow_customer_inspection','contract_execution').
et_clause_scope('c342_2022_norm_0063','general').
instance_of('c342_2022_lm_0063','duty_to_act').
instance_of('c342_2022_lm_0063','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0063','c342_2022_norm_0063').
legal_moment_bearer('c342_2022_lm_0063','c342_2022_provider').
legal_moment_action('c342_2022_lm_0063','allow_customer_inspection').
legal_moment_condition('c342_2022_lm_0063','none').
legal_moment_part_of_agreement('c342_2022_lm_0063','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0063','duty_to_act','c342_2022_provider','allow_customer_inspection').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0064','Anexo I – item 15.1.6','15.1.6. Permitir vistorias e acompanhamento da execução do objeto pelo gestor do contrato;').
clause_of('c342_2022_norm_0064','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0064','et_ocs_342_2022',paragraphs([118])).
et_provenance_page('c342_2022_norm_0064','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0064','c342_2022_et_0118').
et_legal_relation('c342_2022_norm_0064','right_to_action','c342_2022_customer','audit_contract_execution','none','general').
et_action_target('c342_2022_norm_0064','audit_contract_execution','contract_execution').
et_clause_scope('c342_2022_norm_0064','general').
instance_of('c342_2022_lm_0064','right_to_action').
instance_of('c342_2022_lm_0064','sc_entitlement').
legal_moment_source('c342_2022_lm_0064','c342_2022_norm_0064').
legal_moment_bearer('c342_2022_lm_0064','c342_2022_customer').
legal_moment_action('c342_2022_lm_0064','audit_contract_execution').
legal_moment_condition('c342_2022_lm_0064','none').
legal_moment_part_of_agreement('c342_2022_lm_0064','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0064','right_to_action','c342_2022_customer','audit_contract_execution').
et_source_paragraph('et_ocs_342_2022',119,'15.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
et_source_item('et_ocs_342_2022',119,'15.1.7').
et_source_location('et_ocs_342_2022',119,pages([38])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0119','Anexo I – item 15.1.7','15.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
clause_of('c342_2022_et_0119','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0119','et_ocs_342_2022',paragraphs([119])).
et_provenance_page('c342_2022_et_0119','et_ocs_342_2022',pages([38])).
et_specification('et_ocs_342_2022',119,'spectrum_protect_subscription_and_support','documented_item','15.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0065','Anexo I – item 15.1.7','15.1.7. Obedecer às instruções e aos procedimentos estabelecidos pelo BNDES para a adequada execução do Contrato;').
clause_of('c342_2022_norm_0065','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0065','et_ocs_342_2022',paragraphs([119])).
et_provenance_page('c342_2022_norm_0065','et_ocs_342_2022',pages([38])).
document_unit_parent('c342_2022_norm_0065','c342_2022_et_0119').
action_type('comply_with_customer_execution_instructions').
action_label('comply_with_customer_execution_instructions','comply with customer execution instructions').
et_legal_relation('c342_2022_norm_0065','duty_to_act','c342_2022_provider','comply_with_customer_execution_instructions','none','general').
et_action_target('c342_2022_norm_0065','comply_with_customer_execution_instructions','contract_execution').
et_clause_scope('c342_2022_norm_0065','general').
instance_of('c342_2022_lm_0065','duty_to_act').
instance_of('c342_2022_lm_0065','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0065','c342_2022_norm_0065').
legal_moment_bearer('c342_2022_lm_0065','c342_2022_provider').
legal_moment_action('c342_2022_lm_0065','comply_with_customer_execution_instructions').
legal_moment_condition('c342_2022_lm_0065','none').
legal_moment_part_of_agreement('c342_2022_lm_0065','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0065','duty_to_act','c342_2022_provider','comply_with_customer_execution_instructions').
et_source_paragraph('et_ocs_342_2022',120,'15.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
et_source_item('et_ocs_342_2022',120,'15.1.8').
et_source_location('et_ocs_342_2022',120,pages([38,39])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0120','Anexo I – item 15.1.8','15.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c342_2022_et_0120','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0120','et_ocs_342_2022',paragraphs([120])).
et_provenance_page('c342_2022_et_0120','et_ocs_342_2022',pages([38,39])).
et_specification('et_ocs_342_2022',120,'spectrum_protect_subscription_and_support','documented_item','15.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0066','Anexo I – item 15.1.8','15.1.8. Designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor da Contratada, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c342_2022_norm_0066','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0066','et_ocs_342_2022',paragraphs([120])).
et_provenance_page('c342_2022_norm_0066','et_ocs_342_2022',pages([38,39])).
document_unit_parent('c342_2022_norm_0066','c342_2022_et_0120').
et_legal_relation('c342_2022_norm_0066','duty_to_act','c342_2022_provider','appoint_contract_representative','none','general').
et_action_target('c342_2022_norm_0066','appoint_contract_representative','contract_management').
et_clause_scope('c342_2022_norm_0066','general').
instance_of('c342_2022_lm_0066','duty_to_act').
instance_of('c342_2022_lm_0066','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0066','c342_2022_norm_0066').
legal_moment_bearer('c342_2022_lm_0066','c342_2022_provider').
legal_moment_action('c342_2022_lm_0066','appoint_contract_representative').
legal_moment_condition('c342_2022_lm_0066','none').
legal_moment_part_of_agreement('c342_2022_lm_0066','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0066','duty_to_act','c342_2022_provider','appoint_contract_representative').
et_source_paragraph('et_ocs_342_2022',121,'15.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
et_source_item('et_ocs_342_2022',121,'15.1.9').
et_source_location('et_ocs_342_2022',121,pages([39])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0121','Anexo I – item 15.1.9','15.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
clause_of('c342_2022_et_0121','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0121','et_ocs_342_2022',paragraphs([121])).
et_provenance_page('c342_2022_et_0121','et_ocs_342_2022',pages([39])).
et_specification('et_ocs_342_2022',121,'spectrum_protect_subscription_and_support','documented_item','15.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0067','Anexo I – item 15.1.9','15.1.9. Impedir a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato;').
clause_of('c342_2022_norm_0067','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0067','et_ocs_342_2022',paragraphs([121])).
et_provenance_page('c342_2022_norm_0067','et_ocs_342_2022',pages([39])).
document_unit_parent('c342_2022_norm_0067','c342_2022_et_0121').
action_type('prevent_customer_employee_participation_in_contract_execution').
action_label('prevent_customer_employee_participation_in_contract_execution','prevent customer employee participation in contract execution').
et_legal_relation('c342_2022_norm_0067','duty_to_act','c342_2022_provider','prevent_customer_employee_participation_in_contract_execution','none','general').
et_action_target('c342_2022_norm_0067','prevent_customer_employee_participation_in_contract_execution','contract_execution').
et_clause_scope('c342_2022_norm_0067','general').
instance_of('c342_2022_lm_0067','duty_to_act').
instance_of('c342_2022_lm_0067','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0067','c342_2022_norm_0067').
legal_moment_bearer('c342_2022_lm_0067','c342_2022_provider').
legal_moment_action('c342_2022_lm_0067','prevent_customer_employee_participation_in_contract_execution').
legal_moment_condition('c342_2022_lm_0067','none').
legal_moment_part_of_agreement('c342_2022_lm_0067','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0067','duty_to_act','c342_2022_provider','prevent_customer_employee_participation_in_contract_execution').
et_source_paragraph('et_ocs_342_2022',122,'15.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
et_source_item('et_ocs_342_2022',122,'15.1.10').
et_source_location('et_ocs_342_2022',122,pages([39])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0122','Anexo I – item 15.1.10','15.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
clause_of('c342_2022_et_0122','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0122','et_ocs_342_2022',paragraphs([122])).
et_provenance_page('c342_2022_et_0122','et_ocs_342_2022',pages([39])).
et_specification('et_ocs_342_2022',122,'spectrum_protect_subscription_and_support','documented_item','15.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0068','Anexo I – item 15.1.10','15.1.10. Observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, o qual deverá ser consultado por intermédio do sítio eletrônico www.bndes.gov.br ou requisitado ao gestor do contrato, assegurando-se de que seus representantes legais e que todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios nele constantes;').
clause_of('c342_2022_norm_0068','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0068','et_ocs_342_2022',paragraphs([122])).
et_provenance_page('c342_2022_norm_0068','et_ocs_342_2022',pages([39])).
document_unit_parent('c342_2022_norm_0068','c342_2022_et_0122').
action_type('comply_with_customer_ethics_code').
action_label('comply_with_customer_ethics_code','comply with customer ethics code').
et_legal_relation('c342_2022_norm_0068','duty_to_act','c342_2022_provider','comply_with_customer_ethics_code','none','general').
et_action_target('c342_2022_norm_0068','comply_with_customer_ethics_code','contract_execution').
et_clause_scope('c342_2022_norm_0068','general').
instance_of('c342_2022_lm_0068','duty_to_act').
instance_of('c342_2022_lm_0068','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0068','c342_2022_norm_0068').
legal_moment_bearer('c342_2022_lm_0068','c342_2022_provider').
legal_moment_action('c342_2022_lm_0068','comply_with_customer_ethics_code').
legal_moment_condition('c342_2022_lm_0068','none').
legal_moment_part_of_agreement('c342_2022_lm_0068','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0068','duty_to_act','c342_2022_provider','comply_with_customer_ethics_code').
et_source_paragraph('et_ocs_342_2022',123,'15.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade- secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
et_source_item('et_ocs_342_2022',123,'15.1.11').
et_source_location('et_ocs_342_2022',123,pages([39])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0123','Anexo I – item 15.1.11','15.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade- secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
clause_of('c342_2022_et_0123','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0123','et_ocs_342_2022',paragraphs([123])).
et_provenance_page('c342_2022_et_0123','et_ocs_342_2022',pages([39])).
et_specification('et_ocs_342_2022',123,'spectrum_protect_subscription_and_support','documented_item','15.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade- secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0069','Anexo I – item 15.1.11','15.1.11. Garantir que o objeto do Contrato não infrinja quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade- secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo a Contratada ser instada a intervir no processo;').
clause_of('c342_2022_norm_0069','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0069','et_ocs_342_2022',paragraphs([123])).
et_provenance_page('c342_2022_norm_0069','et_ocs_342_2022',pages([39])).
document_unit_parent('c342_2022_norm_0069','c342_2022_et_0123').
action_type('ensure_no_intellectual_property_infringement').
action_label('ensure_no_intellectual_property_infringement','ensure no intellectual property infringement').
et_legal_relation('c342_2022_norm_0069','duty_to_act','c342_2022_provider','ensure_no_intellectual_property_infringement','none','general').
et_action_target('c342_2022_norm_0069','ensure_no_intellectual_property_infringement','contracted_scope').
et_clause_scope('c342_2022_norm_0069','general').
instance_of('c342_2022_lm_0069','duty_to_act').
instance_of('c342_2022_lm_0069','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0069','c342_2022_norm_0069').
legal_moment_bearer('c342_2022_lm_0069','c342_2022_provider').
legal_moment_action('c342_2022_lm_0069','ensure_no_intellectual_property_infringement').
legal_moment_condition('c342_2022_lm_0069','none').
legal_moment_part_of_agreement('c342_2022_lm_0069','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0069','duty_to_act','c342_2022_provider','ensure_no_intellectual_property_infringement').
et_source_paragraph('et_ocs_342_2022',124,'15.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.').
et_source_item('et_ocs_342_2022',124,'15.1.12').
et_source_location('et_ocs_342_2022',124,pages([39])).
contract_clause('contrato_ocs_342_2022','c342_2022_et_0124','Anexo I – item 15.1.12','15.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.').
clause_of('c342_2022_et_0124','contrato_ocs_342_2022').
et_provenance('c342_2022_et_0124','et_ocs_342_2022',paragraphs([124])).
et_provenance_page('c342_2022_et_0124','et_ocs_342_2022',pages([39])).
et_specification('et_ocs_342_2022',124,'spectrum_protect_subscription_and_support','documented_item','15.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.').
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0070','Anexo I – item 15.1.12','15.1.12. Informar a seus profissionais que algumas das informações às quais terão acesso são protegidas pela Lei de Sigilo Bancário e que, portanto, qualquer divulgação não autorizada de tais informações poderá ser caracterizada como ato criminoso, com possíveis implicações de ordem penal aos infratores.').
clause_of('c342_2022_norm_0070','contrato_ocs_342_2022').
et_provenance('c342_2022_norm_0070','et_ocs_342_2022',paragraphs([124])).
et_provenance_page('c342_2022_norm_0070','et_ocs_342_2022',pages([39])).
document_unit_parent('c342_2022_norm_0070','c342_2022_et_0124').
et_legal_relation('c342_2022_norm_0070','duty_to_act','c342_2022_provider','inform_professionals_of_bank_secrecy_protection','none','general').
et_action_target('c342_2022_norm_0070','inform_professionals_of_bank_secrecy_protection','customer_bank_secrecy_information').
et_clause_scope('c342_2022_norm_0070','general').
instance_of('c342_2022_lm_0070','duty_to_act').
instance_of('c342_2022_lm_0070','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0070','c342_2022_norm_0070').
legal_moment_bearer('c342_2022_lm_0070','c342_2022_provider').
legal_moment_action('c342_2022_lm_0070','inform_professionals_of_bank_secrecy_protection').
legal_moment_condition('c342_2022_lm_0070','none').
legal_moment_part_of_agreement('c342_2022_lm_0070','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0070','duty_to_act','c342_2022_provider','inform_professionals_of_bank_secrecy_protection').
contract_annex('contrato_ocs_342_2022',1,'Termo de Referência / Especificações Técnicas',pages(22,39),'onboarded').
contract_annex('contrato_ocs_342_2022',2,'Proposta',pages(40,47),'supplementary_onboarding').
onboarding_scope('doc_ocs_342_2022',pages(40,47),'commercial_proposal').
annex_document_status('contrato_ocs_342_2022',2,'executed_contract_annex').
annex_source_unit('doc_ocs_342_2022',2,'pagina_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 40').
annex_source_unit('doc_ocs_342_2022',2,'pagina_41',[41],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR PREGÃO ELETRÔNICO PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social – BNDES A presente proposta tem como objeto o fornecimento dos itens abaixo discriminados, de acordo com as especificações constantes no Edital do PREGÃO ELETRÔNICO Nº 044/2022: Descrição do objeto: Contratação do serviço de atualização e suporte técnico (S&S – Support & Subscription) dos módulos já licenciados ao BNDES da suíte de software IBM Spectrum Protect. 1. DADOS DA PROPONENTE: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA ENDEREÇO: ROD. ANTONIO HEIL, 6250 - KM 06 GALPAOC MODULO 38 CIDADE: ITAJAI CEP: 88.318-112 ESTADO: SC FONE/FAX DA EMPRESA: 41 2118-7035 FONE/FAX DO REPRESENTANTE: 41 2118-7001 / 41 2118-7016/7035 CNPJ Nº: 07.268.152/0004-61 E-MAIL: governo@vsdata.com.br / bruno.teixeira@vsdata.com.br 2. RESPONSÁVEL PELA ASSINATURA DO CONTRATO / PREPOSTO: o contrato: Nome: JULIO EDUARDO COSTA SANTOS Cargo: PRESIDENTE Documento de Identidade: no Órgão Expedidor: UF: RG 296.868 1 /SSP-PR CPF 089.063.609-59 Nacionalidade: Brasileiro Profissão: Empresário Estado Civil: Divorciado').
annex_source_unit('doc_ocs_342_2022',2,'pagina_42',[42],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: Valor Quantidade unitário de (anual por Módulo pacotes (de Valor Anual (R$) Anos Valor Total pacotes 10 de 10 PVUs) PVUs) (R$) IBM Spectrum Protect Extended Edition 10 Processor R$ 565.263,60 Value Units R$ 25,19 11220 R$ 282.631,80 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Databases 10 Processor Value R$ 86,02 R$ 346.144,48 R$ 692.288,96 4024 2 Units (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect for Enterprise Resource Planning 10 R$ 156,39 R$ 206.434,80 R$ 412.869,60 Processor Value Units 1320 2 (PVUs) Annual SW Subscription & Support Renewal IBM Spectrum Protect R$ 28.194,60 for Mail 10 Ano 1 - 294 1 Processor Value Units R$ 95,90 R$ 51.018,80 (PVUs) Annual SW Subscription & Ano 2 - 238 R$ 22.824,20 1 Support Renewal IBM Spectrum Protect for Virtual Environments 10 Processor Value R$ 22,55 R$ 178.325,40 R$ 356.650,80 7908 2 Units (PVUs) Annual SW Subscription & Support Renewal Valores Ano 1: R$ 1.041.731,08 R$ 2.078.091,76 Totais Ano 2: R$ 1.036.360,68').
annex_source_unit('doc_ocs_342_2022',2,'pagina_43',[43],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 4. LINKS DE ACESSO PÚBLICO COM DESCRIÇÃO INTEGRAL DAS CARACTERÍSTICAS TÉCNICAS DO PRODUTO COTADO: https://www.ibm.com/common/ssi/ShowDoc.wss?docURL=/common/ssi/rep_sm/8/897/ENUS5725- W98/index.html (MARCA: IBM) 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessenta) dias, a contar da data da abertura da sessão pública deste pregão eletrônico. B) Prazo de Entrega da solução: 10 dias, contados a partir do primeiro dia útil subsequente à assinatura do Contrato. C) Prazo de Pagamento: De acordo com o edital e seus respectivos anexos. D) Prazo de garantia do produto: De acordo com o edital e seus respectivos anexos.. E) Declaramos que os preços acima indicados contemplam todos os custos diretos e indiretos incorridos na data de apresentação desta proposta incluindo, entre outros: tributos, encargos sociais, salários, recolhimentos previdenciários, fiscais, trabalhistas, materiais, transportes, despesas administrativas, seguro, frete, lucro e todos os custos pertinentes ao fornecimento contratado. F) Declaramos que os preços são fixos e irreajustáveis. G) Declaramos sob as penas da lei, que os produtos ofertados acima, bem como as condições de suporte e garantia atendem a todas as especificações exigidas neste anexo e instrumento convocatório, em sua integra. H) Declaramos: incluídas nos preços cotados todas as despesas com impostos, taxas, fretes, e quaisquer outras que venham a incidir. I) Declaração: Declaramos de forma expressa que temos plena ciência do conteúdo do Edital e Anexo(s), e que atendemos a todas as condições estabelecidas para o presente Pregão; J) Concordamos com todas as exigências do Edital; K) Declaramos que esta proposta foi elaborada de forma independente. L) Declaramos que não obtivemos vantagens comerciais junto ao fabricante (registro de oportunidade). M) Declaramos que pertencemos ao quadro de parceiros do fabricante, sendo, portanto, autorizados a prestar o serviço objeto desta contratação, conforme modelo de declaração constante do Edital.').
annex_source_unit('doc_ocs_342_2022',2,'pagina_44',[44],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR 6. CONTAS BANCÁRIAS: VSDATA FILIAL SC BANCO CNPJ AGÊNCIA C/C ITAÚ 07.268.152/0004-61 0548 78012-1 BANCO DO BRASIL 07.268.152/0004-61 3406-1 5832-7 CAIXA 07.268.152/0004-61 4267 405224-0 DADOS DA EMPRESA: Dados para Correspondência (envio de contrato, atas, ofício, empenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Rua Visconde do Rio Branco, 1310 - 5º Andar – Centro - CEP. 80.420-210 – Curitiba – PR. Setor de Licitação. Tel.: (41) 2118-7035 - E-mail: governo@vsdata.com.br ITAJAI-SC, 22 de DEZEMBRO de 2022. JULIO EDUARDO Assinado de forma digital COSTA por JULIO EDUARDO COSTA SANTOS:08906360959 SANTOS:08906360 Dados: 2022.12.22 10:11:52 959 -03''00'' _________________________________________ VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS Presidente Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf').
annex_source_unit('doc_ocs_342_2022',2,'pagina_45',[45],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR DECLARAÇÃO Ao, BNDES - BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL PREGÃO ELETRÔNICO Nº 044/2022 – BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ sob nº 07.268.152/0004-61, por intermédio de seu representante legal infra-assinado, DECLARA, que pertence ao quadro de parceiros e distribuidores do fabricante do software IBM Spectrum Protect, sendo, portanto, autorizada a comercializar o serviço de atualização e suporte técnico (S&S – Subscrição e Suporte) para o referido software. ITAJAI-SC, 22 de dezembro de 2022. JULIO EDUARDO Assinado de forma digital COSTA por JULIO EDUARDO COSTA SANTOS:08906360959 SANTOS:08906360 Dados: 2022.12.22 10:19:09 959 -03''00'' VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS RG n° 296.868-1 / SSP-PR CPF n° 089.063.609-59 Presidente.').
annex_source_unit('doc_ocs_342_2022',2,'pagina_46',[46],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao, BNDES - BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL PREGÃO ELETRÔNICO Nº 044/2022 – BNDES A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ sob nº 07.268.152/0004-61, por intermédio de seu representante legal infra-assinado, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES), declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação.').
annex_source_unit('doc_ocs_342_2022',2,'pagina_47',[47],'(41) 2118-7016 / (41) 2118-7035 governo@vsdata.com.br MATRIZ - R. Visconde do Rio Branco, 1310, 5º Andar - Centro - Curitiba - PR III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020), declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente. IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. ITAJAI-SC, 22 de dezembro de 2022. JULIO EDUARDO Assinado de forma digital por JULIO EDUARDO COSTA COSTA SANTOS:0890636 SANTOS:08906360959 Dados: 2022.12.22 0959 10:19:30 -03''00'' VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA JULIO EDUARDO COSTA SANTOS RG n° 296.868-1 / SSP-PR CPF n° 089.063.609-59 Presidente.').
contract_annex('contrato_ocs_342_2022',3,'Matriz de Riscos',pages(48,52),'supplementary_onboarding').
onboarding_scope('doc_ocs_342_2022',pages(48,52),'risk_matrix').
annex_document_status('contrato_ocs_342_2022',3,'executed_contract_annex').
annex_source_unit('doc_ocs_342_2022',3,'pagina_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 48').
annex_source_unit('doc_ocs_342_2022',3,'pagina_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo ATI/DESET Página 49 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
annex_source_unit('doc_ocs_342_2022',3,'pagina_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Inobservância da política Pagamento por licenças de 01. Planejamento da área de TI comercial do fabricante nas serviço de suporte técnico não do BNDES para realizar a ações técnicas de redução do utilizado, ou quantitativo redução do ambiente Notes de ambiente Notes. insuficiente deste serviço para o acordo com os prazos conector IBM Spectrum Protect contratuais e respectivas for Mail. reduções no quantitativo deste componente. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. ATI/DESET Página 50 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
annex_source_unit('doc_ocs_342_2022',3,'pagina_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço ATI/DESET Página 51 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
annex_source_unit('doc_ocs_342_2022',3,'pagina_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET Página 52 Elaborado por: Revisado por: Leonardo Ferreira Moura Marcelo Pinto do Nascimento Roberto P. Nemirovsky Analista de Sistemas Coordenador de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO Matr. 07614-7 Matr. 09656-3 Matr. 09899-0').
contract_annex('contrato_ocs_342_2022',4,'Termo de Confidencialidade para Representante Legal',pages(53,57),'supplementary_onboarding').
onboarding_scope('doc_ocs_342_2022',pages(53,57),'representative_confidentiality_term').
annex_source_unit('doc_ocs_342_2022',4,'pagina_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE 53').
annex_source_unit('doc_ocs_342_2022',4,'pagina_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 342/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 54').
annex_source_unit('doc_ocs_342_2022',4,'pagina_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 342/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 342/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 342/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 55').
annex_source_unit('doc_ocs_342_2022',4,'pagina_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 342/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 56').
annex_source_unit('doc_ocs_342_2022',4,'pagina_57',[57],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 342/2022. DE ACORDO, Rio de Janeiro, 11 de janeiro de 2023. _______________________________________ RESPONSÁVEL 57').
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_49_102','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('c342_2022_risk_49_102','doc_ocs_342_2022',49,102).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_49_103','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c342_2022_risk_49_103','doc_ocs_342_2022',49,103).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_49_202','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('c342_2022_risk_49_202','doc_ocs_342_2022',49,202).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_50_103','Risco atinente ao tempo da execução','Inobservância da política comercial do fabricante nas ações técnicas de redução do ambiente Notes.','Pagamento por licenças de serviço de suporte técnico não utilizado, ou quantitativo insuficiente deste serviço para o conector IBM Spectrum Protect for Mail.','01. Planejamento da área de TI do BNDES para realizar a redução do ambiente Notes de acordo com os prazos contratuais e respectivas reduções no quantitativo deste componente.','BNDES').
contract_risk_allocation_source('c342_2022_risk_50_103','doc_ocs_342_2022',50,103).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_50_202','Risco da atividade empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('c342_2022_risk_50_202','doc_ocs_342_2022',50,202).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_50_203','Risco da atividade empresarial','Variação da inflação','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('c342_2022_risk_50_203','doc_ocs_342_2022',50,203).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_51_103','Risco da atividade empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('c342_2022_risk_51_103','doc_ocs_342_2022',51,103).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_51_202','Riscos técnicos e operacionais','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('c342_2022_risk_51_202','doc_ocs_342_2022',51,202).
contract_risk_allocation('contrato_ocs_342_2022','c342_2022_risk_52_102','Riscos tributários e fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c342_2022_risk_52_102','doc_ocs_342_2022',52,102).
annex_document_status('contrato_ocs_342_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_342_2022',4,'clausula_primeira',[54],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 342/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_342_2022',4,'clausula_primeira','c342_2022_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_342_2022','c342_2022_annex_iv_clause_1','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 342/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c342_2022_annex_iv_clause_1','contrato_ocs_342_2022').
annex_provenance('c342_2022_annex_iv_clause_1','doc_ocs_342_2022',4,'clausula_primeira',[54]).
contract_clause('contrato_ocs_342_2022','c342_2022_norm_0071','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 342/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c342_2022_norm_0071','contrato_ocs_342_2022').
annex_provenance('c342_2022_norm_0071','doc_ocs_342_2022',4,'clausula_primeira',[54]).
document_unit_parent('c342_2022_norm_0071','c342_2022_annex_iv_clause_1').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c342_2022_norm_0071','duty_to_act','c342_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c342_2022_norm_0071','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c342_2022_lm_0071','duty_to_act').
instance_of('c342_2022_lm_0071','hsp_burden_or_lack').
legal_moment_source('c342_2022_lm_0071','c342_2022_norm_0071').
legal_moment_bearer('c342_2022_lm_0071','c342_2022_provider').
legal_moment_action('c342_2022_lm_0071','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c342_2022_lm_0071','none').
legal_moment_part_of_agreement('c342_2022_lm_0071','contrato_ocs_342_2022').
legal_relation_instance('c342_2022_norm_0071','duty_to_act','c342_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
% Não se afirma execução de obrigações, incidência de risco ou acesso efetivo.
% Matriz de riscos: cenários legíveis selecionados; demais linhas preservadas nas páginas documentais.
