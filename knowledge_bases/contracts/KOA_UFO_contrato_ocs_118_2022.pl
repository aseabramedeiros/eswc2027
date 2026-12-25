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

% === ABox: OCS 118/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_118_2022','Contrato_OCS_118_2022.pdf','fd10475f49aace4a809c56a562b30da589e5de06ef5bed8b7be4ee7d572c2a37',52).
fkm_document_for_contract('doc_ocs_118_2022','contrato_ocs_118_2022').
source_page('doc_ocs_118_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 0118/2022 CONTRATO SAP Nº 4400005040 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, CEP: 38.400-668, Uberlândia, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74 e sua filial ALGAR TELECOM S/A, localizada na Rodovia Presidente Dutra, nº 2769, Bairro Parque Columbia, CEP: 21.535-903, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0171-40, doravante denominadas simplesmente CONTRATADOS, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2022 - BNDES, autorizado em 13/05/2022, por intermédio da IP ATI/DESET nº 10/2022, de 12/05/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800), conforme especificações constantes das Especificações Técnicas (Anexo I do Edital do Pregão Eletrônico nº 018/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (tinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado até o limite total de 60(sessenta) meses. 1 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Especificações Técnicas) deste Contrato. 2 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 297.580,26 (duzentos e noventa e sete mil, quinhentos e oitenta reais e vinte e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente , por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto A sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula. Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; 4 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na fase de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. 5 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período mínimo de 12 (doze) meses, sendo o primeiro contado do dia 26/05/2022 data de apresentação da proposta (Anexo II deste Contrato) ou da data do último ato da ANATEL, conforme o caso, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Serviços de 6 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Telecomunicações – IST, divulgado pela ANATEL, acumulado no respectivo período, sobre o preço referido na Cláusula de Preço deste Instrumento, observando-se as demais disposições fixadas em ato da ANATEL porventura existente, na hipótese de o CONTRATADO prestar serviços sob o regime de concessão. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 7 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 8 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição a si de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; 9 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido; XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se 10 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: 11 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; 12 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que 13 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como 14 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviço, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; IV. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; V. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VI. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. 15 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela 16 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto nas Especificações Técnicas, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e nas Especificações Técnicas (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Especificações Técnicas); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 17 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 18 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, 19 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Riscos Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá 20 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo. Assinado de forma digital Assinado de forma FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO digital por DIOGO PEREIRA MORENO PEREIRA LAVRADO:00486757 LAVRADO:00486757765 GOMES:0927844 GOMES:09278449741 765 Dados: 2022.06.24 Dados: 2022.06.24 9741 11:09:30 -03''00'' 10:51:28 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES Assinado de forma Assinado de forma LUISA DE GOIS digital por LUISA DE digital por JEANKARLO RODRIGUES DA AQUINO:9864 GOIS AQUINO:986470836 CUNHA:04739992698 7083687 87 _____________________________________________________________________ ALGAR TELECOM S/A Testemunhas: Assinado Digitalmente Dados: 2022.06.24 2022.06.24 Assinado digitalmente 11:23:21 -03''00'' 11:25:29 -03''00'' Por Felipe Mello por Leonardo de Barros C. Neves _________________________________ _________________________________ Nome/CPF: Nome/CPF: 21 Contrato OCS nº 0118/2022 Contratante: BNDES Contratado: ALGAR TELECOM S/A').
source_page('doc_ocs_118_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Prestação do Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800). 2. DETALHAMENTO DO OBJETO 2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol). 2.2. A CONTRATADA deverá fornecer serviço de Chamada Franqueada do Serviço Telefônico Fixo Comutado para os números 0800 utilizados atualmente para o BNDES, descritos na tabela abaixo: Número Detalhes 0800-702-6337 Cartão BNDES 0800-702-6307 Ouvidoria do BNDES 0800-887 6000 Serviço de Informações ao Cidadão (SIC) 0800-888-9873 Homologação de novos serviços 0800-702-6025 Homologação de novos serviços 2.3. A CONTRATADA, caso não seja a atual prestadora do serviço 0800 para o BNDES, deverá realizar, sem ônus adicional para o BNDES, a portabilidade numérica dos atuais números 0800. 2.4. A portabilidade numérica deverá ser realizada em datas e horários definidos pelo BNDES, de forma a reduzir o risco de interrupção dos serviços, podendo ser agendada em dias não úteis e em horários não coincidentes com o expediente do BNDES. 2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC. 2.6. A comunicação entre o provedor de telefonia em nuvem e a CONTRATADA será feita através do protocolo SIP. 2.7. Os troncos SIP deverão suportar o tráfego de dados (modem e fax) compatíveis com os padrões T.30, T.38, V.90 e V.92 e suportar o codec G.711 A-Law. 2.8. O entroncamento SIP deve ser capaz de estabelecer, no mínimo, 120 (cento e vinte) chamadas simultâneas (canais bidirecionais). 2.9. A CONTRATADA será responsável por fornecer eventual infraestrutura necessária para interconexão entre o STFC e o provedor de telefonia em nuvem como, por exemplo, o elemento SIP de borda (SBC) e/ou quaisquer equipamentos e suas licenças. 2.10. O tráfego de voz entre a CONTRATADA e o provedor de telefonia em nuvem deverá ser criptografado, bem como logicamente independente e isolado do ambiente público da Internet e de quaisquer outras redes de propriedade da CONTRATADA ou com as quais a CONTRATADA esteja conectada. 22').
source_page('doc_ocs_118_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 2.11. A CONTRATADA deverá permitir o entroncamento SIP a partir de mais de uma localidade, simultaneamente. 2.12. A CONTRATADA deve restringir o registro e acesso ao entroncamento SIP apenas aos endereços IP informados pelo BNDES. 2.13. A CONTRATADA deve possibilitar que o entroncamento de cada número 0800 seja realizado de uma localidade/endereço IP diferente. 2.14. O serviço deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. 2.15. Caberá à CONTRATADA fornecer número telefônico gratuito e e-mail que deverão estar disponíveis 24 (vinte e quatro) horas por dia durante os 7 (sete) dias da semana, a fim de que seja possível registrar solicitações de configuração, suporte técnico e solicitar esclarecimentos sobre o serviço. 2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES. 3. IMPLANTAÇÃO DO SERVIÇO 3.1. Após a assinatura do Contrato, em até 5 (cinco) dias úteis a contar da assinatura do Contrato, para início da implantação dos serviços, será realizada a Reunião Preliminar, na qual a CONTRATADA deverá: a) Apresentar o(s) profissional(is) que atuará(ão) como preposto(s) da empresa para assuntos relativos à execução contratual, e informar ao BNDES o nome completo e o CPF deste(s) preposto(s); b) Alinhar com o BNDES os serviços adicionais ou suplementares que deverão ser configurados na implantação; c) Alinhar com o BNDES as datas em que deverão ocorrer a portabilidade numérica (se necessário) e eventuais indisponibilidades previstas para o processo de implantação; d) Fornecer o número telefônico e e-mail para abertura de chamados pelo BNDES, bem como os dados de contato e escalation list para resolução de problemas relacionados com a execução da implantação; e e) Obter informações e esclarecimentos que considere necessários à implantação do serviço. 3.2. A CONTRATADA terá até 20 (vinte) dias corridos a contar da data da assinatura do Contrato para implantar o serviço previsto nestas especificações técnicas. 3.3. A implantação somente será considerada concluída após a aprovação do Gestor do Contrato. Ao ser notificado da conclusão da implantação do serviço, o BNDES realizará testes e validações para verificar sua plena funcionalidade e conformidade com as condições previstas nestas Especificações Técnicas. 3.4. Incorreções na implantação do serviço detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA. 3.5. A aprovação da implantação, para fins de faturamento do serviço, dar-se-á após o Gestor do Contrato notificar formalmente à CONTRATADA a data de emissão do 23').
source_page('doc_ocs_118_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 respectivo Termo de Recebimento Definitivo, o que deverá ocorrer no prazo de 10 (dez) dias corridos, a contar do término dos testes e validações previstos. 4. MIGRAÇÃO DE PROVEDOR 4.1. Durante a vigência do Contrato, o BNDES poderá solicitar à CONTRATADA a migração do serviço para outro provedor de telefonia em nuvem ou para seu PABX virtual on premises, respeitando o limite máximo de 3 (três) migrações. 4.2. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 5.2, para executar a migração sem interrupção do serviço por período superior a 6 (seis) horas e em data acordada com o BNDES. 4.3. Após a conclusão da migração, será iniciada a fase de testes pela equipe técnica do BNDES cuja conclusão se dará em até 10 (dez) dias corridos. 4.4. Incorreções na migração detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA. 5. NÍVEIS DE SERVIÇO (NS) 5.1. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 5.2 implicará aplicação dos ajustes de pagamento citados no subitem 6.1. 5.2. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Evento gerador Tempo Máximo de Prioridade Resolução Nível 0 Falha com interrupção total Até 2 (duas) horas do serviço corridas Nível 1 Falha com interrupção Até 6 (seis) horas corridas parcial do serviço Nível 2 Necessidade de mudança Até 3 (três) dias úteis nas configurações dos equipamentos não relacionadas à interrupção do serviço Nível 3 Outras necessidades de Até 7 (sete) dias úteis atuação técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e Até 22 (vinte e dois) dias demais levantamentos úteis históricos de informações sobre a prestação do serviço; Aumento da quantidade de canais simultâneos Migração de provedor 24').
source_page('doc_ocs_118_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Outras demandas não classificadas anteriormente 5.3. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado. 5.4. Os serviços deverão ser prestados de forma ininterrupta, com disponibilidade mensal mínima em 99,40% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador). 5.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional. 5.6. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais do BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) Eventual interrupção programada, quando necessário ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES. 5.7. A contagem dos prazos especificados no subitem 5.2 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES. 5.8. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, e obtiver a confirmação e autorização para encerramento do chamado. 5.9. Os prazos máximos estipulados no item 5.2 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário. 25').
source_page('doc_ocs_118_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.10. Se solicitado pelo BNDES, a CONTRATADA deverá executar configurações como: Reencaminhamento de Chamadas, Restrição de Área de Origem, Restrição por Tipo de Terminal, Limite de Chamadas e Mensagens Personalizadas, no prazo de 3 (três) dias úteis (chamados com Prioridade Nível 2, conforme a tabela do subitem 5.2). 5.11. Sempre que solicitado, a CONTRATADA deverá apresentar ao BNDES o relatório de falhas com, no mínimo, as seguintes informações: horário de abertura do chamado, horário da solução do problema, descrição da ocorrência, causas e procedimentos adotados para a solução, no prazo de 22 dias úteis após a solicitação (chamados com Prioridade Nível 4, conforme a tabela do subitem 5.2). 5.12. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3. 5.13. Durante toda a vigência do Contrato, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções no serviço, chamados abertos e outras ocorrências a fim de justificar a não consideração de qualquer violação de Nível de Serviço perante o BNDES. 5.14. Violações nos Níveis de Serviço identificadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas em faturas subsequentes. 6. AJUSTES DE PAGAMENTO 6.1. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados de manutenção do serviço citados no subitem 5.2, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 10,00% (dez por cento) Nível 1 5,00% (cinco por cento) Nível 2 5,00% (cinco por cento) Nível 3 3,00% (três por cento) Nível 4 3,00% (três por cento) 6.2. Além do desconto previsto no item 6.1, caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Nível 0 e 1 permaneçam sem solução; e a cada dia útil excedente em que chamados do Nível 2 ao Nível 4 permaneçam sem solução. 6.3. Em caso de não atingimento do indicador de disponibilidade mensal previsto no item 5.4, o percentual de desconto será equivalente a um chamado de prioridade nível 1. 6.4. Caso o somatório dos percentuais de desconto ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas nas alíneas (a), (c) e (d) do subitem 11.1. 26').
source_page('doc_ocs_118_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 7.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES. 7.2. Manter, durante toda a vigência do Contrato, a escalation list atualizada. 7.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá atender às reuniões solicitadas pelo Gestor do Contrato para tratar assuntos correlatos à prestação do serviço. 7.4. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente com potencial de afetar o serviço prestado, ou ainda, quaisquer fatos que possam pôr em risco a execução do presente objeto. 7.5. Disponibilizar na Internet, site onde possa ser feito download de todas as contas telefônicas e detalhamentos dos serviços prestados, de todo o período de prestação do serviço. As contas telefônicas devem ser disponibilizadas no formato FEBRABAN, versão 3. 7.6. Prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços. 7.7. Impedir o favorecimento ou a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato. 7.8. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 7.9. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. 7.10. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz. 7.11. Manter sigilo relativo ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados. 7.12. Indicar seus dados de endereço, telefone e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato. 8. PROPOSTA 27').
source_page('doc_ocs_118_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.1. O Licitante deverá cotar em valores unitários e globais, na forma das Planilhas de Formação de Preços disponíveis no Anexo I a estas especificações, todos os componentes necessários para atender às exigências do edital e seus anexos. 8.2. A Proposta deverá conter obrigatoriamente os seguintes itens abaixo relacionados: a) Descrição do objeto; b) Identificação do Licitante: nome, endereço completo, CEP e CNPJ; c) Identificação do responsável, com seu CPF; d) Data e assinatura do responsável; e) Prazo de validade da proposta; f) Planilhas com as cotações; g) Documento de outorga da Agência Nacional de Telecomunicações – ANATEL (Contrato de Concessão ou Termo de Autorização) relativo à prestação dos serviços. 8.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no Anexo I a estas especificações, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pelo Licitante. 8.4. As descrições constantes no Anexo I estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos. 8.5. Apesar dos quantitativos terem sido estimados individualmente para cada tipo de serviço, estes quantitativos não representam o teto máximo passível de ser consumido para aquele serviço. Dada a impossibilidade de prever as demandas futuras com esta precisão, caso um dado serviço atinja a quantidade estimada, ele ainda poderá ser demandado, desde que, durante toda a vigência, não seja ultrapassado o valor global do contrato em reais. 9. CADÊNCIA DE TARIFAÇÃO 9.1. A CONTRATADA deverá adotar o seguinte critério de cobrança e cadência de tarifação: 9.2. Somente poderão ser faturadas as chamadas com duração superior a 3 (três) segundos. 9.3. Para cada chamada, será cobrado um mínimo de 60 (sessenta) segundos, a partir disso, a cobrança será feita em frações de 1 décimo de minuto (cadência 3/60/6). Também será aceita cadência com cobrança mínima inferior, como por exemplo, 30 (trinta) segundos (cadência 3/30/6). 9.4. Deverá ser cotado o valor flat, ou seja, o preço do minuto independerá do dia e da hora da chamada. 9.5. A CONTRATADA deverá indicar o critério de cadência adotado em sua proposta. 10. PAGAMENTOS 10.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no Contrato, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento Definitivo. 28').
source_page('doc_ocs_118_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10.2. O valor da assinatura mensal do primeiro mês será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata). 10.3. Cada tipo de serviço / ligação deverá estar explicitamente separado na fatura mensal em conjunto com o respectivo consumo, sob pena de devolução da fatura e aplicação das penalidades contratuais. 10.4. Para fins de aferição de pagamento mensal, serão utilizados os relatórios do provedor de telefonia ou PABX do BNDES, que serão conciliados e comparados com os relatórios da CONTRATADA. 10.5. O BNDES não efetuará o pagamento de fatura emitida cujo número de CNPJ não constar do Contrato. 10.6. A CONTRATADA deverá observar a regulamentação vigente expedida pela ANATEL quanto aos prazos e procedimentos de cobrança de chamadas. 10.7. Qualquer cobrança de serviço prestado após os prazos estabelecidos pela ANATEL deve ocorrer em fatura separada, sem acréscimo de encargos, e mediante negociação prévia entre a CONTRATADA e o BNDES. A CONTRATADA não pode suspender a prestação do serviço ou impor qualquer restrição ao BNDES em virtude de débitos apresentados a ele fora dos prazos estabelecidos pela ANATEL. 10.8. Em caso de contestação de valores na nota fiscal, sem emissão de nova nota, conforme § 10, art. 2º da IN RFB nº 1234/2012 (Retenção de tributos pelos órgãos e entidades da Administração Pública Federal), a retenção deverá incidir sobre o valor original da nota. 10.9. O pagamento pelo serviço objeto da presente contratação será feito mensalmente e compreenderá o valor referente à assinatura mensal e os valores referentes às chamadas originadas e destinadas. Não haverá pagamento adicional pela implantação do serviço e pela migração de provedor. 11. PENALIDADES 11.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência; b) Multa de até 0,05% (cinco centésimos por cento) incidente sobre o valor global do Contrato, por dia de atraso, em caso de descumprimento dos prazos estabelecidos nos itens 3.2 (implantação do serviço) e Erro! Fonte de referência não encontrada. (ajuste de eventuais incorreções na implantação) destas especificações técnicas, até o adimplemento da obrigação. O valor desta multa é limitado a 5% (cinco por cento) do valor global do Contrato; c) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem acima. d) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. 11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato. 29').
source_page('doc_ocs_118_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 12. GARANTIA CONTRATUAL 12.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação. 13. VIGÊNCIA CONTRATUAL 13.1. A vigência do Contrato será de 36 (trinta e seis) meses a contar da data de sua assinatura, podendo ser prorrogado até o limite máximo de 60 (sessenta) meses. 14. EQUILÍBRIO ECONÔMICO-FINACEIRO DO CONTRATO 14.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato e as a seguir listadas. 14.2. O Contrato a ser firmado deverá utilizar o Índice de Serviços de Telecomunicações – IST ou outro índice que o venha substituir para cálculo do reajuste anual das tarifas. 14.3. De acordo com o inciso VII do artigo 19 da Lei nº 9.472 de 16/07/1997, compete à Agência Nacional de Telecomunicações – ANATEL, controlar, acompanhar e proceder à revisão de tarifas dos serviços prestados no regime público, podendo fixá-las, bem como homologar reajustes. O reajuste observará a legislação vigente e a disciplina contratual adotada pelos instrumentos padrão da Área de Suporte ao Negócio do BNDES. 14.4. Será incumbência da CONTRATADA a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação. 15. SUBCONTRATAÇÃO E CONSÓRCIO 15.1. Será permitida a subcontratação de outra empresa para a execução das atividades de transferência de titularidade e portabilidade das linhas. 15.2. Registre-se que a subcontratação de parcela acessória a outra sociedade não transferirá a esta a responsabilidade pela prestação dessa parcela. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço, sujeitando-se, inclusive, às penalidades previstas no Contrato, na hipótese de não cumprir as obrigações compactuadas, ainda que por culpa da Subcontratada. 15.3. Será permitida a participação de sociedades organizadas em consórcio no certame. 16. VALOR ESTIMADO 16.1. A tabela abaixo sumariza os valores máximos estimados para a contratação. Os valores estimados serão máximos para cada Grupo de Serviço (Assinatura mensal, Chamadas 0800, ou Chamadas destinadas) e serão referenciais entre os Tipos integrantes de cada Grupo. 30').
source_page('doc_ocs_118_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Tipo de Telefone e Grupo de Valor Serviço de acordo com a Qte Total Serviços estimado origem da chamada Assinatura mensal do Assinatura Serviço 0800 para um mensal número telefônico 180 114,52 20.613,60 Chamada originada em Fixo Local 65.376 0,07 4.576,32 Chamada originada em Fixo DDD 1.383.231 0,11 152.155,41 Chamadas Chamada originada em 0800 Móvel Local 127.992 0,17 21.758,64 Chamada originada em Móvel DDD 1.329.006 0,17 225.931,02 Total chamada originada 404.421,39 Chamada destinada a Fixo Local 50.208 0,06 2.811,65 Chamada destinada a Fixo DDD 98.298 0,16 15.727,68 Chamadas Chamada destinada a destinadas Móvel Local 23.013 0,35 8.054,55 Chamada destinada a Móvel DDD 77.175 0,45 34.728,75 Total chamada destinada 61.322,63 TOTAL GLOBAL 486.357,62 31').
source_page('doc_ocs_118_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I ÀS ESPECIFICAÇÕES TÉCNICAS PLANILHA DE FORMAÇÃO DE PREÇOS Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800). SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Quantidade Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de 180 acesso Não Geográfico) Chamada originada em Fixo Local 65.376 (minuto) Chamada originada em Fixo LDN 1.383.231 (minuto) Chamada originada em Móvel Local 127.992 (minuto) Chamada originada em Móvel LDN 1.329.006 (minuto) Chamada destinada a Fixo Local 50.208 (minuto) Chamada destinada a Fixo LDN 98.298 (minuto) Chamada destinada a Móvel Local 23.013 (minuto) Chamada destinada a Móvel LDN 77.175 (minuto) Total: 32').
source_page('doc_ocs_118_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA (...) 33').
source_page('doc_ocs_118_2022',34,'PREGÃO ELETRÔNICO Nº 018/2022 TIPO DE LICITAÇÃO: Pregão Eletrônico nº 018/2022 DATA: 26/05/2022 HORÁRIO: 15:00h ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',35,'PREGÃO ELETRÔNICO Nº 018/2022 Onde estamos: Tecnologia de ponta e plataformas sofisticadas de gerenciamento. A Algar Telecom é Full Service Provider nas áreas de Telecomunicações e TI. Pioneiros no uso do Next Generation Network. Mais de 80 mil quilômetros de rede óptica. Mais de 65 anos de mercado atuando de forma sustentável. Mais de 94% de clientes corporativos satisfeitos. Mais de 1,4 milhões de clientes, com atendimento próximo e ágil. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',36,'PREGÃO ELETRÔNICO Nº 018/2022 Nossa qualidade é reconhecida ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',37,'PREGÃO ELETRÔNICO Nº 018/2022 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',38,'PREGÃO ELETRÔNICO Nº 018/2022 Ao BNDES – Banco Nacional de Desenvolvimento Econômico e Social Prezados Senhores, A empresa ALGAR TELECOM S/A, inscrita no CNPJ sob o número 71.208.516/0001-74, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, representada pela Sra. Patrícia Cristiane Junqueira Marques Rodrigues, portadora da Carteira de Identidade nº MG 15.512.664 PC/MG e do CPF nº 094.762.446-58, nos termos do presente Pregão e de acordo com as características descritas no Termo de Referência, apresenta a seguinte proposta conforme abaixo: 1 – ESPECIFICAÇÃO DO OBJETO: Contratação de empresa para prestação de Serviço de Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800). 2 - PROPOSTA COMERCIAL E TABELA DE PREÇOS SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Qtde. Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de acesso Não 180 R$ 0,00 R$ 0,00 Geográfico) Chamada originada em Fixo Local (minuto) 65.376 R$ 0,01 R$ 653,76 Chamada originada em Fixo LDN (minuto) 1.383.231 R$ 0,08 R$ 110.658,48 Chamada originada em Móvel Local (minuto) 127.992 R$ 0,12 R$ 15.359,04 Chamada originada em Móvel LDN (minuto) 1.329.006 R$ 0,12 R$ 159.480,72 Chamada destinada a Fixo Local (minuto) 50.208 R$ 0,01 R$ 502,08 Chamada destinada a Fixo LDN (minuto) 98.298 R$ 0,05 R$ 4.914,90 Chamada destinada a Móvel Local (minuto) 23.013 R$ 0,06 R$ 1.380,78 Chamada destinada a Móvel LDN (minuto) 77.175 R$ 0,06 R$ 4.630,50 TOTAL R$ 297.580,26 VALOR TOTAL: R$ 297.580,26 (duzentos e noventa e sete mil, quinhentos e oitenta reais e vinte e seis centavos). ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',39,'PREGÃO ELETRÔNICO Nº 018/2022 3 – DECLARAÇÕES - Nos preços propostos estão inclusas todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. - Declaramos ter ciência e aceitar todas as exigências do Edital do Pregão Eletrônico nº 018/2022, bem como todas as condições de execução do objeto. - Declaramos, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. 4 - CONDIÇÕES COMERCIAIS 4.1 - Validade da proposta: O prazo de validade da proposta é de 60 (sessenta) dias corridos, contados da data de sua apresentação. 4.2 – Estabelecimento vinculado à Execução Contratual: Razão Social: Algar Telecom S/A CNPJ: 71.208.516/0171-40 Endereço: Rodovia Presidente Dutra, nº 2769, Bairro Parque Columbia, CEP: 21.535-903, Rio de Janeiro/RJ 4.3 – Critério de cadência: A cadência utilizada pela Algar Telecom é 3/30/6. 5 – DADOS COMPLETOS DA EMPRESA E REPRESENTANTES 5.1 - Dados completos da empresa: Razão Social: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 Inscrição Estadual: 702.980.945.00-10 Inscrição Municipal: 111.608.00 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',40,'PREGÃO ELETRÔNICO Nº 018/2022 5.2 - Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil S/A Nº do Banco: 001 Agência: 1893-7 Conta corrente: 207.001-4 Praça de Pagamento: São Paulo/SP 5.3 - Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro José dos Santos – Consultor de Vendas Governo Telefone: (21) 98030-1533 E-mail: evandrojds@algartelecom.com.br 5.4 - SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). 5.5 – Dados dos representantes legais da empresa para ASSINATURA DO CONTRATO: 1 - Nome: Jeankarlo Rodrigues da Cunha CPF/MF: 047.399.926-98 Cart. Ident. Nº: M 9.043.997 SSP/MG Cargo/Função: Coordenador de Vendas Governo Estado Civil: Casado Nacionalidade: Brasileiro 2 - Nome: Patrícia Cristiane Junqueira Marques Rodrigues CPF/MF: 094.762.446-58 Cart. Ident. nº MG 15.512.664 PC/MG Cargo/Função: Consultora de Vendas Governo Estado Civil: Casada Nacionalidade: Brasileira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',41,'PREGÃO ELETRÔNICO Nº 018/2022 5.6 – Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Coordenação de Vendas Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG Contatos: Nome: Bárbara Costa Araújo Telefone: (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Uberlândia, 26 de maio de 2022. PATRICIA Assinado de forma digital por CRISTIANE PATRICIA JUNQUEIRA CRISTIANE MARQUES JUNQUEIRA MARQUES RODRIGUES:09 RODRIGUES:09476 476244658 244658 ______________________________________ Patrícia C. J. M. Rodrigues CPF: 094.762.446-58 RG: MG 15.512.664 PC/MG ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_118_2022',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Alocação do Mitigadoras do Risco Risco Atraso na Período sem Diligência da Contratada execução do serviços de Contratada telefonia fixa e objeto contratual aplicação na execução por culpa da ajuste de contratual. Contratada. pagamento e de penalidades. Fatos retardadores Período sem Planejamento Contratada ou impeditivos da cobertura empresarial. execução do dos serviços Contrato próprios de telefonia Risco Atinente do risco ordinário fixa. Ao Tempo da da atividade Execução empresarial ou da execução. Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura pelo BNDES por culpa do dos serviços das atividades BNDES de telefonia necessárias a fixa. regular execução contratual. Fatos retardadores Aumento do Revisão de BNDES ou impeditivos da custo do preço. execução do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 42').
source_page('doc_ocs_118_2022',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição tributário. tributário, em razão do lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem Risco da como por erro da Atividade Contratada na Empresaria avaliação da l hipótese de incidência tributária. Variação da taxa Aumento do Instrumentos Contratada de câmbio. custo do financeiros de proteção serviço. cambial (hedge). Impossibilidade de Problemas Diligência da Contratada execução do de Contratada na serviço de execução comunicaçã contratual. telefonia fixa o dos gerada por ação ou inação da funcionários Risco Técnico Contratada. do BNDES e/ou Operacional e aplicação de penalidades e ajustes de pagamento. Impossibilidade de Problemas Mapeamento da BNDES execução do de situação e serviço de implementação comunicaçã de melhorias nos telefonia fixa, o dos gerada pelo procedimentos BNDES ou por funcionários internos do terceiro a seu do BNDES BNDES serviço. Responsabilização Débito ou Ressarcimento, Contratada do BNDES por crédito pela Contratada, recolhimento tributário ou retenção de indevido em valor ou fiscal (não pagamento e Risco menor ou maior que tributário). compensação Tributário o necessário, ou com valores a e Fiscal (não ainda de ausência esta devidos, da tributário). de recolhimento, quantia quando devido, sem despendida pelo que haja culpa do BNDES. BNDES. 43').
source_page('doc_ocs_118_2022',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR TELECOM S/A, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0118/2022. 44').
source_page('doc_ocs_118_2022',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0118/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. 45').
source_page('doc_ocs_118_2022',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0118/2022. DE ACORDO, ________________, de de 2022 . Assinado de forma digital por LUISA DE Assinado de forma digital por JEANKARLO GOIS LUISA DE GOIS RODRIGUES DA AQUINO:986 AQUINO:986470 CUNHA:04739992698 47083687 83687 _____________________________________ RESPONSÁVEL ALGAR TELECOM S/A 46').
source_page('doc_ocs_118_2022',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (Nome e CPF), doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; 47').
source_page('doc_ocs_118_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0118/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 48').
source_page('doc_ocs_118_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 0118/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de _de 2022. RESPONSÁVEL 49').
source_page('doc_ocs_118_2022',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ___________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALGAR TELECOM S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 0118/2022 (SRM 4400005040) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA 50').
source_page('doc_ocs_118_2022',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0118/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0118/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam 51').
source_page('doc_ocs_118_2022',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALGAR TELECOM S/A e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0118/2022. De Acordo, ___________, ___ de __________ de ___. Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 52').
instance_of('contrato_ocs_118_2022','legal_service_agreement').
instance_of('c118_2022_provider','agent').
instance_of('c118_2022_customer','agent').
contract('contrato_ocs_118_2022').
plays_role('c118_2022_provider','hired_service_provider_role','contrato_ocs_118_2022').
plays_role('c118_2022_customer','service_customer_role','contrato_ocs_118_2022').
contract_metadata('contrato_ocs_118_2022','numero_ocs','118/2022').
contract_metadata_source('contrato_ocs_118_2022','numero_ocs','doc_ocs_118_2022',1).
contract_metadata('contrato_ocs_118_2022','numero_sap','4400005040').
contract_metadata_source('contrato_ocs_118_2022','numero_sap','doc_ocs_118_2022',1).
contract_metadata('contrato_ocs_118_2022','contratado','ALGAR TELECOM S/A').
contract_metadata_source('contrato_ocs_118_2022','contratado','doc_ocs_118_2022',1).
contract_metadata('contrato_ocs_118_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_118_2022','contratante','doc_ocs_118_2022',1).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005040').
clause_of('c118_2022_main_00001','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',1,'Preambulo','CONTRATO SAP Nº 4400005040').
contract_source_location('doc_ocs_118_2022',1,pages([1])).
contract_provenance('c118_2022_main_00001','doc_ocs_118_2022',paragraphs([1])).
contract_provenance_page('c118_2022_main_00001','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO:').
clause_of('c118_2022_main_00002','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR TELECOM S/A, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_118_2022',2,pages([1])).
contract_provenance('c118_2022_main_00002','doc_ocs_118_2022',paragraphs([2])).
contract_provenance_page('c118_2022_main_00002','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, CEP: 38.400-668, Uberlândia, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74 e sua filial ALGAR TELECOM S/A, localizada na Rodovia Presidente Dutra, nº 2769, Bairro Parque Columbia, CEP: 21.535-903, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0171-40, doravante denominadas simplesmente CONTRATADOS, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2022 - BNDES, autorizado em 13/05/2022, por intermédio da IP ATI/DESET nº 10/2022, de 12/05/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c118_2022_main_00003','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR TELECOM S/A, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, CEP: 38.400-668, Uberlândia, Minas Gerais, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0001-74 e sua filial ALGAR TELECOM S/A, localizada na Rodovia Presidente Dutra, nº 2769, Bairro Parque Columbia, CEP: 21.535-903, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 71.208.516/0171-40, doravante denominadas simplesmente CONTRATADOS, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2022 - BNDES, autorizado em 13/05/2022, por intermédio da IP ATI/DESET nº 10/2022, de 12/05/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_118_2022',3,pages([1])).
contract_provenance('c118_2022_main_00003','doc_ocs_118_2022',paragraphs([3])).
contract_provenance_page('c118_2022_main_00003','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800), conforme especificações constantes das Especificações Técnicas (Anexo I do Edital do Pregão Eletrônico nº 018/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c118_2022_main_00004','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800), conforme especificações constantes das Especificações Técnicas (Anexo I do Edital do Pregão Eletrônico nº 018/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_118_2022',4,pages([1])).
contract_provenance('c118_2022_main_00004','doc_ocs_118_2022',paragraphs([4])).
contract_provenance_page('c118_2022_main_00004','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (tinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado até o limite total de 60(sessenta) meses.').
clause_of('c118_2022_main_00005','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (tinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado até o limite total de 60(sessenta) meses.').
contract_source_location('doc_ocs_118_2022',5,pages([1])).
contract_provenance('c118_2022_main_00005','doc_ocs_118_2022',paragraphs([5])).
contract_provenance_page('c118_2022_main_00005','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c118_2022_main_00006','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_118_2022',6,pages([2])).
contract_provenance('c118_2022_main_00006','doc_ocs_118_2022',paragraphs([6])).
contract_provenance_page('c118_2022_main_00006','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c118_2022_main_00007','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_118_2022',7,pages([2])).
contract_provenance('c118_2022_main_00007','doc_ocs_118_2022',paragraphs([7])).
contract_provenance_page('c118_2022_main_00007','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
clause_of('c118_2022_main_00008','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_118_2022',8,pages([2])).
contract_provenance('c118_2022_main_00008','doc_ocs_118_2022',paragraphs([8])).
contract_provenance_page('c118_2022_main_00008','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c118_2022_main_00009','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_118_2022',9,pages([2])).
contract_provenance('c118_2022_main_00009','doc_ocs_118_2022',paragraphs([9])).
contract_provenance_page('c118_2022_main_00009','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c118_2022_main_00010','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_118_2022',10,pages([2])).
contract_provenance('c118_2022_main_00010','doc_ocs_118_2022',paragraphs([10])).
contract_provenance_page('c118_2022_main_00010','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato.').
clause_of('c118_2022_main_00011','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato.').
contract_source_location('doc_ocs_118_2022',11,pages([2])).
contract_provenance('c118_2022_main_00011','doc_ocs_118_2022',paragraphs([11])).
contract_provenance_page('c118_2022_main_00011','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c118_2022_main_00012','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_118_2022',12,pages([2])).
contract_provenance('c118_2022_main_00012','doc_ocs_118_2022',paragraphs([12])).
contract_provenance_page('c118_2022_main_00012','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na').
clause_of('c118_2022_main_00013','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor mencionado na').
contract_source_location('doc_ocs_118_2022',13,pages([2])).
contract_provenance('c118_2022_main_00013','doc_ocs_118_2022',paragraphs([13])).
contract_provenance_page('c118_2022_main_00013','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00014','Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Especificações Técnicas) deste Contrato.').
clause_of('c118_2022_main_00014','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',14,'Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I','(Especificações Técnicas) deste Contrato.').
contract_source_location('doc_ocs_118_2022',14,pages([2])).
contract_provenance('c118_2022_main_00014','doc_ocs_118_2022',paragraphs([14])).
contract_provenance_page('c118_2022_main_00014','doc_ocs_118_2022',pages([2])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 297.580,26 (duzentos e noventa e sete mil, quinhentos e oitenta reais e vinte e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c118_2022_main_00015','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 297.580,26 (duzentos e noventa e sete mil, quinhentos e oitenta reais e vinte e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_118_2022',15,pages([3])).
contract_provenance('c118_2022_main_00015','doc_ocs_118_2022',paragraphs([15])).
contract_provenance_page('c118_2022_main_00015','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c118_2022_main_00016','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_118_2022',16,pages([3])).
contract_provenance('c118_2022_main_00016','doc_ocs_118_2022',paragraphs([16])).
contract_provenance_page('c118_2022_main_00016','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c118_2022_main_00017','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_118_2022',17,pages([3])).
contract_provenance('c118_2022_main_00017','doc_ocs_118_2022',paragraphs([17])).
contract_provenance_page('c118_2022_main_00017','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c118_2022_main_00018','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_118_2022',18,pages([3])).
contract_provenance('c118_2022_main_00018','doc_ocs_118_2022',paragraphs([18])).
contract_provenance_page('c118_2022_main_00018','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c118_2022_main_00019','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_118_2022',19,pages([3])).
contract_provenance('c118_2022_main_00019','doc_ocs_118_2022',paragraphs([19])).
contract_provenance_page('c118_2022_main_00019','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente , por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento.').
clause_of('c118_2022_main_00020','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente , por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento.').
contract_source_location('doc_ocs_118_2022',20,pages([3])).
contract_provenance('c118_2022_main_00020','doc_ocs_118_2022',paragraphs([20])).
contract_provenance_page('c118_2022_main_00020','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c118_2022_main_00021','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_118_2022',21,pages([3])).
contract_provenance('c118_2022_main_00021','doc_ocs_118_2022',paragraphs([21])).
contract_provenance_page('c118_2022_main_00021','doc_ocs_118_2022',pages([3])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c118_2022_main_00022','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_118_2022',22,pages([4])).
contract_provenance('c118_2022_main_00022','doc_ocs_118_2022',paragraphs([22])).
contract_provenance_page('c118_2022_main_00022','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c118_2022_main_00023','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_118_2022',23,pages([4])).
contract_provenance('c118_2022_main_00023','doc_ocs_118_2022',paragraphs([23])).
contract_provenance_page('c118_2022_main_00023','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c118_2022_main_00024','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_118_2022',24,pages([4])).
contract_provenance('c118_2022_main_00024','doc_ocs_118_2022',paragraphs([24])).
contract_provenance_page('c118_2022_main_00024','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c118_2022_main_00025','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_118_2022',25,pages([4])).
contract_provenance('c118_2022_main_00025','doc_ocs_118_2022',paragraphs([25])).
contract_provenance_page('c118_2022_main_00025','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto A sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula.').
clause_of('c118_2022_main_00026','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto A sociedade líder do Consórcio poderá apresentar um documento fiscal ou equivalente legal para cada consorciado envolvido na execução contratual, proporcionalmente à respectiva parcela na execução do objeto quando permitido pela legislação tributária e desde que observadas as condições previstas nesta Cláusula.').
contract_source_location('doc_ocs_118_2022',26,pages([4])).
contract_provenance('c118_2022_main_00026','doc_ocs_118_2022',paragraphs([26])).
contract_provenance_page('c118_2022_main_00026','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c118_2022_main_00027','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_118_2022',27,pages([4])).
contract_provenance('c118_2022_main_00027','doc_ocs_118_2022',paragraphs([27])).
contract_provenance_page('c118_2022_main_00027','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c118_2022_main_00028','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_118_2022',28,pages([4])).
contract_provenance('c118_2022_main_00028','doc_ocs_118_2022',paragraphs([28])).
contract_provenance_page('c118_2022_main_00028','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c118_2022_main_00029','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_118_2022',29,pages([4])).
contract_provenance('c118_2022_main_00029','doc_ocs_118_2022',paragraphs([29])).
contract_provenance_page('c118_2022_main_00029','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c118_2022_main_00030','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_118_2022',30,pages([4])).
contract_provenance('c118_2022_main_00030','doc_ocs_118_2022',paragraphs([30])).
contract_provenance_page('c118_2022_main_00030','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c118_2022_main_00031','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_118_2022',31,pages([4])).
contract_provenance('c118_2022_main_00031','doc_ocs_118_2022',paragraphs([31])).
contract_provenance_page('c118_2022_main_00031','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c118_2022_main_00032','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_118_2022',32,pages([4])).
contract_provenance('c118_2022_main_00032','doc_ocs_118_2022',paragraphs([32])).
contract_provenance_page('c118_2022_main_00032','doc_ocs_118_2022',pages([4])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c118_2022_main_00033','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_118_2022',33,pages([5])).
contract_provenance('c118_2022_main_00033','doc_ocs_118_2022',paragraphs([33])).
contract_provenance_page('c118_2022_main_00033','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c118_2022_main_00034','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_118_2022',34,pages([5])).
contract_provenance('c118_2022_main_00034','doc_ocs_118_2022',paragraphs([34])).
contract_provenance_page('c118_2022_main_00034','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c118_2022_main_00035','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_118_2022',35,pages([5])).
contract_provenance('c118_2022_main_00035','doc_ocs_118_2022',paragraphs([35])).
contract_provenance_page('c118_2022_main_00035','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c118_2022_main_00036','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_118_2022',36,pages([5])).
contract_provenance('c118_2022_main_00036','doc_ocs_118_2022',paragraphs([36])).
contract_provenance_page('c118_2022_main_00036','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c118_2022_main_00037','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_118_2022',37,pages([5])).
contract_provenance('c118_2022_main_00037','doc_ocs_118_2022',paragraphs([37])).
contract_provenance_page('c118_2022_main_00037','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c118_2022_main_00038','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_118_2022',38,pages([5])).
contract_provenance('c118_2022_main_00038','doc_ocs_118_2022',paragraphs([38])).
contract_provenance_page('c118_2022_main_00038','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c118_2022_main_00039','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_118_2022',39,pages([5])).
contract_provenance('c118_2022_main_00039','doc_ocs_118_2022',paragraphs([39])).
contract_provenance_page('c118_2022_main_00039','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c118_2022_main_00040','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_118_2022',40,pages([5])).
contract_provenance('c118_2022_main_00040','doc_ocs_118_2022',paragraphs([40])).
contract_provenance_page('c118_2022_main_00040','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c118_2022_main_00041','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_118_2022',41,pages([5])).
contract_provenance('c118_2022_main_00041','doc_ocs_118_2022',paragraphs([41])).
contract_provenance_page('c118_2022_main_00041','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c118_2022_main_00042','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_118_2022',42,pages([5])).
contract_provenance('c118_2022_main_00042','doc_ocs_118_2022',paragraphs([42])).
contract_provenance_page('c118_2022_main_00042','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c118_2022_main_00043','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_118_2022',43,pages([5])).
contract_provenance('c118_2022_main_00043','doc_ocs_118_2022',paragraphs([43])).
contract_provenance_page('c118_2022_main_00043','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c118_2022_main_00044','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_118_2022',44,pages([5])).
contract_provenance('c118_2022_main_00044','doc_ocs_118_2022',paragraphs([44])).
contract_provenance_page('c118_2022_main_00044','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na fase de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c118_2022_main_00045','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na fase de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_118_2022',45,pages([5])).
contract_provenance('c118_2022_main_00045','doc_ocs_118_2022',paragraphs([45])).
contract_provenance_page('c118_2022_main_00045','doc_ocs_118_2022',pages([5])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c118_2022_main_00046','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_118_2022',46,pages([6])).
contract_provenance('c118_2022_main_00046','doc_ocs_118_2022',paragraphs([46])).
contract_provenance_page('c118_2022_main_00046','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c118_2022_main_00047','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_118_2022',47,pages([6])).
contract_provenance('c118_2022_main_00047','doc_ocs_118_2022',paragraphs([47])).
contract_provenance_page('c118_2022_main_00047','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c118_2022_main_00048','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_118_2022',48,pages([6])).
contract_provenance('c118_2022_main_00048','doc_ocs_118_2022',paragraphs([48])).
contract_provenance_page('c118_2022_main_00048','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c118_2022_main_00049','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_118_2022',49,pages([6])).
contract_provenance('c118_2022_main_00049','doc_ocs_118_2022',paragraphs([49])).
contract_provenance_page('c118_2022_main_00049','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c118_2022_main_00050','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_118_2022',50,pages([6])).
contract_provenance('c118_2022_main_00050','doc_ocs_118_2022',paragraphs([50])).
contract_provenance_page('c118_2022_main_00050','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c118_2022_main_00051','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_118_2022',51,pages([6])).
contract_provenance('c118_2022_main_00051','doc_ocs_118_2022',paragraphs([51])).
contract_provenance_page('c118_2022_main_00051','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c118_2022_main_00052','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_118_2022',52,pages([6])).
contract_provenance('c118_2022_main_00052','doc_ocs_118_2022',paragraphs([52])).
contract_provenance_page('c118_2022_main_00052','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c118_2022_main_00053','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_118_2022',53,pages([6])).
contract_provenance('c118_2022_main_00053','doc_ocs_118_2022',paragraphs([53])).
contract_provenance_page('c118_2022_main_00053','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c118_2022_main_00054','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_118_2022',54,pages([6])).
contract_provenance('c118_2022_main_00054','doc_ocs_118_2022',paragraphs([54])).
contract_provenance_page('c118_2022_main_00054','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c118_2022_main_00055','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_118_2022',55,pages([6])).
contract_provenance('c118_2022_main_00055','doc_ocs_118_2022',paragraphs([55])).
contract_provenance_page('c118_2022_main_00055','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período mínimo de 12 (doze) meses, sendo o primeiro contado do dia 26/05/2022 data de apresentação da proposta (Anexo II deste Contrato) ou da data do último ato da ANATEL, conforme o caso, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Serviços de').
clause_of('c118_2022_main_00056','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período mínimo de 12 (doze) meses, sendo o primeiro contado do dia 26/05/2022 data de apresentação da proposta (Anexo II deste Contrato) ou da data do último ato da ANATEL, conforme o caso, e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Serviços de').
contract_source_location('doc_ocs_118_2022',56,pages([6])).
contract_provenance('c118_2022_main_00056','doc_ocs_118_2022',paragraphs([56])).
contract_provenance_page('c118_2022_main_00056','doc_ocs_118_2022',pages([6])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Telecomunicações – IST, divulgado pela ANATEL, acumulado no respectivo período, sobre o preço referido na Cláusula de Preço deste Instrumento, observando-se as demais disposições fixadas em ato da ANATEL porventura existente, na hipótese de o CONTRATADO prestar serviços sob o regime de concessão.').
clause_of('c118_2022_main_00057','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Telecomunicações – IST, divulgado pela ANATEL, acumulado no respectivo período, sobre o preço referido na Cláusula de Preço deste Instrumento, observando-se as demais disposições fixadas em ato da ANATEL porventura existente, na hipótese de o CONTRATADO prestar serviços sob o regime de concessão.').
contract_source_location('doc_ocs_118_2022',57,pages([7])).
contract_provenance('c118_2022_main_00057','doc_ocs_118_2022',paragraphs([57])).
contract_provenance_page('c118_2022_main_00057','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c118_2022_main_00058','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_118_2022',58,pages([7])).
contract_provenance('c118_2022_main_00058','doc_ocs_118_2022',paragraphs([58])).
contract_provenance_page('c118_2022_main_00058','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c118_2022_main_00059','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_118_2022',59,pages([7])).
contract_provenance('c118_2022_main_00059','doc_ocs_118_2022',paragraphs([59])).
contract_provenance_page('c118_2022_main_00059','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c118_2022_main_00060','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_118_2022',60,pages([7])).
contract_provenance('c118_2022_main_00060','doc_ocs_118_2022',paragraphs([60])).
contract_provenance_page('c118_2022_main_00060','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c118_2022_main_00061','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_118_2022',61,pages([7])).
contract_provenance('c118_2022_main_00061','doc_ocs_118_2022',paragraphs([61])).
contract_provenance_page('c118_2022_main_00061','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c118_2022_main_00062','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_118_2022',62,pages([7])).
contract_provenance('c118_2022_main_00062','doc_ocs_118_2022',paragraphs([62])).
contract_provenance_page('c118_2022_main_00062','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c118_2022_main_00063','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_118_2022',63,pages([7])).
contract_provenance('c118_2022_main_00063','doc_ocs_118_2022',paragraphs([63])).
contract_provenance_page('c118_2022_main_00063','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c118_2022_main_00064','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_118_2022',64,pages([7])).
contract_provenance('c118_2022_main_00064','doc_ocs_118_2022',paragraphs([64])).
contract_provenance_page('c118_2022_main_00064','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60').
clause_of('c118_2022_main_00065','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60').
contract_source_location('doc_ocs_118_2022',65,pages([7])).
contract_provenance('c118_2022_main_00065','doc_ocs_118_2022',paragraphs([65])).
contract_provenance_page('c118_2022_main_00065','doc_ocs_118_2022',pages([7])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','(sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c118_2022_main_00066','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','(sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_118_2022',66,pages([8])).
contract_provenance('c118_2022_main_00066','doc_ocs_118_2022',paragraphs([66])).
contract_provenance_page('c118_2022_main_00066','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c118_2022_main_00067','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_118_2022',67,pages([8])).
contract_provenance('c118_2022_main_00067','doc_ocs_118_2022',paragraphs([67])).
contract_provenance_page('c118_2022_main_00067','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c118_2022_main_00068','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_118_2022',68,pages([8])).
contract_provenance('c118_2022_main_00068','doc_ocs_118_2022',paragraphs([68])).
contract_provenance_page('c118_2022_main_00068','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c118_2022_main_00069','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_118_2022',69,pages([8])).
contract_provenance('c118_2022_main_00069','doc_ocs_118_2022',paragraphs([69])).
contract_provenance_page('c118_2022_main_00069','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c118_2022_main_00070','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_118_2022',70,pages([8])).
contract_provenance('c118_2022_main_00070','doc_ocs_118_2022',paragraphs([70])).
contract_provenance_page('c118_2022_main_00070','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c118_2022_main_00071','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_118_2022',71,pages([8])).
contract_provenance('c118_2022_main_00071','doc_ocs_118_2022',paragraphs([71])).
contract_provenance_page('c118_2022_main_00071','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00072','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c118_2022_main_00072','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',72,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_118_2022',72,pages([8])).
contract_provenance('c118_2022_main_00072','doc_ocs_118_2022',paragraphs([72])).
contract_provenance_page('c118_2022_main_00072','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c118_2022_main_00073','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_118_2022',73,pages([8])).
contract_provenance('c118_2022_main_00073','doc_ocs_118_2022',paragraphs([73])).
contract_provenance_page('c118_2022_main_00073','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00074','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c118_2022_main_00074','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_118_2022',74,pages([8])).
contract_provenance('c118_2022_main_00074','doc_ocs_118_2022',paragraphs([74])).
contract_provenance_page('c118_2022_main_00074','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00075','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c118_2022_main_00075','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',75,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_118_2022',75,pages([8])).
contract_provenance('c118_2022_main_00075','doc_ocs_118_2022',paragraphs([75])).
contract_provenance_page('c118_2022_main_00075','doc_ocs_118_2022',pages([8])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c118_2022_main_00076','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_118_2022',76,pages([9])).
contract_provenance('c118_2022_main_00076','doc_ocs_118_2022',paragraphs([76])).
contract_provenance_page('c118_2022_main_00076','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c118_2022_main_00077','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_118_2022',77,pages([9])).
contract_provenance('c118_2022_main_00077','doc_ocs_118_2022',paragraphs([77])).
contract_provenance_page('c118_2022_main_00077','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição a si de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c118_2022_main_00078','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição a si de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_118_2022',78,pages([9])).
contract_provenance('c118_2022_main_00078','doc_ocs_118_2022',paragraphs([78])).
contract_provenance_page('c118_2022_main_00078','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c118_2022_main_00079','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_118_2022',79,pages([9])).
contract_provenance('c118_2022_main_00079','doc_ocs_118_2022',paragraphs([79])).
contract_provenance_page('c118_2022_main_00079','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c118_2022_main_00080','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_118_2022',80,pages([9])).
contract_provenance('c118_2022_main_00080','doc_ocs_118_2022',paragraphs([80])).
contract_provenance_page('c118_2022_main_00080','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c118_2022_main_00081','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_118_2022',81,pages([9])).
contract_provenance('c118_2022_main_00081','doc_ocs_118_2022',paragraphs([81])).
contract_provenance_page('c118_2022_main_00081','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c118_2022_main_00082','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_118_2022',82,pages([9])).
contract_provenance('c118_2022_main_00082','doc_ocs_118_2022',paragraphs([82])).
contract_provenance_page('c118_2022_main_00082','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c118_2022_main_00083','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_118_2022',83,pages([9])).
contract_provenance('c118_2022_main_00083','doc_ocs_118_2022',paragraphs([83])).
contract_provenance_page('c118_2022_main_00083','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c118_2022_main_00084','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_118_2022',84,pages([9])).
contract_provenance('c118_2022_main_00084','doc_ocs_118_2022',paragraphs([84])).
contract_provenance_page('c118_2022_main_00084','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c118_2022_main_00085','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_118_2022',85,pages([9])).
contract_provenance('c118_2022_main_00085','doc_ocs_118_2022',paragraphs([85])).
contract_provenance_page('c118_2022_main_00085','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c118_2022_main_00086','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_118_2022',86,pages([9])).
contract_provenance('c118_2022_main_00086','doc_ocs_118_2022',paragraphs([86])).
contract_provenance_page('c118_2022_main_00086','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c118_2022_main_00087','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_118_2022',87,pages([9])).
contract_provenance('c118_2022_main_00087','doc_ocs_118_2022',paragraphs([87])).
contract_provenance_page('c118_2022_main_00087','doc_ocs_118_2022',pages([9])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c118_2022_main_00088','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de consórcio, o CONTRATADO deverá apresentar, ainda, uma DIF para cada consorciado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_118_2022',88,pages([10])).
contract_provenance('c118_2022_main_00088','doc_ocs_118_2022',paragraphs([88])).
contract_provenance_page('c118_2022_main_00088','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
clause_of('c118_2022_main_00089','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
contract_source_location('doc_ocs_118_2022',89,pages([10])).
contract_provenance('c118_2022_main_00089','doc_ocs_118_2022',paragraphs([89])).
contract_provenance_page('c118_2022_main_00089','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c118_2022_main_00090','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_118_2022',90,pages([10])).
contract_provenance('c118_2022_main_00090','doc_ocs_118_2022',paragraphs([90])).
contract_provenance_page('c118_2022_main_00090','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00091','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c118_2022_main_00091','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',91,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_118_2022',91,pages([10])).
contract_provenance('c118_2022_main_00091','doc_ocs_118_2022',paragraphs([91])).
contract_provenance_page('c118_2022_main_00091','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c118_2022_main_00092','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_118_2022',92,pages([10])).
contract_provenance('c118_2022_main_00092','doc_ocs_118_2022',paragraphs([92])).
contract_provenance_page('c118_2022_main_00092','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c118_2022_main_00093','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_118_2022',93,pages([10])).
contract_provenance('c118_2022_main_00093','doc_ocs_118_2022',paragraphs([93])).
contract_provenance_page('c118_2022_main_00093','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c118_2022_main_00094','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_118_2022',94,pages([10])).
contract_provenance('c118_2022_main_00094','doc_ocs_118_2022',paragraphs([94])).
contract_provenance_page('c118_2022_main_00094','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c118_2022_main_00095','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_118_2022',95,pages([10])).
contract_provenance('c118_2022_main_00095','doc_ocs_118_2022',paragraphs([95])).
contract_provenance_page('c118_2022_main_00095','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c118_2022_main_00096','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_118_2022',96,pages([10])).
contract_provenance('c118_2022_main_00096','doc_ocs_118_2022',paragraphs([96])).
contract_provenance_page('c118_2022_main_00096','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se').
clause_of('c118_2022_main_00097','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se').
contract_source_location('doc_ocs_118_2022',97,pages([10])).
contract_provenance('c118_2022_main_00097','doc_ocs_118_2022',paragraphs([97])).
contract_provenance_page('c118_2022_main_00097','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c118_2022_main_00098','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_118_2022',98,pages([11])).
contract_provenance('c118_2022_main_00098','doc_ocs_118_2022',paragraphs([98])).
contract_provenance_page('c118_2022_main_00098','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c118_2022_main_00099','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_118_2022',99,pages([11])).
contract_provenance('c118_2022_main_00099','doc_ocs_118_2022',paragraphs([99])).
contract_provenance_page('c118_2022_main_00099','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c118_2022_main_00100','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_118_2022',100,pages([11])).
contract_provenance('c118_2022_main_00100','doc_ocs_118_2022',paragraphs([100])).
contract_provenance_page('c118_2022_main_00100','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c118_2022_main_00101','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_118_2022',101,pages([11])).
contract_provenance('c118_2022_main_00101','doc_ocs_118_2022',paragraphs([101])).
contract_provenance_page('c118_2022_main_00101','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c118_2022_main_00102','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_118_2022',102,pages([11])).
contract_provenance('c118_2022_main_00102','doc_ocs_118_2022',paragraphs([102])).
contract_provenance_page('c118_2022_main_00102','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c118_2022_main_00103','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',103,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_118_2022',103,pages([11])).
contract_provenance('c118_2022_main_00103','doc_ocs_118_2022',paragraphs([103])).
contract_provenance_page('c118_2022_main_00103','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c118_2022_main_00104','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_118_2022',104,pages([11])).
contract_provenance('c118_2022_main_00104','doc_ocs_118_2022',paragraphs([104])).
contract_provenance_page('c118_2022_main_00104','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00105','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c118_2022_main_00105','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',105,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_118_2022',105,pages([11])).
contract_provenance('c118_2022_main_00105','doc_ocs_118_2022',paragraphs([105])).
contract_provenance_page('c118_2022_main_00105','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c118_2022_main_00106','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_118_2022',106,pages([11])).
contract_provenance('c118_2022_main_00106','doc_ocs_118_2022',paragraphs([106])).
contract_provenance_page('c118_2022_main_00106','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c118_2022_main_00107','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_118_2022',107,pages([11])).
contract_provenance('c118_2022_main_00107','doc_ocs_118_2022',paragraphs([107])).
contract_provenance_page('c118_2022_main_00107','doc_ocs_118_2022',pages([11])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c118_2022_main_00108','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_118_2022',108,pages([12])).
contract_provenance('c118_2022_main_00108','doc_ocs_118_2022',paragraphs([108])).
contract_provenance_page('c118_2022_main_00108','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00109','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c118_2022_main_00109','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',109,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_118_2022',109,pages([12])).
contract_provenance('c118_2022_main_00109','doc_ocs_118_2022',paragraphs([109])).
contract_provenance_page('c118_2022_main_00109','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00110','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c118_2022_main_00110','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',110,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_118_2022',110,pages([12])).
contract_provenance('c118_2022_main_00110','doc_ocs_118_2022',paragraphs([110])).
contract_provenance_page('c118_2022_main_00110','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00111','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c118_2022_main_00111','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',111,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_118_2022',111,pages([12])).
contract_provenance('c118_2022_main_00111','doc_ocs_118_2022',paragraphs([111])).
contract_provenance_page('c118_2022_main_00111','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00112','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c118_2022_main_00112','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',112,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_118_2022',112,pages([12])).
contract_provenance('c118_2022_main_00112','doc_ocs_118_2022',paragraphs([112])).
contract_provenance_page('c118_2022_main_00112','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c118_2022_main_00113','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_118_2022',113,pages([12])).
contract_provenance('c118_2022_main_00113','doc_ocs_118_2022',paragraphs([113])).
contract_provenance_page('c118_2022_main_00113','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c118_2022_main_00114','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_118_2022',114,pages([12])).
contract_provenance('c118_2022_main_00114','doc_ocs_118_2022',paragraphs([114])).
contract_provenance_page('c118_2022_main_00114','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00115','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c118_2022_main_00115','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',115,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_118_2022',115,pages([13])).
contract_provenance('c118_2022_main_00115','doc_ocs_118_2022',paragraphs([115])).
contract_provenance_page('c118_2022_main_00115','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c118_2022_main_00116','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_118_2022',116,pages([13])).
contract_provenance('c118_2022_main_00116','doc_ocs_118_2022',paragraphs([116])).
contract_provenance_page('c118_2022_main_00116','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c118_2022_main_00117','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_118_2022',117,pages([13])).
contract_provenance('c118_2022_main_00117','doc_ocs_118_2022',paragraphs([117])).
contract_provenance_page('c118_2022_main_00117','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c118_2022_main_00118','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_118_2022',118,pages([13])).
contract_provenance('c118_2022_main_00118','doc_ocs_118_2022',paragraphs([118])).
contract_provenance_page('c118_2022_main_00118','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c118_2022_main_00119','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_118_2022',119,pages([13])).
contract_provenance('c118_2022_main_00119','doc_ocs_118_2022',paragraphs([119])).
contract_provenance_page('c118_2022_main_00119','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00120','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c118_2022_main_00120','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',120,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_118_2022',120,pages([13])).
contract_provenance('c118_2022_main_00120','doc_ocs_118_2022',paragraphs([120])).
contract_provenance_page('c118_2022_main_00120','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00121','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c118_2022_main_00121','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',121,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_118_2022',121,pages([13])).
contract_provenance('c118_2022_main_00121','doc_ocs_118_2022',paragraphs([121])).
contract_provenance_page('c118_2022_main_00121','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00122','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c118_2022_main_00122','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',122,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_118_2022',122,pages([13])).
contract_provenance('c118_2022_main_00122','doc_ocs_118_2022',paragraphs([122])).
contract_provenance_page('c118_2022_main_00122','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00123','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c118_2022_main_00123','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',123,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_118_2022',123,pages([13])).
contract_provenance('c118_2022_main_00123','doc_ocs_118_2022',paragraphs([123])).
contract_provenance_page('c118_2022_main_00123','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00124','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c118_2022_main_00124','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',124,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_118_2022',124,pages([13])).
contract_provenance('c118_2022_main_00124','doc_ocs_118_2022',paragraphs([124])).
contract_provenance_page('c118_2022_main_00124','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00125','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que').
clause_of('c118_2022_main_00125','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',125,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que').
contract_source_location('doc_ocs_118_2022',125,pages([13])).
contract_provenance('c118_2022_main_00125','doc_ocs_118_2022',paragraphs([125])).
contract_provenance_page('c118_2022_main_00125','doc_ocs_118_2022',pages([13])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c118_2022_main_00126','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_118_2022',126,pages([14])).
contract_provenance('c118_2022_main_00126','doc_ocs_118_2022',paragraphs([126])).
contract_provenance_page('c118_2022_main_00126','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c118_2022_main_00127','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_118_2022',127,pages([14])).
contract_provenance('c118_2022_main_00127','doc_ocs_118_2022',paragraphs([127])).
contract_provenance_page('c118_2022_main_00127','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c118_2022_main_00128','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_118_2022',128,pages([14])).
contract_provenance('c118_2022_main_00128','doc_ocs_118_2022',paragraphs([128])).
contract_provenance_page('c118_2022_main_00128','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c118_2022_main_00129','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_118_2022',129,pages([14])).
contract_provenance('c118_2022_main_00129','doc_ocs_118_2022',paragraphs([129])).
contract_provenance_page('c118_2022_main_00129','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c118_2022_main_00130','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_118_2022',130,pages([14])).
contract_provenance('c118_2022_main_00130','doc_ocs_118_2022',paragraphs([130])).
contract_provenance_page('c118_2022_main_00130','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c118_2022_main_00131','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_118_2022',131,pages([14])).
contract_provenance('c118_2022_main_00131','doc_ocs_118_2022',paragraphs([131])).
contract_provenance_page('c118_2022_main_00131','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como').
clause_of('c118_2022_main_00132','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como').
contract_source_location('doc_ocs_118_2022',132,pages([14])).
contract_provenance('c118_2022_main_00132','doc_ocs_118_2022',paragraphs([132])).
contract_provenance_page('c118_2022_main_00132','doc_ocs_118_2022',pages([14])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00133','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c118_2022_main_00133','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',133,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_118_2022',133,pages([15])).
contract_provenance('c118_2022_main_00133','doc_ocs_118_2022',paragraphs([133])).
contract_provenance_page('c118_2022_main_00133','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00134','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c118_2022_main_00134','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',134,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_118_2022',134,pages([15])).
contract_provenance('c118_2022_main_00134','doc_ocs_118_2022',paragraphs([134])).
contract_provenance_page('c118_2022_main_00134','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00135','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c118_2022_main_00135','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',135,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_118_2022',135,pages([15])).
contract_provenance('c118_2022_main_00135','doc_ocs_118_2022',paragraphs([135])).
contract_provenance_page('c118_2022_main_00135','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00136','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c118_2022_main_00136','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',136,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_118_2022',136,pages([15])).
contract_provenance('c118_2022_main_00136','doc_ocs_118_2022',paragraphs([136])).
contract_provenance_page('c118_2022_main_00136','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00137','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c118_2022_main_00137','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',137,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_118_2022',137,pages([15])).
contract_provenance('c118_2022_main_00137','doc_ocs_118_2022',paragraphs([137])).
contract_provenance_page('c118_2022_main_00137','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00138','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviço, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c118_2022_main_00138','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',138,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviço, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_118_2022',138,pages([15])).
contract_provenance('c118_2022_main_00138','doc_ocs_118_2022',paragraphs([138])).
contract_provenance_page('c118_2022_main_00138','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00139','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c118_2022_main_00139','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',139,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_118_2022',139,pages([15])).
contract_provenance('c118_2022_main_00139','doc_ocs_118_2022',paragraphs([139])).
contract_provenance_page('c118_2022_main_00139','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c118_2022_main_00140','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_118_2022',140,pages([15])).
contract_provenance('c118_2022_main_00140','doc_ocs_118_2022',paragraphs([140])).
contract_provenance_page('c118_2022_main_00140','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c118_2022_main_00141','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_118_2022',141,pages([15])).
contract_provenance('c118_2022_main_00141','doc_ocs_118_2022',paragraphs([141])).
contract_provenance_page('c118_2022_main_00141','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c118_2022_main_00142','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_118_2022',142,pages([15])).
contract_provenance('c118_2022_main_00142','doc_ocs_118_2022',paragraphs([142])).
contract_provenance_page('c118_2022_main_00142','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00143','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c118_2022_main_00143','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',143,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_118_2022',143,pages([16])).
contract_provenance('c118_2022_main_00143','doc_ocs_118_2022',paragraphs([143])).
contract_provenance_page('c118_2022_main_00143','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00144','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c118_2022_main_00144','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',144,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_118_2022',144,pages([16])).
contract_provenance('c118_2022_main_00144','doc_ocs_118_2022',paragraphs([144])).
contract_provenance_page('c118_2022_main_00144','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00145','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c118_2022_main_00145','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',145,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_118_2022',145,pages([16])).
contract_provenance('c118_2022_main_00145','doc_ocs_118_2022',paragraphs([145])).
contract_provenance_page('c118_2022_main_00145','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00146','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c118_2022_main_00146','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',146,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_118_2022',146,pages([16])).
contract_provenance('c118_2022_main_00146','doc_ocs_118_2022',paragraphs([146])).
contract_provenance_page('c118_2022_main_00146','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00147','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c118_2022_main_00147','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',147,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_118_2022',147,pages([16])).
contract_provenance('c118_2022_main_00147','doc_ocs_118_2022',paragraphs([147])).
contract_provenance_page('c118_2022_main_00147','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00148','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c118_2022_main_00148','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',148,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_118_2022',148,pages([16])).
contract_provenance('c118_2022_main_00148','doc_ocs_118_2022',paragraphs([148])).
contract_provenance_page('c118_2022_main_00148','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00149','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c118_2022_main_00149','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',149,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_118_2022',149,pages([16])).
contract_provenance('c118_2022_main_00149','doc_ocs_118_2022',paragraphs([149])).
contract_provenance_page('c118_2022_main_00149','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00150','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela').
clause_of('c118_2022_main_00150','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',150,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela').
contract_source_location('doc_ocs_118_2022',150,pages([16])).
contract_provenance('c118_2022_main_00150','doc_ocs_118_2022',paragraphs([150])).
contract_provenance_page('c118_2022_main_00150','doc_ocs_118_2022',pages([16])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00151','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c118_2022_main_00151','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',151,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_118_2022',151,pages([17])).
contract_provenance('c118_2022_main_00151','doc_ocs_118_2022',paragraphs([151])).
contract_provenance_page('c118_2022_main_00151','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00152','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto nas Especificações Técnicas, condicionada aos seguintes requisitos:').
clause_of('c118_2022_main_00152','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',152,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato, conforme previsto nas Especificações Técnicas, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_118_2022',152,pages([17])).
contract_provenance('c118_2022_main_00152','doc_ocs_118_2022',paragraphs([152])).
contract_provenance_page('c118_2022_main_00152','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00153','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c118_2022_main_00153','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',153,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_118_2022',153,pages([17])).
contract_provenance('c118_2022_main_00153','doc_ocs_118_2022',paragraphs([153])).
contract_provenance_page('c118_2022_main_00153','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00154','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e nas Especificações Técnicas (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c118_2022_main_00154','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',154,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e nas Especificações Técnicas (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_118_2022',154,pages([17])).
contract_provenance('c118_2022_main_00154','doc_ocs_118_2022',paragraphs([154])).
contract_provenance_page('c118_2022_main_00154','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00155','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c118_2022_main_00155','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',155,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_118_2022',155,pages([17])).
contract_provenance('c118_2022_main_00155','doc_ocs_118_2022',paragraphs([155])).
contract_provenance_page('c118_2022_main_00155','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c118_2022_main_00156','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando- se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_118_2022',156,pages([17])).
contract_provenance('c118_2022_main_00156','doc_ocs_118_2022',paragraphs([156])).
contract_provenance_page('c118_2022_main_00156','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00157','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c118_2022_main_00157','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',157,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_118_2022',157,pages([17])).
contract_provenance('c118_2022_main_00157','doc_ocs_118_2022',paragraphs([157])).
contract_provenance_page('c118_2022_main_00157','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00158','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c118_2022_main_00158','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',158,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_118_2022',158,pages([17])).
contract_provenance('c118_2022_main_00158','doc_ocs_118_2022',paragraphs([158])).
contract_provenance_page('c118_2022_main_00158','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00159','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c118_2022_main_00159','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',159,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_118_2022',159,pages([17])).
contract_provenance('c118_2022_main_00159','doc_ocs_118_2022',paragraphs([159])).
contract_provenance_page('c118_2022_main_00159','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00160','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Especificações Técnicas); e').
clause_of('c118_2022_main_00160','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',160,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Especificações Técnicas); e').
contract_source_location('doc_ocs_118_2022',160,pages([17])).
contract_provenance('c118_2022_main_00160','doc_ocs_118_2022',paragraphs([160])).
contract_provenance_page('c118_2022_main_00160','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00161','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c118_2022_main_00161','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',161,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_118_2022',161,pages([17])).
contract_provenance('c118_2022_main_00161','doc_ocs_118_2022',paragraphs([161])).
contract_provenance_page('c118_2022_main_00161','doc_ocs_118_2022',pages([17])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c118_2022_main_00162','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_118_2022',162,pages([18])).
contract_provenance('c118_2022_main_00162','doc_ocs_118_2022',paragraphs([162])).
contract_provenance_page('c118_2022_main_00162','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c118_2022_main_00163','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_118_2022',163,pages([18])).
contract_provenance('c118_2022_main_00163','doc_ocs_118_2022',paragraphs([163])).
contract_provenance_page('c118_2022_main_00163','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c118_2022_main_00164','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_118_2022',164,pages([18])).
contract_provenance('c118_2022_main_00164','doc_ocs_118_2022',paragraphs([164])).
contract_provenance_page('c118_2022_main_00164','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c118_2022_main_00165','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_118_2022',165,pages([18])).
contract_provenance('c118_2022_main_00165','doc_ocs_118_2022',paragraphs([165])).
contract_provenance_page('c118_2022_main_00165','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c118_2022_main_00166','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_118_2022',166,pages([18])).
contract_provenance('c118_2022_main_00166','doc_ocs_118_2022',paragraphs([166])).
contract_provenance_page('c118_2022_main_00166','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c118_2022_main_00167','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_118_2022',167,pages([18])).
contract_provenance('c118_2022_main_00167','doc_ocs_118_2022',paragraphs([167])).
contract_provenance_page('c118_2022_main_00167','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas).').
clause_of('c118_2022_main_00168','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas).').
contract_source_location('doc_ocs_118_2022',168,pages([18])).
contract_provenance('c118_2022_main_00168','doc_ocs_118_2022',paragraphs([168])).
contract_provenance_page('c118_2022_main_00168','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c118_2022_main_00169','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_118_2022',169,pages([18])).
contract_provenance('c118_2022_main_00169','doc_ocs_118_2022',paragraphs([169])).
contract_provenance_page('c118_2022_main_00169','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c118_2022_main_00170','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_118_2022',170,pages([18])).
contract_provenance('c118_2022_main_00170','doc_ocs_118_2022',paragraphs([170])).
contract_provenance_page('c118_2022_main_00170','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c118_2022_main_00171','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_118_2022',171,pages([18])).
contract_provenance('c118_2022_main_00171','doc_ocs_118_2022',paragraphs([171])).
contract_provenance_page('c118_2022_main_00171','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00172','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c118_2022_main_00172','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',172,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_118_2022',172,pages([18])).
contract_provenance('c118_2022_main_00172','doc_ocs_118_2022',paragraphs([172])).
contract_provenance_page('c118_2022_main_00172','doc_ocs_118_2022',pages([18])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00173','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c118_2022_main_00173','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',173,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_118_2022',173,pages([19])).
contract_provenance('c118_2022_main_00173','doc_ocs_118_2022',paragraphs([173])).
contract_provenance_page('c118_2022_main_00173','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00174','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c118_2022_main_00174','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',174,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_118_2022',174,pages([19])).
contract_provenance('c118_2022_main_00174','doc_ocs_118_2022',paragraphs([174])).
contract_provenance_page('c118_2022_main_00174','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00175','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato).').
clause_of('c118_2022_main_00175','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',175,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato).').
contract_source_location('doc_ocs_118_2022',175,pages([19])).
contract_provenance('c118_2022_main_00175','doc_ocs_118_2022',paragraphs([175])).
contract_provenance_page('c118_2022_main_00175','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00176','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c118_2022_main_00176','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',176,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_118_2022',176,pages([19])).
contract_provenance('c118_2022_main_00176','doc_ocs_118_2022',paragraphs([176])).
contract_provenance_page('c118_2022_main_00176','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00177','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c118_2022_main_00177','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',177,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_118_2022',177,pages([19])).
contract_provenance('c118_2022_main_00177','doc_ocs_118_2022',paragraphs([177])).
contract_provenance_page('c118_2022_main_00177','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00178','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c118_2022_main_00178','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',178,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_118_2022',178,pages([19])).
contract_provenance('c118_2022_main_00178','doc_ocs_118_2022',paragraphs([178])).
contract_provenance_page('c118_2022_main_00178','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00179','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c118_2022_main_00179','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',179,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_118_2022',179,pages([19])).
contract_provenance('c118_2022_main_00179','doc_ocs_118_2022',paragraphs([179])).
contract_provenance_page('c118_2022_main_00179','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00180','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c118_2022_main_00180','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',180,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_118_2022',180,pages([19])).
contract_provenance('c118_2022_main_00180','doc_ocs_118_2022',paragraphs([180])).
contract_provenance_page('c118_2022_main_00180','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00181','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c118_2022_main_00181','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',181,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_118_2022',181,pages([19])).
contract_provenance('c118_2022_main_00181','doc_ocs_118_2022',paragraphs([181])).
contract_provenance_page('c118_2022_main_00181','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c118_2022_main_00182','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_118_2022',182,pages([19])).
contract_provenance('c118_2022_main_00182','doc_ocs_118_2022',paragraphs([182])).
contract_provenance_page('c118_2022_main_00182','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES,').
clause_of('c118_2022_main_00183','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES,').
contract_source_location('doc_ocs_118_2022',183,pages([19])).
contract_provenance('c118_2022_main_00183','doc_ocs_118_2022',paragraphs([183])).
contract_provenance_page('c118_2022_main_00183','doc_ocs_118_2022',pages([19])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c118_2022_main_00184','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_118_2022',184,pages([20])).
contract_provenance('c118_2022_main_00184','doc_ocs_118_2022',paragraphs([184])).
contract_provenance_page('c118_2022_main_00184','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c118_2022_main_00185','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_118_2022',185,pages([20])).
contract_provenance('c118_2022_main_00185','doc_ocs_118_2022',paragraphs([185])).
contract_provenance_page('c118_2022_main_00185','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c118_2022_main_00186','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_118_2022',186,pages([20])).
contract_provenance('c118_2022_main_00186','doc_ocs_118_2022',paragraphs([186])).
contract_provenance_page('c118_2022_main_00186','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c118_2022_main_00187','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_118_2022',187,pages([20])).
contract_provenance('c118_2022_main_00187','doc_ocs_118_2022',paragraphs([187])).
contract_provenance_page('c118_2022_main_00187','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c118_2022_main_00188','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_118_2022',188,pages([20])).
contract_provenance('c118_2022_main_00188','doc_ocs_118_2022',paragraphs([188])).
contract_provenance_page('c118_2022_main_00188','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c118_2022_main_00189','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_118_2022',189,pages([20])).
contract_provenance('c118_2022_main_00189','doc_ocs_118_2022',paragraphs([189])).
contract_provenance_page('c118_2022_main_00189','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c118_2022_main_00190','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_118_2022',190,pages([20])).
contract_provenance('c118_2022_main_00190','doc_ocs_118_2022',paragraphs([190])).
contract_provenance_page('c118_2022_main_00190','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c118_2022_main_00191','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_118_2022',191,pages([20])).
contract_provenance('c118_2022_main_00191','doc_ocs_118_2022',paragraphs([191])).
contract_provenance_page('c118_2022_main_00191','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c118_2022_main_00192','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_118_2022',192,pages([20])).
contract_provenance('c118_2022_main_00192','doc_ocs_118_2022',paragraphs([192])).
contract_provenance_page('c118_2022_main_00192','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c118_2022_main_00193','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_118_2022',193,pages([20])).
contract_provenance('c118_2022_main_00193','doc_ocs_118_2022',paragraphs([193])).
contract_provenance_page('c118_2022_main_00193','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00194','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c118_2022_main_00194','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',194,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_118_2022',194,pages([20])).
contract_provenance('c118_2022_main_00194','doc_ocs_118_2022',paragraphs([194])).
contract_provenance_page('c118_2022_main_00194','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00195','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c118_2022_main_00195','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',195,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_118_2022',195,pages([20])).
contract_provenance('c118_2022_main_00195','doc_ocs_118_2022',paragraphs([195])).
contract_provenance_page('c118_2022_main_00195','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00196','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Riscos Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c118_2022_main_00196','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',196,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Riscos Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_118_2022',196,pages([20])).
contract_provenance('c118_2022_main_00196','doc_ocs_118_2022',paragraphs([196])).
contract_provenance_page('c118_2022_main_00196','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00197','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
clause_of('c118_2022_main_00197','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',197,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
contract_source_location('doc_ocs_118_2022',197,pages([20])).
contract_provenance('c118_2022_main_00197','doc_ocs_118_2022',paragraphs([197])).
contract_provenance_page('c118_2022_main_00197','doc_ocs_118_2022',pages([20])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00198','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c118_2022_main_00198','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',198,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_118_2022',198,pages([21])).
contract_provenance('c118_2022_main_00198','doc_ocs_118_2022',paragraphs([198])).
contract_provenance_page('c118_2022_main_00198','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00199','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c118_2022_main_00199','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',199,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_118_2022',199,pages([21])).
contract_provenance('c118_2022_main_00199','doc_ocs_118_2022',paragraphs([199])).
contract_provenance_page('c118_2022_main_00199','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c118_2022_main_00200','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',200,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_118_2022',200,pages([21])).
contract_provenance('c118_2022_main_00200','doc_ocs_118_2022',paragraphs([200])).
contract_provenance_page('c118_2022_main_00200','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00201','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c118_2022_main_00201','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',201,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_118_2022',201,pages([21])).
contract_provenance('c118_2022_main_00201','doc_ocs_118_2022',paragraphs([201])).
contract_provenance_page('c118_2022_main_00201','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00202','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo.').
clause_of('c118_2022_main_00202','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',202,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo.').
contract_source_location('doc_ocs_118_2022',202,pages([21])).
contract_provenance('c118_2022_main_00202','doc_ocs_118_2022',paragraphs([202])).
contract_provenance_page('c118_2022_main_00202','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00203','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital Assinado de forma FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO digital por DIOGO PEREIRA MORENO PEREIRA LAVRADO:00486757 LAVRADO:00486757765 GOMES:0927844 GOMES:09278449741 765 Dados: 2022.06.24 Dados: 2022.06.24 11:09:30 -03''00'' 10:51:28 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c118_2022_main_00203','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',203,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital Assinado de forma FERNANDO PASSERI por FERNANDO PASSERI DIOGO MORENO digital por DIOGO PEREIRA MORENO PEREIRA LAVRADO:00486757 LAVRADO:00486757765 GOMES:0927844 GOMES:09278449741 765 Dados: 2022.06.24 Dados: 2022.06.24 11:09:30 -03''00'' 10:51:28 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_118_2022',203,pages([21])).
contract_provenance('c118_2022_main_00203','doc_ocs_118_2022',paragraphs([203])).
contract_provenance_page('c118_2022_main_00203','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma Assinado de forma LUISA DE GOIS digital por LUISA DE digital por JEANKARLO RODRIGUES DA AQUINO:9864 GOIS AQUINO:986470836 CUNHA:04739992698 7083687 87 _____________________________________________________________________ ALGAR TELECOM S/A').
clause_of('c118_2022_main_00204','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma Assinado de forma LUISA DE GOIS digital por LUISA DE digital por JEANKARLO RODRIGUES DA AQUINO:9864 GOIS AQUINO:986470836 CUNHA:04739992698 7083687 87 _____________________________________________________________________ ALGAR TELECOM S/A').
contract_source_location('doc_ocs_118_2022',204,pages([21])).
contract_provenance('c118_2022_main_00204','doc_ocs_118_2022',paragraphs([204])).
contract_provenance_page('c118_2022_main_00204','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado Digitalmente Dados: 2022.06.24 2022.06.24 Assinado digitalmente').
clause_of('c118_2022_main_00205','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado Digitalmente Dados: 2022.06.24 2022.06.24 Assinado digitalmente').
contract_source_location('doc_ocs_118_2022',205,pages([21])).
contract_provenance('c118_2022_main_00205','doc_ocs_118_2022',paragraphs([205])).
contract_provenance_page('c118_2022_main_00205','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','11:23:21 -03''00'' 11:25:29 -03''00'' Por Felipe Mello por Leonardo de Barros C. Neves').
clause_of('c118_2022_main_00206','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','11:23:21 -03''00'' 11:25:29 -03''00'' Por Felipe Mello por Leonardo de Barros C. Neves').
contract_source_location('doc_ocs_118_2022',206,pages([21])).
contract_provenance('c118_2022_main_00206','doc_ocs_118_2022',paragraphs([206])).
contract_provenance_page('c118_2022_main_00206','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________ Nome/CPF: Nome/CPF:').
clause_of('c118_2022_main_00207','contrato_ocs_118_2022').
contract_source_unit('doc_ocs_118_2022',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________ Nome/CPF: Nome/CPF:').
contract_source_location('doc_ocs_118_2022',207,pages([21])).
contract_provenance('c118_2022_main_00207','doc_ocs_118_2022',paragraphs([207])).
contract_provenance_page('c118_2022_main_00207','doc_ocs_118_2022',pages([21])).
contract_clause('contrato_ocs_118_2022','c118_2022_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c118_2022_et_00001','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_118_2022',1,'pagina_22').
et_source_location('et_ocs_118_2022',1,pages([22])).
et_specification('et_ocs_118_2022',1,'fixed_switched_telephony_sip_trunk_services','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c118_2022_et_00001','et_ocs_118_2022',paragraphs([1])).
et_provenance_page('c118_2022_et_00001','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00001','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00002','ET 1','1. OBJETO').
clause_of('c118_2022_et_00002','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',2,'1. OBJETO').
et_source_item('et_ocs_118_2022',2,'1').
et_source_location('et_ocs_118_2022',2,pages([22])).
et_specification('et_ocs_118_2022',2,'fixed_switched_telephony_sip_trunk_services','documented_item','1. OBJETO').
et_provenance('c118_2022_et_00002','et_ocs_118_2022',paragraphs([2])).
et_provenance_page('c118_2022_et_00002','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00002','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00003','ET 1.1','1.1. Prestação do Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
clause_of('c118_2022_et_00003','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',3,'1.1. Prestação do Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
et_source_item('et_ocs_118_2022',3,'1.1').
et_source_location('et_ocs_118_2022',3,pages([22])).
et_specification('et_ocs_118_2022',3,'fixed_switched_telephony_sip_trunk_services','documented_item','1.1. Prestação do Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
et_provenance('c118_2022_et_00003','et_ocs_118_2022',paragraphs([3])).
et_provenance_page('c118_2022_et_00003','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00003','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00004','ET 2','2. DETALHAMENTO DO OBJETO').
clause_of('c118_2022_et_00004','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',4,'2. DETALHAMENTO DO OBJETO').
et_source_item('et_ocs_118_2022',4,'2').
et_source_location('et_ocs_118_2022',4,pages([22])).
et_specification('et_ocs_118_2022',4,'fixed_switched_telephony_sip_trunk_services','documented_item','2. DETALHAMENTO DO OBJETO').
et_provenance('c118_2022_et_00004','et_ocs_118_2022',paragraphs([4])).
et_provenance_page('c118_2022_et_00004','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00004','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00005','ET 2.1','2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol).').
clause_of('c118_2022_et_00005','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',5,'2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol).').
et_source_item('et_ocs_118_2022',5,'2.1').
et_source_location('et_ocs_118_2022',5,pages([22])).
et_specification('et_ocs_118_2022',5,'fixed_switched_telephony_sip_trunk_services','documented_item','2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol).').
et_provenance('c118_2022_et_00005','et_ocs_118_2022',paragraphs([5])).
et_provenance_page('c118_2022_et_00005','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00005','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00006','ET 2.2','2.2. A CONTRATADA deverá fornecer serviço de Chamada Franqueada do Serviço Telefônico Fixo Comutado para os números 0800 utilizados atualmente para o BNDES, descritos na tabela abaixo: Número Detalhes 0800-702-6337 Cartão BNDES 0800-702-6307 Ouvidoria do BNDES 0800-887 6000 Serviço de Informações ao Cidadão (SIC) 0800-888-9873 Homologação de novos serviços 0800-702-6025 Homologação de novos serviços').
clause_of('c118_2022_et_00006','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',6,'2.2. A CONTRATADA deverá fornecer serviço de Chamada Franqueada do Serviço Telefônico Fixo Comutado para os números 0800 utilizados atualmente para o BNDES, descritos na tabela abaixo: Número Detalhes 0800-702-6337 Cartão BNDES 0800-702-6307 Ouvidoria do BNDES 0800-887 6000 Serviço de Informações ao Cidadão (SIC) 0800-888-9873 Homologação de novos serviços 0800-702-6025 Homologação de novos serviços').
et_source_item('et_ocs_118_2022',6,'2.2').
et_source_location('et_ocs_118_2022',6,pages([22])).
et_specification('et_ocs_118_2022',6,'fixed_switched_telephony_sip_trunk_services','documented_item','2.2. A CONTRATADA deverá fornecer serviço de Chamada Franqueada do Serviço Telefônico Fixo Comutado para os números 0800 utilizados atualmente para o BNDES, descritos na tabela abaixo: Número Detalhes 0800-702-6337 Cartão BNDES 0800-702-6307 Ouvidoria do BNDES 0800-887 6000 Serviço de Informações ao Cidadão (SIC) 0800-888-9873 Homologação de novos serviços 0800-702-6025 Homologação de novos serviços').
et_provenance('c118_2022_et_00006','et_ocs_118_2022',paragraphs([6])).
et_provenance_page('c118_2022_et_00006','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00006','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00007','ET 2.3','2.3. A CONTRATADA, caso não seja a atual prestadora do serviço 0800 para o BNDES, deverá realizar, sem ônus adicional para o BNDES, a portabilidade numérica dos atuais números 0800.').
clause_of('c118_2022_et_00007','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',7,'2.3. A CONTRATADA, caso não seja a atual prestadora do serviço 0800 para o BNDES, deverá realizar, sem ônus adicional para o BNDES, a portabilidade numérica dos atuais números 0800.').
et_source_item('et_ocs_118_2022',7,'2.3').
et_source_location('et_ocs_118_2022',7,pages([22])).
et_specification('et_ocs_118_2022',7,'fixed_switched_telephony_sip_trunk_services','documented_item','2.3. A CONTRATADA, caso não seja a atual prestadora do serviço 0800 para o BNDES, deverá realizar, sem ônus adicional para o BNDES, a portabilidade numérica dos atuais números 0800.').
et_provenance('c118_2022_et_00007','et_ocs_118_2022',paragraphs([7])).
et_provenance_page('c118_2022_et_00007','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00007','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00008','ET 2.4','2.4. A portabilidade numérica deverá ser realizada em datas e horários definidos pelo BNDES, de forma a reduzir o risco de interrupção dos serviços, podendo ser agendada em dias não úteis e em horários não coincidentes com o expediente do BNDES.').
clause_of('c118_2022_et_00008','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',8,'2.4. A portabilidade numérica deverá ser realizada em datas e horários definidos pelo BNDES, de forma a reduzir o risco de interrupção dos serviços, podendo ser agendada em dias não úteis e em horários não coincidentes com o expediente do BNDES.').
et_source_item('et_ocs_118_2022',8,'2.4').
et_source_location('et_ocs_118_2022',8,pages([22])).
et_specification('et_ocs_118_2022',8,'fixed_switched_telephony_sip_trunk_services','documented_item','2.4. A portabilidade numérica deverá ser realizada em datas e horários definidos pelo BNDES, de forma a reduzir o risco de interrupção dos serviços, podendo ser agendada em dias não úteis e em horários não coincidentes com o expediente do BNDES.').
et_provenance('c118_2022_et_00008','et_ocs_118_2022',paragraphs([8])).
et_provenance_page('c118_2022_et_00008','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00008','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00009','ET 2.5','2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC.').
clause_of('c118_2022_et_00009','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',9,'2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC.').
et_source_item('et_ocs_118_2022',9,'2.5').
et_source_location('et_ocs_118_2022',9,pages([22])).
et_specification('et_ocs_118_2022',9,'fixed_switched_telephony_sip_trunk_services','documented_item','2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC.').
et_provenance('c118_2022_et_00009','et_ocs_118_2022',paragraphs([9])).
et_provenance_page('c118_2022_et_00009','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00009','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00010','ET 2.6','2.6. A comunicação entre o provedor de telefonia em nuvem e a CONTRATADA será feita através do protocolo SIP.').
clause_of('c118_2022_et_00010','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',10,'2.6. A comunicação entre o provedor de telefonia em nuvem e a CONTRATADA será feita através do protocolo SIP.').
et_source_item('et_ocs_118_2022',10,'2.6').
et_source_location('et_ocs_118_2022',10,pages([22])).
et_specification('et_ocs_118_2022',10,'fixed_switched_telephony_sip_trunk_services','documented_item','2.6. A comunicação entre o provedor de telefonia em nuvem e a CONTRATADA será feita através do protocolo SIP.').
et_provenance('c118_2022_et_00010','et_ocs_118_2022',paragraphs([10])).
et_provenance_page('c118_2022_et_00010','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00010','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00011','ET 2.7','2.7. Os troncos SIP deverão suportar o tráfego de dados (modem e fax) compatíveis com os padrões T.30, T.38, V.90 e V.92 e suportar o codec G.711 A-Law.').
clause_of('c118_2022_et_00011','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',11,'2.7. Os troncos SIP deverão suportar o tráfego de dados (modem e fax) compatíveis com os padrões T.30, T.38, V.90 e V.92 e suportar o codec G.711 A-Law.').
et_source_item('et_ocs_118_2022',11,'2.7').
et_source_location('et_ocs_118_2022',11,pages([22])).
et_specification('et_ocs_118_2022',11,'fixed_switched_telephony_sip_trunk_services','documented_item','2.7. Os troncos SIP deverão suportar o tráfego de dados (modem e fax) compatíveis com os padrões T.30, T.38, V.90 e V.92 e suportar o codec G.711 A-Law.').
et_provenance('c118_2022_et_00011','et_ocs_118_2022',paragraphs([11])).
et_provenance_page('c118_2022_et_00011','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00011','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00012','ET 2.8','2.8. O entroncamento SIP deve ser capaz de estabelecer, no mínimo, 120 (cento e vinte) chamadas simultâneas (canais bidirecionais).').
clause_of('c118_2022_et_00012','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',12,'2.8. O entroncamento SIP deve ser capaz de estabelecer, no mínimo, 120 (cento e vinte) chamadas simultâneas (canais bidirecionais).').
et_source_item('et_ocs_118_2022',12,'2.8').
et_source_location('et_ocs_118_2022',12,pages([22])).
et_specification('et_ocs_118_2022',12,'fixed_switched_telephony_sip_trunk_services','documented_item','2.8. O entroncamento SIP deve ser capaz de estabelecer, no mínimo, 120 (cento e vinte) chamadas simultâneas (canais bidirecionais).').
et_provenance('c118_2022_et_00012','et_ocs_118_2022',paragraphs([12])).
et_provenance_page('c118_2022_et_00012','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00012','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00013','ET 2.9','2.9. A CONTRATADA será responsável por fornecer eventual infraestrutura necessária para interconexão entre o STFC e o provedor de telefonia em nuvem como, por exemplo, o elemento SIP de borda (SBC) e/ou quaisquer equipamentos e suas licenças.').
clause_of('c118_2022_et_00013','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',13,'2.9. A CONTRATADA será responsável por fornecer eventual infraestrutura necessária para interconexão entre o STFC e o provedor de telefonia em nuvem como, por exemplo, o elemento SIP de borda (SBC) e/ou quaisquer equipamentos e suas licenças.').
et_source_item('et_ocs_118_2022',13,'2.9').
et_source_location('et_ocs_118_2022',13,pages([22])).
et_specification('et_ocs_118_2022',13,'fixed_switched_telephony_sip_trunk_services','documented_item','2.9. A CONTRATADA será responsável por fornecer eventual infraestrutura necessária para interconexão entre o STFC e o provedor de telefonia em nuvem como, por exemplo, o elemento SIP de borda (SBC) e/ou quaisquer equipamentos e suas licenças.').
et_provenance('c118_2022_et_00013','et_ocs_118_2022',paragraphs([13])).
et_provenance_page('c118_2022_et_00013','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00013','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00014','ET 2.10','2.10. O tráfego de voz entre a CONTRATADA e o provedor de telefonia em nuvem deverá ser criptografado, bem como logicamente independente e isolado do ambiente público da Internet e de quaisquer outras redes de propriedade da CONTRATADA ou com as quais a CONTRATADA esteja conectada.').
clause_of('c118_2022_et_00014','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',14,'2.10. O tráfego de voz entre a CONTRATADA e o provedor de telefonia em nuvem deverá ser criptografado, bem como logicamente independente e isolado do ambiente público da Internet e de quaisquer outras redes de propriedade da CONTRATADA ou com as quais a CONTRATADA esteja conectada.').
et_source_item('et_ocs_118_2022',14,'2.10').
et_source_location('et_ocs_118_2022',14,pages([22])).
et_specification('et_ocs_118_2022',14,'fixed_switched_telephony_sip_trunk_services','documented_item','2.10. O tráfego de voz entre a CONTRATADA e o provedor de telefonia em nuvem deverá ser criptografado, bem como logicamente independente e isolado do ambiente público da Internet e de quaisquer outras redes de propriedade da CONTRATADA ou com as quais a CONTRATADA esteja conectada.').
et_provenance('c118_2022_et_00014','et_ocs_118_2022',paragraphs([14])).
et_provenance_page('c118_2022_et_00014','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_et_00014','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00015','ET 2.11','2.11. A CONTRATADA deverá permitir o entroncamento SIP a partir de mais de uma localidade, simultaneamente.').
clause_of('c118_2022_et_00015','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',15,'2.11. A CONTRATADA deverá permitir o entroncamento SIP a partir de mais de uma localidade, simultaneamente.').
et_source_item('et_ocs_118_2022',15,'2.11').
et_source_location('et_ocs_118_2022',15,pages([23])).
et_specification('et_ocs_118_2022',15,'fixed_switched_telephony_sip_trunk_services','documented_item','2.11. A CONTRATADA deverá permitir o entroncamento SIP a partir de mais de uma localidade, simultaneamente.').
et_provenance('c118_2022_et_00015','et_ocs_118_2022',paragraphs([15])).
et_provenance_page('c118_2022_et_00015','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00015','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00016','ET 2.12','2.12. A CONTRATADA deve restringir o registro e acesso ao entroncamento SIP apenas aos endereços IP informados pelo BNDES.').
clause_of('c118_2022_et_00016','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',16,'2.12. A CONTRATADA deve restringir o registro e acesso ao entroncamento SIP apenas aos endereços IP informados pelo BNDES.').
et_source_item('et_ocs_118_2022',16,'2.12').
et_source_location('et_ocs_118_2022',16,pages([23])).
et_specification('et_ocs_118_2022',16,'fixed_switched_telephony_sip_trunk_services','documented_item','2.12. A CONTRATADA deve restringir o registro e acesso ao entroncamento SIP apenas aos endereços IP informados pelo BNDES.').
et_provenance('c118_2022_et_00016','et_ocs_118_2022',paragraphs([16])).
et_provenance_page('c118_2022_et_00016','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00016','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00017','ET 2.13','2.13. A CONTRATADA deve possibilitar que o entroncamento de cada número 0800 seja realizado de uma localidade/endereço IP diferente.').
clause_of('c118_2022_et_00017','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',17,'2.13. A CONTRATADA deve possibilitar que o entroncamento de cada número 0800 seja realizado de uma localidade/endereço IP diferente.').
et_source_item('et_ocs_118_2022',17,'2.13').
et_source_location('et_ocs_118_2022',17,pages([23])).
et_specification('et_ocs_118_2022',17,'fixed_switched_telephony_sip_trunk_services','documented_item','2.13. A CONTRATADA deve possibilitar que o entroncamento de cada número 0800 seja realizado de uma localidade/endereço IP diferente.').
et_provenance('c118_2022_et_00017','et_ocs_118_2022',paragraphs([17])).
et_provenance_page('c118_2022_et_00017','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00017','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00018','ET 2.14','2.14. O serviço deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
clause_of('c118_2022_et_00018','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',18,'2.14. O serviço deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
et_source_item('et_ocs_118_2022',18,'2.14').
et_source_location('et_ocs_118_2022',18,pages([23])).
et_specification('et_ocs_118_2022',18,'fixed_switched_telephony_sip_trunk_services','documented_item','2.14. O serviço deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
et_provenance('c118_2022_et_00018','et_ocs_118_2022',paragraphs([18])).
et_provenance_page('c118_2022_et_00018','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00018','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00019','ET 2.15','2.15. Caberá à CONTRATADA fornecer número telefônico gratuito e e-mail que deverão estar disponíveis 24 (vinte e quatro) horas por dia durante os 7 (sete) dias da semana, a fim de que seja possível registrar solicitações de configuração, suporte técnico e solicitar esclarecimentos sobre o serviço.').
clause_of('c118_2022_et_00019','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',19,'2.15. Caberá à CONTRATADA fornecer número telefônico gratuito e e-mail que deverão estar disponíveis 24 (vinte e quatro) horas por dia durante os 7 (sete) dias da semana, a fim de que seja possível registrar solicitações de configuração, suporte técnico e solicitar esclarecimentos sobre o serviço.').
et_source_item('et_ocs_118_2022',19,'2.15').
et_source_location('et_ocs_118_2022',19,pages([23])).
et_specification('et_ocs_118_2022',19,'fixed_switched_telephony_sip_trunk_services','documented_item','2.15. Caberá à CONTRATADA fornecer número telefônico gratuito e e-mail que deverão estar disponíveis 24 (vinte e quatro) horas por dia durante os 7 (sete) dias da semana, a fim de que seja possível registrar solicitações de configuração, suporte técnico e solicitar esclarecimentos sobre o serviço.').
et_provenance('c118_2022_et_00019','et_ocs_118_2022',paragraphs([19])).
et_provenance_page('c118_2022_et_00019','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00019','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00020','ET 2.16','2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES.').
clause_of('c118_2022_et_00020','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',20,'2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES.').
et_source_item('et_ocs_118_2022',20,'2.16').
et_source_location('et_ocs_118_2022',20,pages([23])).
et_specification('et_ocs_118_2022',20,'fixed_switched_telephony_sip_trunk_services','documented_item','2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES.').
et_provenance('c118_2022_et_00020','et_ocs_118_2022',paragraphs([20])).
et_provenance_page('c118_2022_et_00020','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00020','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00021','ET 3','3. IMPLANTAÇÃO DO SERVIÇO').
clause_of('c118_2022_et_00021','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',21,'3. IMPLANTAÇÃO DO SERVIÇO').
et_source_item('et_ocs_118_2022',21,'3').
et_source_location('et_ocs_118_2022',21,pages([23])).
et_specification('et_ocs_118_2022',21,'fixed_switched_telephony_sip_trunk_services','documented_item','3. IMPLANTAÇÃO DO SERVIÇO').
et_provenance('c118_2022_et_00021','et_ocs_118_2022',paragraphs([21])).
et_provenance_page('c118_2022_et_00021','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00021','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00022','ET 3.1','3.1. Após a assinatura do Contrato, em até 5 (cinco) dias úteis a contar da assinatura do Contrato, para início da implantação dos serviços, será realizada a Reunião Preliminar, na qual a CONTRATADA deverá: a) Apresentar o(s) profissional(is) que atuará(ão) como preposto(s) da empresa para assuntos relativos à execução contratual, e informar ao BNDES o nome completo e o CPF deste(s) preposto(s); b) Alinhar com o BNDES os serviços adicionais ou suplementares que deverão ser configurados na implantação; c) Alinhar com o BNDES as datas em que deverão ocorrer a portabilidade numérica (se necessário) e eventuais indisponibilidades previstas para o processo de implantação; d) Fornecer o número telefônico e e-mail para abertura de chamados pelo BNDES, bem como os dados de contato e escalation list para resolução de problemas relacionados com a execução da implantação; e e) Obter informações e esclarecimentos que considere necessários à implantação do serviço.').
clause_of('c118_2022_et_00022','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',22,'3.1. Após a assinatura do Contrato, em até 5 (cinco) dias úteis a contar da assinatura do Contrato, para início da implantação dos serviços, será realizada a Reunião Preliminar, na qual a CONTRATADA deverá: a) Apresentar o(s) profissional(is) que atuará(ão) como preposto(s) da empresa para assuntos relativos à execução contratual, e informar ao BNDES o nome completo e o CPF deste(s) preposto(s); b) Alinhar com o BNDES os serviços adicionais ou suplementares que deverão ser configurados na implantação; c) Alinhar com o BNDES as datas em que deverão ocorrer a portabilidade numérica (se necessário) e eventuais indisponibilidades previstas para o processo de implantação; d) Fornecer o número telefônico e e-mail para abertura de chamados pelo BNDES, bem como os dados de contato e escalation list para resolução de problemas relacionados com a execução da implantação; e e) Obter informações e esclarecimentos que considere necessários à implantação do serviço.').
et_source_item('et_ocs_118_2022',22,'3.1').
et_source_location('et_ocs_118_2022',22,pages([23])).
et_specification('et_ocs_118_2022',22,'fixed_switched_telephony_sip_trunk_services','documented_item','3.1. Após a assinatura do Contrato, em até 5 (cinco) dias úteis a contar da assinatura do Contrato, para início da implantação dos serviços, será realizada a Reunião Preliminar, na qual a CONTRATADA deverá: a) Apresentar o(s) profissional(is) que atuará(ão) como preposto(s) da empresa para assuntos relativos à execução contratual, e informar ao BNDES o nome completo e o CPF deste(s) preposto(s); b) Alinhar com o BNDES os serviços adicionais ou suplementares que deverão ser configurados na implantação; c) Alinhar com o BNDES as datas em que deverão ocorrer a portabilidade numérica (se necessário) e eventuais indisponibilidades previstas para o processo de implantação; d) Fornecer o número telefônico e e-mail para abertura de chamados pelo BNDES, bem como os dados de contato e escalation list para resolução de problemas relacionados com a execução da implantação; e e) Obter informações e esclarecimentos que considere necessários à implantação do serviço.').
et_provenance('c118_2022_et_00022','et_ocs_118_2022',paragraphs([22])).
et_provenance_page('c118_2022_et_00022','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00022','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00023','ET 3.2','3.2. A CONTRATADA terá até 20 (vinte) dias corridos a contar da data da assinatura do Contrato para implantar o serviço previsto nestas especificações técnicas.').
clause_of('c118_2022_et_00023','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',23,'3.2. A CONTRATADA terá até 20 (vinte) dias corridos a contar da data da assinatura do Contrato para implantar o serviço previsto nestas especificações técnicas.').
et_source_item('et_ocs_118_2022',23,'3.2').
et_source_location('et_ocs_118_2022',23,pages([23])).
et_specification('et_ocs_118_2022',23,'fixed_switched_telephony_sip_trunk_services','documented_item','3.2. A CONTRATADA terá até 20 (vinte) dias corridos a contar da data da assinatura do Contrato para implantar o serviço previsto nestas especificações técnicas.').
et_provenance('c118_2022_et_00023','et_ocs_118_2022',paragraphs([23])).
et_provenance_page('c118_2022_et_00023','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00023','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00024','ET 3.3','3.3. A implantação somente será considerada concluída após a aprovação do Gestor do Contrato. Ao ser notificado da conclusão da implantação do serviço, o BNDES realizará testes e validações para verificar sua plena funcionalidade e conformidade com as condições previstas nestas Especificações Técnicas.').
clause_of('c118_2022_et_00024','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',24,'3.3. A implantação somente será considerada concluída após a aprovação do Gestor do Contrato. Ao ser notificado da conclusão da implantação do serviço, o BNDES realizará testes e validações para verificar sua plena funcionalidade e conformidade com as condições previstas nestas Especificações Técnicas.').
et_source_item('et_ocs_118_2022',24,'3.3').
et_source_location('et_ocs_118_2022',24,pages([23])).
et_specification('et_ocs_118_2022',24,'fixed_switched_telephony_sip_trunk_services','documented_item','3.3. A implantação somente será considerada concluída após a aprovação do Gestor do Contrato. Ao ser notificado da conclusão da implantação do serviço, o BNDES realizará testes e validações para verificar sua plena funcionalidade e conformidade com as condições previstas nestas Especificações Técnicas.').
et_provenance('c118_2022_et_00024','et_ocs_118_2022',paragraphs([24])).
et_provenance_page('c118_2022_et_00024','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00024','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00025','ET 3.4','3.4. Incorreções na implantação do serviço detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
clause_of('c118_2022_et_00025','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',25,'3.4. Incorreções na implantação do serviço detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
et_source_item('et_ocs_118_2022',25,'3.4').
et_source_location('et_ocs_118_2022',25,pages([23])).
et_specification('et_ocs_118_2022',25,'fixed_switched_telephony_sip_trunk_services','documented_item','3.4. Incorreções na implantação do serviço detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
et_provenance('c118_2022_et_00025','et_ocs_118_2022',paragraphs([25])).
et_provenance_page('c118_2022_et_00025','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00025','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00026','ET 3.5','3.5. A aprovação da implantação, para fins de faturamento do serviço, dar-se-á após o Gestor do Contrato notificar formalmente à CONTRATADA a data de emissão do').
clause_of('c118_2022_et_00026','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',26,'3.5. A aprovação da implantação, para fins de faturamento do serviço, dar-se-á após o Gestor do Contrato notificar formalmente à CONTRATADA a data de emissão do').
et_source_item('et_ocs_118_2022',26,'3.5').
et_source_location('et_ocs_118_2022',26,pages([23])).
et_specification('et_ocs_118_2022',26,'fixed_switched_telephony_sip_trunk_services','documented_item','3.5. A aprovação da implantação, para fins de faturamento do serviço, dar-se-á após o Gestor do Contrato notificar formalmente à CONTRATADA a data de emissão do').
et_provenance('c118_2022_et_00026','et_ocs_118_2022',paragraphs([26])).
et_provenance_page('c118_2022_et_00026','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_et_00026','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00027','ET 3.5','respectivo Termo de Recebimento Definitivo, o que deverá ocorrer no prazo de 10 (dez) dias corridos, a contar do término dos testes e validações previstos.').
clause_of('c118_2022_et_00027','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',27,'respectivo Termo de Recebimento Definitivo, o que deverá ocorrer no prazo de 10 (dez) dias corridos, a contar do término dos testes e validações previstos.').
et_source_item('et_ocs_118_2022',27,'pagina_24').
et_source_location('et_ocs_118_2022',27,pages([24])).
et_specification('et_ocs_118_2022',27,'fixed_switched_telephony_sip_trunk_services','documented_item','respectivo Termo de Recebimento Definitivo, o que deverá ocorrer no prazo de 10 (dez) dias corridos, a contar do término dos testes e validações previstos.').
et_provenance('c118_2022_et_00027','et_ocs_118_2022',paragraphs([27])).
et_provenance_page('c118_2022_et_00027','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00027','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00028','ET 4','4. MIGRAÇÃO DE PROVEDOR').
clause_of('c118_2022_et_00028','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',28,'4. MIGRAÇÃO DE PROVEDOR').
et_source_item('et_ocs_118_2022',28,'4').
et_source_location('et_ocs_118_2022',28,pages([24])).
et_specification('et_ocs_118_2022',28,'fixed_switched_telephony_sip_trunk_services','documented_item','4. MIGRAÇÃO DE PROVEDOR').
et_provenance('c118_2022_et_00028','et_ocs_118_2022',paragraphs([28])).
et_provenance_page('c118_2022_et_00028','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00028','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00029','ET 4.1','4.1. Durante a vigência do Contrato, o BNDES poderá solicitar à CONTRATADA a migração do serviço para outro provedor de telefonia em nuvem ou para seu PABX virtual on premises, respeitando o limite máximo de 3 (três) migrações.').
clause_of('c118_2022_et_00029','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',29,'4.1. Durante a vigência do Contrato, o BNDES poderá solicitar à CONTRATADA a migração do serviço para outro provedor de telefonia em nuvem ou para seu PABX virtual on premises, respeitando o limite máximo de 3 (três) migrações.').
et_source_item('et_ocs_118_2022',29,'4.1').
et_source_location('et_ocs_118_2022',29,pages([24])).
et_specification('et_ocs_118_2022',29,'fixed_switched_telephony_sip_trunk_services','documented_item','4.1. Durante a vigência do Contrato, o BNDES poderá solicitar à CONTRATADA a migração do serviço para outro provedor de telefonia em nuvem ou para seu PABX virtual on premises, respeitando o limite máximo de 3 (três) migrações.').
et_provenance('c118_2022_et_00029','et_ocs_118_2022',paragraphs([29])).
et_provenance_page('c118_2022_et_00029','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00029','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00030','ET 4.2','4.2. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 5.2, para executar a migração sem interrupção do serviço por período superior a 6 (seis) horas e em data acordada com o BNDES.').
clause_of('c118_2022_et_00030','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',30,'4.2. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 5.2, para executar a migração sem interrupção do serviço por período superior a 6 (seis) horas e em data acordada com o BNDES.').
et_source_item('et_ocs_118_2022',30,'4.2').
et_source_location('et_ocs_118_2022',30,pages([24])).
et_specification('et_ocs_118_2022',30,'fixed_switched_telephony_sip_trunk_services','documented_item','4.2. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 5.2, para executar a migração sem interrupção do serviço por período superior a 6 (seis) horas e em data acordada com o BNDES.').
et_provenance('c118_2022_et_00030','et_ocs_118_2022',paragraphs([30])).
et_provenance_page('c118_2022_et_00030','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00030','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00031','ET 4.3','4.3. Após a conclusão da migração, será iniciada a fase de testes pela equipe técnica do BNDES cuja conclusão se dará em até 10 (dez) dias corridos.').
clause_of('c118_2022_et_00031','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',31,'4.3. Após a conclusão da migração, será iniciada a fase de testes pela equipe técnica do BNDES cuja conclusão se dará em até 10 (dez) dias corridos.').
et_source_item('et_ocs_118_2022',31,'4.3').
et_source_location('et_ocs_118_2022',31,pages([24])).
et_specification('et_ocs_118_2022',31,'fixed_switched_telephony_sip_trunk_services','documented_item','4.3. Após a conclusão da migração, será iniciada a fase de testes pela equipe técnica do BNDES cuja conclusão se dará em até 10 (dez) dias corridos.').
et_provenance('c118_2022_et_00031','et_ocs_118_2022',paragraphs([31])).
et_provenance_page('c118_2022_et_00031','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00031','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00032','ET 4.4','4.4. Incorreções na migração detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
clause_of('c118_2022_et_00032','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',32,'4.4. Incorreções na migração detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
et_source_item('et_ocs_118_2022',32,'4.4').
et_source_location('et_ocs_118_2022',32,pages([24])).
et_specification('et_ocs_118_2022',32,'fixed_switched_telephony_sip_trunk_services','documented_item','4.4. Incorreções na migração detectadas pela equipe técnica do BNDES serão encaminhadas à CONTRATADA. As incorreções deverão ser corrigidas em até 5 (cinco) dias corridos contados da referida comunicação à CONTRATADA.').
et_provenance('c118_2022_et_00032','et_ocs_118_2022',paragraphs([32])).
et_provenance_page('c118_2022_et_00032','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00032','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00033','ET 5','5. NÍVEIS DE SERVIÇO (NS)').
clause_of('c118_2022_et_00033','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',33,'5. NÍVEIS DE SERVIÇO (NS)').
et_source_item('et_ocs_118_2022',33,'5').
et_source_location('et_ocs_118_2022',33,pages([24])).
et_specification('et_ocs_118_2022',33,'fixed_switched_telephony_sip_trunk_services','documented_item','5. NÍVEIS DE SERVIÇO (NS)').
et_provenance('c118_2022_et_00033','et_ocs_118_2022',paragraphs([33])).
et_provenance_page('c118_2022_et_00033','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00033','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00034','ET 5.1','5.1. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 5.2 implicará aplicação dos ajustes de pagamento citados no subitem 6.1.').
clause_of('c118_2022_et_00034','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',34,'5.1. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 5.2 implicará aplicação dos ajustes de pagamento citados no subitem 6.1.').
et_source_item('et_ocs_118_2022',34,'5.1').
et_source_location('et_ocs_118_2022',34,pages([24])).
et_specification('et_ocs_118_2022',34,'fixed_switched_telephony_sip_trunk_services','documented_item','5.1. Os Níveis de Serviço ora estabelecidos serão exigidos para a prestação do serviço. A inobservância das metas de Prioridade e Tempo Máximo de Resolução de chamados listadas na tabela do subitem 5.2 implicará aplicação dos ajustes de pagamento citados no subitem 6.1.').
et_provenance('c118_2022_et_00034','et_ocs_118_2022',paragraphs([34])).
et_provenance_page('c118_2022_et_00034','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00034','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00035','ET 5.2','5.2. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Evento gerador Tempo Máximo de Prioridade Resolução Nível 0 Falha com interrupção total Até 2 (duas) horas do serviço corridas Nível 1 Falha com interrupção Até 6 (seis) horas corridas parcial do serviço Nível 2 Necessidade de mudança Até 3 (três) dias úteis nas configurações dos equipamentos não relacionadas à interrupção do serviço Nível 3 Outras necessidades de Até 7 (sete) dias úteis atuação técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e Até 22 (vinte e dois) dias demais levantamentos úteis históricos de informações sobre a prestação do serviço; Aumento da quantidade de canais simultâneos Migração de provedor').
clause_of('c118_2022_et_00035','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',35,'5.2. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Evento gerador Tempo Máximo de Prioridade Resolução Nível 0 Falha com interrupção total Até 2 (duas) horas do serviço corridas Nível 1 Falha com interrupção Até 6 (seis) horas corridas parcial do serviço Nível 2 Necessidade de mudança Até 3 (três) dias úteis nas configurações dos equipamentos não relacionadas à interrupção do serviço Nível 3 Outras necessidades de Até 7 (sete) dias úteis atuação técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e Até 22 (vinte e dois) dias demais levantamentos úteis históricos de informações sobre a prestação do serviço; Aumento da quantidade de canais simultâneos Migração de provedor').
et_source_item('et_ocs_118_2022',35,'5.2').
et_source_location('et_ocs_118_2022',35,pages([24])).
et_specification('et_ocs_118_2022',35,'fixed_switched_telephony_sip_trunk_services','documented_item','5.2. Os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Evento gerador Tempo Máximo de Prioridade Resolução Nível 0 Falha com interrupção total Até 2 (duas) horas do serviço corridas Nível 1 Falha com interrupção Até 6 (seis) horas corridas parcial do serviço Nível 2 Necessidade de mudança Até 3 (três) dias úteis nas configurações dos equipamentos não relacionadas à interrupção do serviço Nível 3 Outras necessidades de Até 7 (sete) dias úteis atuação técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e Até 22 (vinte e dois) dias demais levantamentos úteis históricos de informações sobre a prestação do serviço; Aumento da quantidade de canais simultâneos Migração de provedor').
et_provenance('c118_2022_et_00035','et_ocs_118_2022',paragraphs([35])).
et_provenance_page('c118_2022_et_00035','et_ocs_118_2022',pages([24])).
et_clause_scope('c118_2022_et_00035','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00036','ET 5.2','Outras demandas não classificadas anteriormente').
clause_of('c118_2022_et_00036','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',36,'Outras demandas não classificadas anteriormente').
et_source_item('et_ocs_118_2022',36,'pagina_25').
et_source_location('et_ocs_118_2022',36,pages([25])).
et_specification('et_ocs_118_2022',36,'fixed_switched_telephony_sip_trunk_services','documented_item','Outras demandas não classificadas anteriormente').
et_provenance('c118_2022_et_00036','et_ocs_118_2022',paragraphs([36])).
et_provenance_page('c118_2022_et_00036','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00036','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00037','ET 5.3','5.3. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
clause_of('c118_2022_et_00037','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',37,'5.3. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
et_source_item('et_ocs_118_2022',37,'5.3').
et_source_location('et_ocs_118_2022',37,pages([25])).
et_specification('et_ocs_118_2022',37,'fixed_switched_telephony_sip_trunk_services','documented_item','5.3. O tempo de resolução de um chamado técnico corresponde ao tempo decorrido entre a abertura pelo BNDES e o momento da conclusão do chamado.').
et_provenance('c118_2022_et_00037','et_ocs_118_2022',paragraphs([37])).
et_provenance_page('c118_2022_et_00037','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00037','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00038','ET 5.4','5.4. Os serviços deverão ser prestados de forma ininterrupta, com disponibilidade mensal mínima em 99,40% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
clause_of('c118_2022_et_00038','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',38,'5.4. Os serviços deverão ser prestados de forma ininterrupta, com disponibilidade mensal mínima em 99,40% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
et_source_item('et_ocs_118_2022',38,'5.4').
et_source_location('et_ocs_118_2022',38,pages([25])).
et_specification('et_ocs_118_2022',38,'fixed_switched_telephony_sip_trunk_services','documented_item','5.4. Os serviços deverão ser prestados de forma ininterrupta, com disponibilidade mensal mínima em 99,40% (noventa e nove por cento e quarenta centésimos) do tempo (inclusive indisponibilidades parciais, que deverão ser consideradas para fins desse indicador).').
et_provenance('c118_2022_et_00038','et_ocs_118_2022',paragraphs([38])).
et_provenance_page('c118_2022_et_00038','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00038','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00039','ET 5.5','5.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
clause_of('c118_2022_et_00039','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',39,'5.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_source_item('et_ocs_118_2022',39,'5.5').
et_source_location('et_ocs_118_2022',39,pages([25])).
et_specification('et_ocs_118_2022',39,'fixed_switched_telephony_sip_trunk_services','documented_item','5.5. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 48 (quarenta e oito) horas, bem como os períodos abonados pelo BNDES em razão da ocorrência de interrupções ou degradações nos equipamentos, recursos ou funcionalidades da solução oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_provenance('c118_2022_et_00039','et_ocs_118_2022',paragraphs([39])).
et_provenance_page('c118_2022_et_00039','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00039','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00040','ET 5.6','5.6. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais do BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) Eventual interrupção programada, quando necessário ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
clause_of('c118_2022_et_00040','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',40,'5.6. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais do BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) Eventual interrupção programada, quando necessário ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
et_source_item('et_ocs_118_2022',40,'5.6').
et_source_location('et_ocs_118_2022',40,pages([25])).
et_specification('et_ocs_118_2022',40,'fixed_switched_telephony_sip_trunk_services','documented_item','5.6. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais do BNDES; c) Falha de qualquer equipamento da CONTRATADA que não possa ser corrigida devido a algum tipo de inacessibilidade física ou lógica causada pelo BNDES; e d) Eventual interrupção programada, quando necessário ao aprimoramento e à implantação de adequações do serviço, desde que previamente acordada entre a CONTRATADA e o BNDES.').
et_provenance('c118_2022_et_00040','et_ocs_118_2022',paragraphs([40])).
et_provenance_page('c118_2022_et_00040','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00040','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00041','ET 5.7','5.7. A contagem dos prazos especificados no subitem 5.2 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
clause_of('c118_2022_et_00041','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',41,'5.7. A contagem dos prazos especificados no subitem 5.2 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
et_source_item('et_ocs_118_2022',41,'5.7').
et_source_location('et_ocs_118_2022',41,pages([25])).
et_specification('et_ocs_118_2022',41,'fixed_switched_telephony_sip_trunk_services','documented_item','5.7. A contagem dos prazos especificados no subitem 5.2 poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA em até 1 (uma) hora corrida, para os prazos em horas, ou 1 (um) dia corrido, para os prazos em dias, após a ocorrência do evento (abertura do chamado, etc.). O BNDES também poderá alterar o nível de severidade do chamado ou suspender a contagem dos prazos nos casos em que entender que o serviço não se encontra degradado e prejudicando as atividades do BNDES.').
et_provenance('c118_2022_et_00041','et_ocs_118_2022',paragraphs([41])).
et_provenance_page('c118_2022_et_00041','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00041','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00042','ET 5.8','5.8. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, e obtiver a confirmação e autorização para encerramento do chamado.').
clause_of('c118_2022_et_00042','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',42,'5.8. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, e obtiver a confirmação e autorização para encerramento do chamado.').
et_source_item('et_ocs_118_2022',42,'5.8').
et_source_location('et_ocs_118_2022',42,pages([25])).
et_specification('et_ocs_118_2022',42,'fixed_switched_telephony_sip_trunk_services','documented_item','5.8. A conclusão de um chamado – fim da contagem do tempo de resolução – se dará quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, e obtiver a confirmação e autorização para encerramento do chamado.').
et_provenance('c118_2022_et_00042','et_ocs_118_2022',paragraphs([42])).
et_provenance_page('c118_2022_et_00042','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00042','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00043','ET 5.9','5.9. Os prazos máximos estipulados no item 5.2 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
clause_of('c118_2022_et_00043','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',43,'5.9. Os prazos máximos estipulados no item 5.2 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
et_source_item('et_ocs_118_2022',43,'5.9').
et_source_location('et_ocs_118_2022',43,pages([25])).
et_specification('et_ocs_118_2022',43,'fixed_switched_telephony_sip_trunk_services','documented_item','5.9. Os prazos máximos estipulados no item 5.2 poderão excepcionalmente ser estendidos pelo Gestor do Contrato mediante justificativa expressa, caso julgue necessário.').
et_provenance('c118_2022_et_00043','et_ocs_118_2022',paragraphs([43])).
et_provenance_page('c118_2022_et_00043','et_ocs_118_2022',pages([25])).
et_clause_scope('c118_2022_et_00043','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00044','ET 5.10','5.10. Se solicitado pelo BNDES, a CONTRATADA deverá executar configurações como: Reencaminhamento de Chamadas, Restrição de Área de Origem, Restrição por Tipo de Terminal, Limite de Chamadas e Mensagens Personalizadas, no prazo de 3 (três) dias úteis (chamados com Prioridade Nível 2, conforme a tabela do subitem 5.2).').
clause_of('c118_2022_et_00044','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',44,'5.10. Se solicitado pelo BNDES, a CONTRATADA deverá executar configurações como: Reencaminhamento de Chamadas, Restrição de Área de Origem, Restrição por Tipo de Terminal, Limite de Chamadas e Mensagens Personalizadas, no prazo de 3 (três) dias úteis (chamados com Prioridade Nível 2, conforme a tabela do subitem 5.2).').
et_source_item('et_ocs_118_2022',44,'5.10').
et_source_location('et_ocs_118_2022',44,pages([26])).
et_specification('et_ocs_118_2022',44,'fixed_switched_telephony_sip_trunk_services','documented_item','5.10. Se solicitado pelo BNDES, a CONTRATADA deverá executar configurações como: Reencaminhamento de Chamadas, Restrição de Área de Origem, Restrição por Tipo de Terminal, Limite de Chamadas e Mensagens Personalizadas, no prazo de 3 (três) dias úteis (chamados com Prioridade Nível 2, conforme a tabela do subitem 5.2).').
et_provenance('c118_2022_et_00044','et_ocs_118_2022',paragraphs([44])).
et_provenance_page('c118_2022_et_00044','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00044','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00045','ET 5.11','5.11. Sempre que solicitado, a CONTRATADA deverá apresentar ao BNDES o relatório de falhas com, no mínimo, as seguintes informações: horário de abertura do chamado, horário da solução do problema, descrição da ocorrência, causas e procedimentos adotados para a solução, no prazo de 22 dias úteis após a solicitação (chamados com Prioridade Nível 4, conforme a tabela do subitem 5.2).').
clause_of('c118_2022_et_00045','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',45,'5.11. Sempre que solicitado, a CONTRATADA deverá apresentar ao BNDES o relatório de falhas com, no mínimo, as seguintes informações: horário de abertura do chamado, horário da solução do problema, descrição da ocorrência, causas e procedimentos adotados para a solução, no prazo de 22 dias úteis após a solicitação (chamados com Prioridade Nível 4, conforme a tabela do subitem 5.2).').
et_source_item('et_ocs_118_2022',45,'5.11').
et_source_location('et_ocs_118_2022',45,pages([26])).
et_specification('et_ocs_118_2022',45,'fixed_switched_telephony_sip_trunk_services','documented_item','5.11. Sempre que solicitado, a CONTRATADA deverá apresentar ao BNDES o relatório de falhas com, no mínimo, as seguintes informações: horário de abertura do chamado, horário da solução do problema, descrição da ocorrência, causas e procedimentos adotados para a solução, no prazo de 22 dias úteis após a solicitação (chamados com Prioridade Nível 4, conforme a tabela do subitem 5.2).').
et_provenance('c118_2022_et_00045','et_ocs_118_2022',paragraphs([45])).
et_provenance_page('c118_2022_et_00045','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00045','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00046','ET 5.12','5.12. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
clause_of('c118_2022_et_00046','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',46,'5.12. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
et_source_item('et_ocs_118_2022',46,'5.12').
et_source_location('et_ocs_118_2022',46,pages([26])).
et_specification('et_ocs_118_2022',46,'fixed_switched_telephony_sip_trunk_services','documented_item','5.12. Sempre que solicitado a CONTRATADA deverá fornecer ao BNDES relatório contendo informações sobre sua infraestrutura de rede, tais como latência, jitter e perda de pacotes, que será considerado um chamado de prioridade 3.').
et_provenance('c118_2022_et_00046','et_ocs_118_2022',paragraphs([46])).
et_provenance_page('c118_2022_et_00046','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00046','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00047','ET 5.13','5.13. Durante toda a vigência do Contrato, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções no serviço, chamados abertos e outras ocorrências a fim de justificar a não consideração de qualquer violação de Nível de Serviço perante o BNDES.').
clause_of('c118_2022_et_00047','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',47,'5.13. Durante toda a vigência do Contrato, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções no serviço, chamados abertos e outras ocorrências a fim de justificar a não consideração de qualquer violação de Nível de Serviço perante o BNDES.').
et_source_item('et_ocs_118_2022',47,'5.13').
et_source_location('et_ocs_118_2022',47,pages([26])).
et_specification('et_ocs_118_2022',47,'fixed_switched_telephony_sip_trunk_services','documented_item','5.13. Durante toda a vigência do Contrato, a CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções no serviço, chamados abertos e outras ocorrências a fim de justificar a não consideração de qualquer violação de Nível de Serviço perante o BNDES.').
et_provenance('c118_2022_et_00047','et_ocs_118_2022',paragraphs([47])).
et_provenance_page('c118_2022_et_00047','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00047','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00048','ET 5.14','5.14. Violações nos Níveis de Serviço identificadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas em faturas subsequentes.').
clause_of('c118_2022_et_00048','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',48,'5.14. Violações nos Níveis de Serviço identificadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas em faturas subsequentes.').
et_source_item('et_ocs_118_2022',48,'5.14').
et_source_location('et_ocs_118_2022',48,pages([26])).
et_specification('et_ocs_118_2022',48,'fixed_switched_telephony_sip_trunk_services','documented_item','5.14. Violações nos Níveis de Serviço identificadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas em faturas subsequentes.').
et_provenance('c118_2022_et_00048','et_ocs_118_2022',paragraphs([48])).
et_provenance_page('c118_2022_et_00048','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00048','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00049','ET 6','6. AJUSTES DE PAGAMENTO').
clause_of('c118_2022_et_00049','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',49,'6. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_118_2022',49,'6').
et_source_location('et_ocs_118_2022',49,pages([26])).
et_specification('et_ocs_118_2022',49,'fixed_switched_telephony_sip_trunk_services','documented_item','6. AJUSTES DE PAGAMENTO').
et_provenance('c118_2022_et_00049','et_ocs_118_2022',paragraphs([49])).
et_provenance_page('c118_2022_et_00049','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00049','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00050','ET 6.1','6.1. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados de manutenção do serviço citados no subitem 5.2, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 10,00% (dez por cento) Nível 1 5,00% (cinco por cento) Nível 2 5,00% (cinco por cento) Nível 3 3,00% (três por cento) Nível 4 3,00% (três por cento)').
clause_of('c118_2022_et_00050','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',50,'6.1. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados de manutenção do serviço citados no subitem 5.2, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 10,00% (dez por cento) Nível 1 5,00% (cinco por cento) Nível 2 5,00% (cinco por cento) Nível 3 3,00% (três por cento) Nível 4 3,00% (três por cento)').
et_source_item('et_ocs_118_2022',50,'6.1').
et_source_location('et_ocs_118_2022',50,pages([26])).
et_specification('et_ocs_118_2022',50,'fixed_switched_telephony_sip_trunk_services','documented_item','6.1. Na hipótese de a CONTRATADA deixar de garantir os Tempos de Resolução previstos para os chamados de manutenção do serviço citados no subitem 5.2, por problemas alheios ao BNDES, esta ficará sujeita à aplicação dos seguintes descontos, por chamado que violou os níveis de serviço, calculados sobre o valor total da fatura mensal: Prioridade Percentual de Desconto Nível 0 10,00% (dez por cento) Nível 1 5,00% (cinco por cento) Nível 2 5,00% (cinco por cento) Nível 3 3,00% (três por cento) Nível 4 3,00% (três por cento)').
et_provenance('c118_2022_et_00050','et_ocs_118_2022',paragraphs([50])).
et_provenance_page('c118_2022_et_00050','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00050','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00051','ET 6.2','6.2. Além do desconto previsto no item 6.1, caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Nível 0 e 1 permaneçam sem solução; e a cada dia útil excedente em que chamados do Nível 2 ao Nível 4 permaneçam sem solução.').
clause_of('c118_2022_et_00051','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',51,'6.2. Além do desconto previsto no item 6.1, caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Nível 0 e 1 permaneçam sem solução; e a cada dia útil excedente em que chamados do Nível 2 ao Nível 4 permaneçam sem solução.').
et_source_item('et_ocs_118_2022',51,'6.2').
et_source_location('et_ocs_118_2022',51,pages([26])).
et_specification('et_ocs_118_2022',51,'fixed_switched_telephony_sip_trunk_services','documented_item','6.2. Além do desconto previsto no item 6.1, caso o chamado permaneça não solucionado, será acrescido 1% (um por cento) de desconto sobre o valor total da fatura mensal, por unidade de tempo do respectivo chamado, ou seja, a cada hora excedente em que os chamados de Nível 0 e 1 permaneçam sem solução; e a cada dia útil excedente em que chamados do Nível 2 ao Nível 4 permaneçam sem solução.').
et_provenance('c118_2022_et_00051','et_ocs_118_2022',paragraphs([51])).
et_provenance_page('c118_2022_et_00051','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00051','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00052','ET 6.3','6.3. Em caso de não atingimento do indicador de disponibilidade mensal previsto no item 5.4, o percentual de desconto será equivalente a um chamado de prioridade nível 1.').
clause_of('c118_2022_et_00052','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',52,'6.3. Em caso de não atingimento do indicador de disponibilidade mensal previsto no item 5.4, o percentual de desconto será equivalente a um chamado de prioridade nível 1.').
et_source_item('et_ocs_118_2022',52,'6.3').
et_source_location('et_ocs_118_2022',52,pages([26])).
et_specification('et_ocs_118_2022',52,'fixed_switched_telephony_sip_trunk_services','documented_item','6.3. Em caso de não atingimento do indicador de disponibilidade mensal previsto no item 5.4, o percentual de desconto será equivalente a um chamado de prioridade nível 1.').
et_provenance('c118_2022_et_00052','et_ocs_118_2022',paragraphs([52])).
et_provenance_page('c118_2022_et_00052','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00052','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00053','ET 6.4','6.4. Caso o somatório dos percentuais de desconto ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas nas alíneas (a), (c) e (d) do subitem 11.1.').
clause_of('c118_2022_et_00053','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',53,'6.4. Caso o somatório dos percentuais de desconto ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas nas alíneas (a), (c) e (d) do subitem 11.1.').
et_source_item('et_ocs_118_2022',53,'6.4').
et_source_location('et_ocs_118_2022',53,pages([26])).
et_specification('et_ocs_118_2022',53,'fixed_switched_telephony_sip_trunk_services','documented_item','6.4. Caso o somatório dos percentuais de desconto ultrapasse 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes, a CONTRATADA estará sujeita, além dos ajustes de pagamentos, às penalidades previstas nas alíneas (a), (c) e (d) do subitem 11.1.').
et_provenance('c118_2022_et_00053','et_ocs_118_2022',paragraphs([53])).
et_provenance_page('c118_2022_et_00053','et_ocs_118_2022',pages([26])).
et_clause_scope('c118_2022_et_00053','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00054','ET 6.5','6.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c118_2022_et_00054','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',54,'6.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_118_2022',54,'6.5').
et_source_location('et_ocs_118_2022',54,pages([27])).
et_specification('et_ocs_118_2022',54,'fixed_switched_telephony_sip_trunk_services','documented_item','6.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c118_2022_et_00054','et_ocs_118_2022',paragraphs([54])).
et_provenance_page('c118_2022_et_00054','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00054','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00055','ET 7','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c118_2022_et_00055','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',55,'7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_118_2022',55,'7').
et_source_location('et_ocs_118_2022',55,pages([27])).
et_specification('et_ocs_118_2022',55,'fixed_switched_telephony_sip_trunk_services','documented_item','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c118_2022_et_00055','et_ocs_118_2022',paragraphs([55])).
et_provenance_page('c118_2022_et_00055','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00055','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00056','ET 7.1','7.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES.').
clause_of('c118_2022_et_00056','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',56,'7.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES.').
et_source_item('et_ocs_118_2022',56,'7.1').
et_source_location('et_ocs_118_2022',56,pages([27])).
et_specification('et_ocs_118_2022',56,'fixed_switched_telephony_sip_trunk_services','documented_item','7.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES.').
et_provenance('c118_2022_et_00056','et_ocs_118_2022',paragraphs([56])).
et_provenance_page('c118_2022_et_00056','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00056','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00057','ET 7.2','7.2. Manter, durante toda a vigência do Contrato, a escalation list atualizada.').
clause_of('c118_2022_et_00057','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',57,'7.2. Manter, durante toda a vigência do Contrato, a escalation list atualizada.').
et_source_item('et_ocs_118_2022',57,'7.2').
et_source_location('et_ocs_118_2022',57,pages([27])).
et_specification('et_ocs_118_2022',57,'fixed_switched_telephony_sip_trunk_services','documented_item','7.2. Manter, durante toda a vigência do Contrato, a escalation list atualizada.').
et_provenance('c118_2022_et_00057','et_ocs_118_2022',paragraphs([57])).
et_provenance_page('c118_2022_et_00057','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00057','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00058','ET 7.3','7.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá atender às reuniões solicitadas pelo Gestor do Contrato para tratar assuntos correlatos à prestação do serviço.').
clause_of('c118_2022_et_00058','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',58,'7.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá atender às reuniões solicitadas pelo Gestor do Contrato para tratar assuntos correlatos à prestação do serviço.').
et_source_item('et_ocs_118_2022',58,'7.3').
et_source_location('et_ocs_118_2022',58,pages([27])).
et_specification('et_ocs_118_2022',58,'fixed_switched_telephony_sip_trunk_services','documented_item','7.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá atender às reuniões solicitadas pelo Gestor do Contrato para tratar assuntos correlatos à prestação do serviço.').
et_provenance('c118_2022_et_00058','et_ocs_118_2022',paragraphs([58])).
et_provenance_page('c118_2022_et_00058','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00058','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00059','ET 7.4','7.4. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente com potencial de afetar o serviço prestado, ou ainda, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c118_2022_et_00059','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',59,'7.4. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente com potencial de afetar o serviço prestado, ou ainda, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_118_2022',59,'7.4').
et_source_location('et_ocs_118_2022',59,pages([27])).
et_specification('et_ocs_118_2022',59,'fixed_switched_telephony_sip_trunk_services','documented_item','7.4. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente com potencial de afetar o serviço prestado, ou ainda, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_provenance('c118_2022_et_00059','et_ocs_118_2022',paragraphs([59])).
et_provenance_page('c118_2022_et_00059','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00059','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00060','ET 7.5','7.5. Disponibilizar na Internet, site onde possa ser feito download de todas as contas telefônicas e detalhamentos dos serviços prestados, de todo o período de prestação do serviço. As contas telefônicas devem ser disponibilizadas no formato FEBRABAN, versão 3.').
clause_of('c118_2022_et_00060','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',60,'7.5. Disponibilizar na Internet, site onde possa ser feito download de todas as contas telefônicas e detalhamentos dos serviços prestados, de todo o período de prestação do serviço. As contas telefônicas devem ser disponibilizadas no formato FEBRABAN, versão 3.').
et_source_item('et_ocs_118_2022',60,'7.5').
et_source_location('et_ocs_118_2022',60,pages([27])).
et_specification('et_ocs_118_2022',60,'fixed_switched_telephony_sip_trunk_services','documented_item','7.5. Disponibilizar na Internet, site onde possa ser feito download de todas as contas telefônicas e detalhamentos dos serviços prestados, de todo o período de prestação do serviço. As contas telefônicas devem ser disponibilizadas no formato FEBRABAN, versão 3.').
et_provenance('c118_2022_et_00060','et_ocs_118_2022',paragraphs([60])).
et_provenance_page('c118_2022_et_00060','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00060','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00061','ET 7.6','7.6. Prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
clause_of('c118_2022_et_00061','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',61,'7.6. Prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
et_source_item('et_ocs_118_2022',61,'7.6').
et_source_location('et_ocs_118_2022',61,pages([27])).
et_specification('et_ocs_118_2022',61,'fixed_switched_telephony_sip_trunk_services','documented_item','7.6. Prover relatório de disponibilidade, contabilizando e discriminando os períodos de interrupção total e/ou parcial dos serviços.').
et_provenance('c118_2022_et_00061','et_ocs_118_2022',paragraphs([61])).
et_provenance_page('c118_2022_et_00061','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00061','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00062','ET 7.7','7.7. Impedir o favorecimento ou a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato.').
clause_of('c118_2022_et_00062','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',62,'7.7. Impedir o favorecimento ou a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato.').
et_source_item('et_ocs_118_2022',62,'7.7').
et_source_location('et_ocs_118_2022',62,pages([27])).
et_specification('et_ocs_118_2022',62,'fixed_switched_telephony_sip_trunk_services','documented_item','7.7. Impedir o favorecimento ou a participação, direta ou indireta, de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do Contrato.').
et_provenance('c118_2022_et_00062','et_ocs_118_2022',paragraphs([62])).
et_provenance_page('c118_2022_et_00062','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00062','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00063','ET 7.8','7.8. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c118_2022_et_00063','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',63,'7.8. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_item('et_ocs_118_2022',63,'7.8').
et_source_location('et_ocs_118_2022',63,pages([27])).
et_specification('et_ocs_118_2022',63,'fixed_switched_telephony_sip_trunk_services','documented_item','7.8. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_provenance('c118_2022_et_00063','et_ocs_118_2022',paragraphs([63])).
et_provenance_page('c118_2022_et_00063','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00063','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00064','ET 7.9','7.9. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
clause_of('c118_2022_et_00064','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',64,'7.9. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_source_item('et_ocs_118_2022',64,'7.9').
et_source_location('et_ocs_118_2022',64,pages([27])).
et_specification('et_ocs_118_2022',64,'fixed_switched_telephony_sip_trunk_services','documented_item','7.9. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços.').
et_provenance('c118_2022_et_00064','et_ocs_118_2022',paragraphs([64])).
et_provenance_page('c118_2022_et_00064','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00064','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00065','ET 7.10','7.10. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz.').
clause_of('c118_2022_et_00065','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',65,'7.10. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz.').
et_source_item('et_ocs_118_2022',65,'7.10').
et_source_location('et_ocs_118_2022',65,pages([27])).
et_specification('et_ocs_118_2022',65,'fixed_switched_telephony_sip_trunk_services','documented_item','7.10. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz.').
et_provenance('c118_2022_et_00065','et_ocs_118_2022',paragraphs([65])).
et_provenance_page('c118_2022_et_00065','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00065','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00066','ET 7.11','7.11. Manter sigilo relativo ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
clause_of('c118_2022_et_00066','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',66,'7.11. Manter sigilo relativo ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
et_source_item('et_ocs_118_2022',66,'7.11').
et_source_location('et_ocs_118_2022',66,pages([27])).
et_specification('et_ocs_118_2022',66,'fixed_switched_telephony_sip_trunk_services','documented_item','7.11. Manter sigilo relativo ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
et_provenance('c118_2022_et_00066','et_ocs_118_2022',paragraphs([66])).
et_provenance_page('c118_2022_et_00066','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00066','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00067','ET 7.12','7.12. Indicar seus dados de endereço, telefone e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
clause_of('c118_2022_et_00067','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',67,'7.12. Indicar seus dados de endereço, telefone e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
et_source_item('et_ocs_118_2022',67,'7.12').
et_source_location('et_ocs_118_2022',67,pages([27])).
et_specification('et_ocs_118_2022',67,'fixed_switched_telephony_sip_trunk_services','documented_item','7.12. Indicar seus dados de endereço, telefone e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
et_provenance('c118_2022_et_00067','et_ocs_118_2022',paragraphs([67])).
et_provenance_page('c118_2022_et_00067','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00067','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00068','ET 8','8. PROPOSTA').
clause_of('c118_2022_et_00068','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',68,'8. PROPOSTA').
et_source_item('et_ocs_118_2022',68,'8').
et_source_location('et_ocs_118_2022',68,pages([27])).
et_specification('et_ocs_118_2022',68,'fixed_switched_telephony_sip_trunk_services','documented_item','8. PROPOSTA').
et_provenance('c118_2022_et_00068','et_ocs_118_2022',paragraphs([68])).
et_provenance_page('c118_2022_et_00068','et_ocs_118_2022',pages([27])).
et_clause_scope('c118_2022_et_00068','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00069','ET 8.1','8.1. O Licitante deverá cotar em valores unitários e globais, na forma das Planilhas de Formação de Preços disponíveis no Anexo I a estas especificações, todos os componentes necessários para atender às exigências do edital e seus anexos.').
clause_of('c118_2022_et_00069','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',69,'8.1. O Licitante deverá cotar em valores unitários e globais, na forma das Planilhas de Formação de Preços disponíveis no Anexo I a estas especificações, todos os componentes necessários para atender às exigências do edital e seus anexos.').
et_source_item('et_ocs_118_2022',69,'8.1').
et_source_location('et_ocs_118_2022',69,pages([28])).
et_specification('et_ocs_118_2022',69,'fixed_switched_telephony_sip_trunk_services','documented_item','8.1. O Licitante deverá cotar em valores unitários e globais, na forma das Planilhas de Formação de Preços disponíveis no Anexo I a estas especificações, todos os componentes necessários para atender às exigências do edital e seus anexos.').
et_provenance('c118_2022_et_00069','et_ocs_118_2022',paragraphs([69])).
et_provenance_page('c118_2022_et_00069','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00069','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00070','ET 8.2','8.2. A Proposta deverá conter obrigatoriamente os seguintes itens abaixo relacionados: a) Descrição do objeto; b) Identificação do Licitante: nome, endereço completo, CEP e CNPJ; c) Identificação do responsável, com seu CPF; d) Data e assinatura do responsável; e) Prazo de validade da proposta; f) Planilhas com as cotações; g) Documento de outorga da Agência Nacional de Telecomunicações – ANATEL (Contrato de Concessão ou Termo de Autorização) relativo à prestação dos serviços.').
clause_of('c118_2022_et_00070','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',70,'8.2. A Proposta deverá conter obrigatoriamente os seguintes itens abaixo relacionados: a) Descrição do objeto; b) Identificação do Licitante: nome, endereço completo, CEP e CNPJ; c) Identificação do responsável, com seu CPF; d) Data e assinatura do responsável; e) Prazo de validade da proposta; f) Planilhas com as cotações; g) Documento de outorga da Agência Nacional de Telecomunicações – ANATEL (Contrato de Concessão ou Termo de Autorização) relativo à prestação dos serviços.').
et_source_item('et_ocs_118_2022',70,'8.2').
et_source_location('et_ocs_118_2022',70,pages([28])).
et_specification('et_ocs_118_2022',70,'fixed_switched_telephony_sip_trunk_services','documented_item','8.2. A Proposta deverá conter obrigatoriamente os seguintes itens abaixo relacionados: a) Descrição do objeto; b) Identificação do Licitante: nome, endereço completo, CEP e CNPJ; c) Identificação do responsável, com seu CPF; d) Data e assinatura do responsável; e) Prazo de validade da proposta; f) Planilhas com as cotações; g) Documento de outorga da Agência Nacional de Telecomunicações – ANATEL (Contrato de Concessão ou Termo de Autorização) relativo à prestação dos serviços.').
et_provenance('c118_2022_et_00070','et_ocs_118_2022',paragraphs([70])).
et_provenance_page('c118_2022_et_00070','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00070','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00071','ET 8.3','8.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no Anexo I a estas especificações, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pelo Licitante.').
clause_of('c118_2022_et_00071','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',71,'8.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no Anexo I a estas especificações, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pelo Licitante.').
et_source_item('et_ocs_118_2022',71,'8.3').
et_source_location('et_ocs_118_2022',71,pages([28])).
et_specification('et_ocs_118_2022',71,'fixed_switched_telephony_sip_trunk_services','documented_item','8.3. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no Anexo I a estas especificações, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pelo Licitante.').
et_provenance('c118_2022_et_00071','et_ocs_118_2022',paragraphs([71])).
et_provenance_page('c118_2022_et_00071','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00071','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00072','ET 8.4','8.4. As descrições constantes no Anexo I estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c118_2022_et_00072','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',72,'8.4. As descrições constantes no Anexo I estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_118_2022',72,'8.4').
et_source_location('et_ocs_118_2022',72,pages([28])).
et_specification('et_ocs_118_2022',72,'fixed_switched_telephony_sip_trunk_services','documented_item','8.4. As descrições constantes no Anexo I estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c118_2022_et_00072','et_ocs_118_2022',paragraphs([72])).
et_provenance_page('c118_2022_et_00072','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00072','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00073','ET 8.5','8.5. Apesar dos quantitativos terem sido estimados individualmente para cada tipo de serviço, estes quantitativos não representam o teto máximo passível de ser consumido para aquele serviço. Dada a impossibilidade de prever as demandas futuras com esta precisão, caso um dado serviço atinja a quantidade estimada, ele ainda poderá ser demandado, desde que, durante toda a vigência, não seja ultrapassado o valor global do contrato em reais.').
clause_of('c118_2022_et_00073','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',73,'8.5. Apesar dos quantitativos terem sido estimados individualmente para cada tipo de serviço, estes quantitativos não representam o teto máximo passível de ser consumido para aquele serviço. Dada a impossibilidade de prever as demandas futuras com esta precisão, caso um dado serviço atinja a quantidade estimada, ele ainda poderá ser demandado, desde que, durante toda a vigência, não seja ultrapassado o valor global do contrato em reais.').
et_source_item('et_ocs_118_2022',73,'8.5').
et_source_location('et_ocs_118_2022',73,pages([28])).
et_specification('et_ocs_118_2022',73,'fixed_switched_telephony_sip_trunk_services','documented_item','8.5. Apesar dos quantitativos terem sido estimados individualmente para cada tipo de serviço, estes quantitativos não representam o teto máximo passível de ser consumido para aquele serviço. Dada a impossibilidade de prever as demandas futuras com esta precisão, caso um dado serviço atinja a quantidade estimada, ele ainda poderá ser demandado, desde que, durante toda a vigência, não seja ultrapassado o valor global do contrato em reais.').
et_provenance('c118_2022_et_00073','et_ocs_118_2022',paragraphs([73])).
et_provenance_page('c118_2022_et_00073','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00073','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00074','ET 9','9. CADÊNCIA DE TARIFAÇÃO').
clause_of('c118_2022_et_00074','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',74,'9. CADÊNCIA DE TARIFAÇÃO').
et_source_item('et_ocs_118_2022',74,'9').
et_source_location('et_ocs_118_2022',74,pages([28])).
et_specification('et_ocs_118_2022',74,'fixed_switched_telephony_sip_trunk_services','documented_item','9. CADÊNCIA DE TARIFAÇÃO').
et_provenance('c118_2022_et_00074','et_ocs_118_2022',paragraphs([74])).
et_provenance_page('c118_2022_et_00074','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00074','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00075','ET 9.1','9.1. A CONTRATADA deverá adotar o seguinte critério de cobrança e cadência de tarifação:').
clause_of('c118_2022_et_00075','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',75,'9.1. A CONTRATADA deverá adotar o seguinte critério de cobrança e cadência de tarifação:').
et_source_item('et_ocs_118_2022',75,'9.1').
et_source_location('et_ocs_118_2022',75,pages([28])).
et_specification('et_ocs_118_2022',75,'fixed_switched_telephony_sip_trunk_services','documented_item','9.1. A CONTRATADA deverá adotar o seguinte critério de cobrança e cadência de tarifação:').
et_provenance('c118_2022_et_00075','et_ocs_118_2022',paragraphs([75])).
et_provenance_page('c118_2022_et_00075','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00075','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00076','ET 9.2','9.2. Somente poderão ser faturadas as chamadas com duração superior a 3 (três) segundos.').
clause_of('c118_2022_et_00076','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',76,'9.2. Somente poderão ser faturadas as chamadas com duração superior a 3 (três) segundos.').
et_source_item('et_ocs_118_2022',76,'9.2').
et_source_location('et_ocs_118_2022',76,pages([28])).
et_specification('et_ocs_118_2022',76,'fixed_switched_telephony_sip_trunk_services','documented_item','9.2. Somente poderão ser faturadas as chamadas com duração superior a 3 (três) segundos.').
et_provenance('c118_2022_et_00076','et_ocs_118_2022',paragraphs([76])).
et_provenance_page('c118_2022_et_00076','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00076','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00077','ET 9.3','9.3. Para cada chamada, será cobrado um mínimo de 60 (sessenta) segundos, a partir disso, a cobrança será feita em frações de 1 décimo de minuto (cadência 3/60/6). Também será aceita cadência com cobrança mínima inferior, como por exemplo, 30 (trinta) segundos (cadência 3/30/6).').
clause_of('c118_2022_et_00077','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',77,'9.3. Para cada chamada, será cobrado um mínimo de 60 (sessenta) segundos, a partir disso, a cobrança será feita em frações de 1 décimo de minuto (cadência 3/60/6). Também será aceita cadência com cobrança mínima inferior, como por exemplo, 30 (trinta) segundos (cadência 3/30/6).').
et_source_item('et_ocs_118_2022',77,'9.3').
et_source_location('et_ocs_118_2022',77,pages([28])).
et_specification('et_ocs_118_2022',77,'fixed_switched_telephony_sip_trunk_services','documented_item','9.3. Para cada chamada, será cobrado um mínimo de 60 (sessenta) segundos, a partir disso, a cobrança será feita em frações de 1 décimo de minuto (cadência 3/60/6). Também será aceita cadência com cobrança mínima inferior, como por exemplo, 30 (trinta) segundos (cadência 3/30/6).').
et_provenance('c118_2022_et_00077','et_ocs_118_2022',paragraphs([77])).
et_provenance_page('c118_2022_et_00077','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00077','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00078','ET 9.4','9.4. Deverá ser cotado o valor flat, ou seja, o preço do minuto independerá do dia e da hora da chamada.').
clause_of('c118_2022_et_00078','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',78,'9.4. Deverá ser cotado o valor flat, ou seja, o preço do minuto independerá do dia e da hora da chamada.').
et_source_item('et_ocs_118_2022',78,'9.4').
et_source_location('et_ocs_118_2022',78,pages([28])).
et_specification('et_ocs_118_2022',78,'fixed_switched_telephony_sip_trunk_services','documented_item','9.4. Deverá ser cotado o valor flat, ou seja, o preço do minuto independerá do dia e da hora da chamada.').
et_provenance('c118_2022_et_00078','et_ocs_118_2022',paragraphs([78])).
et_provenance_page('c118_2022_et_00078','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00078','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00079','ET 9.5','9.5. A CONTRATADA deverá indicar o critério de cadência adotado em sua proposta.').
clause_of('c118_2022_et_00079','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',79,'9.5. A CONTRATADA deverá indicar o critério de cadência adotado em sua proposta.').
et_source_item('et_ocs_118_2022',79,'9.5').
et_source_location('et_ocs_118_2022',79,pages([28])).
et_specification('et_ocs_118_2022',79,'fixed_switched_telephony_sip_trunk_services','documented_item','9.5. A CONTRATADA deverá indicar o critério de cadência adotado em sua proposta.').
et_provenance('c118_2022_et_00079','et_ocs_118_2022',paragraphs([79])).
et_provenance_page('c118_2022_et_00079','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00079','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00080','ET 10','10. PAGAMENTOS').
clause_of('c118_2022_et_00080','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',80,'10. PAGAMENTOS').
et_source_item('et_ocs_118_2022',80,'10').
et_source_location('et_ocs_118_2022',80,pages([28])).
et_specification('et_ocs_118_2022',80,'fixed_switched_telephony_sip_trunk_services','documented_item','10. PAGAMENTOS').
et_provenance('c118_2022_et_00080','et_ocs_118_2022',paragraphs([80])).
et_provenance_page('c118_2022_et_00080','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00080','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00081','ET 10.1','10.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no Contrato, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento Definitivo.').
clause_of('c118_2022_et_00081','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',81,'10.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no Contrato, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento Definitivo.').
et_source_item('et_ocs_118_2022',81,'10.1').
et_source_location('et_ocs_118_2022',81,pages([28])).
et_specification('et_ocs_118_2022',81,'fixed_switched_telephony_sip_trunk_services','documented_item','10.1. O início dos pagamentos mensais, segundo os valores e as condições definidas no Contrato, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento Definitivo.').
et_provenance('c118_2022_et_00081','et_ocs_118_2022',paragraphs([81])).
et_provenance_page('c118_2022_et_00081','et_ocs_118_2022',pages([28])).
et_clause_scope('c118_2022_et_00081','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00082','ET 10.2','10.2. O valor da assinatura mensal do primeiro mês será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
clause_of('c118_2022_et_00082','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',82,'10.2. O valor da assinatura mensal do primeiro mês será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
et_source_item('et_ocs_118_2022',82,'10.2').
et_source_location('et_ocs_118_2022',82,pages([29])).
et_specification('et_ocs_118_2022',82,'fixed_switched_telephony_sip_trunk_services','documented_item','10.2. O valor da assinatura mensal do primeiro mês será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
et_provenance('c118_2022_et_00082','et_ocs_118_2022',paragraphs([82])).
et_provenance_page('c118_2022_et_00082','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00082','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00083','ET 10.3','10.3. Cada tipo de serviço / ligação deverá estar explicitamente separado na fatura mensal em conjunto com o respectivo consumo, sob pena de devolução da fatura e aplicação das penalidades contratuais.').
clause_of('c118_2022_et_00083','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',83,'10.3. Cada tipo de serviço / ligação deverá estar explicitamente separado na fatura mensal em conjunto com o respectivo consumo, sob pena de devolução da fatura e aplicação das penalidades contratuais.').
et_source_item('et_ocs_118_2022',83,'10.3').
et_source_location('et_ocs_118_2022',83,pages([29])).
et_specification('et_ocs_118_2022',83,'fixed_switched_telephony_sip_trunk_services','documented_item','10.3. Cada tipo de serviço / ligação deverá estar explicitamente separado na fatura mensal em conjunto com o respectivo consumo, sob pena de devolução da fatura e aplicação das penalidades contratuais.').
et_provenance('c118_2022_et_00083','et_ocs_118_2022',paragraphs([83])).
et_provenance_page('c118_2022_et_00083','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00083','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00084','ET 10.4','10.4. Para fins de aferição de pagamento mensal, serão utilizados os relatórios do provedor de telefonia ou PABX do BNDES, que serão conciliados e comparados com os relatórios da CONTRATADA.').
clause_of('c118_2022_et_00084','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',84,'10.4. Para fins de aferição de pagamento mensal, serão utilizados os relatórios do provedor de telefonia ou PABX do BNDES, que serão conciliados e comparados com os relatórios da CONTRATADA.').
et_source_item('et_ocs_118_2022',84,'10.4').
et_source_location('et_ocs_118_2022',84,pages([29])).
et_specification('et_ocs_118_2022',84,'fixed_switched_telephony_sip_trunk_services','documented_item','10.4. Para fins de aferição de pagamento mensal, serão utilizados os relatórios do provedor de telefonia ou PABX do BNDES, que serão conciliados e comparados com os relatórios da CONTRATADA.').
et_provenance('c118_2022_et_00084','et_ocs_118_2022',paragraphs([84])).
et_provenance_page('c118_2022_et_00084','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00084','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00085','ET 10.5','10.5. O BNDES não efetuará o pagamento de fatura emitida cujo número de CNPJ não constar do Contrato.').
clause_of('c118_2022_et_00085','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',85,'10.5. O BNDES não efetuará o pagamento de fatura emitida cujo número de CNPJ não constar do Contrato.').
et_source_item('et_ocs_118_2022',85,'10.5').
et_source_location('et_ocs_118_2022',85,pages([29])).
et_specification('et_ocs_118_2022',85,'fixed_switched_telephony_sip_trunk_services','documented_item','10.5. O BNDES não efetuará o pagamento de fatura emitida cujo número de CNPJ não constar do Contrato.').
et_provenance('c118_2022_et_00085','et_ocs_118_2022',paragraphs([85])).
et_provenance_page('c118_2022_et_00085','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00085','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00086','ET 10.6','10.6. A CONTRATADA deverá observar a regulamentação vigente expedida pela ANATEL quanto aos prazos e procedimentos de cobrança de chamadas.').
clause_of('c118_2022_et_00086','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',86,'10.6. A CONTRATADA deverá observar a regulamentação vigente expedida pela ANATEL quanto aos prazos e procedimentos de cobrança de chamadas.').
et_source_item('et_ocs_118_2022',86,'10.6').
et_source_location('et_ocs_118_2022',86,pages([29])).
et_specification('et_ocs_118_2022',86,'fixed_switched_telephony_sip_trunk_services','documented_item','10.6. A CONTRATADA deverá observar a regulamentação vigente expedida pela ANATEL quanto aos prazos e procedimentos de cobrança de chamadas.').
et_provenance('c118_2022_et_00086','et_ocs_118_2022',paragraphs([86])).
et_provenance_page('c118_2022_et_00086','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00086','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00087','ET 10.7','10.7. Qualquer cobrança de serviço prestado após os prazos estabelecidos pela ANATEL deve ocorrer em fatura separada, sem acréscimo de encargos, e mediante negociação prévia entre a CONTRATADA e o BNDES. A CONTRATADA não pode suspender a prestação do serviço ou impor qualquer restrição ao BNDES em virtude de débitos apresentados a ele fora dos prazos estabelecidos pela ANATEL.').
clause_of('c118_2022_et_00087','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',87,'10.7. Qualquer cobrança de serviço prestado após os prazos estabelecidos pela ANATEL deve ocorrer em fatura separada, sem acréscimo de encargos, e mediante negociação prévia entre a CONTRATADA e o BNDES. A CONTRATADA não pode suspender a prestação do serviço ou impor qualquer restrição ao BNDES em virtude de débitos apresentados a ele fora dos prazos estabelecidos pela ANATEL.').
et_source_item('et_ocs_118_2022',87,'10.7').
et_source_location('et_ocs_118_2022',87,pages([29])).
et_specification('et_ocs_118_2022',87,'fixed_switched_telephony_sip_trunk_services','documented_item','10.7. Qualquer cobrança de serviço prestado após os prazos estabelecidos pela ANATEL deve ocorrer em fatura separada, sem acréscimo de encargos, e mediante negociação prévia entre a CONTRATADA e o BNDES. A CONTRATADA não pode suspender a prestação do serviço ou impor qualquer restrição ao BNDES em virtude de débitos apresentados a ele fora dos prazos estabelecidos pela ANATEL.').
et_provenance('c118_2022_et_00087','et_ocs_118_2022',paragraphs([87])).
et_provenance_page('c118_2022_et_00087','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00087','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00088','ET 10.8','10.8. Em caso de contestação de valores na nota fiscal, sem emissão de nova nota, conforme § 10, art. 2º da IN RFB nº 1234/2012 (Retenção de tributos pelos órgãos e entidades da Administração Pública Federal), a retenção deverá incidir sobre o valor original da nota.').
clause_of('c118_2022_et_00088','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',88,'10.8. Em caso de contestação de valores na nota fiscal, sem emissão de nova nota, conforme § 10, art. 2º da IN RFB nº 1234/2012 (Retenção de tributos pelos órgãos e entidades da Administração Pública Federal), a retenção deverá incidir sobre o valor original da nota.').
et_source_item('et_ocs_118_2022',88,'10.8').
et_source_location('et_ocs_118_2022',88,pages([29])).
et_specification('et_ocs_118_2022',88,'fixed_switched_telephony_sip_trunk_services','documented_item','10.8. Em caso de contestação de valores na nota fiscal, sem emissão de nova nota, conforme § 10, art. 2º da IN RFB nº 1234/2012 (Retenção de tributos pelos órgãos e entidades da Administração Pública Federal), a retenção deverá incidir sobre o valor original da nota.').
et_provenance('c118_2022_et_00088','et_ocs_118_2022',paragraphs([88])).
et_provenance_page('c118_2022_et_00088','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00088','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00089','ET 10.9','10.9. O pagamento pelo serviço objeto da presente contratação será feito mensalmente e compreenderá o valor referente à assinatura mensal e os valores referentes às chamadas originadas e destinadas. Não haverá pagamento adicional pela implantação do serviço e pela migração de provedor.').
clause_of('c118_2022_et_00089','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',89,'10.9. O pagamento pelo serviço objeto da presente contratação será feito mensalmente e compreenderá o valor referente à assinatura mensal e os valores referentes às chamadas originadas e destinadas. Não haverá pagamento adicional pela implantação do serviço e pela migração de provedor.').
et_source_item('et_ocs_118_2022',89,'10.9').
et_source_location('et_ocs_118_2022',89,pages([29])).
et_specification('et_ocs_118_2022',89,'fixed_switched_telephony_sip_trunk_services','documented_item','10.9. O pagamento pelo serviço objeto da presente contratação será feito mensalmente e compreenderá o valor referente à assinatura mensal e os valores referentes às chamadas originadas e destinadas. Não haverá pagamento adicional pela implantação do serviço e pela migração de provedor.').
et_provenance('c118_2022_et_00089','et_ocs_118_2022',paragraphs([89])).
et_provenance_page('c118_2022_et_00089','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00089','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00090','ET 11','11. PENALIDADES').
clause_of('c118_2022_et_00090','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',90,'11. PENALIDADES').
et_source_item('et_ocs_118_2022',90,'11').
et_source_location('et_ocs_118_2022',90,pages([29])).
et_specification('et_ocs_118_2022',90,'fixed_switched_telephony_sip_trunk_services','documented_item','11. PENALIDADES').
et_provenance('c118_2022_et_00090','et_ocs_118_2022',paragraphs([90])).
et_provenance_page('c118_2022_et_00090','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00090','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00091','ET 11.1','11.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência; b) Multa de até 0,05% (cinco centésimos por cento) incidente sobre o valor global do Contrato, por dia de atraso, em caso de descumprimento dos prazos estabelecidos nos itens 3.2 (implantação do serviço) e Erro! Fonte de referência não encontrada. (ajuste de eventuais incorreções na implantação) destas especificações técnicas, até o adimplemento da obrigação. O valor desta multa é limitado a 5% (cinco por cento) do valor global do Contrato; c) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem acima. d) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c118_2022_et_00091','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',91,'11.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência; b) Multa de até 0,05% (cinco centésimos por cento) incidente sobre o valor global do Contrato, por dia de atraso, em caso de descumprimento dos prazos estabelecidos nos itens 3.2 (implantação do serviço) e Erro! Fonte de referência não encontrada. (ajuste de eventuais incorreções na implantação) destas especificações técnicas, até o adimplemento da obrigação. O valor desta multa é limitado a 5% (cinco por cento) do valor global do Contrato; c) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem acima. d) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_118_2022',91,'11.1').
et_source_location('et_ocs_118_2022',91,pages([29])).
et_specification('et_ocs_118_2022',91,'fixed_switched_telephony_sip_trunk_services','documented_item','11.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades: a) Advertência; b) Multa de até 0,05% (cinco centésimos por cento) incidente sobre o valor global do Contrato, por dia de atraso, em caso de descumprimento dos prazos estabelecidos nos itens 3.2 (implantação do serviço) e Erro! Fonte de referência não encontrada. (ajuste de eventuais incorreções na implantação) destas especificações técnicas, até o adimplemento da obrigação. O valor desta multa é limitado a 5% (cinco por cento) do valor global do Contrato; c) Multa de até 10 % (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem acima. d) Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
et_provenance('c118_2022_et_00091','et_ocs_118_2022',paragraphs([91])).
et_provenance_page('c118_2022_et_00091','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00091','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00092','ET 11.2','11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
clause_of('c118_2022_et_00092','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',92,'11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_source_item('et_ocs_118_2022',92,'11.2').
et_source_location('et_ocs_118_2022',92,pages([29])).
et_specification('et_ocs_118_2022',92,'fixed_switched_telephony_sip_trunk_services','documented_item','11.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_provenance('c118_2022_et_00092','et_ocs_118_2022',paragraphs([92])).
et_provenance_page('c118_2022_et_00092','et_ocs_118_2022',pages([29])).
et_clause_scope('c118_2022_et_00092','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00093','ET 12','12. GARANTIA CONTRATUAL').
clause_of('c118_2022_et_00093','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',93,'12. GARANTIA CONTRATUAL').
et_source_item('et_ocs_118_2022',93,'12').
et_source_location('et_ocs_118_2022',93,pages([30])).
et_specification('et_ocs_118_2022',93,'fixed_switched_telephony_sip_trunk_services','documented_item','12. GARANTIA CONTRATUAL').
et_provenance('c118_2022_et_00093','et_ocs_118_2022',paragraphs([93])).
et_provenance_page('c118_2022_et_00093','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00093','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00094','ET 12.1','12.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação.').
clause_of('c118_2022_et_00094','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',94,'12.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação.').
et_source_item('et_ocs_118_2022',94,'12.1').
et_source_location('et_ocs_118_2022',94,pages([30])).
et_specification('et_ocs_118_2022',94,'fixed_switched_telephony_sip_trunk_services','documented_item','12.1. Não será exigida garantia contratual, conforme previsto no inciso I do Art. 103 do Regulamento de Licitações e Contratos do BNDES, tendo em vista que o valor máximo desta garantia seria inferior ao limite para dispensa de licitação.').
et_provenance('c118_2022_et_00094','et_ocs_118_2022',paragraphs([94])).
et_provenance_page('c118_2022_et_00094','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00094','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00095','ET 13','13. VIGÊNCIA CONTRATUAL').
clause_of('c118_2022_et_00095','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',95,'13. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_118_2022',95,'13').
et_source_location('et_ocs_118_2022',95,pages([30])).
et_specification('et_ocs_118_2022',95,'fixed_switched_telephony_sip_trunk_services','documented_item','13. VIGÊNCIA CONTRATUAL').
et_provenance('c118_2022_et_00095','et_ocs_118_2022',paragraphs([95])).
et_provenance_page('c118_2022_et_00095','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00095','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00096','ET 13.1','13.1. A vigência do Contrato será de 36 (trinta e seis) meses a contar da data de sua assinatura, podendo ser prorrogado até o limite máximo de 60 (sessenta) meses.').
clause_of('c118_2022_et_00096','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',96,'13.1. A vigência do Contrato será de 36 (trinta e seis) meses a contar da data de sua assinatura, podendo ser prorrogado até o limite máximo de 60 (sessenta) meses.').
et_source_item('et_ocs_118_2022',96,'13.1').
et_source_location('et_ocs_118_2022',96,pages([30])).
et_specification('et_ocs_118_2022',96,'fixed_switched_telephony_sip_trunk_services','documented_item','13.1. A vigência do Contrato será de 36 (trinta e seis) meses a contar da data de sua assinatura, podendo ser prorrogado até o limite máximo de 60 (sessenta) meses.').
et_provenance('c118_2022_et_00096','et_ocs_118_2022',paragraphs([96])).
et_provenance_page('c118_2022_et_00096','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00096','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00097','ET 14','14. EQUILÍBRIO ECONÔMICO-FINACEIRO DO CONTRATO').
clause_of('c118_2022_et_00097','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',97,'14. EQUILÍBRIO ECONÔMICO-FINACEIRO DO CONTRATO').
et_source_item('et_ocs_118_2022',97,'14').
et_source_location('et_ocs_118_2022',97,pages([30])).
et_specification('et_ocs_118_2022',97,'fixed_switched_telephony_sip_trunk_services','documented_item','14. EQUILÍBRIO ECONÔMICO-FINACEIRO DO CONTRATO').
et_provenance('c118_2022_et_00097','et_ocs_118_2022',paragraphs([97])).
et_provenance_page('c118_2022_et_00097','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00097','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00098','ET 14.1','14.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato e as a seguir listadas.').
clause_of('c118_2022_et_00098','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',98,'14.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato e as a seguir listadas.').
et_source_item('et_ocs_118_2022',98,'14.1').
et_source_location('et_ocs_118_2022',98,pages([30])).
et_specification('et_ocs_118_2022',98,'fixed_switched_telephony_sip_trunk_services','documented_item','14.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato e as a seguir listadas.').
et_provenance('c118_2022_et_00098','et_ocs_118_2022',paragraphs([98])).
et_provenance_page('c118_2022_et_00098','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00098','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00099','ET 14.2','14.2. O Contrato a ser firmado deverá utilizar o Índice de Serviços de Telecomunicações – IST ou outro índice que o venha substituir para cálculo do reajuste anual das tarifas.').
clause_of('c118_2022_et_00099','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',99,'14.2. O Contrato a ser firmado deverá utilizar o Índice de Serviços de Telecomunicações – IST ou outro índice que o venha substituir para cálculo do reajuste anual das tarifas.').
et_source_item('et_ocs_118_2022',99,'14.2').
et_source_location('et_ocs_118_2022',99,pages([30])).
et_specification('et_ocs_118_2022',99,'fixed_switched_telephony_sip_trunk_services','documented_item','14.2. O Contrato a ser firmado deverá utilizar o Índice de Serviços de Telecomunicações – IST ou outro índice que o venha substituir para cálculo do reajuste anual das tarifas.').
et_provenance('c118_2022_et_00099','et_ocs_118_2022',paragraphs([99])).
et_provenance_page('c118_2022_et_00099','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00099','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00100','ET 14.3','14.3. De acordo com o inciso VII do artigo 19 da Lei nº 9.472 de 16/07/1997, compete à Agência Nacional de Telecomunicações – ANATEL, controlar, acompanhar e proceder à revisão de tarifas dos serviços prestados no regime público, podendo fixá-las, bem como homologar reajustes. O reajuste observará a legislação vigente e a disciplina contratual adotada pelos instrumentos padrão da Área de Suporte ao Negócio do BNDES.').
clause_of('c118_2022_et_00100','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',100,'14.3. De acordo com o inciso VII do artigo 19 da Lei nº 9.472 de 16/07/1997, compete à Agência Nacional de Telecomunicações – ANATEL, controlar, acompanhar e proceder à revisão de tarifas dos serviços prestados no regime público, podendo fixá-las, bem como homologar reajustes. O reajuste observará a legislação vigente e a disciplina contratual adotada pelos instrumentos padrão da Área de Suporte ao Negócio do BNDES.').
et_source_item('et_ocs_118_2022',100,'14.3').
et_source_location('et_ocs_118_2022',100,pages([30])).
et_specification('et_ocs_118_2022',100,'fixed_switched_telephony_sip_trunk_services','documented_item','14.3. De acordo com o inciso VII do artigo 19 da Lei nº 9.472 de 16/07/1997, compete à Agência Nacional de Telecomunicações – ANATEL, controlar, acompanhar e proceder à revisão de tarifas dos serviços prestados no regime público, podendo fixá-las, bem como homologar reajustes. O reajuste observará a legislação vigente e a disciplina contratual adotada pelos instrumentos padrão da Área de Suporte ao Negócio do BNDES.').
et_provenance('c118_2022_et_00100','et_ocs_118_2022',paragraphs([100])).
et_provenance_page('c118_2022_et_00100','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00100','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00101','ET 14.4','14.4. Será incumbência da CONTRATADA a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
clause_of('c118_2022_et_00101','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',101,'14.4. Será incumbência da CONTRATADA a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
et_source_item('et_ocs_118_2022',101,'14.4').
et_source_location('et_ocs_118_2022',101,pages([30])).
et_specification('et_ocs_118_2022',101,'fixed_switched_telephony_sip_trunk_services','documented_item','14.4. Será incumbência da CONTRATADA a iniciativa e o encargo do cálculo de cada reajuste anual, a ser submetido à aprovação do BNDES, juntando-se os respectivos documentos comprobatórios exigidos pela legislação.').
et_provenance('c118_2022_et_00101','et_ocs_118_2022',paragraphs([101])).
et_provenance_page('c118_2022_et_00101','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00101','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00102','ET 15','15. SUBCONTRATAÇÃO E CONSÓRCIO').
clause_of('c118_2022_et_00102','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',102,'15. SUBCONTRATAÇÃO E CONSÓRCIO').
et_source_item('et_ocs_118_2022',102,'15').
et_source_location('et_ocs_118_2022',102,pages([30])).
et_specification('et_ocs_118_2022',102,'fixed_switched_telephony_sip_trunk_services','documented_item','15. SUBCONTRATAÇÃO E CONSÓRCIO').
et_provenance('c118_2022_et_00102','et_ocs_118_2022',paragraphs([102])).
et_provenance_page('c118_2022_et_00102','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00102','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00103','ET 15.1','15.1. Será permitida a subcontratação de outra empresa para a execução das atividades de transferência de titularidade e portabilidade das linhas.').
clause_of('c118_2022_et_00103','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',103,'15.1. Será permitida a subcontratação de outra empresa para a execução das atividades de transferência de titularidade e portabilidade das linhas.').
et_source_item('et_ocs_118_2022',103,'15.1').
et_source_location('et_ocs_118_2022',103,pages([30])).
et_specification('et_ocs_118_2022',103,'fixed_switched_telephony_sip_trunk_services','documented_item','15.1. Será permitida a subcontratação de outra empresa para a execução das atividades de transferência de titularidade e portabilidade das linhas.').
et_provenance('c118_2022_et_00103','et_ocs_118_2022',paragraphs([103])).
et_provenance_page('c118_2022_et_00103','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00103','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00104','ET 15.2','15.2. Registre-se que a subcontratação de parcela acessória a outra sociedade não transferirá a esta a responsabilidade pela prestação dessa parcela. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço, sujeitando-se, inclusive, às penalidades previstas no Contrato, na hipótese de não cumprir as obrigações compactuadas, ainda que por culpa da Subcontratada.').
clause_of('c118_2022_et_00104','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',104,'15.2. Registre-se que a subcontratação de parcela acessória a outra sociedade não transferirá a esta a responsabilidade pela prestação dessa parcela. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço, sujeitando-se, inclusive, às penalidades previstas no Contrato, na hipótese de não cumprir as obrigações compactuadas, ainda que por culpa da Subcontratada.').
et_source_item('et_ocs_118_2022',104,'15.2').
et_source_location('et_ocs_118_2022',104,pages([30])).
et_specification('et_ocs_118_2022',104,'fixed_switched_telephony_sip_trunk_services','documented_item','15.2. Registre-se que a subcontratação de parcela acessória a outra sociedade não transferirá a esta a responsabilidade pela prestação dessa parcela. A responsabilidade integral pelo serviço objeto desta especificação permanece com a CONTRATADA independentemente da realização de subcontratação de parcela do serviço, sujeitando-se, inclusive, às penalidades previstas no Contrato, na hipótese de não cumprir as obrigações compactuadas, ainda que por culpa da Subcontratada.').
et_provenance('c118_2022_et_00104','et_ocs_118_2022',paragraphs([104])).
et_provenance_page('c118_2022_et_00104','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00104','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00105','ET 15.3','15.3. Será permitida a participação de sociedades organizadas em consórcio no certame.').
clause_of('c118_2022_et_00105','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',105,'15.3. Será permitida a participação de sociedades organizadas em consórcio no certame.').
et_source_item('et_ocs_118_2022',105,'15.3').
et_source_location('et_ocs_118_2022',105,pages([30])).
et_specification('et_ocs_118_2022',105,'fixed_switched_telephony_sip_trunk_services','documented_item','15.3. Será permitida a participação de sociedades organizadas em consórcio no certame.').
et_provenance('c118_2022_et_00105','et_ocs_118_2022',paragraphs([105])).
et_provenance_page('c118_2022_et_00105','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00105','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00106','ET 16','16. VALOR ESTIMADO').
clause_of('c118_2022_et_00106','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',106,'16. VALOR ESTIMADO').
et_source_item('et_ocs_118_2022',106,'16').
et_source_location('et_ocs_118_2022',106,pages([30])).
et_specification('et_ocs_118_2022',106,'fixed_switched_telephony_sip_trunk_services','documented_item','16. VALOR ESTIMADO').
et_provenance('c118_2022_et_00106','et_ocs_118_2022',paragraphs([106])).
et_provenance_page('c118_2022_et_00106','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00106','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00107','ET 16.1','16.1. A tabela abaixo sumariza os valores máximos estimados para a contratação. Os valores estimados serão máximos para cada Grupo de Serviço (Assinatura mensal, Chamadas 0800, ou Chamadas destinadas) e serão referenciais entre os Tipos integrantes de cada Grupo.').
clause_of('c118_2022_et_00107','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',107,'16.1. A tabela abaixo sumariza os valores máximos estimados para a contratação. Os valores estimados serão máximos para cada Grupo de Serviço (Assinatura mensal, Chamadas 0800, ou Chamadas destinadas) e serão referenciais entre os Tipos integrantes de cada Grupo.').
et_source_item('et_ocs_118_2022',107,'16.1').
et_source_location('et_ocs_118_2022',107,pages([30])).
et_specification('et_ocs_118_2022',107,'fixed_switched_telephony_sip_trunk_services','documented_item','16.1. A tabela abaixo sumariza os valores máximos estimados para a contratação. Os valores estimados serão máximos para cada Grupo de Serviço (Assinatura mensal, Chamadas 0800, ou Chamadas destinadas) e serão referenciais entre os Tipos integrantes de cada Grupo.').
et_provenance('c118_2022_et_00107','et_ocs_118_2022',paragraphs([107])).
et_provenance_page('c118_2022_et_00107','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_et_00107','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00108','ET 16.1','Tipo de Telefone e Grupo de Valor Serviço de acordo com a Qte Total Serviços estimado origem da chamada Assinatura mensal do Assinatura Serviço 0800 para um mensal número telefônico 180 114,52 20.613,60 Chamada originada em Fixo Local 65.376 0,07 4.576,32 Chamada originada em Fixo DDD 1.383.231 0,11 152.155,41 Chamadas Chamada originada em Móvel Local 127.992 0,17 21.758,64 Chamada originada em Móvel DDD 1.329.006 0,17 225.931,02 Total chamada originada 404.421,39 Chamada destinada a Fixo Local 50.208 0,06 2.811,65 Chamada destinada a Fixo DDD 98.298 0,16 15.727,68 Chamadas Chamada destinada a destinadas Móvel Local 23.013 0,35 8.054,55 Chamada destinada a Móvel DDD 77.175 0,45 34.728,75 Total chamada destinada 61.322,63 TOTAL GLOBAL 486.357,62').
clause_of('c118_2022_et_00108','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',108,'Tipo de Telefone e Grupo de Valor Serviço de acordo com a Qte Total Serviços estimado origem da chamada Assinatura mensal do Assinatura Serviço 0800 para um mensal número telefônico 180 114,52 20.613,60 Chamada originada em Fixo Local 65.376 0,07 4.576,32 Chamada originada em Fixo DDD 1.383.231 0,11 152.155,41 Chamadas Chamada originada em Móvel Local 127.992 0,17 21.758,64 Chamada originada em Móvel DDD 1.329.006 0,17 225.931,02 Total chamada originada 404.421,39 Chamada destinada a Fixo Local 50.208 0,06 2.811,65 Chamada destinada a Fixo DDD 98.298 0,16 15.727,68 Chamadas Chamada destinada a destinadas Móvel Local 23.013 0,35 8.054,55 Chamada destinada a Móvel DDD 77.175 0,45 34.728,75 Total chamada destinada 61.322,63 TOTAL GLOBAL 486.357,62').
et_source_item('et_ocs_118_2022',108,'pagina_31').
et_source_location('et_ocs_118_2022',108,pages([31])).
et_specification('et_ocs_118_2022',108,'fixed_switched_telephony_sip_trunk_services','documented_item','Tipo de Telefone e Grupo de Valor Serviço de acordo com a Qte Total Serviços estimado origem da chamada Assinatura mensal do Assinatura Serviço 0800 para um mensal número telefônico 180 114,52 20.613,60 Chamada originada em Fixo Local 65.376 0,07 4.576,32 Chamada originada em Fixo DDD 1.383.231 0,11 152.155,41 Chamadas Chamada originada em Móvel Local 127.992 0,17 21.758,64 Chamada originada em Móvel DDD 1.329.006 0,17 225.931,02 Total chamada originada 404.421,39 Chamada destinada a Fixo Local 50.208 0,06 2.811,65 Chamada destinada a Fixo DDD 98.298 0,16 15.727,68 Chamadas Chamada destinada a destinadas Móvel Local 23.013 0,35 8.054,55 Chamada destinada a Móvel DDD 77.175 0,45 34.728,75 Total chamada destinada 61.322,63 TOTAL GLOBAL 486.357,62').
et_provenance('c118_2022_et_00108','et_ocs_118_2022',paragraphs([108])).
et_provenance_page('c118_2022_et_00108','et_ocs_118_2022',pages([31])).
et_clause_scope('c118_2022_et_00108','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00109','ET 16.1','ANEXO I ÀS ESPECIFICAÇÕES TÉCNICAS').
clause_of('c118_2022_et_00109','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',109,'ANEXO I ÀS ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_118_2022',109,'pagina_32').
et_source_location('et_ocs_118_2022',109,pages([32])).
et_specification('et_ocs_118_2022',109,'fixed_switched_telephony_sip_trunk_services','documented_item','ANEXO I ÀS ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c118_2022_et_00109','et_ocs_118_2022',paragraphs([109])).
et_provenance_page('c118_2022_et_00109','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00109','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00110','ET 16.1','PLANILHA DE FORMAÇÃO DE PREÇOS').
clause_of('c118_2022_et_00110','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',110,'PLANILHA DE FORMAÇÃO DE PREÇOS').
et_source_item('et_ocs_118_2022',110,'pagina_32').
et_source_location('et_ocs_118_2022',110,pages([32])).
et_specification('et_ocs_118_2022',110,'fixed_switched_telephony_sip_trunk_services','documented_item','PLANILHA DE FORMAÇÃO DE PREÇOS').
et_provenance('c118_2022_et_00110','et_ocs_118_2022',paragraphs([110])).
et_provenance_page('c118_2022_et_00110','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00110','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00111','ET 16.1','Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
clause_of('c118_2022_et_00111','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',111,'Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
et_source_item('et_ocs_118_2022',111,'pagina_32').
et_source_location('et_ocs_118_2022',111,pages([32])).
et_specification('et_ocs_118_2022',111,'fixed_switched_telephony_sip_trunk_services','documented_item','Serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800).').
et_provenance('c118_2022_et_00111','et_ocs_118_2022',paragraphs([111])).
et_provenance_page('c118_2022_et_00111','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00111','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00112','ET 16.1','SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Quantidade Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de 180 acesso Não Geográfico) Chamada originada em Fixo Local').
clause_of('c118_2022_et_00112','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',112,'SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Quantidade Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de 180 acesso Não Geográfico) Chamada originada em Fixo Local').
et_source_item('et_ocs_118_2022',112,'pagina_32').
et_source_location('et_ocs_118_2022',112,pages([32])).
et_specification('et_ocs_118_2022',112,'fixed_switched_telephony_sip_trunk_services','documented_item','SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Quantidade Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de 180 acesso Não Geográfico) Chamada originada em Fixo Local').
et_provenance('c118_2022_et_00112','et_ocs_118_2022',paragraphs([112])).
et_provenance_page('c118_2022_et_00112','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00112','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00113','ET 65.376','65.376 (minuto) Chamada originada em Fixo LDN').
clause_of('c118_2022_et_00113','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',113,'65.376 (minuto) Chamada originada em Fixo LDN').
et_source_item('et_ocs_118_2022',113,'65.376').
et_source_location('et_ocs_118_2022',113,pages([32])).
et_specification('et_ocs_118_2022',113,'fixed_switched_telephony_sip_trunk_services','documented_item','65.376 (minuto) Chamada originada em Fixo LDN').
et_provenance('c118_2022_et_00113','et_ocs_118_2022',paragraphs([113])).
et_provenance_page('c118_2022_et_00113','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00113','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00114','ET 1.383.231','1.383.231 (minuto) Chamada originada em Móvel Local').
clause_of('c118_2022_et_00114','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',114,'1.383.231 (minuto) Chamada originada em Móvel Local').
et_source_item('et_ocs_118_2022',114,'1.383.231').
et_source_location('et_ocs_118_2022',114,pages([32])).
et_specification('et_ocs_118_2022',114,'fixed_switched_telephony_sip_trunk_services','documented_item','1.383.231 (minuto) Chamada originada em Móvel Local').
et_provenance('c118_2022_et_00114','et_ocs_118_2022',paragraphs([114])).
et_provenance_page('c118_2022_et_00114','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00114','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00115','ET 127.992','127.992 (minuto) Chamada originada em Móvel LDN').
clause_of('c118_2022_et_00115','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',115,'127.992 (minuto) Chamada originada em Móvel LDN').
et_source_item('et_ocs_118_2022',115,'127.992').
et_source_location('et_ocs_118_2022',115,pages([32])).
et_specification('et_ocs_118_2022',115,'fixed_switched_telephony_sip_trunk_services','documented_item','127.992 (minuto) Chamada originada em Móvel LDN').
et_provenance('c118_2022_et_00115','et_ocs_118_2022',paragraphs([115])).
et_provenance_page('c118_2022_et_00115','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00115','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00116','ET 1.329.006','1.329.006 (minuto) Chamada destinada a Fixo Local').
clause_of('c118_2022_et_00116','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',116,'1.329.006 (minuto) Chamada destinada a Fixo Local').
et_source_item('et_ocs_118_2022',116,'1.329.006').
et_source_location('et_ocs_118_2022',116,pages([32])).
et_specification('et_ocs_118_2022',116,'fixed_switched_telephony_sip_trunk_services','documented_item','1.329.006 (minuto) Chamada destinada a Fixo Local').
et_provenance('c118_2022_et_00116','et_ocs_118_2022',paragraphs([116])).
et_provenance_page('c118_2022_et_00116','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00116','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00117','ET 50.208','50.208 (minuto) Chamada destinada a Fixo LDN').
clause_of('c118_2022_et_00117','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',117,'50.208 (minuto) Chamada destinada a Fixo LDN').
et_source_item('et_ocs_118_2022',117,'50.208').
et_source_location('et_ocs_118_2022',117,pages([32])).
et_specification('et_ocs_118_2022',117,'fixed_switched_telephony_sip_trunk_services','documented_item','50.208 (minuto) Chamada destinada a Fixo LDN').
et_provenance('c118_2022_et_00117','et_ocs_118_2022',paragraphs([117])).
et_provenance_page('c118_2022_et_00117','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00117','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00118','ET 98.298','98.298 (minuto) Chamada destinada a Móvel Local').
clause_of('c118_2022_et_00118','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',118,'98.298 (minuto) Chamada destinada a Móvel Local').
et_source_item('et_ocs_118_2022',118,'98.298').
et_source_location('et_ocs_118_2022',118,pages([32])).
et_specification('et_ocs_118_2022',118,'fixed_switched_telephony_sip_trunk_services','documented_item','98.298 (minuto) Chamada destinada a Móvel Local').
et_provenance('c118_2022_et_00118','et_ocs_118_2022',paragraphs([118])).
et_provenance_page('c118_2022_et_00118','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00118','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00119','ET 23.013','23.013 (minuto) Chamada destinada a Móvel LDN').
clause_of('c118_2022_et_00119','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',119,'23.013 (minuto) Chamada destinada a Móvel LDN').
et_source_item('et_ocs_118_2022',119,'23.013').
et_source_location('et_ocs_118_2022',119,pages([32])).
et_specification('et_ocs_118_2022',119,'fixed_switched_telephony_sip_trunk_services','documented_item','23.013 (minuto) Chamada destinada a Móvel LDN').
et_provenance('c118_2022_et_00119','et_ocs_118_2022',paragraphs([119])).
et_provenance_page('c118_2022_et_00119','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00119','general').
contract_clause('contrato_ocs_118_2022','c118_2022_et_00120','ET 77.175','77.175 (minuto) Total:').
clause_of('c118_2022_et_00120','contrato_ocs_118_2022').
et_source_paragraph('et_ocs_118_2022',120,'77.175 (minuto) Total:').
et_source_item('et_ocs_118_2022',120,'77.175').
et_source_location('et_ocs_118_2022',120,pages([32])).
et_specification('et_ocs_118_2022',120,'fixed_switched_telephony_sip_trunk_services','documented_item','77.175 (minuto) Total:').
et_provenance('c118_2022_et_00120','et_ocs_118_2022',paragraphs([120])).
et_provenance_page('c118_2022_et_00120','et_ocs_118_2022',pages([32])).
et_clause_scope('c118_2022_et_00120','general').
et_document('et_ocs_118_2022','Contrato_OCS_118_2022.pdf','fd10475f49aace4a809c56a562b30da589e5de06ef5bed8b7be4ee7d572c2a37').
et_document_for_contract('et_ocs_118_2022','contrato_ocs_118_2022').
et_document_pdf_pages('et_ocs_118_2022',[22,23,24,25,26,27,28,29,30,31,32]).
et_document_link('et_ocs_118_2022','contrato_ocs_118_2022','c118_2022_main_00004').
annex_document_status('contrato_ocs_118_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_118_2022',2,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA (...) 33').
annex_source_unit('doc_ocs_118_2022',2,'page_34',[34],'PREGÃO ELETRÔNICO Nº 018/2022 TIPO DE LICITAÇÃO: Pregão Eletrônico nº 018/2022 DATA: 26/05/2022 HORÁRIO: 15:00h ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_35',[35],'PREGÃO ELETRÔNICO Nº 018/2022 Onde estamos: Tecnologia de ponta e plataformas sofisticadas de gerenciamento. A Algar Telecom é Full Service Provider nas áreas de Telecomunicações e TI. Pioneiros no uso do Next Generation Network. Mais de 80 mil quilômetros de rede óptica. Mais de 65 anos de mercado atuando de forma sustentável. Mais de 94% de clientes corporativos satisfeitos. Mais de 1,4 milhões de clientes, com atendimento próximo e ágil. ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_36',[36],'PREGÃO ELETRÔNICO Nº 018/2022 Nossa qualidade é reconhecida ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_37',[37],'PREGÃO ELETRÔNICO Nº 018/2022 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_38',[38],'PREGÃO ELETRÔNICO Nº 018/2022 Ao BNDES – Banco Nacional de Desenvolvimento Econômico e Social Prezados Senhores, A empresa ALGAR TELECOM S/A, inscrita no CNPJ sob o número 71.208.516/0001-74, com sede na Rua José Alves Garcia, nº 415, Bairro Brasil, Uberlândia/MG, representada pela Sra. Patrícia Cristiane Junqueira Marques Rodrigues, portadora da Carteira de Identidade nº MG 15.512.664 PC/MG e do CPF nº 094.762.446-58, nos termos do presente Pregão e de acordo com as características descritas no Termo de Referência, apresenta a seguinte proposta conforme abaixo: 1 – ESPECIFICAÇÃO DO OBJETO: Contratação de empresa para prestação de Serviço de Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800). 2 - PROPOSTA COMERCIAL E TABELA DE PREÇOS SERVIÇO DE CHAMADAS Valor Unitário Tipo de Serviço Qtde. Valor Total (R$) (R$) Assinatura mensal do Serviço 0800 para um número telefônico (Código de acesso Não 180 R$ 0,00 R$ 0,00 Geográfico) Chamada originada em Fixo Local (minuto) 65.376 R$ 0,01 R$ 653,76 Chamada originada em Fixo LDN (minuto) 1.383.231 R$ 0,08 R$ 110.658,48 Chamada originada em Móvel Local (minuto) 127.992 R$ 0,12 R$ 15.359,04 Chamada originada em Móvel LDN (minuto) 1.329.006 R$ 0,12 R$ 159.480,72 Chamada destinada a Fixo Local (minuto) 50.208 R$ 0,01 R$ 502,08 Chamada destinada a Fixo LDN (minuto) 98.298 R$ 0,05 R$ 4.914,90 Chamada destinada a Móvel Local (minuto) 23.013 R$ 0,06 R$ 1.380,78 Chamada destinada a Móvel LDN (minuto) 77.175 R$ 0,06 R$ 4.630,50 TOTAL R$ 297.580,26 VALOR TOTAL: R$ 297.580,26 (duzentos e noventa e sete mil, quinhentos e oitenta reais e vinte e seis centavos). ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_39',[39],'PREGÃO ELETRÔNICO Nº 018/2022 3 – DECLARAÇÕES - Nos preços propostos estão inclusas todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. - Declaramos ter ciência e aceitar todas as exigências do Edital do Pregão Eletrônico nº 018/2022, bem como todas as condições de execução do objeto. - Declaramos, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. 4 - CONDIÇÕES COMERCIAIS 4.1 - Validade da proposta: O prazo de validade da proposta é de 60 (sessenta) dias corridos, contados da data de sua apresentação. 4.2 – Estabelecimento vinculado à Execução Contratual: Razão Social: Algar Telecom S/A CNPJ: 71.208.516/0171-40 Endereço: Rodovia Presidente Dutra, nº 2769, Bairro Parque Columbia, CEP: 21.535-903, Rio de Janeiro/RJ 4.3 – Critério de cadência: A cadência utilizada pela Algar Telecom é 3/30/6. 5 – DADOS COMPLETOS DA EMPRESA E REPRESENTANTES 5.1 - Dados completos da empresa: Razão Social: ALGAR TELECOM S/A CNPJ: 71.208.516/0001-74 Inscrição Estadual: 702.980.945.00-10 Inscrição Municipal: 111.608.00 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_40',[40],'PREGÃO ELETRÔNICO Nº 018/2022 5.2 - Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil S/A Nº do Banco: 001 Agência: 1893-7 Conta corrente: 207.001-4 Praça de Pagamento: São Paulo/SP 5.3 - Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro José dos Santos – Consultor de Vendas Governo Telefone: (21) 98030-1533 E-mail: evandrojds@algartelecom.com.br 5.4 - SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). 5.5 – Dados dos representantes legais da empresa para ASSINATURA DO CONTRATO: 1 - Nome: Jeankarlo Rodrigues da Cunha CPF/MF: 047.399.926-98 Cart. Ident. Nº: M 9.043.997 SSP/MG Cargo/Função: Coordenador de Vendas Governo Estado Civil: Casado Nacionalidade: Brasileiro 2 - Nome: Patrícia Cristiane Junqueira Marques Rodrigues CPF/MF: 094.762.446-58 Cart. Ident. nº MG 15.512.664 PC/MG Cargo/Função: Consultora de Vendas Governo Estado Civil: Casada Nacionalidade: Brasileira ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_118_2022',2,'page_41',[41],'PREGÃO ELETRÔNICO Nº 018/2022 5.6 – Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Coordenação de Vendas Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG Contatos: Nome: Bárbara Costa Araújo Telefone: (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Uberlândia, 26 de maio de 2022. PATRICIA Assinado de forma digital por CRISTIANE PATRICIA JUNQUEIRA CRISTIANE MARQUES JUNQUEIRA MARQUES RODRIGUES:09 RODRIGUES:09476 476244658 244658 ______________________________________ Patrícia C. J. M. Rodrigues CPF: 094.762.446-58 RG: MG 15.512.664 PC/MG ALGAR TELECOM S/A CNPJ nº 71.208.516/0001-74 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_document_status('contrato_ocs_118_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_118_2022',3,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria Descrição Consequência Medidas Alocação do Mitigadoras do Risco Risco Atraso na Período sem Diligência da Contratada execução do serviços de Contratada telefonia fixa e objeto contratual aplicação na execução por culpa da ajuste de contratual. Contratada. pagamento e de penalidades. Fatos retardadores Período sem Planejamento Contratada ou impeditivos da cobertura empresarial. execução do dos serviços Contrato próprios de telefonia Risco Atinente do risco ordinário fixa. Ao Tempo da da atividade Execução empresarial ou da execução. Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura pelo BNDES por culpa do dos serviços das atividades BNDES de telefonia necessárias a fixa. regular execução contratual. Fatos retardadores Aumento do Revisão de BNDES ou impeditivos da custo do preço. execução do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 42').
annex_source_unit('doc_ocs_118_2022',3,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição tributário. tributário, em razão do lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem Risco da como por erro da Atividade Contratada na Empresaria avaliação da l hipótese de incidência tributária. Variação da taxa Aumento do Instrumentos Contratada de câmbio. custo do financeiros de proteção serviço. cambial (hedge). Impossibilidade de Problemas Diligência da Contratada execução do de Contratada na serviço de execução comunicaçã contratual. telefonia fixa o dos gerada por ação ou inação da funcionários Risco Técnico Contratada. do BNDES e/ou Operacional e aplicação de penalidades e ajustes de pagamento. Impossibilidade de Problemas Mapeamento da BNDES execução do de situação e serviço de implementação comunicaçã de melhorias nos telefonia fixa, o dos gerada pelo procedimentos BNDES ou por funcionários internos do terceiro a seu do BNDES BNDES serviço. Responsabilização Débito ou Ressarcimento, Contratada do BNDES por crédito pela Contratada, recolhimento tributário ou retenção de indevido em valor ou fiscal (não pagamento e Risco menor ou maior que tributário). compensação Tributário o necessário, ou com valores a e Fiscal (não ainda de ausência esta devidos, da tributário). de recolhimento, quantia quando devido, sem despendida pelo que haja culpa do BNDES. BNDES. 43').
annex_document_status('contrato_ocs_118_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_118_2022',4,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR TELECOM S/A, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0118/2022. 44').
annex_source_unit('doc_ocs_118_2022',4,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0118/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. 45').
annex_source_unit('doc_ocs_118_2022',4,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0118/2022. DE ACORDO, ________________, de de 2022 . Assinado de forma digital por LUISA DE Assinado de forma digital por JEANKARLO GOIS LUISA DE GOIS RODRIGUES DA AQUINO:986 AQUINO:986470 CUNHA:04739992698 47083687 83687 _____________________________________ RESPONSÁVEL ALGAR TELECOM S/A 46').
annex_document_status('contrato_ocs_118_2022',5,'template_only').
annex_source_unit('doc_ocs_118_2022',5,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (Nome e CPF), doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; 47').
annex_source_unit('doc_ocs_118_2022',5,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 0118/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 48').
annex_source_unit('doc_ocs_118_2022',5,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 0118/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de _de 2022. RESPONSÁVEL 49').
annex_document_status('contrato_ocs_118_2022',6,'template_only').
annex_source_unit('doc_ocs_118_2022',6,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO ___________________________________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade ALGAR TELECOM S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 0118/2022 (SRM 4400005040) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA 50').
annex_source_unit('doc_ocs_118_2022',6,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 0118/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 0118/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 0118/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 0118/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam 51').
annex_source_unit('doc_ocs_118_2022',6,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade ALGAR TELECOM S/A e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 0118/2022. De Acordo, ___________, ___ de __________ de ___. Representante Legal do Subcontratado: Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 52').
document_unit_parent('c118_2022_norm_0001','c118_2022_main_00004').
contract_provenance('c118_2022_norm_0001','doc_ocs_118_2022',paragraphs([4])).
contract_provenance_page('c118_2022_norm_0001','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800), conforme especificações constantes das Especificações Técnicas (Anexo I do Edital do Pregão Eletrônico nº 018/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c118_2022_norm_0001','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0001','duty_to_act','c118_2022_provider','perform_contracted_service','none','general').
contract_action_target('c118_2022_norm_0001','perform_contracted_service','fixed_switched_telephony_sip_trunk_services').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c118_2022_lm_0001','duty_to_act').
instance_of('c118_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0001','c118_2022_norm_0001').
legal_moment_bearer('c118_2022_lm_0001','c118_2022_provider').
legal_moment_action('c118_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c118_2022_lm_0001','none').
legal_moment_part_of_agreement('c118_2022_lm_0001','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0001','duty_to_act','c118_2022_provider','perform_contracted_service').
document_unit_parent('c118_2022_norm_0002','c118_2022_main_00138').
contract_provenance('c118_2022_norm_0002','doc_ocs_118_2022',paragraphs([138])).
contract_provenance_page('c118_2022_norm_0002','doc_ocs_118_2022',pages([15])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Fernanda Pereira Goulart, que atualmente exerce a função de Coordenadora de Serviço, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c118_2022_norm_0002','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0002','right_to_action','c118_2022_customer','audit_contract_execution','none','general').
contract_action_target('c118_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c118_2022_lm_0002','right_to_action').
instance_of('c118_2022_lm_0002','sc_entitlement').
legal_moment_source('c118_2022_lm_0002','c118_2022_norm_0002').
legal_moment_bearer('c118_2022_lm_0002','c118_2022_customer').
legal_moment_action('c118_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c118_2022_lm_0002','none').
legal_moment_part_of_agreement('c118_2022_lm_0002','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0002','right_to_action','c118_2022_customer','audit_contract_execution').
document_unit_parent('c118_2022_norm_0003','c118_2022_main_00111').
contract_provenance('c118_2022_norm_0003','doc_ocs_118_2022',paragraphs([111])).
contract_provenance_page('c118_2022_norm_0003','doc_ocs_118_2022',pages([12])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c118_2022_norm_0003','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0003','duty_to_act','c118_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c118_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c118_2022_lm_0003','duty_to_act').
instance_of('c118_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0003','c118_2022_norm_0003').
legal_moment_bearer('c118_2022_lm_0003','c118_2022_provider').
legal_moment_action('c118_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c118_2022_lm_0003','none').
legal_moment_part_of_agreement('c118_2022_lm_0003','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0003','duty_to_act','c118_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c118_2022_norm_0004','c118_2022_main_00091').
contract_provenance('c118_2022_norm_0004','doc_ocs_118_2022',paragraphs([91])).
contract_provenance_page('c118_2022_norm_0004','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c118_2022_norm_0004','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0004','duty_to_act','c118_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c118_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c118_2022_lm_0004','duty_to_act').
instance_of('c118_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0004','c118_2022_norm_0004').
legal_moment_bearer('c118_2022_lm_0004','c118_2022_provider').
legal_moment_action('c118_2022_lm_0004','return_customer_resources').
legal_moment_condition('c118_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c118_2022_lm_0004','contrato_ocs_118_2022').
document_unit_parent('c118_2022_norm_0005','c118_2022_main_00091').
contract_provenance('c118_2022_norm_0005','doc_ocs_118_2022',paragraphs([91])).
contract_provenance_page('c118_2022_norm_0005','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c118_2022_norm_0005','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0005','duty_to_act','c118_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c118_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c118_2022_lm_0005','duty_to_act').
instance_of('c118_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0005','c118_2022_norm_0005').
legal_moment_bearer('c118_2022_lm_0005','c118_2022_provider').
legal_moment_action('c118_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c118_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c118_2022_lm_0005','contrato_ocs_118_2022').
document_unit_parent('c118_2022_norm_0006','c118_2022_main_00091').
contract_provenance('c118_2022_norm_0006','doc_ocs_118_2022',paragraphs([91])).
contract_provenance_page('c118_2022_norm_0006','doc_ocs_118_2022',pages([10])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c118_2022_norm_0006','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0006','duty_to_act','c118_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c118_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c118_2022_lm_0006','duty_to_act').
instance_of('c118_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0006','c118_2022_norm_0006').
legal_moment_bearer('c118_2022_lm_0006','c118_2022_provider').
legal_moment_action('c118_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c118_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c118_2022_lm_0006','contrato_ocs_118_2022').
annex_source_unit('doc_ocs_118_2022',4,'clausula_primeira',[44],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_118_2022',4,'clausula_primeira','c118_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c118_2022_norm_0007','doc_ocs_118_2022',4,'clausula_primeira',[44]).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 0118/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c118_2022_norm_0007','contrato_ocs_118_2022').
annex_legal_relation('c118_2022_norm_0007','duty_to_act','c118_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c118_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c118_2022_lm_0007','duty_to_act').
instance_of('c118_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0007','c118_2022_norm_0007').
legal_moment_bearer('c118_2022_lm_0007','c118_2022_provider').
legal_moment_action('c118_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c118_2022_lm_0007','none').
legal_moment_part_of_agreement('c118_2022_lm_0007','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0007','duty_to_act','c118_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c118_2022_norm_0008','c118_2022_main_00004').
contract_provenance('c118_2022_norm_0008','doc_ocs_118_2022',paragraphs([4])).
contract_provenance_page('c118_2022_norm_0008','doc_ocs_118_2022',pages([1])).
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0008','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço Telefônico Fixo Comutado (STFC), nas modalidades Local, Longa Distância Nacional (LDN) e Chamada Franqueada (0800), conforme especificações constantes das Especificações Técnicas (Anexo I do Edital do Pregão Eletrônico nº 018/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c118_2022_norm_0008','contrato_ocs_118_2022').
contract_legal_relation('c118_2022_norm_0008','duty_to_act','c118_2022_provider','provide_telecommunication_services','none','general').
contract_action_target('c118_2022_norm_0008','provide_telecommunication_services','contracted_telecommunication_services').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
instance_of('c118_2022_lm_0008','duty_to_act').
instance_of('c118_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0008','c118_2022_norm_0008').
legal_moment_bearer('c118_2022_lm_0008','c118_2022_provider').
legal_moment_action('c118_2022_lm_0008','provide_telecommunication_services').
legal_moment_condition('c118_2022_lm_0008','none').
legal_moment_part_of_agreement('c118_2022_lm_0008','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0008','duty_to_act','c118_2022_provider','provide_telecommunication_services').
document_unit_parent('c118_2022_norm_0009','c118_2022_et_00005').
et_provenance('c118_2022_norm_0009','et_ocs_118_2022',paragraphs([5])).
et_provenance_page('c118_2022_norm_0009','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_norm_0009','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0009','ET 2.1','2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol).').
clause_of('c118_2022_norm_0009','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0009','duty_to_act','c118_2022_provider','provide_sip_interconnection_infrastructure','none','general').
et_action_target('c118_2022_norm_0009','provide_sip_interconnection_infrastructure','customer_fixed_telephony_interconnection').
action_type('provide_sip_interconnection_infrastructure').
action_label('provide_sip_interconnection_infrastructure','provide sip interconnection infrastructure').
instance_of('c118_2022_lm_0009','duty_to_act').
instance_of('c118_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0009','c118_2022_norm_0009').
legal_moment_bearer('c118_2022_lm_0009','c118_2022_provider').
legal_moment_action('c118_2022_lm_0009','provide_sip_interconnection_infrastructure').
legal_moment_condition('c118_2022_lm_0009','none').
legal_moment_part_of_agreement('c118_2022_lm_0009','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0009','duty_to_act','c118_2022_provider','provide_sip_interconnection_infrastructure').
document_unit_parent('c118_2022_norm_0010','c118_2022_et_00009').
et_provenance('c118_2022_norm_0010','et_ocs_118_2022',paragraphs([9])).
et_provenance_page('c118_2022_norm_0010','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_norm_0010','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0010','ET 2.5','2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC.').
clause_of('c118_2022_norm_0010','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0010','duty_to_act','c118_2022_provider','configure_provider_telephony_infrastructure','none','general').
et_action_target('c118_2022_norm_0010','configure_provider_telephony_infrastructure','provider_sip_network').
action_type('configure_provider_telephony_infrastructure').
action_label('configure_provider_telephony_infrastructure','configure provider telephony infrastructure').
instance_of('c118_2022_lm_0010','duty_to_act').
instance_of('c118_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0010','c118_2022_norm_0010').
legal_moment_bearer('c118_2022_lm_0010','c118_2022_provider').
legal_moment_action('c118_2022_lm_0010','configure_provider_telephony_infrastructure').
legal_moment_condition('c118_2022_lm_0010','none').
legal_moment_part_of_agreement('c118_2022_lm_0010','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0010','duty_to_act','c118_2022_provider','configure_provider_telephony_infrastructure').
document_unit_parent('c118_2022_norm_0011','c118_2022_et_00014').
et_provenance('c118_2022_norm_0011','et_ocs_118_2022',paragraphs([14])).
et_provenance_page('c118_2022_norm_0011','et_ocs_118_2022',pages([22])).
et_clause_scope('c118_2022_norm_0011','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0011','ET 2.10','2.10. O tráfego de voz entre a CONTRATADA e o provedor de telefonia em nuvem deverá ser criptografado, bem como logicamente independente e isolado do ambiente público da Internet e de quaisquer outras redes de propriedade da CONTRATADA ou com as quais a CONTRATADA esteja conectada.').
clause_of('c118_2022_norm_0011','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0011','duty_to_act','c118_2022_provider','ensure_encrypted_and_logically_isolated_voice_traffic','none','general').
et_action_target('c118_2022_norm_0011','ensure_encrypted_and_logically_isolated_voice_traffic','customer_sip_traffic').
action_type('ensure_encrypted_and_logically_isolated_voice_traffic').
action_label('ensure_encrypted_and_logically_isolated_voice_traffic','ensure encrypted and logically isolated voice traffic').
instance_of('c118_2022_lm_0011','duty_to_act').
instance_of('c118_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0011','c118_2022_norm_0011').
legal_moment_bearer('c118_2022_lm_0011','c118_2022_provider').
legal_moment_action('c118_2022_lm_0011','ensure_encrypted_and_logically_isolated_voice_traffic').
legal_moment_condition('c118_2022_lm_0011','none').
legal_moment_part_of_agreement('c118_2022_lm_0011','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0011','duty_to_act','c118_2022_provider','ensure_encrypted_and_logically_isolated_voice_traffic').
document_unit_parent('c118_2022_norm_0012','c118_2022_et_00016').
et_provenance('c118_2022_norm_0012','et_ocs_118_2022',paragraphs([16])).
et_provenance_page('c118_2022_norm_0012','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_norm_0012','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0012','ET 2.12','2.12. A CONTRATADA deve restringir o registro e acesso ao entroncamento SIP apenas aos endereços IP informados pelo BNDES.').
clause_of('c118_2022_norm_0012','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0012','duty_to_act','c118_2022_provider','restrict_sip_registration_and_access_to_customer_ip_addresses','none','general').
et_action_target('c118_2022_norm_0012','restrict_sip_registration_and_access_to_customer_ip_addresses','customer_sip_interconnection').
action_type('restrict_sip_registration_and_access_to_customer_ip_addresses').
action_label('restrict_sip_registration_and_access_to_customer_ip_addresses','restrict sip registration and access to customer ip addresses').
instance_of('c118_2022_lm_0012','duty_to_act').
instance_of('c118_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0012','c118_2022_norm_0012').
legal_moment_bearer('c118_2022_lm_0012','c118_2022_provider').
legal_moment_action('c118_2022_lm_0012','restrict_sip_registration_and_access_to_customer_ip_addresses').
legal_moment_condition('c118_2022_lm_0012','none').
legal_moment_part_of_agreement('c118_2022_lm_0012','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0012','duty_to_act','c118_2022_provider','restrict_sip_registration_and_access_to_customer_ip_addresses').
document_unit_parent('c118_2022_norm_0013','c118_2022_et_00005').
document_unit_parent('c118_2022_norm_0013','c118_2022_et_00009').
document_unit_parent('c118_2022_norm_0013','c118_2022_et_00018').
document_unit_parent('c118_2022_norm_0013','c118_2022_et_00020').
et_provenance('c118_2022_norm_0013','et_ocs_118_2022',paragraphs([5,9,18,20])).
et_provenance_page('c118_2022_norm_0013','et_ocs_118_2022',pages([22,23])).
et_clause_scope('c118_2022_norm_0013','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0013','ET 2.1 / ET 2.5 / ET 2.14 / ET 2.16','2.1. Para a prestação dos serviços, a CONTRATADA deverá fornecer toda infraestrutura para acesso do sistema de telefonia em nuvem contratado pelo BNDES ao STFC, através de entroncamento utilizando o protocolo SIP (Session Initiation Protocol). 2.5. A CONTRATADA deverá efetuar as configurações em sua infraestrutura, necessárias para viabilizar a integração entre o sistema de telefonia do provedor em nuvem e o STFC. 2.14. O serviço deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. 2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES.').
clause_of('c118_2022_norm_0013','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0013','duty_to_act','c118_2022_provider','operate_customer_networks','none','general').
et_action_target('c118_2022_norm_0013','operate_customer_networks','customer_networks').
action_type('operate_customer_networks').
action_label('operate_customer_networks','operate customer networks').
instance_of('c118_2022_lm_0013','duty_to_act').
instance_of('c118_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0013','c118_2022_norm_0013').
legal_moment_bearer('c118_2022_lm_0013','c118_2022_provider').
legal_moment_action('c118_2022_lm_0013','operate_customer_networks').
legal_moment_condition('c118_2022_lm_0013','none').
legal_moment_part_of_agreement('c118_2022_lm_0013','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0013','duty_to_act','c118_2022_provider','operate_customer_networks').
document_unit_parent('c118_2022_norm_0014','c118_2022_et_00020').
et_provenance('c118_2022_norm_0014','et_ocs_118_2022',paragraphs([20])).
et_provenance_page('c118_2022_norm_0014','et_ocs_118_2022',pages([23])).
et_clause_scope('c118_2022_norm_0014','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0014','ET 2.16','2.16. A CONTRATADA deverá implantar de forma adequada a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz além de prestar assistência técnica para a solução de ocorrências que afetem a operação normal dos serviços prestados, sem ônus adicional para o BNDES.').
clause_of('c118_2022_norm_0014','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0014','duty_to_act','c118_2022_provider','provide_technical_assistance','none','general').
et_action_target('c118_2022_norm_0014','provide_technical_assistance','contracted_technical_support').
action_type('provide_technical_assistance').
action_label('provide_technical_assistance','provide technical assistance').
instance_of('c118_2022_lm_0014','duty_to_act').
instance_of('c118_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c118_2022_lm_0014','c118_2022_norm_0014').
legal_moment_bearer('c118_2022_lm_0014','c118_2022_provider').
legal_moment_action('c118_2022_lm_0014','provide_technical_assistance').
legal_moment_condition('c118_2022_lm_0014','none').
legal_moment_part_of_agreement('c118_2022_lm_0014','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0014','duty_to_act','c118_2022_provider','provide_technical_assistance').
document_unit_parent('c118_2022_norm_0015','c118_2022_et_00103').
et_provenance('c118_2022_norm_0015','et_ocs_118_2022',paragraphs([103])).
et_provenance_page('c118_2022_norm_0015','et_ocs_118_2022',pages([30])).
et_clause_scope('c118_2022_norm_0015','general').
contract_clause('contrato_ocs_118_2022','c118_2022_norm_0015','ET 15.1','15.1. Será permitida a subcontratação de outra empresa para a execução das atividades de transferência de titularidade e portabilidade das linhas.').
clause_of('c118_2022_norm_0015','contrato_ocs_118_2022').
et_legal_relation('c118_2022_norm_0015','permission_to_act','c118_2022_provider','subcontract_line_transfer_and_portability','none','general').
et_action_target('c118_2022_norm_0015','subcontract_line_transfer_and_portability','contracted_line_portability').
action_type('subcontract_line_transfer_and_portability').
action_label('subcontract_line_transfer_and_portability','subcontract line transfer and portability').
instance_of('c118_2022_lm_0015','permission_to_act').
instance_of('c118_2022_lm_0015','hsp_entitlement').
legal_moment_source('c118_2022_lm_0015','c118_2022_norm_0015').
legal_moment_bearer('c118_2022_lm_0015','c118_2022_provider').
legal_moment_action('c118_2022_lm_0015','subcontract_line_transfer_and_portability').
legal_moment_condition('c118_2022_lm_0015','none').
legal_moment_part_of_agreement('c118_2022_lm_0015','contrato_ocs_118_2022').
legal_relation_instance('c118_2022_norm_0015','permission_to_act','c118_2022_provider','subcontract_line_transfer_and_portability').
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem serviços de telefonia fixa e aplicação ajuste de pagamento e de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_118_2022_001','doc_ocs_118_2022',42,104).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de telefonia fixa.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_118_2022_002','doc_ocs_118_2022',42,111).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de telefonia fixa.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_118_2022_003','doc_ocs_118_2022',42,120).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_118_2022_004','doc_ocs_118_2022',42,121).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_118_2022_005','doc_ocs_118_2022',43,101).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_006','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento do custo do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_118_2022_006','doc_ocs_118_2022',43,107).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_007','Risco Técnico e/ou Operacional','Impossibilidade de execução do serviço de telefonia fixa gerada por ação ou inação da Contratada.','Problemas de comunicaçã o dos funcionários do BNDES e aplicação de penalidades e ajustes de pagamento.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_118_2022_007','doc_ocs_118_2022',43,108).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_008','Risco Técnico e/ou Operacional','Impossibilidade de execução do serviço de telefonia fixa, gerada pelo BNDES ou por terceiro a seu serviço.','Problemas de comunicaçã o dos funcionários do BNDES','Mapeamento da situação e implementação de melhorias nos procedimentos internos do BNDES','BNDES').
contract_risk_allocation_source('risk_118_2022_008','doc_ocs_118_2022',43,115).
contract_risk_allocation('contrato_ocs_118_2022','risk_118_2022_009','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_118_2022_009','doc_ocs_118_2022',43,118).
