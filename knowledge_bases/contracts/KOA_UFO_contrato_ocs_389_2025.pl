% FKM – Contrato OCS 389/2025 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_389_2025.pdf; SHA-256 0a8eb45a42005ae68684ebdd2eef367777395b22fc29f1ffe75ae4087fed3a43
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% Cada indivíduo jurídico é identificado a partir da unidade documental do próprio PDF.
% Escopo: suporte_manutencao_cftv. Texto nativo extraído e, onde indicado, OCR.
% A representação preserva obrigações, permissões e condições; não afirma sua execução.
% TBox integral, sem extensão; abaixo, ABox independente.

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
onboarding_source('doc_ocs_389_2025','Contrato_OCS_389_2025.pdf','0a8eb45a42005ae68684ebdd2eef367777395b22fc29f1ffe75ae4087fed3a43',77).
fkm_document_for_contract('doc_ocs_389_2025','contrato_ocs_389_2025').
source_page('doc_ocs_389_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 389/2025 CONTRATO SAP Nº 4400006682 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BASITEL TELECOMUNICAÇÕES LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BASITEL TELECOMUNICAÇÕES LTDA, com sede em Rua Honesto de Almeida Carvalho, 158 – Mangueirinha – Rio Bonito/RJ – 28800-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 05.279.933/0001-83, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2025 - BNDES, autorizado em 22/08/2025, por intermédio da IP ATI/DESET nº 024/2025, de 19/08/2025, conforme previsão orçamentária sob as rubricas n° 3101700010 e 3101700040, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta)meses, a contar da data de sua assinatura. 1').
source_page('doc_ocs_389_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.188.000,00 (um milhão, cento e oitenta e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. 2').
source_page('doc_ocs_389_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou 3').
source_page('doc_ocs_389_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou 4').
source_page('doc_ocs_389_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 5').
source_page('doc_ocs_389_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste 6').
source_page('doc_ocs_389_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 7').
source_page('doc_ocs_389_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 59.400 (cinquenta e nove mil e quatrocentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. 8').
source_page('doc_ocs_389_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou 9').
source_page('doc_ocs_389_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Manter, durante toda a vigência do Contrato, o “escalation list”, para o serviço de suporte, atualizado até o nível de direção da empresa; 10').
source_page('doc_ocs_389_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato; XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XVI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido; XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato; XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; XIX. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade – Modelo B (Profissionais)] assinado pelos profissionais; XX. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA); XXI. Recrutar e empregar pessoal devidamente habilitado na execução dos serviços, responsabilizando-se, integralmente, pelo cumprimento das leis e normas específicas, em especial as normas de regulamentação do Ministério do Trabalho e Emprego (MTE), vigentes sobre saúde, higiene, segurança do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possíveis subcontratados) trabalhem com equipamento de proteção individual (EPI), tais como: capacetes, botas, luvas, capas, óculos, cintos e equipamentos adequados para cada tipo de serviço. O BNDES poderá paralisar os serviços enquanto tais empregados não estiverem protegidos. O ônus da paralisação correrá por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providências e obrigações estabelecidas na legislação específica de acidentes de trabalho, quando, em ocorrência da espécie, forem vítimas os seus empregados no desempenho dos serviços ou em conexão com eles, ainda que acontecidos nas dependências do BNDES. Todo acidente que eventualmente ocorrer deverá ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuará sendo única e exclusivamente da CONTRATADA. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 11').
source_page('doc_ocs_389_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. 12').
source_page('doc_ocs_389_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e 13').
source_page('doc_ocs_389_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive 14').
source_page('doc_ocs_389_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de 15').
source_page('doc_ocs_389_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 16').
source_page('doc_ocs_389_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alessandro Levachof Berim ou Marco Antonio Menezes Santo da ATI/DESET/GINF; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. 17').
source_page('doc_ocs_389_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; 18').
source_page('doc_ocs_389_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. 19').
source_page('doc_ocs_389_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; 20').
source_page('doc_ocs_389_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I – Especificações Técnicas do Pregão Eletrônico nº 024/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios 21').
source_page('doc_ocs_389_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ BASITEL TELECOMUNICAÇÕES LTDA Testemunhas: _________________________________ _________________________________ 22').
source_page('doc_ocs_389_2025',23,'3 ANEXO I- ESPECIFICAGOES TECNICAS 1. OBJETO 1.1. Contratagao de servicgos de Suporte Técnico, Manutengao Corretiva e Remanejamento de Ativos, para a solugao de videomonitoramento ("CFTV") do BNDES. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os servigos constantes do Objeto destas Especificagées serao prestados nas Unidades Funcionais do BNDES, conforme a_tabelaabaixo, sendo obrigatéria a prestagao dos mesmos nas referidas localidades. LOCALIDADE | Cidade - Estado Escritério do BNDES no Rio de Janeiro LOCALIDADE A | Rio de Janeiro - RJ Avenida Republica do Chile, 100 Centro - CEP: 20031-917 — Rio de Janeiro, RJ Data Center Alternativo do BNDES (TAKODA Data Centers) LOCALIDADE B | Rio de Janeiro - RJ| Estr. dos Bandeirantes, 10.916 - Vargem Pequena - CEP 22783- 111 — Rio de Janeiro, RJ Escritério do BNDES em Sao Paulo LOCALIDADE C| SAao Paulo - SP Av. Presidente Juscelino Kubitschek, 510 Vila Nova Conceigao - CEP: 04543-906 — Sao Paulo - SP Escritério do BNDES em Brasilia a Centro Empresarial Parque Cidade LOCALIDADE D|_—Brasilia-DF | setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308- 200 — Brasilia, DF Escritério do BNDES em Recife a Rua Padre Carapuceiro 858, Boa Viagem LOCALIDADE E Recife - PE Centro Empresarial Queiroz Galvao, Torre Cicero Dias - CEP: 51020-280 — Recife, PE Tabela A - Localidades de atuagao do BNDES 2.2. Os enderegos dos escritérios do BNDES para a prestagdo dos servicos poderao ser alterados, desde que permanegam na mesma cidade. 2.2.1.Na ocorréncia do evento mencionado no item 2.2, 0 BNDES devera formalizar junto a CONTRATADA por e-mail, com antecedéncia minima de 30 (trinta) dias. 23').
source_page('doc_ocs_389_2025',24,'apés, Ostensivo 3. DESCRICAO DE SOLUGAO DE VIDEOMONITORAMENTO IMPLANTADA 3.1. Para efeito de aplicagao do Contrato a ser celebrado, e a titulo de escopo dos servigos a serem prestados, os ativos do sistema CFTV, compostos por seus equipamentos e aplicagdes atualmente instalados, se dividem em duas categorias principais que, por sua vez, se dividem em suas respectivas subcategorias, conforme descrita no item 3.2; 3.1.1. Categoria "HARDWARE", composta pelas seguintes subcategorias: 3.1.1.1. Todos os ativos da subcategoria “DISPOSITIVO DE CODIFICAGAO”, composto pelas cameras digitais, de dois tipos diferentes, e definidos nos itens 3.5.1.1.1 e 3.5.1.1.2, e todos os injetores de energia, definidos no item 3.5.1.1.3; 3.1.1.2. Todos os ativos da subcategoria “GRAVADOR DIGITAL”, incluindo o “firmware” embarcado na Placa de Armazenamento, e excluindo o “software” instalado na Placa de Gerenciamento, conforme definido no item 3.5.1.2.1; 3.1.1.3. Todos os ativos da subcategoria “SERVIDOR DE APLICACGAO”, excluindo o “software* instalado, conforme definido no item 3.5.1.3; 3.1.1.4. Todas os ativos da subcategoria “ESTACAO DE TRABALHO”, incluindo 0 “hardware” dos Gabinete(s), e excluindo o “software” instalado no mesmo, e todos os Monitor(es); 3.1.1.5. Todos os ativos da subcategoria “COMUTADOR DE REDE”, incluindo 0 “hardware” dos comutadores (“switches”) de rede tipo “PoE”; 3.1.2. Categoria "SOFTWARE", composta pelas seguintes subcategorias: 3.1.2.1. Todos os ativos da Subcategoria “APLICACGAO DE CFTV”, incluindo aplicagdes de “softwares” "HIKCENTRAL PROFESSIONAL", "HIKCENTRAL PSTOR" e "ROSE REPLICATOR OVERSEAS FOR HIKVISION", todas licenciadas e instaladas sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”; 3.1.2.2. Todos os ativos da subcategoria “SISTEMA OPERACIONAL”, incluindo as licengas de aplicagao de “software” “MICROSOFT WINDOWS SERVER 2016”, instalado sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICACGAO’”, e as licengas 24').
source_page('doc_ocs_389_2025',25,'BNDES | 222%: de aplicagao de “software” “WINDOWS 10 PROFESSIONAL”, instalado sobre 0 “hardware” dos ativos da categoria “HARDWARE”, subcategoria “ESTACAO DE TRABALHO”; 3.2.A tabela abaixo descreve de forma detalhada a classificagao dos equipamentos e aplicagdes componentes do sistema de CFTV, dentro da categorizagao descrita no item 3.1. CATEGORIA SUBCATEGORIA EQUIPAMENTO/APLICACAO _| FABRICANTE CAMERA DIGITAL DOMO ("IP MINI- DOME CAMERA") HIKVISION CHINA CO. DISPOSITIVO DE CAMERA DIGITAL CANHAO ("IP CODIFICAGAO BULLET CAMERA") HIKVISION GHINA GO. INJETOR DE ENERGIA ("PoE INJECTOR? HIKVISION CHINA CO. GRAVADOR DIGITAL ("NVR HARDWARE GRAVADOR DIGITAL APPLIANCE" HIKVISION CHINA CO. i SERVIDOR DE GRAVACAOE | NORION TECNOLOGIA DA SERVIDOR DE APLICAGAO GERENCIAMENTO INFORMAGAO INDUSTRIA ESTACAO DE MONITORAMENTO | NORION TECNOLOGIA DA ESTAGAO DE TRABALHO ESTACGAO bE HONTORAMENTO eee eee MONITOR LG ELECTRONICS BRASIL COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH”) | TP-LINK CHINA HIKCENTRAL PROFESSIONAL _| HIKVISION CHINA CO. P HIKCENTRAL PSTOR HIKVISION CHINA CO. SOFTWARE APLICAGAO DE CFTV ROSE REPLICATOR OVERSEAS _ | HIKVISION CHINA CO. / ROSE FOR HIKVISION DATASYSTEMS INC. WINDOWS SERVER 2016 MICROSOFT CORP SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL _| MICROSOFT CORP Tabela B — Categoria / Subcategoria / Equipamento / Fabricante 3.3. A distribuigao fisica (por localidade) atual dos equipamentos e aplicagdes instalados, bem como seus quantitativos segue abaixo: SUBCATEGORIA EQUIPAMENTOS / APLICACAO See TOTAL DISPOSITIVO DE CAMERA DIGITAL DOMO (‘IP MINI-DOME CAMERA’) __| 113 /0/10/9|13| 145 | CODIFICACAO CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”) [21 [ololfolo|{ at | INJETOR DE ENERGIA (“PoE INJECTOR’) fai lolololo|] 21 | GRAVADOR DIGITAL GRAVADOR DIGITAL (“NVR APPLIANCE” fi [olifi{i1{[ 4 | SERVIDOR DE APLICACAO SERVIDOR DE GRAVACAO E GERENCIAMENTO. [i [i1fofolo{ 2 | x ESTAGAO DE MONITORAMENTO (GABINETE: [2 fololojo| 2 | ESTAGAO DE TRABALHO ESTAGAO DE MONITORAMENTO (MONITOR) [4 jo|ofolo| 4 | COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH” [3 [olofolfo{ 3 | 7 HIKCENTRAL PROFESSIONAL fi [t;ofolo{ 2 | APLICACAO DE CFTV HIKCENTRAL PSTOR fa /1/ofojo/ 2 | ROSE REPLICATOR OVERSEAS FOR HIKVISION fi [ifofolo{ 2 | SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL. [2 fololfojo| 2 | Tabela C — Quantitativo Instalado de Equipamentos por Localidade 3.4. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solucao entre as suas unidades sem prejuizo aos servicos prestados pelo CONTRATADO. 25').
source_page('doc_ocs_389_2025',26,'apés, Ostensivo 3.5. As Especificagdes Técnicas dos ativos (equipamentos e aplicagées) da solugao atualmente implantada so as seguintes: 3.5.1. Categoria “HARDWARE”: 3.5.1.1. Subcategoria “DISPOSITIVO DE CODIFICACAO”: 3.5.1.1.1. Equipamento CAMERA DIGITAL DOMO (“IP MINI DOME CAMERA’) 3.5.1.1.1.1. Da marca “Hikvision China’, modelo “DS-2CD3126G2-IS”; 3.5.1.1.1.2. Sensores 1/2.8 pol. (“Progressive Scan CMOS"); 3.5.1.1.1.3. Resolugao Maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz; 3.5.1.1.1.4. Lentes tipo “Fixed Focal’, distancia focal fixa de 2.8 mm, abertura F1.4; 3.5.1.1.1.5. Até seis canais de visualizagao direta, sem auxilio de servidor de fluxo; 3.5.1.1.1.6. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, com maxima de 8 Kbps; 3.5.1.1.1.7. Detecgao dia/noite manual ou automatica; 3.5.1.1.1.8. Detegao de eventos de movimento (“motion detect’), e encobrimento de imagens (“video tamper’); 3.5.1.1.1.9. Suporte a alarmes de contato seco (maximo de um contato); 3.5.1.1.1.10. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbps); 3.5.1.1.1.11. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE Switch’), com consumo maximo de 1,2W; 3.5.1.1.1.12. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB; 3.5.1.1.1.13. Niveis de protegdo IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002); 3.5.1.1.1.14. Peso de 0,82 kg; 3.5.1.1.1.15. Todas as cameras IP do tipo domo instaladas recebem energizagao por rede cabeada, via “PoE”, nao sendo utilizado nenhum injetor para suprir tal fungao; 3.5.1.1.2. Equipamento CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”) 3.5.1.1.2.1. Da marca “Hikvision China”, modelo “DS-2CD3626G2T-IZS”; 3.5.1.1.2.2. Sensores 1/2.8” “Progressive Scan CMOS’; 26').
source_page('doc_ocs_389_2025',27,'BNDES ee 3.5.1.1.2.3. lluminador suplementar tipo “/R Cut Filter’, comprimento de onda maximo de 850 nm; 3.5.1.1.2.4. Resolugao maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz; 3.5.1.1.2.5. Lentes tipo “Varifocal”, acionamento por motor, distancia focal variavel de 2.7 até 13.5 mm, abertura F1.4; 3.5.1.1.2.6. Até seis canais de visualizacao direta, sem servidor de fluxo; 3.5.1.1.2.7. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, maxima de 8 Kbps; 3.5.1.1.2.8. Detecgao dia/noite manual ou automatica; 3.5.1.1.2.9. Detecao de eventos de movimento (“motion detect’) e encobrimento de imagens (“video tamper’); 3.5.1.1.2.10. Suporte a alarmes de contato seco (maximo de dois contatos); 3.5.1.1.2.11. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbits) 3.5.1.1.2.12. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE switch”) ou fonte injetora, com consumo maximo de 15W; 3.5.1.1.2.13. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB; 3.5.1.1.2.14. Niveis de protecao IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002); 3.5.1.1.2.15. Peso de 1,335 kg; 3.5.1.1.2.16. Todas as cameras IP do tipo canhao, se encontram em areas suscetiveis as intempéries provenientes de ambiente externo; 3.5.1.1.2.17. Cada uma das cameras IP do tipo canhao veio acompanhada de um injetor de energia (“PoE Injector”), especificado no item 3.5.1.1.3; 3.5.1.1.3. Equipamento INJETOR DE ENERGIA (“POE INJECTOR”) 3.5.1.1.3.1. Da marca “Hikvision China”, modelo “DS-2PA6000-POE”; 3.5.1.1.3.2. Suporte para transferéncia de dados nos padrées IEEE 802.3i (10BASE-T), IEEE 802.3u (100BASE-TX) e IEEE 802.3ab (1000BASE-T); 3.5.1.1.3.3. Corrente de entrada de 2 A; 3.5.1.1.3.4. Tensao de saida admitida entre 54 V e 57 V DC; 27').
source_page('doc_ocs_389_2025',28,'BNDES Se | 3.5.1.1.3.5. Temperatura de trabalho entre -20°C e 60°C; 3.5.1.1.3.6. Compativel com os padrées IEEE 802.3af (“PoE”) e IEEE 802.3at (“PoE+”) para energizagao via rede de dados cabeada; 3.5.1.1.3.7. Voltagem de entrada alternada AC admitida na faixa de 90V até 264V; 3.5.1.1.3.8. Protegao contra sobretensao e curto-circuito; 3.5.1.1.3.9. Peso de 0,473 Kg. 3.5.1.2. Subcategoria “GRAVADOR DIGITAL”: 3.5.1.2.1. Equipamento GRAVADOR DIGITAL (“NVR APPLIANCE’) 3.5.1.2.1.1. Da marca “Hikvision China”, modelo “iVMS-Blazer Pro/128/16H”; 3.5.1.2.1.2. Composto por duas placas de servidor (“blade server’), a saber: 3.5.1.2.1.2.1. Placa de Gerenciamento da marca Intel, CPU da marca Intel modelo “Xeon Quad- Core (64-bit) E3-1225V5", frequéncia 3,30GHz, memoria DDR4 ECC, capacidade 8GB, 4 (quatro) conex6es de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, sistema operacional embarcado Microsoft Windows Server; 3.5.1.2.1.2.2. Placa de Armazenamento marca Intel, CPU da marca Intel, modelo “Core 13-6100”, 4 (quatro) conexGes de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, Capacidade de armazenamento de 1TB até 8TB, op¢ao de RAID 0, RAID 1, RAID 5, RAID 6, RAID 10 e reposic¢ao (“Hot Spare”), conector SATA; 3.5.1.2.1.3. Licenciado para até 128 canais, 1 camera por canal; 3.5.1.2.1.4. Fonte alimentagao dupla, do tipo fixa (sem “hot-swap”), faixa de voltagem de 100V até 240V AC, frequéncia de trabalho de 50Hz ou 60Hz, consumo maximo de 225W (por fonte), consumo médio total de 150W (por fonte); 3.5.1.2.1.5. Temperatura de trabalho entre 0°C e 50°C; 3.5.1.2.1.6. Umidade de trabalho entre 10% e 90% (UR); 3.5.1.2.1.7. Dimensées (LxPxA) de 487mm x 560mm x 133mm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “front’ x 3 “rack units”); 28').
source_page('doc_ocs_389_2025',29,'BNDES Se | 3.5.1.2.1.8. Peso maximo entre 20Kg e 25Kg (dependendo da quantidade de discos de gravacao instalados); 3.5.1.3. Subcategoria “SERVIDOR DE APLICAGAO” 3.5.1.3.1.Da Marca NORION, modelo “K-Stor 12 X2 Professional’, Numero de Peca “K12X2421016G100T3G”; 3.5.1.3.2. Placa principal com dois processadores “Intel Xeon” Geracao 2, com até 28 nucleos por processador; 3.5.1.3.3. Memoria RAM instalada de 256GB, 8 soquetes DIMM DDR4 de 32GB, corregao ECC; 3.5.1.3.4. Armazenamento de um disco de NVMe de capacidade de 256GB, para sistema operacional, e 12 (doze) discos SAS, montados em gavetas “Hot-Swap”, SAS/SATA de 3,5 pol., opc¢ao RAID, para armazenamento de gravagées; 3.5.1.3.5. Acesso de rede com 2 (duas) placas “/ntel Network Adapter’, velocidade “Gigabit Ethernet’, mais 2 (dois) adaptadores SFP para conexao “10 Gigabit Ethernet’; 3.5.1.3.6. Alimentagao por 2 (duas) fontes de 800W, modo redundante 1+1, entrada AC entre 100V e 240V, 50Hz até 60Hz; 3.5.1.3.7. Temperatura de trabalho entre 0°C e 70°C; 3.5.1.3.8. Dimensdes (L x P x A) de 44cm x 65cm x 8,9cm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “fronf’ x 2 “rack units”); 3.5.1.3.9. Peso de até 22Kg (aproximadamente), com todos os discos montados; 3.5.1.3.10. Pré-instalado com sistema operacional “Microsoft Windows Server 2016 Essentials Edition”. 3.5.1.4. Subcategoria “ESTAGAO DE TRABALHO” 3.5.1.4.1. Equipamento “ESTAGAO DE MONITORAMENTO (GABINETE)” 3.5.1.4.1.1. Da marca NORION, série “1T Optimus”, modelo “1TVI594008G14T”; 3.5.1.4.1.2. Placa principal com processador “/nte! Core X Series’, modelo LGA2066; 3.5.1.4.1.3. Memoria RAM instalada de 64GB, 4 soquetes DIMM DDR4 de 16GB; 29').
source_page('doc_ocs_389_2025',30,'BNDES ee 3.5.1.4.1.4. Placa de video (GPU) marca NVIDIA, modelo P2000, 1 (uma) saida HDMI, 2 (duas) saidas “DisplayPort’ (DP), capacidade maxima de resolucgao nativa de 3840px x 2160px (UHD); 3.5.1.4.1.5. Armazenamento com 2 (dois) discos SATA, com capacidade combinada de 512GB; 3.5.1.4.1.6. Acesso de rede com 2 (duas) placas “Intel Network Adapter’, velocidade “Gigabit Ethernet’; 3.5.1.4.1.7. Alimentagao por 1 (uma) fonte de alimentagao 750W, PFC Ativo, entrada AC entre 100V e 240V, 50Hz até 60Hz; 3.5.1.4.1.8. Temperatura de trabalho entre 0°C e 70°C; 3.5.1.4.1.9. Peso de até 15Kg (aproximadamente); 3.5.1.4.1.10. Suporte a regime de operagao 24h/dia; 3.5.1.4.1.11. Pré-instalado com sistema operacional “Microsoft Windows 10 Professional Edition”. 3.5.1.4.2. Equipamento “ESTAGAO DE MONITORAMENTO (MONITOR)” 3.5.1.4.2.1. Do fabricante “LG ELECTRONICS BR”, modelo “UH7F-B”; 3.5.1.4.2.2. Possui tela ("Display") de tamanho padrao 55 pol., relagado de aspecto 16:9; 3.5.1.4.2.3. Capacidade maxima de resolugao nativa de 3840px x 2160px (UHD); 3.5.1.4.2.4. Suporte a regime de operacao 24h/dia; 3.5.1.4.2.5. Possui as seguintes entradas para conexao de dispositivos: 3.5.1.4.2.5.1. 3 (trés) entradas tipo HDMI; 3.5.1.4.2.5.2. 1 (uma) entrada tipo DP ("Display Port"); 3.5.1.4.2.5.3. 1 (uma) entrada tipo DVI-D; 3.5.1.4.2.5.4. 2 (duas) entradas USB 2.0; 3.5.1.4.2.6. Temperatura de trabalho entre 0°C e 40°C, e umidade de trabalho (RH) entre 10% e 80%; 3.5.1.4.2.7. Alimentagao com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz; 3.5.1.4.2.8. Consumo de energia da ordem de 110W (tipico) e 160W (maximo); 3.5.1.4.2.9. Peso estimado de 19Kg; 30').
source_page('doc_ocs_389_2025',31,'apés, Ostensivo 3.5.1.4.2.10. Responsavel pela exibigao de imagens produzidas pelo equipamento "ESTACAO DE MONITORAMENTO (GABINETE)", estando conectado por 2 (duas) de suas portas HDMI; 3.5.1.5. Subcategoria “COMUTADOR DE REDE” 3.5.1.5.1. Equipamento “COMUTADOR DE REDE (“SWITCH”) 3.5.1.5.1.1. Da marca TP-LINK, modelo "TL-SG2210P"; 3.5.1.5.1.2. Possui 2 slots tipo SFP, com capacidade maxima IEEE 802.3ab ("Gigabit Ethernet"), e 8 portas com conector RJ45, também tipo "Gigabit Ethernet", com suporte a IEEE 802.3at ("Ethernet PoE"); 3.5.1.5.1.3. Adaptador de energia externo AC/DC com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz, e saida DC regulada de 54V com 1.3A; 3.5.1.5.1.4. Consumo de energia da ordem de 76.5W com todos os dispositivos conectados as portas RJ45; 3.5.1.5.1.5. Temperatura de trabalho entre 0°C e 40°C; 3.5.1.5.1.6. Armazenados em caixas de protegao metalica, nao instalados em regiao aberta; 3.5.1.5.1.7. Responsavel, ao mesmo tempo, pela conexao de rede e alimentacao elétrica da(s) "CAMERA(s) DIGITAL(IS) DOMO", descritas no item 3.5.1.1.1; 3.5.2. Categoria “SOFTWARE”: 3.5.2.1. Subcategoria “APLICACAO DE CFTV”: 3.5.2.1.1. Aplicagao “HIKCENTRAL PROFESSIONAL”: 3.5.2.1.1.1. Do fabricante “HIKVISION CHINA”; 3.5.2.1.1.2. Aplicagado responsavel pelo gerenciamento da solugao de CFTV como um todo, tendo conexées ldgicas com os ativos da categoria “HARDWARE”, subcategorias "DISPOSITIVO DE CODIFICAGAO", "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (GABINETE)", e os demais ativos da categoria “SOFTWARE”, subcategoria “APLICACAO DE CFTV” ; 3.5.2.1.1.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-secundario, com esquema ativo-inativo; 31').
source_page('doc_ocs_389_2025',32,'apés, Ostensivo 3.5.2.1.2. Aplicagao “HIKCENTRAL PSTOR”: 3.5.2.1.2.1. Do fabricante “HIKVISION CHINA”; 3.5.2.1.2.2. Aplicagado responsavel pela gravacao de imagens oriundas dos ativos da categoria “HARDWARE”, subcategorias “DISPOSITIVOS DE CODIFICAGAO’ e “GRAVADOR DIGITAL’; 3.5.2.1.2.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-primario, com esquema ativo- ativo; 3.5.2.1.3. Aplicagao “ROSE REPLICATOR OVERSEAS FOR HIKVISION”: 3.5.2.1.3.1. Do fabricante “ROSE DATASYSTEMS INC’; 3.5.2.1.3.2. Responsavel pela organizagao do regime de trabalho da aplicagado “HIKCENTRAL PROFESSIONAL”, descrito no item 3.5.2.1.1.3; 3.5.2.1.3.3. Fornece a aplicagao caracteristicas de resiliéncia e disponibilidade, fornecendo transferéncia automatica para o servidor secundario, em caso de falha do primario; 3.5.2.2. Subcategoria “SISTEMA OPERACIONAL”: 3.5.2.2.1. Aplicagdo “WINDOWS SERVER 2016”: 3.5.2.2.1.1. Do fabricante “MICROSOFT CORP”; 3.5.2.2.1.2. Licenca especifica do tipo “Microsoft Windows Server 2016 Essentials Edition’; 3.5.2.2.1.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICAGAO”; 3.5.2.2.2. Aplicagao “WINDOWS 10 PROFESSIONAL”: 3.5.2.2.2.1. Do fabricante “MICROSOFT CORP”; 3.5.2.2.2.2. Licenga especifica do tipo “Microsoft Windows 10 Professional OEM”; 3.5.2.2.2.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “ESTACAO DE MONITORAMENTO”; 3.6. Dentro da solugao de CFTV existente, os componentes da categoria "HARDWARE", subcategoria "DISPOSITIVO DE CODIFICAGAO", equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", e da categoria “SOFTWARE”, subcategoria "APLICAGAO DE CFTV", foram fornecidos de 32').
source_page('doc_ocs_389_2025',33,'apés, Ostensivo modo que, devido a necessidade de atendimento das exigéncias previstas em Edital de contratagao a €poca, apresentassem na versao entregue personalizagdes (denominadas pelo fabricante como "customizagdes"), que foram realizadas por sua equipe técnica, apenas para atendimento destas exigéncias. Isto decorreu do fato que a solugao originalmente projetada e disponibilizada para “download” nao possuia esses recursos de forma nativa. A descrigao de cada uma das personalizagédes realizadas pelo fabricante é a seguinte: 3.6.1. A solugao é capaz de, para todos os equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", fisicamente instalados na LOCALIDADE A, efetuar a gravagaéo das imagens produzidas pelos mesmos em todos os equipamentos "SERVIDOR DE GRAVACAO E GERENCIAMENTO", ao mesmo tempo; 3.6.2. A solugdo é capaz de, para todos os equipamentos do tipo "DISPOSITIVO DE CODIFICAGAO", fisicamente instalados nas LOCALIDADES C, D e E, efetuar a gravagao das imagens produzidas pelos mesmos no equipamento "GRAVADOR DIGITAL", instalado na mesma LOCALIDADE da respectiva camera, e também em, pelo menos, 1 (um) dos equipamentos "SERVIDOR DE GRAVAGAO E GERENCIAMENTO", instalado na(s) LOCALIDADE(s) A ou B; 3.6.3. Todos os equipamentos ou aplicagdes componentes da solugao, com excegao de "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (MONITOR)", sao capazes de atualizar o horario com servidores de horario localizados na rede interna do BNDES, através de seus nomes do tipo “DNS”, registrados em servidores da mesma rede; 3.6.4. A aplicagado "HIKCENTRAL PROFESSIONAL" é capaz de enviar mensagens dentro do protocolo SYSLOG, definido RFC 5424 do IETF, para os servidores internos do BNDES, através de seus nomes internos, especificos para esse proposito; 3.6.5. Os equipamentos "CAMERA DIGITAL DOMO", "CAMERA DIGITAL CANHAO", "GRAVADOR DIGITAL", "SERVIDOR DE GRAVAGAO E GERENCIAMENTO" e "COMUTADOR DE REDE" sao capazes de atender as solicitagdes de status de funcionamento pelo protocolo SNMP, definido na RFC 1157 do IETF, utilizado pelos sistemas de monitoramento de ativos interno do BNDES; 33').
source_page('doc_ocs_389_2025',34,'apés, Ostensivo 3.6.6. Alguns equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO" foram instalados com uma interconexao, através de ligagao elétrica direta (contato "seco"), com o sistema de controle de acesso instalado em algumas das dependéncias do BNDES; 4. DESCRIGAO DOS SERVIGOS RELACIONADOS AO OBJETO DESTE DOCUMENTO DE ESPECIFICAGOES TECNICAS 4.1. CONDICOES GERAIS 4.1.1. O Objeto proposto deste Edital se destinara a suprir servigos para a solugao de CFTV atualmente implantada, conforme item 1.1. 4.1.2.Os servigos em especificagao a serem contratados deverao ser prestados em todos os equipamentos, softwares e componentes acessorios, tanto aqueles constantes do item 2.2, quanto aqueles que vierem a ser fornecidos ao BNDES, como parte da prestagao dos mesmos; 4.1.3. Os servigos a serem contratados deverao ser prestados nas instalagdes do BNDES, discriminadas no item 2, quando necessario, e a critério do BNDES; 4.1.4. Com relagao a comunicagao, os servigos deverao contar com: 4.1.4.1. Disponibilizagao pela CONTRATADA de meio confiavel de comunicagao, de modo a viabilizar 0 acionamento do servigo pelo BNDES, tendo sua formatagao definida pelo item 5.1.2; 4.1.4.2. Disponibilizagao pela CONTRATADA do requisito definido no item 4.1.4.1 em regime de disponibilidade de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados; 4.1.5. Cabera a CONTRATADA 0 custeamento de todas as despesas decorrentes da prestagao do servico descrito no item 4.1.4; 4.1.6. Os servigos a serem contratados se dividirao em 2 (dois) tipos: 4.1.6.1. SERVIGOS BASICOS, composto pelo servigo de SUPORTE TECNICO, descrito no item 4.2.1, e pelo servigo de MANUTENGAO CORRETIVA, descrito no item 4.2.2; 4.1.6.2. SERVICOS SOB DEMANDA, composto pelo servigo de REMANEJAMENTO DE ATIVOS, descrito no item 4.3.1; 4.1.7.A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos atendimentos solicitados pelo BNDES. Cabera a este profissional supervisionar os técnicos da 34').
source_page('doc_ocs_389_2025',35,'BNDES 3 | CONTRATADA responsaveis pelo andamento dos trabalhos. Este profissional sera o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos servigos prestados; 4.1.8. Cabera a CONTRATADA, sempre que disponivel, a instalagao ou atualizagao de todas as novas versées (“releases”) de seus componentes, disponibilizados pelo(s) fabricante(s), bem como a aplicagao de corregdes ("patches") dos “softwares” e “firmwares” instalados. Para qualquer atualizagao, o BNDES podera exigir a manutengao das personalizagées descritas no item 3.6; 4.1.9. A CONTRATADA devera se responsabilizar integralmente pela garantia da prestagao do servico de SUPORTE TECNICO, descrito no item 4.2.1, para a versdo de aplicagao fornecida pelo fabricante ao BNDES no momento atual, sendo vedado a CONTRATADA, consequentemente, a alegagao de impossibilidade dessa prestagao em fungao das personalizagées dos componentes da solugao de CFTV, e detalhadas no item 3.6; 4.1.10. A CONTRATADA devera fornecer diretamente ou disponibilizar 0 acesso as novas versdes, langamentos e corregdes dos ativos de “software”, descritos no item 3.5.2, durante todo o prazo de vigéncia do Contrato. 4.1.11. A realizagao das atividades decorrentes da prestagdo dos servigos, quando da necessidade de intervengao direta da CONTRATADA sobre o(s) ativo(s) listados no item 3.4, devera atender os seguintes critérios: 4.1.11.1. Podera ser realizada de forma PRESENCIAL, em qualquer das localidades descritas no item 2.1; 4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.; 4.1.12. Nao sera permitido a CONTRATADA o(s) atendimento(s) realizado(s) de modo distinto ao descrito no item 4.1.11 e subitens, exceto nos casos em que nao houver a necessidade de intervengao direta da CONTRATADA; 35').
source_page('doc_ocs_389_2025',36,'BNDES 3 | 4.1.13. A Contratada devera sempre que possivel enviar documentos digitais e assinados digitalmente, evitando 0 uso de documentos em papel. 4.2. SERVICOS BASICOS 4.2.1. SUPORTE TECNICO 4.2.1.1. O servigo de Suporte Técnico devera abranger um ou mais dos seguintes itens em atendimento realizado pela CONTRATADA: 4.2.1.1.1. Resolugaéo de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades da solugao; 4.2.1.1.2. Resolugao de duvidas relativas ao desempenho da solugao; 4.2.1.1.3. Atualizagao de versdes de todas as aplicagdes da categoria SOFTWARE, seja por obsolescéncia, descontinuidade ou vulnerabilidades de seguranga detectadas, com provimento de verses atualizadas, sem custo de licenciamento para o BNDES; 4.2.1.1.4. Mudangas na arquitetura da solugao implantada, tais como: 4.2.1.1.4.1. Instalagdo e ativagao de componentes armazenados em reserva técnica, com alteracao de topologia instalada, caso necessario, por deliberagao do BNDES; 4.2.1.1.4.2. Instalagao de programas adicionais as aplicagdes da categoria "SOFTWARE", subcategoria "SISTEMA OPERACIONAL", provendo servigos auxiliares como, por exemplo, "backup", monitoramento de disponibilidade e desempenho, geréncia remota etc., por deliberagao do BNDES; 4.2.1.1.4.3. Utilizagao de novo "hardware", fisico, podendo ser virtualizado, a ser provido pelo BNDES. 4.2.1.1.5. Verificagao das configuragées, garantindo que estao corretas e consistentes; 4.2.1.1.6. Implementagao de ajustes ou novas configuragdes na solucao; 4.2.1.2. A CONTRATADA podera ser instada a informar ao BNDES, quando solicitado, as datas de langamento de novas versdes de “softwares” e “firmwares’, com a descrigaéo de todas as modificagdes implementadas pelo fabricante da solugao implantada. Devera ser encaminhado também todo o material necessario a atualizagao da solugao implantada, considerando o(s) modo(s) 36').
source_page('doc_ocs_389_2025',37,'BNDES 3 | de instalagdo no BNDES, e a geragao de novas licengas, caso seja necessario gera-las para a implantagao de nova versao, sem custo adicional para o BNDES; 4.2.1.3. O BNDES podera realizar atualizagdes no software e hardware, com apoio da CONTRATADA, pala efetuar mudangas de topologia e melhorar a qualidade dos servigos. ACONTRATADA devera garantir a continuidade do suporte apés a atualizagao; 4.2.1.4. Todas as atividades exercidas no ambito do servico de suporte técnico e manutengao corretiva serao registrados através de abertura de CHAMADOS, conforme definido no item 5, estando com isso sujeito a aplicagao de Niveis de Servigo, especificados no item 6; 4.2.2. MANUTENGAO CORRETIVA 4.2.2.1. O servigo de Manutengao Corretiva dos componentes da solugao, descritos no item 2.2, sera feito de acordo com os padrées estabelecidos pelo fabricante de cada um dos componentes, e seguindo também padrées de seguranga e qualidade, bem como procedimentos e boas praticas que podem ser estabelecidos pelo BNDES; 4.2.2.2. O servigo de Manutengao Corretiva inclui quaisquer agdes necessarias para restabelecer 0 funcionamento adequado dos ativos do sistema de CFTV; 4.2.2.3. A CONTRATADA podera realizar, a critério do BNDES, a troca de algum equipamento defeituoso por equipamento substituto, de forma temporaria, desde que o substituto possua caracteristicas iguais ou superiores ao original; 4.2.2.3.1. O equipamento temporario, fornecido pela CONTRATADA, podera ou nao ser aceito como substituto, a critério do BNDES; 4.2.2.4. Caso seja necessaria a troca definitiva de algum equipamento defeituoso, devera ser entregue ao BNDES em seu lugar equipamento novo, com caracteristicas iguais ou superiores ao original, sem Onus para o BNDES; 4.2.2.4.1.O novo equipamento, fornecido pela CONTRATADA, se diferente do original, podera ou nao ser aceito como substituto, a critério do BNDES, de forma justificada; 4.2.2.4.2. O novo equipamento, fornecido pela CONTRATADA, em face do contrato em vigor, devera permanecer sob as mesmas condigées contratuais das que estado previstas neste documento; 37').
source_page('doc_ocs_389_2025',38,'BNDES ee 4.2.2.5. A CONTRATADA sera responsavel pelos servicos de transporte e remessa necessarios, seja na remocgao de equipamentos defeituosos ou no envio de equipamentos novos para substituigao; 4.2.2.6. A CONTRATADA devera executar a coleta de informagées, investigagao, diagndstico e resolugao do problema, com a emiss4@o de relatorio conclusivo; 4.2.2.6.1.O relatorio devera ser entregue de forma eletrénica e estar assinado digitalmente pelo técnico responsavel. Devera conter, minimamente: indicagao do equipamento em falha (tipo, modelo, fabricante); local exato da instalagao; motivo da falha (incluindo a causa raiz e outras falhas decorrentes dela); relagdo de pegas e partes substituidas, incluindo numero de série e numero de inventario, quando aplicavel; nome do técnico responsavel pelo trabalho; numero do chamado; indicagao se a mesma falha ocorreu no mesmo ou em outros equipamentos nos Ultimos 30 dias e agdes a serem implementadas para prevenir a ocorréncia de novas falhas. 4.2.2.7. Todas as adequa¢ées e os acessoérios necessarios para manuten¢ao da infraestrutura fisica e ldgica tais como: parafusos, buchas, jungdes, terminagdes, emendas, fiagdes, derivacdes, “software”, “firmware”, etc. deverao ser providenciados pela CONTRATADA, sem incumbéncia de qualquer 6nus adicional ao BNDES; 4.2.2.8. Nao sera permitida a retirada de pegas internas dos itens mantidos em estoque pelo BNDES para reparo de qualquer item ja instalado. 4.3. SERVICOS SOB DEMANDA 4.3.1. REMANEJAMENTO DE ATIVOS 4.3.1.1. O BNDES podera solicitar a CONTRATADA, a qualquer tempo durante a vigéncia do Contrato a ser celebrado, o servigo de REMANEJAMENTO DE ATIVOS, consistindo na alteragao de localidade ou local de instalagado de qualquer dos ativos da categoria "HARDWARE", descritos no item 3.2. Este remanejamento inclui a desinstalagao fisica e légica do ativo de seu ambiente de instalagao atual, assim como a reinstalacao fisica e l6gica do mesmo em novo local, definido pelo BNDES, de forma que continue operando de modo idéntico a como operava no local de instalagado anterior; 38').
source_page('doc_ocs_389_2025',39,'BNDES 3 | 4.3.1.2. Cada servigo de Remanejamento de Ativos devera ser tratado pela CONTRATADA como um CHAMADO de prioridade BAIXA, cuja descrigao se encontra no item 5.2; 4.3.1.3. A solicitagéo de Remanejamento de Ativos devera discriminar os equipamentos a serem remanejados, bem como sua localizacao atual e futura, além da data prevista para a atividade, de forma que este servico possa ser planejado, tanto pelo BNDES quanto pela CONTRATADA; 4.3.1.4. O remanejamento podera ocorrer de duas formas: 4.3.1.4.1.1. Remanejamento Interno, ou seja, a movimentagao dar-se-a dentro de uma das localidades do BNDES, descritas no item 2.1, apenas em areas diferentes da mesma localidade; 4.3.1.4.1.2. Remanejamento Externo, ou seja, entre duas localidades distintas, desde que constantes do mesmo item 2.1; 4.3.1.4.1.2.1.Em caso de Remanejamento Externo, caberaé a CONTRATADA as custas de execucao segura do transporte dos ativos a serem remanejados, bem como também cabera a CONTRATADA a tomada das devidas providéncias para embalagem e armazenamento dos ativos, ainda dentro das dependéncias do BNDES, de modo a manté-los protegidos durante o transporte; 4.3.1.5. Ao BNDES cabera 0 fornecimento da infraestrutura elétrica no local de destino, que seja similar a do local de origem, de forma a viabilizar 0 servigo de remanejamento; 4.3.1.6. Qualquer recurso adicional, decorrente daquele descrito no item 4.3.1.5, para a realizagao do servigo, correra sem 6nus para o BNDES; 4.3.1.7. Apés a autorizagao, pelo BNDES, de fechamento do respectivo CHAMADO, e recebimento de Termo de Recebimento de Remanejamento, a CONTRATADA podera incluir no préximo faturamento, o valor do remanejamento, conforme precificado na planilha de pregos do item 17.1. 5. TRATATIVAS PARA ABERTURA DE CHAMADO 5.1. Quaisquer dos servigos a que se refere o Objeto desta contratagao, da forma como descrito no item 4, serao univocamente identificados através de abertura de um pedido de servigo, em cuja vigéncia do contrato sera denominado como CHAMADO, onde cada um sera regido pelas seguintes regras: 39').
source_page('doc_ocs_389_2025',40,'apés, Ostensivo 5.1.1. Cada CHAMADO que for registrado, tanto pela CONTRATADA, quanto pelo BNDES, devera possuir, no minimo, os seguintes elementos obrigatdrios: 5.1.1.1. CODIGO DE IDENTIFICAGAO, que devera ser identificador Unico para cada CHAMADO durante, pelo menos, toda a vigéncia do Contrato; 5.1.1.2. DESCRITIVO, que devera armazenar a descrigao resumida do propdsito da abertura do chamado; 5.1.1.3. SEVERIDADE, para registro de um dos niveis, definidos no item 5.2, conforme a urgéncia ou impacto do CHAMADO a ser aberto; 5.1.1.4. DATA DE ABERTURA, registrada em formato de dia do ano, hora e minuto, em que o chamado foi aberto; 5.1.1.5. DATA DE ENCERRAMENTO, registrado da mesma forma que a DATA DE ABERTURA; 5.1.2. A CONTRATADA devera dispor de, no minimo, 1 (um) dos seguintes instrumentos para que 0 BNDES possa formalizar 0 registro (e consequente abertura) de un CHAMADO: 5.1.2.1. Através de um numero telefénico, fixo (nado mével), localizado no Brasil; 5.1.2.2. Através de portal web, na internet, com acesso regulado por autenticacao, a ser fornecida pela CONTRATADA, para que o BNDES possa utilizar. 5.1.2.2.1.O BNDES podera solicitar até 5 (cinco) usuarios de acesso autenticado distintos, para utilizagao do instrumento definido no item 5.1.2.2; 5.1.3. No momento da abertura de um CHAMADO, cabera ao BNDES informar a CONTRATADA os elementos DESCRITIVO (descrito no item 5.1.1.2) e SEVERIDADE (descrito no item 5.1.1.3). De modo a evitar divergéncias de horarios, no caso de chamados por telefone, o BNDES podera também informar a DATA DE ABERTURA (descrito no item 5.1.1.4); 5.1.4. Ao registrar a abertura de um CHAMADO, a CONTRATADA devera informar ao BNDES, imediatamente, o CODIGO DE IDENTIFICAGAO (descrito no item 5.1.1.1); 5.1.5. Em quaisquer das formas descritas no item 5.1.2, cabera unicamente a CONTRATADA 0 controle do funcionamento dos recursos oferecidos, nao podendo ser considerado uma falha no(s) mesmo(s) um impeditivo para que o chamado nao seja aberto, ou seja, em caso de indisponibilidade do(s) 40').
source_page('doc_ocs_389_2025',41,'recurso(s) disponibilizado(s) no item 5.1.2, sera considerada como sendo de abertura do(s) respectivo(s) chamado(s) a data e a hora em que a falha foi detectada pelo BNDES; 5.1.6. A CONTRATADA devera disponibilizar uma matriz de escalonamento (“escalation list’) para 0 BNDES, de modo que a CONTRATADA possa ser contactada em caso de incidentes graves ou falha no funcionamento dos canais de atendimento; 5.2. A titulo de exemplificagao, alguns dos critérios que serao utilizados pelo BNDES para a classificagao da SEVERIDADE dos chamados, no instante de sua abertura, sao apresentados na Tabela, a seguir: SEVERIDADE | DESCRICAO EXEMPLOS 1) Indisponibilidade na visualizagao de todas em CHAMADOS referentes a falhas na solugdo que | cameras, de qualquer localidade; 2) Falha na resultem em indisponibilidade dos servigos no gravagao de todas as cameras, de qualquer ALTA ambiente de produgao, para qualquer localidade. | localidade; 3) Falha que deixe indisponivel a Falhas que afetem simultaneamente 3 (trés) ou | reprodugao de todas as cameras, de qualquer mais cameras também serao consideradas de localidade; 3) Falha simultanea em trés ou mais severidade ALTA. cameras, em virtude de falha de hardware ou software. CHAMADOS referentes a falhas na solugao que | 1) Falha na gravagao de um dos gravadores; 2) . nao resultem em indisponibilidade dos servigos | Falha total em duas das cameras de uma das MEDIA no ambiente de produgao, mas que resultem em | localidades. degradacao dos servigos ou perda do sistema de alta disponibilidade da solugao. CHAMADOS nfo relacionados a 1) Solicitagao de Remanejamento de uma indisponibilidade ou degradagao do desempenho | camera para outro local; 2) Questionamento BAIXA do ambiente de produgao, Remanejamento de sobre a capacidade de um dos componentes da cameras, CHAMADOS relativos a solugao; 3) Solicitagao de troca de uma questionamentos técnicos. determinada configuragao em todas as cameras; Tabela D - Classificagao de Severidade de Chamados 5.3. ACONTRATADA devera informar sobre a finalizagao de cada atendimento de un CHAMADO, porém, a finalizagao do cada CHAMADO s6 ocorrera com anuéncia formal da equipe técnico do BNDES; 5.3.1. Caso o BNDES concorde com a finalizagao do chamado, valera como data e hora de término aquela na qual a Contratada informou que o chamado foi concluido. 5.4. Ao pedir a finalizagéo de um chamado, a CONTRATADA devera também incluir laudo técnico contendo, no minimo: 5.4.1. Os seguintes elementos contidos nos subitens do item 5.1.1: CODIGO DE IDENTIFICAGAO (item 5.1.1.1), DESCRITIVO (item 5.1.1.2), SEVERIDADE (5.1.1.3) e DATADE ABERTURA (item 5.1.1.4); 41').
source_page('doc_ocs_389_2025',42,'5.4.2. Resumo de identificagao do defeito ou problema encontrado, contendo também a identificagado univoca do(s) componente(s) que apresentou(aram) problema(s). Caso seja um chamado de Suporte Técnico, resumo do que foi feito ou resposta a respectiva consulta; 5.4.3. Em caso de CHAMADO de Manutengao Corretiva, envio de relagado detalhada das evidéncias colhidas, solugdes de contorno e das providéncias adotadas, de modo a gerar base de conhecimento para aplicagao na solugao em caso de repeti¢ao da(s) falha(s) no futuro. 6. ACORDO DE NiVEIS DE SERVICO 6.1. Na abertura de um CHAMADO, o BNDES ira classifica-lo segundo os critérios previstos do item 5.2, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo obrigatoriamente observar os prazos de atendimento decorrentes da SEVERIDADE previamente determinada; 6.2. Para cada nivel de SEVERIDADE de CHAMADO, descrito no item 5.2, sera definido seu TEMPO MAXIMO DE ATENDIMENTO INICIAL, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE ATENDIMENTO INICIAL ALTA Até 4 (quatro) horas corridas da abertura do chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 5 (cinco) dias corridos da abertura do chamado Tabela E - Prazos Maximos para Atendimento Inicial 6.3. No item 6.2, a coluna "TEMPO MAXIMO DE ATENDIMENTO INICIAL" contera o valor de tempo maximo tolerado para que seja dado o primeiro atendimento, relativo a resolugao do CHAMADO; 6.4. Para cada nivel de SEVERIDADE do CHAMADO sera definido seu TEMPO MAXIMO DE RESOLUGAO, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE RESOLUCAO ALTA Até 12 (doze) horas corridas da abertura do chamado MEDIA Até 3 (trés) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado Tabela F - Prazos Maximos de Encerramento por Severidade 6.5. No item 6.4 a coluna "TEMPO MAXIMO DE RESOLUGAO" contera o valor de tempo maximo tolerado para resolugao definitiva do evento que originou o CHAMADO; 42').
source_page('doc_ocs_389_2025',43,'BNDES 3 | 6.6. Ao Gestor de Contrato designado pelo BNDES, bem como a seus prepostos, designados para a Fiscalizagao Técnica, serao permitidas as seguintes modificagdes nos atributos de qualquer CHAMADO: 6.6.1. Suspensao ou Interrupgao da contagem de tempo no decorrer do atendimento do CHAMADO, por prazo determinado ou indeterminado, a critério do BNDES ou por solicitagao da CONTRATADA, desde que apresente justificativa plausivel; 6.6.1.1. A justificativa a ser apresentada pela CONTRATADA para a suspens€o solicitada devera comprovar, de forma inequivoca, que a impossibilidade de realizagao do servigo descrito para o CHAMADO tenha ocorrido por decisdéo do BNDES, ou por evento externo, nao relacionado as atividades da CONTRATADA no decorrer dos atendimentos; 6.6.1.2. Ao fim da Suspensao ou Interrup¢ao, o tempo remanescente para resolugao do CHAMADO sera obrigatoriamente o mesmo de quando do inicio da Suspensao ou Interrupgao; 6.6.2. Extensao do tempo de atendimento do CHAMADO, por prazo nao maior do que o tempo maximo de resolugao definido paraa SEVERIDADE atual do CHAMADO, e apos apresentacao de justificativas formais da CONTRATADA e aceite do BNDES; 6.6.2.1. Caso um CHAMADO tenha seu tempo de atendimento estendido em momento posterior ao TEMPO MAXIMO DE RESOLUGAO definido para o mesmo, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e o momento em que a Extensao de Tempo de Atendimento efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7. 6.6.3. Alteragao de SEVERIDADE do CHAMADO, nos casos em que se entender que as premissas e condigdes que levaram a classificagao de SEVERIDADE mudaram, conforme item 5.2; 6.6.3.1.Em caso de alteragao de SEVERIDADE de um CHAMADO, sera ignorado o tempo remanescente para a resolugao do mesmo, passando a ser considerado como prazo 0 TEMPO MAXIMO DE RESOLUGAO DO CHAMADO definido para a nova SEVERIDADE, conforme definido no item 6.4, contado a partir do momento em que a nova SEVERIDADE foi atribuida; 43').
source_page('doc_ocs_389_2025',44,'apés, Ostensivo 6.6.3.2. Caso um CHAMADO tenha sua SEVERIDADE alterada apds seu TEMPO MAXIMO DE RESOLUGAO ja ter se expirado, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e © momento em que a alteragao de SEVERIDADE efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7. 6.7. Todo CHAMADO em que tenha sido apurado que 0 TEMPO MAXIMO DE RESOLUGAO DE CHAMADO ja esteja ultrapassado, sem que haja qualquer tipo de Suspensao ou Extensao desse prazo, estara automaticamente em estado de descumprimento de Nivel de Servigo; 7. AJUSTES DE PAGAMENTO 7.1. Na hipdtese do nao atendimento dos Niveis de Servicgo estabelecidos no item 6.2, “TEMPO MAXIMO DE ATENDIMENTO INICIAL”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver SEUSS descumprimento) , ALTA Redugao de 3% (cinco por cento) do pagamento referente ao Valor Mensal do Servigo. MEDIA Redugao de 2% (dois por cento) do pagamento referente ao Valor Mensal do Servigo. BAIXA Redugao de 1% (um por cento) do pagamento referente ao Valor Mensal do Servigo. Tabela G - Ajustes de Pagamento por nao cumprimento do prazo de Atendimento Inicial 7.2. Adicionalmente, na hipdtese do nao atendimento dos Niveis de Servico estabelecidos no item 6.4, “TEMPO MAXIMO DE RESOLUGAO”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: SEVERIDADE Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver descumprimento) ALTA Redugao de 0,5% (um por cento) do pagamento referente ao Valor Mensal do Servigo para cada hora corrida, ou fragdo de hora, do descumprimento do Nivel de Servigo. MEDIA Redugao de 4% (oito por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. BAIXA Redugao de 1% (dois por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. Tabela H - Ajustes de Pagamento por nao cumprimento do Tempo Maximo de Resolugao 44').
source_page('doc_ocs_389_2025',45,'BNDES ee 7.3. O ajuste de pagamento mensal maximo é de 30% (trinta por cento). Caso o somatorio dos percentuais de ajuste, relacionado aos servigos, ultrapasse 0 maximo definido do Valor Mensal de Pagamento referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a multa prevista no item 8.1, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo: 7.3.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES; 7.3.2. A CONTRATADA tenha, durante 3 (trés) meses, consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado 0 ajuste maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servi¢o prestado. 7.4. Os descontos de ajuste serao efetuados na fatura mensal que corresponde ao més de competéncia quando o nivel de servico foi violado, ou em faturas posteriores, de forma retroativa; 7.4.1. Em cada CHAMADO, a partir do momento em que incide o descumprimento dos Niveis de Servico estabelecidos no item 6.2, incidira o desconto relativo, sobre o Valor Mensal de Pagamento; 7.4.2. Em cada CHAMADO, a partir do momento em que se encontra em descumprimento dos Niveis de Servico estabelecidos no item 6.4, incidira 0 desconto relativo, a ser apurado pelo tempo total onde o CHAMADO permaneceu em descumprimento, sobre o Valor Mensal de Pagamento; 7.5. Ao se realizar a apuragao mensal dos Niveis de Servigo, durante a vigéncia do Contrato, para cada CHAMADO que se encontrou, ou ainda se encontra, em situagao de descumprimento das metas estabelecidas no item 6.4, sera aplicado o desconto relativo ao Ajuste de Pagamento, conforme definido no item 7.4.2, da seguinte forma: 7.5.1. O momento inicial da contagem de tempo de descumprimento sera: 7.5.1.1. Adata e hora em que se expira o prazo definido pelo TEMPO MAXIMO DE RESOLUGAO do CHAMADO, quando ele entrou em descumprimento no més de apuragao, ou; 7.5.1.2.0 primeiro dia do més em apuragao, as 00:00h, para CHAMADOS que entraram em descumprimento no més anterior. 7.5.2. O momento final da contagem de tempo de descumprimento sera: 45').
source_page('doc_ocs_389_2025',46,'BNDES 3 | 7.5.2.1. A data e hora de fechamento do CHAMADO, caso ele tenha sido FECHADO no més em apuracao, ou; 7.5.2.2. O ultimo dia do més, as 23:59h, caso o CHAMADO ainda esteja ABERTO; 7.6. Os descontos de Ajuste incidiraéo SOMENTE no Valor de Pagamento Mensal referente as localidades afetadas pelo descumprimento. 8. PENALIDADES 8.1.Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigagdes contratuais ou legais, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades: 8.1.1. Adverténcia; 8.1.2. Multa de 0,5% (meio por cento) a 4% (quatro por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nivel de servico estabelecidos enseje ajustes de pagamento superiores aos limites previstos para ajustes de pagamento, definidos no item 7.3; 8.1.3. Multa de 4% (quatro por cento) a 10% (dez por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagées contratuais, nado previstas nos itens acima; e 8.1.4. Suspensao temporaria de participagao em licitagdes e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infracao cometida. 8.2.Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA o contraditério e a ampla defesa; 8.3. A aplicagado das sangées previstas nao impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo. 9. CONDICOES DE PAGAMENTO 9.1. Serao observados os seguintes procedimentos de aceite e pagamento: 9.1.1. Termo de Recebimento do Remanejamento, a ser emitido pelo BNDES apoés o término de um CHAMADO de Remanejamento de um ou mais Ativos, descritos no item 2.2, e para pagamento. 46').
source_page('doc_ocs_389_2025',47,'BNDES 3 | 9.1.1.1. O pagamento referente aos remanejamentos sera realizado apés a emissao de cada Termo de Recebimento do Remanejamento, correspondente ao valor unitario de cada remanejamento para a respectiva localidade (itens da Planilha de Formagao de Pregos: A2A, A2B, A2C, A2D, A2E, B2A, C2A, C2B, D2A, D2B, E2A ou E2B). 9.2. Demais condigées de pagamento: 9.2.1. Adata base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do Ultimo més de prestagao dos Servigos cobrados proporcionalmente ao tempo de prestagao dos Servicos; 9.2.2. Para toda efetivagao de pagamento, o BNDES devera receber a nota fiscal e/ou fatura, segundo procedimentos internos do Banco, a serem informados, com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento. Deve ainda indicar o numero do Contrato e do Pedido, a serem informados pelo BNDES; 9.2.3. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com 0(s) valor(es) correto(s), ou comprovar a corregao do(s) valor(es) contestado(s) pelo BNDES; 9.2.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada acorregao dos valores, sera facultado 4a CONTRATADA emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 10. VISTORIA 10.1. Cada empresa licitante podera vistoriar, opcionalmente, em quaisquer das Unidades Funcionais, descritas no item 2, nos locais especificos onde o sistema CFTV atualmente instalado encontra algum de seus itens, de modo a melhor compreender a estrutura de solugao implantada; 47').
source_page('doc_ocs_389_2025',48,'BNDES 3 | 10.2. As vistorias serao realizadas entre 10h e 18h, em dias Uteis, de segunda a sexta, devendo ser previamente agendadas através do e-mail licitacoes.infra@bndes.gov.br, com antecedéncia minima de 2 (dois) dia uteis; 10.3. A solicitagao de agendamento devera conter: 10.3.1. Dados de identificagao da empresa licitante, a saber: nome ou razao social, e CNPJ; 10.3.2. Dados de identificagao de seu empregado representante, bem como eventuais auxiliares, a saber: nome e CPF; 10.4. Sera permitida a realizagao de Vistoria até, no maximo, o dia util anterior 4 data da sessao publica inaugural; 10.5. Na vistoria, o representante devera visitar pessoalmente os ambientes e devem: 10.5.1. Observar os tipos, modelos, licengas e numeros de séries de hardwares e softwares que compéem o sistema de CFTV; 10.5.2. Locais de instalagdes de cameras, servidores e demais dispositivos, descritos no item 2.1; 10.5.3. Infraestrutura de instalagao: cabeamento de rede, conectorizagao, montagem em “Data Center” etc.; 10.5.4. Observar as caracteristicas, configuragdes e funcionamento do sistema CFTV, onde aplicavel; 10.5.5. Observar estado de conservacao dos componentes de hardware do sistema CFTV; 10.5.6. Efetuar exames e medicdes que julgarem necessarios, onde aplicavel e permitido; 10.5.7. Sanar todas as eventuais duvidas necessarias a prestacao dos servi¢gos; 10.5.8. Obter demais informagées que a licitante entender necessarias para a elaboragao da proposta de prego; 10.6. O Licitante declarado como vencedor do certame que eventualmente nao tiver realizado a Vistoria em quaisquer das Unidades Funcionais, mencionadas no item 10.1, nao podera alegar qualquer desconhecimento de caracteristica(s) da solugado que impossibilite(m) a perfeita compreensao do Objeto, bem como a integral execucao contratual nos termos previstos nas Especificagdes Técnicas. 10.7. Nao sera permitia a subcontratagao de nenhum servico objeto desta contratagao. 11. PROPOSTA DE PREGOS 48').
source_page('doc_ocs_389_2025',49,'apés, Ostensivo 11.1. O Licitante devera cotar, em valores unitarios, mensais e globais, os valores relativos aos Servicos definidos no Objeto deste certame, acrescidos de eventuais custos mensais e globais, que sejam obrigatorios para o licenciamento de todos os componentes da solucao implantada, e necessarios a operacao plena do conjunto, de acordo com as exigéncias especificadas nestas Especificagées Técnicas e seus anexos. 11.2. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha constante do edital cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), cabendo a equipe do BNDES, responsavel pela analise técnica das propostas, a validacgao dos resultados dos calculos apresentados pela licitante. 11.3. As descrigdes constantes da Planilha de Formagao de Precos (cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), estao apresentadas sob forma resumida, sendo obrigatoria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos. 11.4.0 Valor Global da Proposta Comercial correspondera ao somatdrio dos valores dos servigos, conforme consta na Planilha de Formagao de Pregos, contida no edital, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes). 11.5. As Licitantes nao poderao alterar a estrutura da Planilha de pregos, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes). 11.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressGes técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de pregos ou qualquer outra condi¢ao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$). 11.7. A Proposta devera ter prazo de validade n€o inferior a 60 dias corridos, a partir da data de abertura das propostas. 12. DOCUMENTAGAO PARA HABILITAGAO DE LICITANTE: 12.1. Considerando a relevancia dos servigos para o BNDES, serao exigidos os indices econdémico- financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral 49').
source_page('doc_ocs_389_2025',50,'apés, Ostensivo (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, 0 Licitante devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor anual da contratagao. 12.2. Atestado de Capacidade Técnica, emitido por um ou mais clientes do Licitante, contendo as seguintes caracteristicas: 12.2.1. Emitido em nome do Licitante, e contendo a Razao Social e o CNPJ do mesmo; 12.2.2. Emitido por pessoa juridica de direito publico ou privado, contendo o CNPW e Razao Social da mesma, e também de seu agente emissor, com nome e CPF; 12.2.3. Apresentar de forma clara os dados de contato com a emissora, de modo a permitir sua validagao; 12.2.4. Apresentar indicacao clara e inequivoca de que ja tenha firmado contrato com o Licitante, indicando que exerce, ou ja exerceu, a prestagao de servigos de manutengao em sistema de CFTV (videomonitoramento), atendendo aos seguintes requisitos: 12.2.4.1. Manutengao de parque de CFTV com, no minimo, 60 (sessenta) cameras, 0 que corresponde aproximadamente a 50% (cinquenta por cento) do total de cameras cuja manutengao é objeto desta contratagao; 12.2.4.2. Exercicio da atividade mencionada no item 12.2.4.1 pelo periodo minimo de 1 (um) ano, de forma continua e sem ressalvas quanto a qualidade do servico prestado. 12.2.5. Nao poderao ser somados atestados para comprovacao dos requisitos exigidos no item 12.2.4; 13. DOCUMENTAGAO ACEITAGAO DE PROPOSTA: 13.1. O LICITANTE detentor da melhor Proposta devera apresentar os documentos abaixo descritos, de modo a ter sua Proposta aceita: 13.1.1. Apresentar a Planilha de Pregos, conforme modelo constante nesse Edital, cujo arquivo encontra- se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes); 13.1.2. Caso o Licitante detentor da melhor Proposta nao seja o prdprio fabricante principal da solugao atualmente integrante do Objeto destas Especificagdes Técnicas ("HIKVISION CHINA CO"), devera ser apresentada Declaragao do proprio Licitante, informando que é credenciado junto ao fabricante e 50').
source_page('doc_ocs_389_2025',51,'BNDES 3 | que nao obteve vantagens comerciais junto ao fabricante (registro de oportunidade). O BNDES realizara confirmagao pelo "site" do fabricante, e podera realizar as diligéncias que entender necessarias para a comprovacgao 14. VIGENCIA CONTRATUAL 14.1. A vigéncia do Contrato a ser celebrado com a vencedora do certame devera ser de 60 (sessenta) meses, a contar da data de assinatura do Contrato. 15. REAJUSTE 15.1. O reajuste sera efetivado pela aplicagao do indice de Custo da Tecnologia da Informagao (ICTI), divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui- lo, como forma de compensacao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da respectiva proposta, de acordo com a Lei n° 10.192, de 14 de fevereiro de 2001. 15.2. Somente serao corrigidas as parcelas referentes aos servicos abertos apds a data-base do reajuste, observando-se que, caso os atendimentos de algum CHAMADO ainda nao tenham sido concluidos, por decorréncia de atraso atribuivel a CONTRATADA, nao sera devida a atualizagao dos pregos. 15.3. O reajuste observara a legislagao vigente e a disciplina contratual adotada pelos instrumentos padrao da Area de Administragao do BNDES. 16. OBRIGAGOES ESPECIAIS DA CONTRATADA 16.1. Além de outras obrigagdes estabelecidas neste documento, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei n° 13.303/2016, constituem obrigagdes da CONTRATADA: 16.1.1. Manter, durante toda a vigéncia do Contrato, o “escalation list’, para o servigo de suporte, atualizado até o nivel de diregao da empresa; 51').
source_page('doc_ocs_389_2025',52,'BNDES 3 | 16.1.2. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto devera comparecer ao BNDES para reuniées presenciais sempre que requerido pelo Gestor do Contrato; 16.1.2.1.O BNDES podera fazer a solicitagao, a que se refere o item 16.1.2, através de CHAMADO com severidade BAIXA, conforme a tabela do item 5.2. 16.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucao e resultados obtidos na prestagao de servicos, inclusive apés o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados; 16.1.4. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item anterior; 16.1.5. Nao efetuar a compilagdo reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por for¢a do servico; 16.1.6. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido; 16.1.7. Indicar seus dados de enderego, telefone e enderego de correio eletrénico, mantendo-os atualizados perante o BNDES durante toda a vigéncia do Contrato; 16.1.8. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto; 16.1.9. Além das obrigagdes usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informacées atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017; 16.1.10. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade — Modelo B (Profissionais)] assinado pelos profissionais; 52').
source_page('doc_ocs_389_2025',53,'BNDES ee 16.1.11. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA, conforme a tabela do item 5.2); 16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado; 16.1.13. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagao ou 0 acompanhamento do BNDES nfo excluira ou reduzira essa responsabilidade da CONTRATADA; 16.1.14. Recrutar e empregar pessoal devidamente habilitado na execugao dos _ servicos, responsabilizando-se, integralmente, pelo cumprimento das leis e normas especificas, em especial as normas de regulamentagao do Ministério do Trabalho e Emprego (MTE), vigentes sobre satide, higiene, seguranca do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possiveis subcontratados) trabalhem com equipamento de protegao individual (EPI), tais como: capacetes, botas, luvas, capas, dculos, cintos e equipamentos adequados para cada tipo de servigo. O BNDES podera paralisar os servigos enquanto tais empregados nao estiverem protegidos. O énus da paralisacao correra por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providéncias e obrigagdes estabelecidas na legislagao especifica de acidentes de trabalho, quando, em ocorréncia da espécie, forem vitimas os seus empregados no desempenho dos servicgos ou em conexao com eles, ainda que acontecidos nas dependéncias do BNDES. Todo acidente que eventualmente ocorrer devera ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuara sendo Unica e exclusivamente da CONTRATADA. 17. VALOR ESTIMADO DA LICITAGAO 17.1. Apés pesquisa de mercado, foram apurados Valores Unitarios e Global estimados, e descritos na Planilha de Formagao de Precos, disponivel no site do BNDES. O valor global maximo estimado foi de R$1.822.545,20 (um milhao, oitocentos e vinte de dois mil, quinhentos e quarenta e cinco reais e vinte centavos). 53').
source_page('doc_ocs_389_2025',54,'17.2. Serao desclassificadas as propostas com valores totais de suporte e remanejamento (itens ATG, BTG, CTG, DTG e ETG) e valor global (VGP)'' superiores aos estimados na tabela abaixo, as que contenham valores manifestamente inexequiveis, assim entendidas como aquelas que apresentem pregos global ou unitario simbdlicos, irrisérios ou de valor zero, incompativeis com os precgos dos insumos de mercado, acrescidos dos respectivos encargos. Valor global estimado R$1.822.545,20 17.3 Sera adotado o modo de disputa aberto e fechado. 18. PLANILHAS DE PREGOS O arquivo encontra-se disponivel no site do BNDES (www.bndes.gov.br/licitacoes). Especificacées Técnicas - Anexo |.A ‘A discriminagao desses itens esta na planilha de precos que esta disponivel no site do BNDES , bem como podera ser disponibilizada para os licitantes que assim solicitarem através do e-mail licitacoes@bndes.gov.br 54').
source_page('doc_ocs_389_2025',55,'ANEXO II: PROPOSTA PREGÃO ELETRÔNICO Nº 024/2025 ± BNDES LICITANTE: BASITEL TELECOMUNICAÇÕES LTDA ± EPP CNPJ: 05.279.933/0001-83 ENDEREÇO: R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ 28800-000 TELEFONE: (24) 988088952 E-MAIL: clecio@basitel.com.br REPRESENTANTE LEGAL: FLÁVIO DE SÁ TABOADA NACIONALIDADE: BRASILEIRO ESTADO CIVIL: CASADO PROFISSÃO: EMPRESARIO FUNÇÃO NA SOCIEDADE: DIRETOR TÉCNICO OPERACIONAL RG: 6087S101MTPSRJ CPF: 041.486.417-45 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ): RAZÃO SOCIAL:BASITEL TELECOMUNICAÇÕES LTDA ± EPP CNPJ: 05.279.933/0001-83 ENDEREÇO: R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ ± 28800-000 DESCRIÇÃO DO OBJETO OFERTADO: prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme as especificações do edital e seus anexos. Obs: A planilha em formato excel será disponibilizada no site do BNDES, bem como poderá ser requerida através do e-mail licitacoes@bndes.gov.br. O Licitante BASITEL TELECOMUNICAÇÕES LTDA - EPP declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$1.188.000,00 (Um milhão cento e oitenta e oito mil reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) anexa. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
source_page('doc_ocs_389_2025',56,'Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante BASITEL TELECOMUNICAÇÕES LTDA ± EPP informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro/RJ, 11 de setembro de 2025. FLAVIO DE SÁ TABOADA DIRETOR TÉCNICO OPERACIONAL Assinado de forma BASITEL Assinado de forma FLAVIO DE digital por FLAVIO digital por BASITEL SA DE SA TELECOMU TELECOMUNICACOE TABOADA:041486 NICACOES SLTDA:05279933000 TABOADA:0 41745 LTDA:05279 183 4148641745 Dados: 2025.09.11 17:14:16 -03''00'' Dados: 2025.09.11 933000183 17:14:49 -03''00''').
source_page('doc_ocs_389_2025',57,'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( $ %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( $ $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 $ % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 $ & 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6(59,''25 ''( $3/,&$d 2 0(16$/ 5 5 $ '' 683257( 7e&1,&2 ( 0$187 &255(7,9$ (67$d 2 ''( 021,725$0(172 0(16$/ 5 5 $ ( 683257( 7e&1,&2 ( 0$187 &255(7,9$ 021,725 ''( 9,''(2 0(16$/ 5 5 $ ) 683257( 7e&1,&2 ( 0$187 &255(7,9$ &2087$''25 ''( 5(''( 0(16$/ 5 5 $ * 683257( 7e&1,&2 ( 0$187 &255(7,9$ $3/,&$d 2 ''( &)79 0(16$/ 5 5 $ + 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6,67(0$ 23(5$&,21$/ 0(16$/ 5 5 $ 70 727$/ 0(16$/ %/2&2 $ 70 $ $ $ % $ & $ '' $ ( $ ) $ * $ + 5 $ 7* 727$/ *(5$/ %/2&2 $ 7* $ 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( $ $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 $ % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 $ & 5(0$1(-$0(172 6(59,''25 ''( $3/,&$d 2 */2%$/ 5 5 $ '' 5(0$1(-$0(172 (67$d 2 ''( 021,725$0(172 */2%$/ 5 5 $ ( 5(0$1(-$0(172 021,725 ''( 9,''(2 */2%$/ 5 5 $ 7* 727$/ *(5$/ %/2&2 $ 7* $ $ $ % $ & $ '' $ ( 5 $7* 727$/ *(5$/ /2& $ $7* $ 7* $ 7* 5 Assinado de forma BASITEL FLAVIO DE SA digital por FLAVIO DE TELECOMUNICA Assinado de forma digital por TABOADA:04 SATABOADA:04148641745 COES BASITEL TELECOMUNICACOES LTDA:05279933000183 Dados: 2025.09.11 17:17:51 -03''00'' LTDA:052799330 148641745 Dados: 2025.09.11 17:17:17 -03''00'' 00183').
source_page('doc_ocs_389_2025',58,'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( % %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( % $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6(59,''25 ''( $3/,&$d 2 0(16$/ 5 5 % % 683257( 7e&1,&2 ( 0$187 &255(7,9$ $3/,&$d 2 ''( &)79 0(16$/ 5 5 % & 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6,67(0$ 23(5$&,21$/ 0(16$/ 5 5 % 70 727$/ 0(16$/ %/2&2 % 70 % $ % % % & 5 % 7* 727$/ *(5$/ %/2&2 % 7* % 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( % $ 5(0$1(-$0(172 6(59,''25 ''( $3/,&$d 2 */2%$/ 5 5 % 7* 727$/ *(5$/ %/2&2 % 7* % $ 5 %7* 727$/ *(5$/ /2& % %7* % 7* % 7* 5 FLAVIO DE SA Assinado de forma digital por FLAVIO DE SA BASITEL Assinado de forma digital por BASITEL TELECOMUNICACOES TELECOMUNICACOES TABOADA:04 TABOADA:04148641745 LTDA:052799330001 LTDA:05279933000183 Dados: 2025.09.11 Dados: 2025.09.11 148641745 17:18:24 -03''00'' 83 17:19:06 -03''00''').
source_page('doc_ocs_389_2025',59,'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( & %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( & $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 & % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 & 70 727$/ 0(16$/ %/2&2 & 70 & $ & % 5 & 7* 727$/ *(5$/ %/2&2 & 7* & 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( & $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 & % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 & 7* 727$/ *(5$/ %/2&2 & 7* & $ & % 5 &7* 727$/ *(5$/ /2& & &7* & 7* & 7* 5 Assinado de forma BASITEL FLAVIO DE digital por FLAVIO Assinado de forma TELECOMUNICA digital por BASITEL SA DE SA TABOADA:0414864 COES TELECOMUNICACOES LTDA:05279933000183 TABOADA:0 1745 LTDA:052799330 Dados: 2025.09.11 4148641745 Dados: 2025.09.11 17:19:35 -03''00'' 00183 17:20:00 -03''00''').
source_page('doc_ocs_389_2025',60,'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( '' %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( '' $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 '' % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 '' 70 727$/ 0(16$/ %/2&2 '' 70 '' $ '' % 5 '' 7* 727$/ *(5$/ %/2&2 '' 7* '' 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( '' $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 '' % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 '' 7* 727$/ *(5$/ %/2&2 '' 7* '' $ '' % 5 ''7* 727$/ *(5$/ /2& '' ''7* '' 7* '' 7* 5 120(" 180B0(6(6 FLAVIO DE Assinado de BASITEL Assinado de forma SA forma digital por TELECOMUNICAC digital por BASITEL FLAVIO DE SA TELECOMUNICACOES OES TABOADA: TABOADA:041486 LTDA:05279933000183 LTDA:0527993300 Dados: 2025.09.11 41745 041486417 Dados: 2025.09.11 0183 17:21:01 -03''00'' 45 17:20:31 -03''00''').
source_page('doc_ocs_389_2025',61,'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( ( %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( ( $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 ( % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 ( 70 727$/ 0(16$/ %/2&2 ( 70 ( $ ( % 5 ( 7* 727$/ *(5$/ %/2&2 ( 7* ( 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( ( $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 ( % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 ( 7* 727$/ *(5$/ %/2&2 ( 7* ( $ ( % 5 (7* 727$/ *(5$/ /2& ( (7* ( 7* ( 7* 5 FLAVIO DE Assinado de forma digital por FLAVIO BASITEL Assinado de forma SA DE SA TELECOMUNICA digital por BASITEL TELECOMUNICACOES TABOADA:04148641 COES LTDA:05279933000183 TABOADA:0 745 LTDA:05279933 Dados: 2025.09.11 Dados: 2025.09.11 4148641745 17:22:02 -03''00'' 000183 17:22:27 -03''00''').
source_page('doc_ocs_389_2025',62,'48$''52 5(6802 $7* 35(d2 727$/ /2& $ 5 5 %7* 35(d2 727$/ /2& % 5 5 &7* 35(d2 727$/ /2& & 5 5 ''7* 35(d2 727$/ /2& '' 5 5 (7* 35(d2 727$/ /2& ( 5 5 9$/25 */2%$/ ''$ 3(648,6$ ''( 35(d26 5 9*3 $7* %7* &7* ''7* (7* 180 0(6(6 Assinado de forma FLAVIO DE SA digital por FLAVIO DE BASITEL Assinado de forma TABOADA:04 SA TELECOMUNI digital por BASITEL TELECOMUNICACOES TABOADA:04148641745 148641745 Dados: 2025.09.11 CACOES LTDA:052799330001 17:23:06 -03''00'' 83 LTDA:0527993 Dados: 2025.09.11 3000183 17:23:47 -03''00''').
source_page('doc_ocs_389_2025',63,'DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 024/2025- BNDES BASITEL TELECOMUNICAÇÕES LTDA -EPP, CNPJ nº 05.279.933/0001-83, sediada em R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ ± 28.800-000, por intermédio de seu Representante Legal, o Sr. FLÁVIO DE SÁ TABOADA, inscrito no CPF sob o nº 041.486,417-45, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação de licitações e à contratação com o BNDES ou suas subsidiárias1, declarando que: I. em relação ao art. 38 da Lei n.º 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BNDES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; c) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa, impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea; e g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não é empregado ou dirigente de empresas do Sistema BNDES; II. não está proibido de licitar e contratar com a Administração Pública, bem como e receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público2; III. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 08/2020 - BNDES)3, inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente;').
source_page('doc_ocs_389_2025',64,'IV. em relação à Política para Transações com Partes Relacionadas (Res. CA nº 15/2021 ± BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa referida no inciso (i) acima; V. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VI. disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado, nos termos exigidos pelas especificações técnicas; VII. se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; VIII. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; e IX. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. Rio de Janeiro/RJ, 11 de setembro de 2025. FLAVIO DE SÁ TABOADA DIRETOR TÉCNICO OPERACIONAL FLAVIO DE Assinado de forma digital por FLAVIO BASITEL Assinado de forma TELECOMUNI digital por BASITEL SA DE SA TELECOMUNICACOES TABOADA:0414864 CACOES LTDA:052799330001 TABOADA:0 1745 83 LTDA:052799 Dados: 2025.09.11 4148641745 Dados: 2025.09.11 18:07:11 -03''00'' 33000183 18:07:37 -03''00''').
source_page('doc_ocs_389_2025',65,'ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura dos serviços, aplicação Diligência da Atraso na execução do de penalidades e Contratada na objeto contratual por Contratada contingenciamento execução culpa da Contratada. do suporte por contratual. equipe interna do BNDES. Período sem Fatos retardadores ou cobertura dos impeditivos da serviços, aplicação execução do Contrato de penalidades e Planejamento próprios do risco Contratada contingenciamento empresarial. ordinário da atividade do suporte por empresarial ou da equipe interna do execução. BNDES. Período sem cobertura de suporte Cumprimento Risco Atinente e atualização de pelo BNDES das ao Tempo da Atraso na execução do parte dos serviços da atividades Execução objeto contratual por plataforma e BNDES necessárias a culpa do BNDES. contingenciamento regular execução do suporte por contratual. equipe interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, Aumento do custo do Revisão de BNDES. bem como o serviço. preço. retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.').
source_page('doc_ocs_389_2025',66,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade Aumento ou Planejamento empresarial, bem diminuição do lucro Contratada. tributário. como por erro da da Contratada. Contratada na avaliação da hipótese de incidência tributária. Aumento ou Instrumentos Variação da taxa de diminuição do custo financeiros de proteção cambial Contratada. câmbio. do produto e/ou do serviço. (hedge). Elevação dos custos operacionais para o Risco da desenvolvimento da Atividade atividade Empresarial empresarial em Aumento do custo geral e para a Reajuste anual do produto e/ou do BNDES execução do objeto de preço. serviço. em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice Aumento do custo do Planejamento de reajuste previsto produto e/ou do Contratada empresarial. na Cláusula de serviço. Equilíbrio Econômico Financeiro do Contrato. Ressarcimento, Responsabilização do Geração de custos pela Contratada, BNDES por verbas trabalhistas e/ou ou retenção de Riscos trabalhistas e previdenciários para pagamento e Trabalhista e previdenciárias dos o BNDES, além de compensação Contratada Previdenciário profissionais da eventuais honorários com valores a Contratada alocados advocatícios, multas esta devidos, da na execução do objeto e verbas quantia contratual. sucumbenciais. despendida pelo BNDES.').
source_page('doc_ocs_389_2025',67,'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de Risco Tributário em valor menor ou pagamento e maior que o Débito ou crédito compensação e Fiscal (não necessário, ou ainda tributário ou fiscal com valores a Contratada tributário). de ausência de (não tributário). este devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Majoração de Risco alíquotas dos tributos incidentes sobre a Aumento do valor Reequilíbrio BNDES. Tributário e total do contrato. contratual. Fiscal prestação dos serviços objeto do contrato.').
source_page('doc_ocs_389_2025',68,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL BASITEL TELECOMUNICAÇÕES LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 68').
source_page('doc_ocs_389_2025',69,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 389/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 389/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 389/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer 69').
source_page('doc_ocs_389_2025',70,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 389/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: 70').
source_page('doc_ocs_389_2025',71,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de 71').
source_page('doc_ocs_389_2025',72,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 389/2025. DE ACORDO, RESPONSÁVEL 72').
source_page('doc_ocs_389_2025',73,'ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, ,').
source_page('doc_ocs_389_2025',74,'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 389/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 389/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 389/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES.').
source_page('doc_ocs_389_2025',75,'Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 389/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
source_page('doc_ocs_389_2025',76,'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº389/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL').
source_page('doc_ocs_389_2025',77,'Lista de Assinaturas Sistema SMD / Trâmite: 192049').
% Página PDF 23: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 24: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 25: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 26: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 27: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 28: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 29: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 30: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 31: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 32: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 33: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 34: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 35: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 36: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 37: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 38: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 39: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 40: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 41: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 42: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 43: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 44: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 45: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 46: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 47: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 48: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 49: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 50: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 51: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 52: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 53: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
% Página PDF 54: transcrição por OCR, sujeita a erros de reconhecimento; confira a imagem do PDF.
instance_of('contrato_ocs_389_2025','legal_service_agreement').
contract('contrato_ocs_389_2025').
instance_of('c389_2025_provider','agent').
plays_role('c389_2025_provider','hired_service_provider_role','contrato_ocs_389_2025').
instance_of('c389_2025_customer','agent').
plays_role('c389_2025_customer','service_customer_role','contrato_ocs_389_2025').
contract_metadata('contrato_ocs_389_2025','numero_ocs','389/2025').
contract_metadata_source('contrato_ocs_389_2025','numero_ocs','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','numero_sap','4400006682').
contract_metadata_source('contrato_ocs_389_2025','numero_sap','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_389_2025','contratante','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','contratado','BASITEL TELECOMUNICAÇÕES LTDA').
contract_metadata_source('contrato_ocs_389_2025','contratado','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_389_2025','tipo_contrato','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','escopo','suporte_manutencao_cftv').
contract_metadata_source('contrato_ocs_389_2025','escopo','doc_ocs_389_2025',1).
contract_metadata('contrato_ocs_389_2025','valor_maximo_centavos_brl',118800000).
contract_metadata_source('contrato_ocs_389_2025','valor_maximo_centavos_brl','doc_ocs_389_2025',2).
onboarding_scope('doc_ocs_389_2025',pages(1,22),'contract_body').
onboarding_scope('doc_ocs_389_2025',pages(23,54),'technical_specification').
et_document('et_ocs_389_2025','Contrato_OCS_389_2025.pdf','0a8eb45a42005ae68684ebdd2eef367777395b22fc29f1ffe75ae4087fed3a43').
et_document_title('et_ocs_389_2025','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_389_2025','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_389_2025','contrato_ocs_389_2025').
et_document_pdf_pages('et_ocs_389_2025',[23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54]).
contract_source_unit('doc_ocs_389_2025',1,'preamble','CONTRATO SAP Nº 4400006682 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BASITEL TELECOMUNICAÇÕES LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BASITEL TELECOMUNICAÇÕES LTDA, com sede em Rua Honesto de Almeida Carvalho, 158 – Mangueirinha – Rio Bonito/RJ – 28800-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 05.279.933/0001-83, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2025 - BNDES, autorizado em 22/08/2025, por intermédio da IP ATI/DESET nº 024/2025, de 19/08/2025, conforme previsão orçamentária sob as rubricas n° 3101700010 e 3101700040, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_389_2025',1,[1]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0001','Preâmbulo','CONTRATO SAP Nº 4400006682 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E BASITEL TELECOMUNICAÇÕES LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e BASITEL TELECOMUNICAÇÕES LTDA, com sede em Rua Honesto de Almeida Carvalho, 158 – Mangueirinha – Rio Bonito/RJ – 28800-000, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 05.279.933/0001-83, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2025 - BNDES, autorizado em 22/08/2025, por intermédio da IP ATI/DESET nº 024/2025, de 19/08/2025, conforme previsão orçamentária sob as rubricas n° 3101700010 e 3101700040, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c389_2025_body_0001','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0001','doc_ocs_389_2025',paragraphs([1])).
contract_provenance_page('c389_2025_body_0001','doc_ocs_389_2025',pages([1])).
contract_source_unit('doc_ocs_389_2025',2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_389_2025',2,[1]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c389_2025_body_0002','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0002','doc_ocs_389_2025',paragraphs([2])).
contract_provenance_page('c389_2025_body_0002','doc_ocs_389_2025',pages([1])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c389_2025_norm_0001','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0001','doc_ocs_389_2025',paragraphs([2])).
contract_provenance_page('c389_2025_norm_0001','doc_ocs_389_2025',pages([1])).
document_unit_parent('c389_2025_norm_0001','c389_2025_body_0002').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
contract_legal_relation('c389_2025_norm_0001','duty_to_act','c389_2025_provider','provide_technical_support','none','general').
contract_action_target('c389_2025_norm_0001','provide_technical_support','customer_it_equipment').
instance_of('c389_2025_lm_0001','duty_to_act').
instance_of('c389_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0001','c389_2025_norm_0001').
legal_moment_bearer('c389_2025_lm_0001','c389_2025_provider').
legal_moment_action('c389_2025_lm_0001','provide_technical_support').
legal_moment_condition('c389_2025_lm_0001','none').
legal_moment_part_of_agreement('c389_2025_lm_0001','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0001','duty_to_act','c389_2025_provider','provide_technical_support').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 024/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c389_2025_norm_0002','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0002','doc_ocs_389_2025',paragraphs([2])).
contract_provenance_page('c389_2025_norm_0002','doc_ocs_389_2025',pages([1])).
document_unit_parent('c389_2025_norm_0002','c389_2025_body_0002').
action_type('perform_corrective_maintenance').
action_label('perform_corrective_maintenance','perform corrective maintenance').
contract_legal_relation('c389_2025_norm_0002','duty_to_act','c389_2025_provider','perform_corrective_maintenance','none','general').
contract_action_target('c389_2025_norm_0002','perform_corrective_maintenance','cftv_solution').
instance_of('c389_2025_lm_0002','duty_to_act').
instance_of('c389_2025_lm_0002','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0002','c389_2025_norm_0002').
legal_moment_bearer('c389_2025_lm_0002','c389_2025_provider').
legal_moment_action('c389_2025_lm_0002','perform_corrective_maintenance').
legal_moment_condition('c389_2025_lm_0002','none').
legal_moment_part_of_agreement('c389_2025_lm_0002','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0002','duty_to_act','c389_2025_provider','perform_corrective_maintenance').
contract_source_unit('doc_ocs_389_2025',3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta)meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_389_2025',3,[1]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0003','CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta)meses, a contar da data de sua assinatura.').
clause_of('c389_2025_body_0003','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0003','doc_ocs_389_2025',paragraphs([3])).
contract_provenance_page('c389_2025_body_0003','doc_ocs_389_2025',pages([1])).
contract_source_unit('doc_ocs_389_2025',4,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_389_2025',4,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0004','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c389_2025_body_0004','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0004','doc_ocs_389_2025',paragraphs([4])).
contract_provenance_page('c389_2025_body_0004','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',5,'4.cap','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_389_2025',5,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0005','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c389_2025_body_0005','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0005','doc_ocs_389_2025',paragraphs([5])).
contract_provenance_page('c389_2025_body_0005','doc_ocs_389_2025',pages([2])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c389_2025_norm_0003','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0003','doc_ocs_389_2025',paragraphs([5])).
contract_provenance_page('c389_2025_norm_0003','doc_ocs_389_2025',pages([2])).
document_unit_parent('c389_2025_norm_0003','c389_2025_body_0005').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c389_2025_norm_0003','duty_to_act','c389_2025_provider','meet_contract_service_levels','none','general').
contract_action_target('c389_2025_norm_0003','meet_contract_service_levels','contracted_scope').
instance_of('c389_2025_lm_0003','duty_to_act').
instance_of('c389_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0003','c389_2025_norm_0003').
legal_moment_bearer('c389_2025_lm_0003','c389_2025_provider').
legal_moment_action('c389_2025_lm_0003','meet_contract_service_levels').
legal_moment_condition('c389_2025_lm_0003','none').
legal_moment_part_of_agreement('c389_2025_lm_0003','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0003','duty_to_act','c389_2025_provider','meet_contract_service_levels').
contract_source_unit('doc_ocs_389_2025',6,'4.Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_389_2025',6,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0006','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c389_2025_body_0006','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0006','doc_ocs_389_2025',paragraphs([6])).
contract_provenance_page('c389_2025_body_0006','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',7,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_389_2025',7,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0007','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c389_2025_body_0007','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0007','doc_ocs_389_2025',paragraphs([7])).
contract_provenance_page('c389_2025_body_0007','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',8,'6.cap','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.188.000,00 (um milhão, cento e oitenta e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_389_2025',8,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0008','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.188.000,00 (um milhão, cento e oitenta e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c389_2025_body_0008','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0008','doc_ocs_389_2025',paragraphs([8])).
contract_provenance_page('c389_2025_body_0008','doc_ocs_389_2025',pages([2])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0004','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.188.000,00 (um milhão, cento e oitenta e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c389_2025_norm_0004','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0004','doc_ocs_389_2025',paragraphs([8])).
contract_provenance_page('c389_2025_norm_0004','doc_ocs_389_2025',pages([2])).
document_unit_parent('c389_2025_norm_0004','c389_2025_body_0008').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c389_2025_norm_0004','duty_to_act','c389_2025_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c389_2025_norm_0004','pay_contract_price','contract_price').
instance_of('c389_2025_lm_0004','duty_to_act').
instance_of('c389_2025_lm_0004','sc_burden_or_lack').
legal_moment_source('c389_2025_lm_0004','c389_2025_norm_0004').
legal_moment_bearer('c389_2025_lm_0004','c389_2025_customer').
legal_moment_action('c389_2025_lm_0004','pay_contract_price').
legal_moment_condition('c389_2025_lm_0004','after_contract_performance').
legal_moment_part_of_agreement('c389_2025_lm_0004','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',9,'6.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_389_2025',9,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0009','CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c389_2025_body_0009','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0009','doc_ocs_389_2025',paragraphs([9])).
contract_provenance_page('c389_2025_body_0009','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',10,'6.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_389_2025',10,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0010','CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c389_2025_body_0010','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0010','doc_ocs_389_2025',paragraphs([10])).
contract_provenance_page('c389_2025_body_0010','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',11,'6.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_389_2025',11,[2]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0011','CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c389_2025_body_0011','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0011','doc_ocs_389_2025',paragraphs([11])).
contract_provenance_page('c389_2025_body_0011','doc_ocs_389_2025',pages([2])).
contract_source_unit('doc_ocs_389_2025',12,'6.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_389_2025',12,[3]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0012','CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c389_2025_body_0012','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0012','doc_ocs_389_2025',paragraphs([12])).
contract_provenance_page('c389_2025_body_0012','doc_ocs_389_2025',pages([3])).
contract_source_unit('doc_ocs_389_2025',13,'7.cap','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_389_2025',13,[3]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0013','CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c389_2025_body_0013','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0013','doc_ocs_389_2025',paragraphs([13])).
contract_provenance_page('c389_2025_body_0013','doc_ocs_389_2025',pages([3])).
contract_source_unit('doc_ocs_389_2025',14,'7.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_389_2025',14,[3]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0014','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c389_2025_body_0014','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0014','doc_ocs_389_2025',paragraphs([14])).
contract_provenance_page('c389_2025_body_0014','doc_ocs_389_2025',pages([3])).
contract_source_unit('doc_ocs_389_2025',15,'7.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_389_2025',15,[3]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0015','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c389_2025_body_0015','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0015','doc_ocs_389_2025',paragraphs([15])).
contract_provenance_page('c389_2025_body_0015','doc_ocs_389_2025',pages([3])).
contract_source_unit('doc_ocs_389_2025',16,'7.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_389_2025',16,[3]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0016','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c389_2025_body_0016','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0016','doc_ocs_389_2025',paragraphs([16])).
contract_provenance_page('c389_2025_body_0016','doc_ocs_389_2025',pages([3])).
contract_source_unit('doc_ocs_389_2025',17,'7.Parágrafo Quarto','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_389_2025',17,[3,4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0017','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c389_2025_body_0017','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0017','doc_ocs_389_2025',paragraphs([17])).
contract_provenance_page('c389_2025_body_0017','doc_ocs_389_2025',pages([3,4])).
contract_source_unit('doc_ocs_389_2025',18,'7.Parágrafo Quinto','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_389_2025',18,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0018','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c389_2025_body_0018','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0018','doc_ocs_389_2025',paragraphs([18])).
contract_provenance_page('c389_2025_body_0018','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',19,'7.Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_389_2025',19,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0019','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c389_2025_body_0019','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0019','doc_ocs_389_2025',paragraphs([19])).
contract_provenance_page('c389_2025_body_0019','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',20,'7.Parágrafo Sexto.I','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_389_2025',20,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0020','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – I','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c389_2025_body_0020','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0020','doc_ocs_389_2025',paragraphs([20])).
contract_provenance_page('c389_2025_body_0020','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',21,'7.Parágrafo Sexto.II','II. número SAP do Contrato;').
contract_source_location('doc_ocs_389_2025',21,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0021','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – II','II. número SAP do Contrato;').
clause_of('c389_2025_body_0021','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0021','doc_ocs_389_2025',paragraphs([21])).
contract_provenance_page('c389_2025_body_0021','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',22,'7.Parágrafo Sexto.III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',22,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0022','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – III','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c389_2025_body_0022','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0022','doc_ocs_389_2025',paragraphs([22])).
contract_provenance_page('c389_2025_body_0022','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',23,'7.Parágrafo Sexto.IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',23,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0023','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – IV','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c389_2025_body_0023','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0023','doc_ocs_389_2025',paragraphs([23])).
contract_provenance_page('c389_2025_body_0023','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',24,'7.Parágrafo Sexto.V','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_389_2025',24,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0024','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – V','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c389_2025_body_0024','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0024','doc_ocs_389_2025',paragraphs([24])).
contract_provenance_page('c389_2025_body_0024','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',25,'7.Parágrafo Sexto.VI','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_389_2025',25,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0025','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VI','VI. período de referência da execução do objeto;').
clause_of('c389_2025_body_0025','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0025','doc_ocs_389_2025',paragraphs([25])).
contract_provenance_page('c389_2025_body_0025','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',26,'7.Parágrafo Sexto.VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_389_2025',26,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0026','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VII','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c389_2025_body_0026','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0026','doc_ocs_389_2025',paragraphs([26])).
contract_provenance_page('c389_2025_body_0026','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',27,'7.Parágrafo Sexto.VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_389_2025',27,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0027','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – VIII','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c389_2025_body_0027','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0027','doc_ocs_389_2025',paragraphs([27])).
contract_provenance_page('c389_2025_body_0027','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',28,'7.Parágrafo Sexto.IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_389_2025',28,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0028','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – IX','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c389_2025_body_0028','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0028','doc_ocs_389_2025',paragraphs([28])).
contract_provenance_page('c389_2025_body_0028','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',29,'7.Parágrafo Sexto.X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_389_2025',29,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0029','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – X','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c389_2025_body_0029','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0029','doc_ocs_389_2025',paragraphs([29])).
contract_provenance_page('c389_2025_body_0029','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',30,'7.Parágrafo Sexto.XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_389_2025',30,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0030','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XI','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c389_2025_body_0030','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0030','doc_ocs_389_2025',paragraphs([30])).
contract_provenance_page('c389_2025_body_0030','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',31,'7.Parágrafo Sexto.XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_389_2025',31,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0031','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XII','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c389_2025_body_0031','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0031','doc_ocs_389_2025',paragraphs([31])).
contract_provenance_page('c389_2025_body_0031','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',32,'7.Parágrafo Sexto.XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_389_2025',32,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0032','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XIII','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c389_2025_body_0032','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0032','doc_ocs_389_2025',paragraphs([32])).
contract_provenance_page('c389_2025_body_0032','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',33,'7.Parágrafo Sexto.XIV','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_389_2025',33,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0033','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XIV','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c389_2025_body_0033','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0033','doc_ocs_389_2025',paragraphs([33])).
contract_provenance_page('c389_2025_body_0033','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',34,'7.Parágrafo Sexto.XV','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_389_2025',34,[4]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0034','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto – XV','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c389_2025_body_0034','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0034','doc_ocs_389_2025',paragraphs([34])).
contract_provenance_page('c389_2025_body_0034','doc_ocs_389_2025',pages([4])).
contract_source_unit('doc_ocs_389_2025',35,'7.Parágrafo Sétimo','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_389_2025',35,[4,5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0035','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c389_2025_body_0035','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0035','doc_ocs_389_2025',paragraphs([35])).
contract_provenance_page('c389_2025_body_0035','doc_ocs_389_2025',pages([4,5])).
contract_source_unit('doc_ocs_389_2025',36,'7.Parágrafo Oitavo','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_389_2025',36,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0036','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c389_2025_body_0036','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0036','doc_ocs_389_2025',paragraphs([36])).
contract_provenance_page('c389_2025_body_0036','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',37,'7.Parágrafo Nono','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_389_2025',37,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0037','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c389_2025_body_0037','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0037','doc_ocs_389_2025',paragraphs([37])).
contract_provenance_page('c389_2025_body_0037','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',38,'7.Parágrafo Décimo','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_389_2025',38,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0038','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c389_2025_body_0038','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0038','doc_ocs_389_2025',paragraphs([38])).
contract_provenance_page('c389_2025_body_0038','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',39,'7.Parágrafo Décimo.I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_389_2025',39,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0039','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – I','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c389_2025_body_0039','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0039','doc_ocs_389_2025',paragraphs([39])).
contract_provenance_page('c389_2025_body_0039','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',40,'7.Parágrafo Décimo.II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_389_2025',40,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0040','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – II','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c389_2025_body_0040','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0040','doc_ocs_389_2025',paragraphs([40])).
contract_provenance_page('c389_2025_body_0040','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',41,'7.Parágrafo Décimo.III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_389_2025',41,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0041','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – III','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c389_2025_body_0041','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0041','doc_ocs_389_2025',paragraphs([41])).
contract_provenance_page('c389_2025_body_0041','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',42,'7.Parágrafo Décimo.IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_389_2025',42,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0042','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo – IV','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c389_2025_body_0042','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0042','doc_ocs_389_2025',paragraphs([42])).
contract_provenance_page('c389_2025_body_0042','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',43,'7.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_389_2025',43,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0043','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c389_2025_body_0043','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0043','doc_ocs_389_2025',paragraphs([43])).
contract_provenance_page('c389_2025_body_0043','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',44,'7.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_389_2025',44,[5]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0044','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c389_2025_body_0044','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0044','doc_ocs_389_2025',paragraphs([44])).
contract_provenance_page('c389_2025_body_0044','doc_ocs_389_2025',pages([5])).
contract_source_unit('doc_ocs_389_2025',45,'7.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_389_2025',45,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0045','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c389_2025_body_0045','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0045','doc_ocs_389_2025',paragraphs([45])).
contract_provenance_page('c389_2025_body_0045','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',46,'7.Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_389_2025',46,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0046','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c389_2025_body_0046','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0046','doc_ocs_389_2025',paragraphs([46])).
contract_provenance_page('c389_2025_body_0046','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',47,'8.cap','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_389_2025',47,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0047','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c389_2025_body_0047','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0047','doc_ocs_389_2025',paragraphs([47])).
contract_provenance_page('c389_2025_body_0047','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',48,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_389_2025',48,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0048','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 11/09/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c389_2025_body_0048','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0048','doc_ocs_389_2025',paragraphs([48])).
contract_provenance_page('c389_2025_body_0048','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',49,'8.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_389_2025',49,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0049','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c389_2025_body_0049','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0049','doc_ocs_389_2025',paragraphs([49])).
contract_provenance_page('c389_2025_body_0049','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',50,'8.Parágrafo Segundo.I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_389_2025',50,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c389_2025_body_0050','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0050','doc_ocs_389_2025',paragraphs([50])).
contract_provenance_page('c389_2025_body_0050','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',51,'8.Parágrafo Segundo.II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_389_2025',51,[6]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c389_2025_body_0051','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0051','doc_ocs_389_2025',paragraphs([51])).
contract_provenance_page('c389_2025_body_0051','doc_ocs_389_2025',pages([6])).
contract_source_unit('doc_ocs_389_2025',52,'8.Parágrafo Segundo.III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_389_2025',52,[6,7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c389_2025_body_0052','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0052','doc_ocs_389_2025',paragraphs([52])).
contract_provenance_page('c389_2025_body_0052','doc_ocs_389_2025',pages([6,7])).
contract_source_unit('doc_ocs_389_2025',53,'8.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_389_2025',53,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c389_2025_body_0053','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0053','doc_ocs_389_2025',paragraphs([53])).
contract_provenance_page('c389_2025_body_0053','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',54,'8.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_389_2025',54,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c389_2025_body_0054','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0054','doc_ocs_389_2025',paragraphs([54])).
contract_provenance_page('c389_2025_body_0054','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',55,'8.Parágrafo Quarto.I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_389_2025',55,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c389_2025_body_0055','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0055','doc_ocs_389_2025',paragraphs([55])).
contract_provenance_page('c389_2025_body_0055','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',56,'8.Parágrafo Quarto.II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_389_2025',56,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c389_2025_body_0056','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0056','doc_ocs_389_2025',paragraphs([56])).
contract_provenance_page('c389_2025_body_0056','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',57,'8.Parágrafo Quarto.III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_389_2025',57,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c389_2025_body_0057','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0057','doc_ocs_389_2025',paragraphs([57])).
contract_provenance_page('c389_2025_body_0057','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',58,'8.Parágrafo Quarto.IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_389_2025',58,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c389_2025_body_0058','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0058','doc_ocs_389_2025',paragraphs([58])).
contract_provenance_page('c389_2025_body_0058','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',59,'9.cap','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_389_2025',59,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0059','CLÁUSULA NONA – MATRIZ DE RISCOS','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c389_2025_body_0059','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0059','doc_ocs_389_2025',paragraphs([59])).
contract_provenance_page('c389_2025_body_0059','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',60,'9.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_389_2025',60,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0060','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c389_2025_body_0060','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0060','doc_ocs_389_2025',paragraphs([60])).
contract_provenance_page('c389_2025_body_0060','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',61,'9.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_389_2025',61,[7]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0061','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c389_2025_body_0061','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0061','doc_ocs_389_2025',paragraphs([61])).
contract_provenance_page('c389_2025_body_0061','doc_ocs_389_2025',pages([7])).
contract_source_unit('doc_ocs_389_2025',62,'10.cap','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 59.400 (cinquenta e nove mil e quatrocentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_389_2025',62,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0062','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 59.400 (cinquenta e nove mil e quatrocentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c389_2025_body_0062','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0062','doc_ocs_389_2025',paragraphs([62])).
contract_provenance_page('c389_2025_body_0062','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',63,'10.cap.I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_389_2025',63,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0063','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c389_2025_body_0063','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0063','doc_ocs_389_2025',paragraphs([63])).
contract_provenance_page('c389_2025_body_0063','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',64,'10.cap.II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_389_2025',64,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0064','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c389_2025_body_0064','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0064','doc_ocs_389_2025',paragraphs([64])).
contract_provenance_page('c389_2025_body_0064','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',65,'10.cap.a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_389_2025',65,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c389_2025_body_0065','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0065','doc_ocs_389_2025',paragraphs([65])).
contract_provenance_page('c389_2025_body_0065','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',66,'10.cap.III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_389_2025',66,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c389_2025_body_0066','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0066','doc_ocs_389_2025',paragraphs([66])).
contract_provenance_page('c389_2025_body_0066','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',67,'10.cap.a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_389_2025',67,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c389_2025_body_0067','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0067','doc_ocs_389_2025',paragraphs([67])).
contract_provenance_page('c389_2025_body_0067','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',68,'10.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_389_2025',68,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c389_2025_body_0068','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0068','doc_ocs_389_2025',paragraphs([68])).
contract_provenance_page('c389_2025_body_0068','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',69,'10.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_389_2025',69,[8]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c389_2025_body_0069','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0069','doc_ocs_389_2025',paragraphs([69])).
contract_provenance_page('c389_2025_body_0069','doc_ocs_389_2025',pages([8])).
contract_source_unit('doc_ocs_389_2025',70,'10.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_389_2025',70,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c389_2025_body_0070','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0070','doc_ocs_389_2025',paragraphs([70])).
contract_provenance_page('c389_2025_body_0070','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',71,'10.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_389_2025',71,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c389_2025_body_0071','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0071','doc_ocs_389_2025',paragraphs([71])).
contract_provenance_page('c389_2025_body_0071','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',72,'10.Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_389_2025',72,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c389_2025_body_0072','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0072','doc_ocs_389_2025',paragraphs([72])).
contract_provenance_page('c389_2025_body_0072','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',73,'10.Parágrafo Quinto.I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_389_2025',73,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c389_2025_body_0073','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0073','doc_ocs_389_2025',paragraphs([73])).
contract_provenance_page('c389_2025_body_0073','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',74,'10.Parágrafo Quinto.II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_389_2025',74,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c389_2025_body_0074','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0074','doc_ocs_389_2025',paragraphs([74])).
contract_provenance_page('c389_2025_body_0074','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',75,'10.Parágrafo Quinto.III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_389_2025',75,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c389_2025_body_0075','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0075','doc_ocs_389_2025',paragraphs([75])).
contract_provenance_page('c389_2025_body_0075','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',76,'10.Parágrafo Quinto.IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_389_2025',76,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c389_2025_body_0076','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0076','doc_ocs_389_2025',paragraphs([76])).
contract_provenance_page('c389_2025_body_0076','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',77,'10.Parágrafo Quinto.V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_389_2025',77,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c389_2025_body_0077','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0077','doc_ocs_389_2025',paragraphs([77])).
contract_provenance_page('c389_2025_body_0077','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',78,'10.Parágrafo Quinto.VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_389_2025',78,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c389_2025_body_0078','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0078','doc_ocs_389_2025',paragraphs([78])).
contract_provenance_page('c389_2025_body_0078','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',79,'10.Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_389_2025',79,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c389_2025_body_0079','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0079','doc_ocs_389_2025',paragraphs([79])).
contract_provenance_page('c389_2025_body_0079','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',80,'10.Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_389_2025',80,[9]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c389_2025_body_0080','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0080','doc_ocs_389_2025',paragraphs([80])).
contract_provenance_page('c389_2025_body_0080','doc_ocs_389_2025',pages([9])).
contract_source_unit('doc_ocs_389_2025',81,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_389_2025',81,[9,10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c389_2025_body_0081','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0081','doc_ocs_389_2025',paragraphs([81])).
contract_provenance_page('c389_2025_body_0081','doc_ocs_389_2025',pages([9,10])).
contract_source_unit('doc_ocs_389_2025',82,'11.cap.I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_389_2025',82,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c389_2025_body_0082','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0082','doc_ocs_389_2025',paragraphs([82])).
contract_provenance_page('c389_2025_body_0082','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c389_2025_norm_0005','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0005','doc_ocs_389_2025',paragraphs([82])).
contract_provenance_page('c389_2025_norm_0005','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0005','c389_2025_body_0082').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c389_2025_norm_0005','duty_to_act','c389_2025_provider','maintain_qualification_requirements','none','general').
contract_action_target('c389_2025_norm_0005','maintain_qualification_requirements','contract_qualification').
instance_of('c389_2025_lm_0005','duty_to_act').
instance_of('c389_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0005','c389_2025_norm_0005').
legal_moment_bearer('c389_2025_lm_0005','c389_2025_provider').
legal_moment_action('c389_2025_lm_0005','maintain_qualification_requirements').
legal_moment_condition('c389_2025_lm_0005','none').
legal_moment_part_of_agreement('c389_2025_lm_0005','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0005','duty_to_act','c389_2025_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_389_2025',83,'11.cap.II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_389_2025',83,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c389_2025_body_0083','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0083','doc_ocs_389_2025',paragraphs([83])).
contract_provenance_page('c389_2025_body_0083','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',84,'11.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_389_2025',84,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c389_2025_body_0084','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0084','doc_ocs_389_2025',paragraphs([84])).
contract_provenance_page('c389_2025_body_0084','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c389_2025_norm_0006','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0006','doc_ocs_389_2025',paragraphs([84])).
contract_provenance_page('c389_2025_norm_0006','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0006','c389_2025_body_0084').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c389_2025_norm_0006','duty_to_act','c389_2025_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c389_2025_norm_0006','remedy_defective_contract_object','contracted_scope').
instance_of('c389_2025_lm_0006','duty_to_act').
instance_of('c389_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0006','c389_2025_norm_0006').
legal_moment_bearer('c389_2025_lm_0006','c389_2025_provider').
legal_moment_action('c389_2025_lm_0006','remedy_defective_contract_object').
legal_moment_condition('c389_2025_lm_0006','if_defect_found').
legal_moment_part_of_agreement('c389_2025_lm_0006','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',85,'11.cap.IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',85,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c389_2025_body_0085','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0085','doc_ocs_389_2025',paragraphs([85])).
contract_provenance_page('c389_2025_body_0085','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0007','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c389_2025_norm_0007','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0007','doc_ocs_389_2025',paragraphs([85])).
contract_provenance_page('c389_2025_norm_0007','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0007','c389_2025_body_0085').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c389_2025_norm_0007','duty_to_act','c389_2025_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c389_2025_norm_0007','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c389_2025_lm_0007','duty_to_act').
instance_of('c389_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0007','c389_2025_norm_0007').
legal_moment_bearer('c389_2025_lm_0007','c389_2025_provider').
legal_moment_action('c389_2025_lm_0007','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c389_2025_lm_0007','if_damage_caused').
legal_moment_part_of_agreement('c389_2025_lm_0007','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',86,'11.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_389_2025',86,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c389_2025_body_0086','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0086','doc_ocs_389_2025',paragraphs([86])).
contract_provenance_page('c389_2025_body_0086','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0008','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c389_2025_norm_0008','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0008','doc_ocs_389_2025',paragraphs([86])).
contract_provenance_page('c389_2025_norm_0008','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0008','c389_2025_body_0086').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c389_2025_norm_0008','duty_to_act','c389_2025_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c389_2025_norm_0008','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c389_2025_lm_0008','duty_to_act').
instance_of('c389_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0008','c389_2025_norm_0008').
legal_moment_bearer('c389_2025_lm_0008','c389_2025_provider').
legal_moment_action('c389_2025_lm_0008','pay_applicable_taxes_and_charges').
legal_moment_condition('c389_2025_lm_0008','none').
legal_moment_part_of_agreement('c389_2025_lm_0008','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0008','duty_to_act','c389_2025_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_389_2025',87,'11.cap.VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_389_2025',87,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c389_2025_body_0087','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0087','doc_ocs_389_2025',paragraphs([87])).
contract_provenance_page('c389_2025_body_0087','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',88,'11.cap.VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_389_2025',88,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c389_2025_body_0088','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0088','doc_ocs_389_2025',paragraphs([88])).
contract_provenance_page('c389_2025_body_0088','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',89,'11.cap.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_389_2025',89,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c389_2025_body_0089','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0089','doc_ocs_389_2025',paragraphs([89])).
contract_provenance_page('c389_2025_body_0089','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',90,'11.cap.b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_389_2025',90,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c389_2025_body_0090','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0090','doc_ocs_389_2025',paragraphs([90])).
contract_provenance_page('c389_2025_body_0090','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',91,'11.cap.VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',91,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c389_2025_body_0091','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0091','doc_ocs_389_2025',paragraphs([91])).
contract_provenance_page('c389_2025_body_0091','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0009','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c389_2025_norm_0009','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0009','doc_ocs_389_2025',paragraphs([91])).
contract_provenance_page('c389_2025_norm_0009','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0009','c389_2025_body_0091').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c389_2025_norm_0009','duty_to_act','c389_2025_provider','allow_customer_inspection','none','general').
contract_action_target('c389_2025_norm_0009','allow_customer_inspection','contract_execution').
instance_of('c389_2025_lm_0009','duty_to_act').
instance_of('c389_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0009','c389_2025_norm_0009').
legal_moment_bearer('c389_2025_lm_0009','c389_2025_provider').
legal_moment_action('c389_2025_lm_0009','allow_customer_inspection').
legal_moment_condition('c389_2025_lm_0009','none').
legal_moment_part_of_agreement('c389_2025_lm_0009','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0009','duty_to_act','c389_2025_provider','allow_customer_inspection').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0010','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c389_2025_norm_0010','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0010','doc_ocs_389_2025',paragraphs([91])).
contract_provenance_page('c389_2025_norm_0010','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0010','c389_2025_body_0091').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c389_2025_norm_0010','right_to_action','c389_2025_customer','audit_contract_execution','none','general').
contract_action_target('c389_2025_norm_0010','audit_contract_execution','contract_execution').
instance_of('c389_2025_lm_0010','right_to_action').
instance_of('c389_2025_lm_0010','sc_entitlement').
legal_moment_source('c389_2025_lm_0010','c389_2025_norm_0010').
legal_moment_bearer('c389_2025_lm_0010','c389_2025_customer').
legal_moment_action('c389_2025_lm_0010','audit_contract_execution').
legal_moment_condition('c389_2025_lm_0010','none').
legal_moment_part_of_agreement('c389_2025_lm_0010','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0010','right_to_action','c389_2025_customer','audit_contract_execution').
contract_source_unit('doc_ocs_389_2025',92,'11.cap.IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_389_2025',92,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c389_2025_body_0092','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0092','doc_ocs_389_2025',paragraphs([92])).
contract_provenance_page('c389_2025_body_0092','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',93,'11.cap.X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_389_2025',93,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c389_2025_body_0093','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0093','doc_ocs_389_2025',paragraphs([93])).
contract_provenance_page('c389_2025_body_0093','doc_ocs_389_2025',pages([10])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0011','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c389_2025_norm_0011','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0011','doc_ocs_389_2025',paragraphs([93])).
contract_provenance_page('c389_2025_norm_0011','doc_ocs_389_2025',pages([10])).
document_unit_parent('c389_2025_norm_0011','c389_2025_body_0093').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c389_2025_norm_0011','duty_to_act','c389_2025_provider','appoint_contract_representative','none','general').
contract_action_target('c389_2025_norm_0011','appoint_contract_representative','contract_management').
instance_of('c389_2025_lm_0011','duty_to_act').
instance_of('c389_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0011','c389_2025_norm_0011').
legal_moment_bearer('c389_2025_lm_0011','c389_2025_provider').
legal_moment_action('c389_2025_lm_0011','appoint_contract_representative').
legal_moment_condition('c389_2025_lm_0011','none').
legal_moment_part_of_agreement('c389_2025_lm_0011','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0011','duty_to_act','c389_2025_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_389_2025',94,'11.cap.XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_389_2025',94,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c389_2025_body_0094','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0094','doc_ocs_389_2025',paragraphs([94])).
contract_provenance_page('c389_2025_body_0094','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',95,'11.cap.XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_389_2025',95,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c389_2025_body_0095','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0095','doc_ocs_389_2025',paragraphs([95])).
contract_provenance_page('c389_2025_body_0095','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',96,'11.cap.a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_389_2025',96,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c389_2025_body_0096','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0096','doc_ocs_389_2025',paragraphs([96])).
contract_provenance_page('c389_2025_body_0096','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',97,'11.cap.XIII','XIII. Manter, durante toda a vigência do Contrato, o “escalation list”, para o serviço de suporte, atualizado até o nível de direção da empresa;').
contract_source_location('doc_ocs_389_2025',97,[10]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIII','XIII. Manter, durante toda a vigência do Contrato, o “escalation list”, para o serviço de suporte, atualizado até o nível de direção da empresa;').
clause_of('c389_2025_body_0097','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0097','doc_ocs_389_2025',paragraphs([97])).
contract_provenance_page('c389_2025_body_0097','doc_ocs_389_2025',pages([10])).
contract_source_unit('doc_ocs_389_2025',98,'11.cap.XIV','XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',98,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato;').
clause_of('c389_2025_body_0098','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0098','doc_ocs_389_2025',paragraphs([98])).
contract_provenance_page('c389_2025_body_0098','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',99,'11.cap.XV','XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_389_2025',99,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c389_2025_body_0099','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0099','doc_ocs_389_2025',paragraphs([99])).
contract_provenance_page('c389_2025_body_0099','doc_ocs_389_2025',pages([11])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0012','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c389_2025_norm_0012','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0012','doc_ocs_389_2025',paragraphs([99])).
contract_provenance_page('c389_2025_norm_0012','doc_ocs_389_2025',pages([11])).
document_unit_parent('c389_2025_norm_0012','c389_2025_body_0099').
action_type('reverse_engineer_customer_or_third_party_software').
action_label('reverse_engineer_customer_or_third_party_software','reverse engineer customer or third party software').
contract_legal_relation('c389_2025_norm_0012','duty_to_omit','c389_2025_provider','reverse_engineer_customer_or_third_party_software','none','general').
contract_action_target('c389_2025_norm_0012','reverse_engineer_customer_or_third_party_software','customer_software').
instance_of('c389_2025_lm_0012','duty_to_omit').
instance_of('c389_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0012','c389_2025_norm_0012').
legal_moment_bearer('c389_2025_lm_0012','c389_2025_provider').
legal_moment_action('c389_2025_lm_0012','reverse_engineer_customer_or_third_party_software').
legal_moment_condition('c389_2025_lm_0012','none').
legal_moment_part_of_agreement('c389_2025_lm_0012','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0012','duty_to_omit','c389_2025_provider','reverse_engineer_customer_or_third_party_software').
contract_source_unit('doc_ocs_389_2025',100,'11.cap.XVI','XVI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
contract_source_location('doc_ocs_389_2025',100,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XVI','XVI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
clause_of('c389_2025_body_0100','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0100','doc_ocs_389_2025',paragraphs([100])).
contract_provenance_page('c389_2025_body_0100','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',101,'11.cap.XVII','XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato;').
contract_source_location('doc_ocs_389_2025',101,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XVII','XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato;').
clause_of('c389_2025_body_0101','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0101','doc_ocs_389_2025',paragraphs([101])).
contract_provenance_page('c389_2025_body_0101','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',102,'11.cap.XVIII','XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
contract_source_location('doc_ocs_389_2025',102,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XVIII','XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
clause_of('c389_2025_body_0102','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0102','doc_ocs_389_2025',paragraphs([102])).
contract_provenance_page('c389_2025_body_0102','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',103,'11.cap.XIX','XIX. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade – Modelo B (Profissionais)] assinado pelos profissionais;').
contract_source_location('doc_ocs_389_2025',103,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIX','XIX. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade – Modelo B (Profissionais)] assinado pelos profissionais;').
clause_of('c389_2025_body_0103','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0103','doc_ocs_389_2025',paragraphs([103])).
contract_provenance_page('c389_2025_body_0103','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',104,'11.cap.XX','XX. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA);').
contract_source_location('doc_ocs_389_2025',104,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XX','XX. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA);').
clause_of('c389_2025_body_0104','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0104','doc_ocs_389_2025',paragraphs([104])).
contract_provenance_page('c389_2025_body_0104','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',105,'11.cap.XXI','XXI. Recrutar e empregar pessoal devidamente habilitado na execução dos serviços, responsabilizando-se, integralmente, pelo cumprimento das leis e normas específicas, em especial as normas de regulamentação do Ministério do Trabalho e Emprego (MTE), vigentes sobre saúde, higiene, segurança do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possíveis subcontratados) trabalhem com equipamento de proteção individual (EPI), tais como: capacetes, botas, luvas, capas, óculos, cintos e equipamentos adequados para cada tipo de serviço. O BNDES poderá paralisar os serviços enquanto tais empregados não estiverem protegidos. O ônus da paralisação correrá por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providências e obrigações estabelecidas na legislação específica de acidentes de trabalho, quando, em ocorrência da espécie, forem vítimas os seus empregados no desempenho dos serviços ou em conexão com eles, ainda que acontecidos nas dependências do BNDES. Todo acidente que eventualmente ocorrer deverá ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuará sendo única e exclusivamente da CONTRATADA.').
contract_source_location('doc_ocs_389_2025',105,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XXI','XXI. Recrutar e empregar pessoal devidamente habilitado na execução dos serviços, responsabilizando-se, integralmente, pelo cumprimento das leis e normas específicas, em especial as normas de regulamentação do Ministério do Trabalho e Emprego (MTE), vigentes sobre saúde, higiene, segurança do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possíveis subcontratados) trabalhem com equipamento de proteção individual (EPI), tais como: capacetes, botas, luvas, capas, óculos, cintos e equipamentos adequados para cada tipo de serviço. O BNDES poderá paralisar os serviços enquanto tais empregados não estiverem protegidos. O ônus da paralisação correrá por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providências e obrigações estabelecidas na legislação específica de acidentes de trabalho, quando, em ocorrência da espécie, forem vítimas os seus empregados no desempenho dos serviços ou em conexão com eles, ainda que acontecidos nas dependências do BNDES. Todo acidente que eventualmente ocorrer deverá ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuará sendo única e exclusivamente da CONTRATADA.').
clause_of('c389_2025_body_0105','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0105','doc_ocs_389_2025',paragraphs([105])).
contract_provenance_page('c389_2025_body_0105','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',106,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_389_2025',106,[11]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c389_2025_body_0106','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0106','doc_ocs_389_2025',paragraphs([106])).
contract_provenance_page('c389_2025_body_0106','doc_ocs_389_2025',pages([11])).
contract_source_unit('doc_ocs_389_2025',107,'12.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_389_2025',107,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c389_2025_body_0107','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0107','doc_ocs_389_2025',paragraphs([107])).
contract_provenance_page('c389_2025_body_0107','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',108,'12.Parágrafo Primeiro.I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_389_2025',108,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c389_2025_body_0108','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0108','doc_ocs_389_2025',paragraphs([108])).
contract_provenance_page('c389_2025_body_0108','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',109,'12.Parágrafo Primeiro.II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_389_2025',109,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c389_2025_body_0109','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0109','doc_ocs_389_2025',paragraphs([109])).
contract_provenance_page('c389_2025_body_0109','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',110,'12.Parágrafo Primeiro.III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_389_2025',110,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c389_2025_body_0110','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0110','doc_ocs_389_2025',paragraphs([110])).
contract_provenance_page('c389_2025_body_0110','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',111,'12.Parágrafo Primeiro.IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_389_2025',111,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c389_2025_body_0111','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0111','doc_ocs_389_2025',paragraphs([111])).
contract_provenance_page('c389_2025_body_0111','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',112,'12.Parágrafo Primeiro.V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_389_2025',112,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c389_2025_body_0112','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0112','doc_ocs_389_2025',paragraphs([112])).
contract_provenance_page('c389_2025_body_0112','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',113,'12.Parágrafo Primeiro.VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_389_2025',113,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c389_2025_body_0113','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0113','doc_ocs_389_2025',paragraphs([113])).
contract_provenance_page('c389_2025_body_0113','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',114,'12.Parágrafo Primeiro.VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_389_2025',114,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c389_2025_body_0114','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0114','doc_ocs_389_2025',paragraphs([114])).
contract_provenance_page('c389_2025_body_0114','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',115,'12.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_389_2025',115,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c389_2025_body_0115','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0115','doc_ocs_389_2025',paragraphs([115])).
contract_provenance_page('c389_2025_body_0115','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',116,'12.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_389_2025',116,[12]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c389_2025_body_0116','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0116','doc_ocs_389_2025',paragraphs([116])).
contract_provenance_page('c389_2025_body_0116','doc_ocs_389_2025',pages([12])).
contract_source_unit('doc_ocs_389_2025',117,'12.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_389_2025',117,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c389_2025_body_0117','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0117','doc_ocs_389_2025',paragraphs([117])).
contract_provenance_page('c389_2025_body_0117','doc_ocs_389_2025',pages([13])).
contract_source_unit('doc_ocs_389_2025',118,'12.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_389_2025',118,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c389_2025_body_0118','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0118','doc_ocs_389_2025',paragraphs([118])).
contract_provenance_page('c389_2025_body_0118','doc_ocs_389_2025',pages([13])).
contract_source_unit('doc_ocs_389_2025',119,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_389_2025',119,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c389_2025_body_0119','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0119','doc_ocs_389_2025',paragraphs([119])).
contract_provenance_page('c389_2025_body_0119','doc_ocs_389_2025',pages([13])).
contract_source_unit('doc_ocs_389_2025',120,'13.cap.I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_389_2025',120,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c389_2025_body_0120','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0120','doc_ocs_389_2025',paragraphs([120])).
contract_provenance_page('c389_2025_body_0120','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0013','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c389_2025_norm_0013','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0013','doc_ocs_389_2025',paragraphs([120])).
contract_provenance_page('c389_2025_norm_0013','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0013','c389_2025_body_0120').
action_type('comply_with_customer_information_security_policy').
action_label('comply_with_customer_information_security_policy','comply with customer information security policy').
contract_legal_relation('c389_2025_norm_0013','duty_to_act','c389_2025_provider','comply_with_customer_information_security_policy','none','general').
contract_action_target('c389_2025_norm_0013','comply_with_customer_information_security_policy','customer_information_security_policy').
instance_of('c389_2025_lm_0013','duty_to_act').
instance_of('c389_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0013','c389_2025_norm_0013').
legal_moment_bearer('c389_2025_lm_0013','c389_2025_provider').
legal_moment_action('c389_2025_lm_0013','comply_with_customer_information_security_policy').
legal_moment_condition('c389_2025_lm_0013','none').
legal_moment_part_of_agreement('c389_2025_lm_0013','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0013','duty_to_act','c389_2025_provider','comply_with_customer_information_security_policy').
contract_source_unit('doc_ocs_389_2025',121,'13.cap.II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_389_2025',121,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c389_2025_body_0121','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0121','doc_ocs_389_2025',paragraphs([121])).
contract_provenance_page('c389_2025_body_0121','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0014','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c389_2025_norm_0014','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0014','doc_ocs_389_2025',paragraphs([121])).
contract_provenance_page('c389_2025_norm_0014','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0014','c389_2025_body_0121').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c389_2025_norm_0014','duty_to_omit','c389_2025_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c389_2025_norm_0014','access_confidential_information_without_written_authorization','customer_confidential_data').
instance_of('c389_2025_lm_0014','duty_to_omit').
instance_of('c389_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0014','c389_2025_norm_0014').
legal_moment_bearer('c389_2025_lm_0014','c389_2025_provider').
legal_moment_action('c389_2025_lm_0014','access_confidential_information_without_written_authorization').
legal_moment_condition('c389_2025_lm_0014','none').
legal_moment_part_of_agreement('c389_2025_lm_0014','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0014','duty_to_omit','c389_2025_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0015','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c389_2025_norm_0015','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0015','doc_ocs_389_2025',paragraphs([121])).
contract_provenance_page('c389_2025_norm_0015','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0015','c389_2025_body_0121').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c389_2025_norm_0015','permission_to_act','c389_2025_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c389_2025_norm_0015','access_confidential_information','customer_confidential_data').
instance_of('c389_2025_lm_0015','permission_to_act').
instance_of('c389_2025_lm_0015','hsp_entitlement').
legal_moment_source('c389_2025_lm_0015','c389_2025_norm_0015').
legal_moment_bearer('c389_2025_lm_0015','c389_2025_provider').
legal_moment_action('c389_2025_lm_0015','access_confidential_information').
legal_moment_condition('c389_2025_lm_0015','subject_to_customer_approval').
legal_moment_part_of_agreement('c389_2025_lm_0015','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',122,'13.cap.III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_389_2025',122,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – III','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c389_2025_body_0122','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0122','doc_ocs_389_2025',paragraphs([122])).
contract_provenance_page('c389_2025_body_0122','doc_ocs_389_2025',pages([13])).
contract_source_unit('doc_ocs_389_2025',123,'13.cap.a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_389_2025',123,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c389_2025_body_0123','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0123','doc_ocs_389_2025',paragraphs([123])).
contract_provenance_page('c389_2025_body_0123','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0016','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c389_2025_norm_0016','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0016','doc_ocs_389_2025',paragraphs([123])).
contract_provenance_page('c389_2025_norm_0016','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0016','c389_2025_body_0123').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c389_2025_norm_0016','duty_to_act','c389_2025_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c389_2025_norm_0016','maintain_confidentiality','customer_confidential_data').
instance_of('c389_2025_lm_0016','duty_to_act').
instance_of('c389_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0016','c389_2025_norm_0016').
legal_moment_bearer('c389_2025_lm_0016','c389_2025_provider').
legal_moment_action('c389_2025_lm_0016','maintain_confidentiality').
legal_moment_condition('c389_2025_lm_0016','if_accessed').
legal_moment_part_of_agreement('c389_2025_lm_0016','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',124,'13.cap.b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_389_2025',124,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c389_2025_body_0124','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0124','doc_ocs_389_2025',paragraphs([124])).
contract_provenance_page('c389_2025_body_0124','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0017','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c389_2025_norm_0017','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0017','doc_ocs_389_2025',paragraphs([124])).
contract_provenance_page('c389_2025_norm_0017','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0017','c389_2025_body_0124').
action_type('restrict_confidential_information_access_to_assigned_staff').
action_label('restrict_confidential_information_access_to_assigned_staff','restrict confidential information access to assigned staff').
contract_legal_relation('c389_2025_norm_0017','duty_to_act','c389_2025_provider','restrict_confidential_information_access_to_assigned_staff','if_accessed','general').
contract_action_target('c389_2025_norm_0017','restrict_confidential_information_access_to_assigned_staff','customer_confidential_data').
instance_of('c389_2025_lm_0017','duty_to_act').
instance_of('c389_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0017','c389_2025_norm_0017').
legal_moment_bearer('c389_2025_lm_0017','c389_2025_provider').
legal_moment_action('c389_2025_lm_0017','restrict_confidential_information_access_to_assigned_staff').
legal_moment_condition('c389_2025_lm_0017','if_accessed').
legal_moment_part_of_agreement('c389_2025_lm_0017','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',125,'13.cap.c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_389_2025',125,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c389_2025_body_0125','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0125','doc_ocs_389_2025',paragraphs([125])).
contract_provenance_page('c389_2025_body_0125','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0018','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c389_2025_norm_0018','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0018','doc_ocs_389_2025',paragraphs([125])).
contract_provenance_page('c389_2025_norm_0018','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0018','c389_2025_body_0125').
action_type('report_confidentiality_violation').
action_label('report_confidentiality_violation','report confidentiality violation').
contract_legal_relation('c389_2025_norm_0018','duty_to_act','c389_2025_provider','report_confidentiality_violation','if_violation_occurs','general').
contract_action_target('c389_2025_norm_0018','report_confidentiality_violation','customer_confidential_data').
instance_of('c389_2025_lm_0018','duty_to_act').
instance_of('c389_2025_lm_0018','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0018','c389_2025_norm_0018').
legal_moment_bearer('c389_2025_lm_0018','c389_2025_provider').
legal_moment_action('c389_2025_lm_0018','report_confidentiality_violation').
legal_moment_condition('c389_2025_lm_0018','if_violation_occurs').
legal_moment_part_of_agreement('c389_2025_lm_0018','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',126,'13.cap.IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_389_2025',126,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c389_2025_body_0126','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0126','doc_ocs_389_2025',paragraphs([126])).
contract_provenance_page('c389_2025_body_0126','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0019','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c389_2025_norm_0019','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0019','doc_ocs_389_2025',paragraphs([126])).
contract_provenance_page('c389_2025_norm_0019','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0019','c389_2025_body_0126').
action_type('return_customer_materials').
action_label('return_customer_materials','return customer materials').
contract_legal_relation('c389_2025_norm_0019','duty_to_act','c389_2025_provider','return_customer_materials','at_contract_end','general').
contract_action_target('c389_2025_norm_0019','return_customer_materials','customer_materials').
instance_of('c389_2025_lm_0019','duty_to_act').
instance_of('c389_2025_lm_0019','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0019','c389_2025_norm_0019').
legal_moment_bearer('c389_2025_lm_0019','c389_2025_provider').
legal_moment_action('c389_2025_lm_0019','return_customer_materials').
legal_moment_condition('c389_2025_lm_0019','at_contract_end').
legal_moment_part_of_agreement('c389_2025_lm_0019','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',127,'13.cap.V','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_389_2025',127,[13]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c389_2025_body_0127','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0127','doc_ocs_389_2025',paragraphs([127])).
contract_provenance_page('c389_2025_body_0127','doc_ocs_389_2025',pages([13])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0020','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c389_2025_norm_0020','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0020','doc_ocs_389_2025',paragraphs([127])).
contract_provenance_page('c389_2025_norm_0020','doc_ocs_389_2025',pages([13])).
document_unit_parent('c389_2025_norm_0020','c389_2025_body_0127').
action_type('submit_professionals_signed_confidentiality_terms').
action_label('submit_professionals_signed_confidentiality_terms','submit professionals signed confidentiality terms').
contract_legal_relation('c389_2025_norm_0020','duty_to_act','c389_2025_provider','submit_professionals_signed_confidentiality_terms','before_service_start_and_if_new_professional','general').
contract_action_target('c389_2025_norm_0020','submit_professionals_signed_confidentiality_terms','professional_confidentiality_terms').
instance_of('c389_2025_lm_0020','duty_to_act').
instance_of('c389_2025_lm_0020','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0020','c389_2025_norm_0020').
legal_moment_bearer('c389_2025_lm_0020','c389_2025_provider').
legal_moment_action('c389_2025_lm_0020','submit_professionals_signed_confidentiality_terms').
legal_moment_condition('c389_2025_lm_0020','before_service_start_and_if_new_professional').
legal_moment_part_of_agreement('c389_2025_lm_0020','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',128,'13.cap.VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_389_2025',128,[14]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c389_2025_body_0128','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0128','doc_ocs_389_2025',paragraphs([128])).
contract_provenance_page('c389_2025_body_0128','doc_ocs_389_2025',pages([14])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0021','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c389_2025_norm_0021','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0021','doc_ocs_389_2025',paragraphs([128])).
contract_provenance_page('c389_2025_norm_0021','doc_ocs_389_2025',pages([14])).
document_unit_parent('c389_2025_norm_0021','c389_2025_body_0128').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c389_2025_norm_0021','duty_to_act','c389_2025_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c389_2025_norm_0021','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c389_2025_lm_0021','duty_to_act').
instance_of('c389_2025_lm_0021','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0021','c389_2025_norm_0021').
legal_moment_bearer('c389_2025_lm_0021','c389_2025_provider').
legal_moment_action('c389_2025_lm_0021','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c389_2025_lm_0021','none').
legal_moment_part_of_agreement('c389_2025_lm_0021','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0021','duty_to_act','c389_2025_provider','comply_with_signed_representative_confidentiality_term').
contract_source_unit('doc_ocs_389_2025',129,'14.cap','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_389_2025',129,[14,15]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c389_2025_body_0129','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0129','doc_ocs_389_2025',paragraphs([129])).
contract_provenance_page('c389_2025_body_0129','doc_ocs_389_2025',pages([14,15])).
contract_source_unit('doc_ocs_389_2025',130,'14.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_389_2025',130,[15,16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c389_2025_body_0130','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0130','doc_ocs_389_2025',paragraphs([130])).
contract_provenance_page('c389_2025_body_0130','doc_ocs_389_2025',pages([15,16])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0022','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c389_2025_norm_0022','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0022','doc_ocs_389_2025',paragraphs([130])).
contract_provenance_page('c389_2025_norm_0022','doc_ocs_389_2025',pages([15,16])).
document_unit_parent('c389_2025_norm_0022','c389_2025_body_0130').
action_type('comply_with_processor_obligations').
action_label('comply_with_processor_obligations','comply with processor obligations').
contract_legal_relation('c389_2025_norm_0022','duty_to_act','c389_2025_provider','comply_with_processor_obligations','if_processing_occurs','general').
contract_action_target('c389_2025_norm_0022','comply_with_processor_obligations','personal_data').
instance_of('c389_2025_lm_0022','duty_to_act').
instance_of('c389_2025_lm_0022','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0022','c389_2025_norm_0022').
legal_moment_bearer('c389_2025_lm_0022','c389_2025_provider').
legal_moment_action('c389_2025_lm_0022','comply_with_processor_obligations').
legal_moment_condition('c389_2025_lm_0022','if_processing_occurs').
legal_moment_part_of_agreement('c389_2025_lm_0022','contrato_ocs_389_2025').
contract_source_unit('doc_ocs_389_2025',131,'14.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_389_2025',131,[16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c389_2025_body_0131','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0131','doc_ocs_389_2025',paragraphs([131])).
contract_provenance_page('c389_2025_body_0131','doc_ocs_389_2025',pages([16])).
contract_source_unit('doc_ocs_389_2025',132,'14.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_389_2025',132,[16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c389_2025_body_0132','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0132','doc_ocs_389_2025',paragraphs([132])).
contract_provenance_page('c389_2025_body_0132','doc_ocs_389_2025',pages([16])).
contract_source_unit('doc_ocs_389_2025',133,'14.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_389_2025',133,[16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c389_2025_body_0133','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0133','doc_ocs_389_2025',paragraphs([133])).
contract_provenance_page('c389_2025_body_0133','doc_ocs_389_2025',pages([16])).
contract_source_unit('doc_ocs_389_2025',134,'14.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_389_2025',134,[16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c389_2025_body_0134','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0134','doc_ocs_389_2025',paragraphs([134])).
contract_provenance_page('c389_2025_body_0134','doc_ocs_389_2025',pages([16])).
contract_source_unit('doc_ocs_389_2025',135,'14.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_389_2025',135,[16]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c389_2025_body_0135','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0135','doc_ocs_389_2025',paragraphs([135])).
contract_provenance_page('c389_2025_body_0135','doc_ocs_389_2025',pages([16])).
contract_source_unit('doc_ocs_389_2025',136,'15.cap','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_389_2025',136,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c389_2025_body_0136','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0136','doc_ocs_389_2025',paragraphs([136])).
contract_provenance_page('c389_2025_body_0136','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',137,'15.cap.I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_389_2025',137,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c389_2025_body_0137','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0137','doc_ocs_389_2025',paragraphs([137])).
contract_provenance_page('c389_2025_body_0137','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',138,'15.cap.II','II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_389_2025',138,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – II','II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c389_2025_body_0138','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0138','doc_ocs_389_2025',paragraphs([138])).
contract_provenance_page('c389_2025_body_0138','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',139,'15.cap.III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alessandro Levachof Berim ou Marco Antonio Menezes Santo da ATI/DESET/GINF;').
contract_source_location('doc_ocs_389_2025',139,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alessandro Levachof Berim ou Marco Antonio Menezes Santo da ATI/DESET/GINF;').
clause_of('c389_2025_body_0139','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0139','doc_ocs_389_2025',paragraphs([139])).
contract_provenance_page('c389_2025_body_0139','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',140,'15.cap.IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_389_2025',140,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c389_2025_body_0140','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0140','doc_ocs_389_2025',paragraphs([140])).
contract_provenance_page('c389_2025_body_0140','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',141,'15.cap.V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_389_2025',141,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c389_2025_body_0141','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0141','doc_ocs_389_2025',paragraphs([141])).
contract_provenance_page('c389_2025_body_0141','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',142,'15.cap.VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_389_2025',142,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0142','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c389_2025_body_0142','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0142','doc_ocs_389_2025',paragraphs([142])).
contract_provenance_page('c389_2025_body_0142','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',143,'15.cap.VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_389_2025',143,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0143','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c389_2025_body_0143','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0143','doc_ocs_389_2025',paragraphs([143])).
contract_provenance_page('c389_2025_body_0143','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',144,'15.cap.VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_389_2025',144,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c389_2025_body_0144','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0144','doc_ocs_389_2025',paragraphs([144])).
contract_provenance_page('c389_2025_body_0144','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',145,'15.cap.IX','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_389_2025',145,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IX','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c389_2025_body_0145','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0145','doc_ocs_389_2025',paragraphs([145])).
contract_provenance_page('c389_2025_body_0145','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',146,'15.cap.a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_389_2025',146,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c389_2025_body_0146','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0146','doc_ocs_389_2025',paragraphs([146])).
contract_provenance_page('c389_2025_body_0146','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',147,'15.cap.b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_389_2025',147,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c389_2025_body_0147','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0147','doc_ocs_389_2025',paragraphs([147])).
contract_provenance_page('c389_2025_body_0147','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',148,'15.cap.c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_389_2025',148,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c389_2025_body_0148','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0148','doc_ocs_389_2025',paragraphs([148])).
contract_provenance_page('c389_2025_body_0148','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',149,'16.cap','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_389_2025',149,[17]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0149','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c389_2025_body_0149','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0149','doc_ocs_389_2025',paragraphs([149])).
contract_provenance_page('c389_2025_body_0149','doc_ocs_389_2025',pages([17])).
contract_source_unit('doc_ocs_389_2025',150,'16.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_389_2025',150,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0150','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c389_2025_body_0150','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0150','doc_ocs_389_2025',paragraphs([150])).
contract_provenance_page('c389_2025_body_0150','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',151,'16.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_389_2025',151,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0151','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c389_2025_body_0151','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0151','doc_ocs_389_2025',paragraphs([151])).
contract_provenance_page('c389_2025_body_0151','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',152,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_389_2025',152,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c389_2025_body_0152','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0152','doc_ocs_389_2025',paragraphs([152])).
contract_provenance_page('c389_2025_body_0152','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',153,'17.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_389_2025',153,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c389_2025_body_0153','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0153','doc_ocs_389_2025',paragraphs([153])).
contract_provenance_page('c389_2025_body_0153','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',154,'17.Parágrafo Primeiro.I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_389_2025',154,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0154','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c389_2025_body_0154','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0154','doc_ocs_389_2025',paragraphs([154])).
contract_provenance_page('c389_2025_body_0154','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',155,'17.Parágrafo Primeiro.II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_389_2025',155,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0155','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c389_2025_body_0155','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0155','doc_ocs_389_2025',paragraphs([155])).
contract_provenance_page('c389_2025_body_0155','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',156,'17.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_389_2025',156,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0156','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c389_2025_body_0156','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0156','doc_ocs_389_2025',paragraphs([156])).
contract_provenance_page('c389_2025_body_0156','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',157,'17.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_389_2025',157,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0157','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c389_2025_body_0157','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0157','doc_ocs_389_2025',paragraphs([157])).
contract_provenance_page('c389_2025_body_0157','doc_ocs_389_2025',pages([18])).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0023','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c389_2025_norm_0023','contrato_ocs_389_2025').
contract_provenance('c389_2025_norm_0023','doc_ocs_389_2025',paragraphs([157])).
contract_provenance_page('c389_2025_norm_0023','doc_ocs_389_2025',pages([18])).
document_unit_parent('c389_2025_norm_0023','c389_2025_body_0157').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c389_2025_norm_0023','duty_to_omit','c389_2025_provider','subcontract_contract_execution','none','general').
contract_action_target('c389_2025_norm_0023','subcontract_contract_execution','contracted_scope').
instance_of('c389_2025_lm_0023','duty_to_omit').
instance_of('c389_2025_lm_0023','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0023','c389_2025_norm_0023').
legal_moment_bearer('c389_2025_lm_0023','c389_2025_provider').
legal_moment_action('c389_2025_lm_0023','subcontract_contract_execution').
legal_moment_condition('c389_2025_lm_0023','none').
legal_moment_part_of_agreement('c389_2025_lm_0023','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0023','duty_to_omit','c389_2025_provider','subcontract_contract_execution').
contract_source_unit('doc_ocs_389_2025',158,'18.cap','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_389_2025',158,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c389_2025_body_0158','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0158','doc_ocs_389_2025',paragraphs([158])).
contract_provenance_page('c389_2025_body_0158','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',159,'18.cap.I','I. advertência;').
contract_source_location('doc_ocs_389_2025',159,[18]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – I','I. advertência;').
clause_of('c389_2025_body_0159','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0159','doc_ocs_389_2025',paragraphs([159])).
contract_provenance_page('c389_2025_body_0159','doc_ocs_389_2025',pages([18])).
contract_source_unit('doc_ocs_389_2025',160,'18.cap.II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_389_2025',160,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c389_2025_body_0160','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0160','doc_ocs_389_2025',paragraphs([160])).
contract_provenance_page('c389_2025_body_0160','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',161,'18.cap.III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_389_2025',161,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c389_2025_body_0161','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0161','doc_ocs_389_2025',paragraphs([161])).
contract_provenance_page('c389_2025_body_0161','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',162,'18.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_389_2025',162,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c389_2025_body_0162','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0162','doc_ocs_389_2025',paragraphs([162])).
contract_provenance_page('c389_2025_body_0162','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',163,'18.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_389_2025',163,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c389_2025_body_0163','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0163','doc_ocs_389_2025',paragraphs([163])).
contract_provenance_page('c389_2025_body_0163','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',164,'18.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_389_2025',164,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c389_2025_body_0164','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0164','doc_ocs_389_2025',paragraphs([164])).
contract_provenance_page('c389_2025_body_0164','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',165,'18.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_389_2025',165,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c389_2025_body_0165','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0165','doc_ocs_389_2025',paragraphs([165])).
contract_provenance_page('c389_2025_body_0165','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',166,'18.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_389_2025',166,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c389_2025_body_0166','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0166','doc_ocs_389_2025',paragraphs([166])).
contract_provenance_page('c389_2025_body_0166','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',167,'18.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_389_2025',167,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c389_2025_body_0167','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0167','doc_ocs_389_2025',paragraphs([167])).
contract_provenance_page('c389_2025_body_0167','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',168,'18.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_389_2025',168,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c389_2025_body_0168','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0168','doc_ocs_389_2025',paragraphs([168])).
contract_provenance_page('c389_2025_body_0168','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',169,'18.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_389_2025',169,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c389_2025_body_0169','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0169','doc_ocs_389_2025',paragraphs([169])).
contract_provenance_page('c389_2025_body_0169','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',170,'18.Parágrafo Oitavo.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_389_2025',170,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c389_2025_body_0170','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0170','doc_ocs_389_2025',paragraphs([170])).
contract_provenance_page('c389_2025_body_0170','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',171,'18.Parágrafo Oitavo.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_389_2025',171,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c389_2025_body_0171','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0171','doc_ocs_389_2025',paragraphs([171])).
contract_provenance_page('c389_2025_body_0171','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',172,'18.Parágrafo Oitavo.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_389_2025',172,[19]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c389_2025_body_0172','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0172','doc_ocs_389_2025',paragraphs([172])).
contract_provenance_page('c389_2025_body_0172','doc_ocs_389_2025',pages([19])).
contract_source_unit('doc_ocs_389_2025',173,'19.cap','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_389_2025',173,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0173','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c389_2025_body_0173','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0173','doc_ocs_389_2025',paragraphs([173])).
contract_provenance_page('c389_2025_body_0173','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',174,'19.cap.I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_389_2025',174,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0174','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c389_2025_body_0174','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0174','doc_ocs_389_2025',paragraphs([174])).
contract_provenance_page('c389_2025_body_0174','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',175,'19.cap.II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_389_2025',175,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0175','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c389_2025_body_0175','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0175','doc_ocs_389_2025',paragraphs([175])).
contract_provenance_page('c389_2025_body_0175','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',176,'19.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_389_2025',176,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0176','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c389_2025_body_0176','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0176','doc_ocs_389_2025',paragraphs([176])).
contract_provenance_page('c389_2025_body_0176','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',177,'19.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_389_2025',177,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0177','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c389_2025_body_0177','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0177','doc_ocs_389_2025',paragraphs([177])).
contract_provenance_page('c389_2025_body_0177','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',178,'19.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_389_2025',178,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0178','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c389_2025_body_0178','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0178','doc_ocs_389_2025',paragraphs([178])).
contract_provenance_page('c389_2025_body_0178','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',179,'20.cap','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_389_2025',179,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c389_2025_body_0179','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0179','doc_ocs_389_2025',paragraphs([179])).
contract_provenance_page('c389_2025_body_0179','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',180,'20.cap.I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_389_2025',180,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c389_2025_body_0180','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0180','doc_ocs_389_2025',paragraphs([180])).
contract_provenance_page('c389_2025_body_0180','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',181,'20.cap.II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_389_2025',181,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c389_2025_body_0181','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0181','doc_ocs_389_2025',paragraphs([181])).
contract_provenance_page('c389_2025_body_0181','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',182,'20.cap.III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_389_2025',182,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c389_2025_body_0182','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0182','doc_ocs_389_2025',paragraphs([182])).
contract_provenance_page('c389_2025_body_0182','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',183,'20.cap.IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_389_2025',183,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c389_2025_body_0183','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0183','doc_ocs_389_2025',paragraphs([183])).
contract_provenance_page('c389_2025_body_0183','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',184,'20.cap.V','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_389_2025',184,[20]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – V','V. quando for decretada a falência do CONTRATADO;').
clause_of('c389_2025_body_0184','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0184','doc_ocs_389_2025',paragraphs([184])).
contract_provenance_page('c389_2025_body_0184','doc_ocs_389_2025',pages([20])).
contract_source_unit('doc_ocs_389_2025',185,'20.cap.VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_389_2025',185,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c389_2025_body_0185','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0185','doc_ocs_389_2025',paragraphs([185])).
contract_provenance_page('c389_2025_body_0185','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',186,'20.cap.VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_389_2025',186,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c389_2025_body_0186','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0186','doc_ocs_389_2025',paragraphs([186])).
contract_provenance_page('c389_2025_body_0186','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',187,'20.cap.VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_389_2025',187,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c389_2025_body_0187','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0187','doc_ocs_389_2025',paragraphs([187])).
contract_provenance_page('c389_2025_body_0187','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',188,'20.cap.IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_389_2025',188,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c389_2025_body_0188','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0188','doc_ocs_389_2025',paragraphs([188])).
contract_provenance_page('c389_2025_body_0188','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',189,'20.cap.X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_389_2025',189,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c389_2025_body_0189','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0189','doc_ocs_389_2025',paragraphs([189])).
contract_provenance_page('c389_2025_body_0189','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',190,'20.cap.XI','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_389_2025',190,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XI','XI. em razão da dissolução do CONTRATADO;').
clause_of('c389_2025_body_0190','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0190','doc_ocs_389_2025',paragraphs([190])).
contract_provenance_page('c389_2025_body_0190','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',191,'20.cap.XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_389_2025',191,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c389_2025_body_0191','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0191','doc_ocs_389_2025',paragraphs([191])).
contract_provenance_page('c389_2025_body_0191','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',192,'20.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_389_2025',192,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c389_2025_body_0192','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0192','doc_ocs_389_2025',paragraphs([192])).
contract_provenance_page('c389_2025_body_0192','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',193,'20.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_389_2025',193,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c389_2025_body_0193','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0193','doc_ocs_389_2025',paragraphs([193])).
contract_provenance_page('c389_2025_body_0193','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',194,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_389_2025',194,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0194','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c389_2025_body_0194','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0194','doc_ocs_389_2025',paragraphs([194])).
contract_provenance_page('c389_2025_body_0194','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',195,'21.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Especificações Técnicas do Pregão Eletrônico nº 024/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_389_2025',195,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0195','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Especificações Técnicas do Pregão Eletrônico nº 024/2025 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c389_2025_body_0195','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0195','doc_ocs_389_2025',paragraphs([195])).
contract_provenance_page('c389_2025_body_0195','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',196,'21.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_389_2025',196,[21]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0196','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c389_2025_body_0196','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0196','doc_ocs_389_2025',paragraphs([196])).
contract_provenance_page('c389_2025_body_0196','doc_ocs_389_2025',pages([21])).
contract_source_unit('doc_ocs_389_2025',197,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ BASITEL TELECOMUNICAÇÕES LTDA Testemunhas: _________________________________ _________________________________').
contract_source_location('doc_ocs_389_2025',197,[21,22]).
contract_clause('contrato_ocs_389_2025','c389_2025_body_0197','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ BASITEL TELECOMUNICAÇÕES LTDA Testemunhas: _________________________________ _________________________________').
clause_of('c389_2025_body_0197','contrato_ocs_389_2025').
contract_provenance('c389_2025_body_0197','doc_ocs_389_2025',paragraphs([197])).
contract_provenance_page('c389_2025_body_0197','doc_ocs_389_2025',pages([21,22])).
et_document_link('et_ocs_389_2025','contrato_ocs_389_2025','c389_2025_body_0002').
et_source_paragraph('et_ocs_389_2025',1,'ANEXO I- ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_389_2025',1,'preamble').
et_source_location('et_ocs_389_2025',1,pages([23])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0001','Anexo I – título','ANEXO I- ESPECIFICAGOES TECNICAS').
clause_of('c389_2025_et_0001','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0001','et_ocs_389_2025',paragraphs([1])).
et_provenance_page('c389_2025_et_0001','et_ocs_389_2025',pages([23])).
et_specification('et_ocs_389_2025',1,'suporte_manutencao_cftv','documented_item','ANEXO I- ESPECIFICAGOES TECNICAS').
et_source_paragraph('et_ocs_389_2025',2,'1. OBJETO').
et_source_item('et_ocs_389_2025',2,'1').
et_source_location('et_ocs_389_2025',2,pages([23])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c389_2025_et_0002','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0002','et_ocs_389_2025',paragraphs([2])).
et_provenance_page('c389_2025_et_0002','et_ocs_389_2025',pages([23])).
et_specification('et_ocs_389_2025',2,'suporte_manutencao_cftv','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_389_2025',3,'1.1. Contratagao de servicgos de Suporte Técnico, Manutengao Corretiva e Remanejamento de Ativos, para a solugao de videomonitoramento ("CFTV") do BNDES.').
et_source_item('et_ocs_389_2025',3,'1.1').
et_source_location('et_ocs_389_2025',3,pages([23])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0003','Anexo I – item 1.1','1.1. Contratagao de servicgos de Suporte Técnico, Manutengao Corretiva e Remanejamento de Ativos, para a solugao de videomonitoramento ("CFTV") do BNDES.').
clause_of('c389_2025_et_0003','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0003','et_ocs_389_2025',paragraphs([3])).
et_provenance_page('c389_2025_et_0003','et_ocs_389_2025',pages([23])).
et_specification('et_ocs_389_2025',3,'suporte_manutencao_cftv','documented_item','1.1. Contratagao de servicgos de Suporte Técnico, Manutengao Corretiva e Remanejamento de Ativos, para a solugao de videomonitoramento ("CFTV") do BNDES.').
et_source_paragraph('et_ocs_389_2025',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_389_2025',4,'2').
et_source_location('et_ocs_389_2025',4,pages([23])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0004','Anexo I – item 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c389_2025_et_0004','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0004','et_ocs_389_2025',paragraphs([4])).
et_provenance_page('c389_2025_et_0004','et_ocs_389_2025',pages([23])).
et_specification('et_ocs_389_2025',4,'suporte_manutencao_cftv','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_source_paragraph('et_ocs_389_2025',5,'2.1. Os servigos constantes do Objeto destas Especificagées serao prestados nas Unidades Funcionais do BNDES, conforme a_tabelaabaixo, sendo obrigatéria a prestagao dos mesmos nas referidas localidades. LOCALIDADE | Cidade - Estado Escritério do BNDES no Rio de Janeiro LOCALIDADE A | Rio de Janeiro - RJ Avenida Republica do Chile, 100 Centro - CEP: 20031-917 — Rio de Janeiro, RJ Data Center Alternativo do BNDES (TAKODA Data Centers) LOCALIDADE B | Rio de Janeiro - RJ| Estr. dos Bandeirantes, 10.916 - Vargem Pequena - CEP 22783- 111 — Rio de Janeiro, RJ Escritério do BNDES em Sao Paulo LOCALIDADE C| SAao Paulo - SP Av. Presidente Juscelino Kubitschek, 510 Vila Nova Conceigao - CEP: 04543-906 — Sao Paulo - SP Escritério do BNDES em Brasilia a Centro Empresarial Parque Cidade LOCALIDADE D|_—Brasilia-DF | setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308- 200 — Brasilia, DF Escritério do BNDES em Recife a Rua Padre Carapuceiro 858, Boa Viagem LOCALIDADE E Recife - PE Centro Empresarial Queiroz Galvao, Torre Cicero Dias - CEP: 51020-280 — Recife, PE Tabela A - Localidades de atuagao do BNDES').
et_source_item('et_ocs_389_2025',5,'2.1').
et_source_location('et_ocs_389_2025',5,pages([23])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0005','Anexo I – item 2.1','2.1. Os servigos constantes do Objeto destas Especificagées serao prestados nas Unidades Funcionais do BNDES, conforme a_tabelaabaixo, sendo obrigatéria a prestagao dos mesmos nas referidas localidades. LOCALIDADE | Cidade - Estado Escritério do BNDES no Rio de Janeiro LOCALIDADE A | Rio de Janeiro - RJ Avenida Republica do Chile, 100 Centro - CEP: 20031-917 — Rio de Janeiro, RJ Data Center Alternativo do BNDES (TAKODA Data Centers) LOCALIDADE B | Rio de Janeiro - RJ| Estr. dos Bandeirantes, 10.916 - Vargem Pequena - CEP 22783- 111 — Rio de Janeiro, RJ Escritério do BNDES em Sao Paulo LOCALIDADE C| SAao Paulo - SP Av. Presidente Juscelino Kubitschek, 510 Vila Nova Conceigao - CEP: 04543-906 — Sao Paulo - SP Escritério do BNDES em Brasilia a Centro Empresarial Parque Cidade LOCALIDADE D|_—Brasilia-DF | setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308- 200 — Brasilia, DF Escritério do BNDES em Recife a Rua Padre Carapuceiro 858, Boa Viagem LOCALIDADE E Recife - PE Centro Empresarial Queiroz Galvao, Torre Cicero Dias - CEP: 51020-280 — Recife, PE Tabela A - Localidades de atuagao do BNDES').
clause_of('c389_2025_et_0005','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0005','et_ocs_389_2025',paragraphs([5])).
et_provenance_page('c389_2025_et_0005','et_ocs_389_2025',pages([23])).
et_specification('et_ocs_389_2025',5,'suporte_manutencao_cftv','documented_item','2.1. Os servigos constantes do Objeto destas Especificagées serao prestados nas Unidades Funcionais do BNDES, conforme a_tabelaabaixo, sendo obrigatéria a prestagao dos mesmos nas referidas localidades. LOCALIDADE | Cidade - Estado Escritério do BNDES no Rio de Janeiro LOCALIDADE A | Rio de Janeiro - RJ Avenida Republica do Chile, 100 Centro - CEP: 20031-917 — Rio de Janeiro, RJ Data Center Alternativo do BNDES (TAKODA Data Centers) LOCALIDADE B | Rio de Janeiro - RJ| Estr. dos Bandeirantes, 10.916 - Vargem Pequena - CEP 22783- 111 — Rio de Janeiro, RJ Escritério do BNDES em Sao Paulo LOCALIDADE C| SAao Paulo - SP Av. Presidente Juscelino Kubitschek, 510 Vila Nova Conceigao - CEP: 04543-906 — Sao Paulo - SP Escritério do BNDES em Brasilia a Centro Empresarial Parque Cidade LOCALIDADE D|_—Brasilia-DF | setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308- 200 — Brasilia, DF Escritério do BNDES em Recife a Rua Padre Carapuceiro 858, Boa Viagem LOCALIDADE E Recife - PE Centro Empresarial Queiroz Galvao, Torre Cicero Dias - CEP: 51020-280 — Recife, PE Tabela A - Localidades de atuagao do BNDES').
et_source_paragraph('et_ocs_389_2025',6,'2.2. Os enderegos dos escritérios do BNDES para a prestagdo dos servicos poderao ser alterados, desde que permanegam na mesma cidade. 2.2.1.Na ocorréncia do evento mencionado no item 2.2, 0 BNDES devera formalizar junto a CONTRATADA por e-mail, com antecedéncia minima de 30 (trinta) dias. apés, Ostensivo').
et_source_item('et_ocs_389_2025',6,'2.2').
et_source_location('et_ocs_389_2025',6,pages([23,24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0006','Anexo I – item 2.2','2.2. Os enderegos dos escritérios do BNDES para a prestagdo dos servicos poderao ser alterados, desde que permanegam na mesma cidade. 2.2.1.Na ocorréncia do evento mencionado no item 2.2, 0 BNDES devera formalizar junto a CONTRATADA por e-mail, com antecedéncia minima de 30 (trinta) dias. apés, Ostensivo').
clause_of('c389_2025_et_0006','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0006','et_ocs_389_2025',paragraphs([6])).
et_provenance_page('c389_2025_et_0006','et_ocs_389_2025',pages([23,24])).
et_specification('et_ocs_389_2025',6,'suporte_manutencao_cftv','documented_item','2.2. Os enderegos dos escritérios do BNDES para a prestagdo dos servicos poderao ser alterados, desde que permanegam na mesma cidade. 2.2.1.Na ocorréncia do evento mencionado no item 2.2, 0 BNDES devera formalizar junto a CONTRATADA por e-mail, com antecedéncia minima de 30 (trinta) dias. apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',7,'3. DESCRICAO DE SOLUGAO DE VIDEOMONITORAMENTO IMPLANTADA').
et_source_item('et_ocs_389_2025',7,'3').
et_source_location('et_ocs_389_2025',7,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0007','Anexo I – item 3','3. DESCRICAO DE SOLUGAO DE VIDEOMONITORAMENTO IMPLANTADA').
clause_of('c389_2025_et_0007','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0007','et_ocs_389_2025',paragraphs([7])).
et_provenance_page('c389_2025_et_0007','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',7,'suporte_manutencao_cftv','documented_item','3. DESCRICAO DE SOLUGAO DE VIDEOMONITORAMENTO IMPLANTADA').
et_source_paragraph('et_ocs_389_2025',8,'3.1. Para efeito de aplicagao do Contrato a ser celebrado, e a titulo de escopo dos servigos a serem prestados, os ativos do sistema CFTV, compostos por seus equipamentos e aplicagdes atualmente instalados, se dividem em duas categorias principais que, por sua vez, se dividem em suas respectivas subcategorias, conforme descrita no item 3.2;').
et_source_item('et_ocs_389_2025',8,'3.1').
et_source_location('et_ocs_389_2025',8,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0008','Anexo I – item 3.1','3.1. Para efeito de aplicagao do Contrato a ser celebrado, e a titulo de escopo dos servigos a serem prestados, os ativos do sistema CFTV, compostos por seus equipamentos e aplicagdes atualmente instalados, se dividem em duas categorias principais que, por sua vez, se dividem em suas respectivas subcategorias, conforme descrita no item 3.2;').
clause_of('c389_2025_et_0008','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0008','et_ocs_389_2025',paragraphs([8])).
et_provenance_page('c389_2025_et_0008','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',8,'suporte_manutencao_cftv','documented_item','3.1. Para efeito de aplicagao do Contrato a ser celebrado, e a titulo de escopo dos servigos a serem prestados, os ativos do sistema CFTV, compostos por seus equipamentos e aplicagdes atualmente instalados, se dividem em duas categorias principais que, por sua vez, se dividem em suas respectivas subcategorias, conforme descrita no item 3.2;').
et_source_paragraph('et_ocs_389_2025',9,'3.1.1. Categoria "HARDWARE", composta pelas seguintes subcategorias:').
et_source_item('et_ocs_389_2025',9,'3.1.1').
et_source_location('et_ocs_389_2025',9,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0009','Anexo I – item 3.1.1','3.1.1. Categoria "HARDWARE", composta pelas seguintes subcategorias:').
clause_of('c389_2025_et_0009','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0009','et_ocs_389_2025',paragraphs([9])).
et_provenance_page('c389_2025_et_0009','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',9,'suporte_manutencao_cftv','documented_item','3.1.1. Categoria "HARDWARE", composta pelas seguintes subcategorias:').
et_source_paragraph('et_ocs_389_2025',10,'3.1.1.1. Todos os ativos da subcategoria “DISPOSITIVO DE CODIFICAGAO”, composto pelas cameras digitais, de dois tipos diferentes, e definidos nos itens 3.5.1.1.1 e 3.5.1.1.2, e todos os injetores de energia, definidos no item 3.5.1.1.3;').
et_source_item('et_ocs_389_2025',10,'3.1.1.1').
et_source_location('et_ocs_389_2025',10,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0010','Anexo I – item 3.1.1.1','3.1.1.1. Todos os ativos da subcategoria “DISPOSITIVO DE CODIFICAGAO”, composto pelas cameras digitais, de dois tipos diferentes, e definidos nos itens 3.5.1.1.1 e 3.5.1.1.2, e todos os injetores de energia, definidos no item 3.5.1.1.3;').
clause_of('c389_2025_et_0010','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0010','et_ocs_389_2025',paragraphs([10])).
et_provenance_page('c389_2025_et_0010','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',10,'suporte_manutencao_cftv','documented_item','3.1.1.1. Todos os ativos da subcategoria “DISPOSITIVO DE CODIFICAGAO”, composto pelas cameras digitais, de dois tipos diferentes, e definidos nos itens 3.5.1.1.1 e 3.5.1.1.2, e todos os injetores de energia, definidos no item 3.5.1.1.3;').
et_source_paragraph('et_ocs_389_2025',11,'3.1.1.2. Todos os ativos da subcategoria “GRAVADOR DIGITAL”, incluindo o “firmware” embarcado na Placa de Armazenamento, e excluindo o “software” instalado na Placa de Gerenciamento, conforme definido no item 3.5.1.2.1;').
et_source_item('et_ocs_389_2025',11,'3.1.1.2').
et_source_location('et_ocs_389_2025',11,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0011','Anexo I – item 3.1.1.2','3.1.1.2. Todos os ativos da subcategoria “GRAVADOR DIGITAL”, incluindo o “firmware” embarcado na Placa de Armazenamento, e excluindo o “software” instalado na Placa de Gerenciamento, conforme definido no item 3.5.1.2.1;').
clause_of('c389_2025_et_0011','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0011','et_ocs_389_2025',paragraphs([11])).
et_provenance_page('c389_2025_et_0011','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',11,'suporte_manutencao_cftv','documented_item','3.1.1.2. Todos os ativos da subcategoria “GRAVADOR DIGITAL”, incluindo o “firmware” embarcado na Placa de Armazenamento, e excluindo o “software” instalado na Placa de Gerenciamento, conforme definido no item 3.5.1.2.1;').
et_source_paragraph('et_ocs_389_2025',12,'3.1.1.3. Todos os ativos da subcategoria “SERVIDOR DE APLICACGAO”, excluindo o “software* instalado, conforme definido no item 3.5.1.3;').
et_source_item('et_ocs_389_2025',12,'3.1.1.3').
et_source_location('et_ocs_389_2025',12,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0012','Anexo I – item 3.1.1.3','3.1.1.3. Todos os ativos da subcategoria “SERVIDOR DE APLICACGAO”, excluindo o “software* instalado, conforme definido no item 3.5.1.3;').
clause_of('c389_2025_et_0012','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0012','et_ocs_389_2025',paragraphs([12])).
et_provenance_page('c389_2025_et_0012','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',12,'suporte_manutencao_cftv','documented_item','3.1.1.3. Todos os ativos da subcategoria “SERVIDOR DE APLICACGAO”, excluindo o “software* instalado, conforme definido no item 3.5.1.3;').
et_source_paragraph('et_ocs_389_2025',13,'3.1.1.4. Todas os ativos da subcategoria “ESTACAO DE TRABALHO”, incluindo 0 “hardware” dos Gabinete(s), e excluindo o “software” instalado no mesmo, e todos os Monitor(es);').
et_source_item('et_ocs_389_2025',13,'3.1.1.4').
et_source_location('et_ocs_389_2025',13,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0013','Anexo I – item 3.1.1.4','3.1.1.4. Todas os ativos da subcategoria “ESTACAO DE TRABALHO”, incluindo 0 “hardware” dos Gabinete(s), e excluindo o “software” instalado no mesmo, e todos os Monitor(es);').
clause_of('c389_2025_et_0013','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0013','et_ocs_389_2025',paragraphs([13])).
et_provenance_page('c389_2025_et_0013','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',13,'suporte_manutencao_cftv','documented_item','3.1.1.4. Todas os ativos da subcategoria “ESTACAO DE TRABALHO”, incluindo 0 “hardware” dos Gabinete(s), e excluindo o “software” instalado no mesmo, e todos os Monitor(es);').
et_source_paragraph('et_ocs_389_2025',14,'3.1.1.5. Todos os ativos da subcategoria “COMUTADOR DE REDE”, incluindo 0 “hardware” dos comutadores (“switches”) de rede tipo “PoE”;').
et_source_item('et_ocs_389_2025',14,'3.1.1.5').
et_source_location('et_ocs_389_2025',14,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0014','Anexo I – item 3.1.1.5','3.1.1.5. Todos os ativos da subcategoria “COMUTADOR DE REDE”, incluindo 0 “hardware” dos comutadores (“switches”) de rede tipo “PoE”;').
clause_of('c389_2025_et_0014','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0014','et_ocs_389_2025',paragraphs([14])).
et_provenance_page('c389_2025_et_0014','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',14,'suporte_manutencao_cftv','documented_item','3.1.1.5. Todos os ativos da subcategoria “COMUTADOR DE REDE”, incluindo 0 “hardware” dos comutadores (“switches”) de rede tipo “PoE”;').
et_source_paragraph('et_ocs_389_2025',15,'3.1.2. Categoria "SOFTWARE", composta pelas seguintes subcategorias:').
et_source_item('et_ocs_389_2025',15,'3.1.2').
et_source_location('et_ocs_389_2025',15,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0015','Anexo I – item 3.1.2','3.1.2. Categoria "SOFTWARE", composta pelas seguintes subcategorias:').
clause_of('c389_2025_et_0015','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0015','et_ocs_389_2025',paragraphs([15])).
et_provenance_page('c389_2025_et_0015','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',15,'suporte_manutencao_cftv','documented_item','3.1.2. Categoria "SOFTWARE", composta pelas seguintes subcategorias:').
et_source_paragraph('et_ocs_389_2025',16,'3.1.2.1. Todos os ativos da Subcategoria “APLICACGAO DE CFTV”, incluindo aplicagdes de “softwares” "HIKCENTRAL PROFESSIONAL", "HIKCENTRAL PSTOR" e "ROSE REPLICATOR OVERSEAS FOR HIKVISION", todas licenciadas e instaladas sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”;').
et_source_item('et_ocs_389_2025',16,'3.1.2.1').
et_source_location('et_ocs_389_2025',16,pages([24])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0016','Anexo I – item 3.1.2.1','3.1.2.1. Todos os ativos da Subcategoria “APLICACGAO DE CFTV”, incluindo aplicagdes de “softwares” "HIKCENTRAL PROFESSIONAL", "HIKCENTRAL PSTOR" e "ROSE REPLICATOR OVERSEAS FOR HIKVISION", todas licenciadas e instaladas sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”;').
clause_of('c389_2025_et_0016','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0016','et_ocs_389_2025',paragraphs([16])).
et_provenance_page('c389_2025_et_0016','et_ocs_389_2025',pages([24])).
et_specification('et_ocs_389_2025',16,'suporte_manutencao_cftv','documented_item','3.1.2.1. Todos os ativos da Subcategoria “APLICACGAO DE CFTV”, incluindo aplicagdes de “softwares” "HIKCENTRAL PROFESSIONAL", "HIKCENTRAL PSTOR" e "ROSE REPLICATOR OVERSEAS FOR HIKVISION", todas licenciadas e instaladas sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”;').
et_source_paragraph('et_ocs_389_2025',17,'3.1.2.2. Todos os ativos da subcategoria “SISTEMA OPERACIONAL”, incluindo as licengas de aplicagao de “software” “MICROSOFT WINDOWS SERVER 2016”, instalado sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICACGAO’”, e as licengas BNDES | 222%: de aplicagao de “software” “WINDOWS 10 PROFESSIONAL”, instalado sobre 0 “hardware” dos ativos da categoria “HARDWARE”, subcategoria “ESTACAO DE TRABALHO”; 3.2.A tabela abaixo descreve de forma detalhada a classificagao dos equipamentos e aplicagdes componentes do sistema de CFTV, dentro da categorizagao descrita no item 3.1. CATEGORIA SUBCATEGORIA EQUIPAMENTO/APLICACAO _| FABRICANTE CAMERA DIGITAL DOMO ("IP MINI- DOME CAMERA") HIKVISION CHINA CO. DISPOSITIVO DE CAMERA DIGITAL CANHAO ("IP CODIFICAGAO BULLET CAMERA") HIKVISION GHINA GO. INJETOR DE ENERGIA ("PoE INJECTOR? HIKVISION CHINA CO. GRAVADOR DIGITAL ("NVR HARDWARE GRAVADOR DIGITAL APPLIANCE" HIKVISION CHINA CO. i SERVIDOR DE GRAVACAOE | NORION TECNOLOGIA DA SERVIDOR DE APLICAGAO GERENCIAMENTO INFORMAGAO INDUSTRIA ESTACAO DE MONITORAMENTO | NORION TECNOLOGIA DA ESTAGAO DE TRABALHO ESTACGAO bE HONTORAMENTO eee eee MONITOR LG ELECTRONICS BRASIL COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH”) | TP-LINK CHINA HIKCENTRAL PROFESSIONAL _| HIKVISION CHINA CO. P HIKCENTRAL PSTOR HIKVISION CHINA CO. SOFTWARE APLICAGAO DE CFTV ROSE REPLICATOR OVERSEAS _ | HIKVISION CHINA CO. / ROSE FOR HIKVISION DATASYSTEMS INC. WINDOWS SERVER 2016 MICROSOFT CORP SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL _| MICROSOFT CORP Tabela B — Categoria / Subcategoria / Equipamento / Fabricante').
et_source_item('et_ocs_389_2025',17,'3.1.2.2').
et_source_location('et_ocs_389_2025',17,pages([24,25])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0017','Anexo I – item 3.1.2.2','3.1.2.2. Todos os ativos da subcategoria “SISTEMA OPERACIONAL”, incluindo as licengas de aplicagao de “software” “MICROSOFT WINDOWS SERVER 2016”, instalado sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICACGAO’”, e as licengas BNDES | 222%: de aplicagao de “software” “WINDOWS 10 PROFESSIONAL”, instalado sobre 0 “hardware” dos ativos da categoria “HARDWARE”, subcategoria “ESTACAO DE TRABALHO”; 3.2.A tabela abaixo descreve de forma detalhada a classificagao dos equipamentos e aplicagdes componentes do sistema de CFTV, dentro da categorizagao descrita no item 3.1. CATEGORIA SUBCATEGORIA EQUIPAMENTO/APLICACAO _| FABRICANTE CAMERA DIGITAL DOMO ("IP MINI- DOME CAMERA") HIKVISION CHINA CO. DISPOSITIVO DE CAMERA DIGITAL CANHAO ("IP CODIFICAGAO BULLET CAMERA") HIKVISION GHINA GO. INJETOR DE ENERGIA ("PoE INJECTOR? HIKVISION CHINA CO. GRAVADOR DIGITAL ("NVR HARDWARE GRAVADOR DIGITAL APPLIANCE" HIKVISION CHINA CO. i SERVIDOR DE GRAVACAOE | NORION TECNOLOGIA DA SERVIDOR DE APLICAGAO GERENCIAMENTO INFORMAGAO INDUSTRIA ESTACAO DE MONITORAMENTO | NORION TECNOLOGIA DA ESTAGAO DE TRABALHO ESTACGAO bE HONTORAMENTO eee eee MONITOR LG ELECTRONICS BRASIL COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH”) | TP-LINK CHINA HIKCENTRAL PROFESSIONAL _| HIKVISION CHINA CO. P HIKCENTRAL PSTOR HIKVISION CHINA CO. SOFTWARE APLICAGAO DE CFTV ROSE REPLICATOR OVERSEAS _ | HIKVISION CHINA CO. / ROSE FOR HIKVISION DATASYSTEMS INC. WINDOWS SERVER 2016 MICROSOFT CORP SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL _| MICROSOFT CORP Tabela B — Categoria / Subcategoria / Equipamento / Fabricante').
clause_of('c389_2025_et_0017','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0017','et_ocs_389_2025',paragraphs([17])).
et_provenance_page('c389_2025_et_0017','et_ocs_389_2025',pages([24,25])).
et_specification('et_ocs_389_2025',17,'suporte_manutencao_cftv','documented_item','3.1.2.2. Todos os ativos da subcategoria “SISTEMA OPERACIONAL”, incluindo as licengas de aplicagao de “software” “MICROSOFT WINDOWS SERVER 2016”, instalado sobre o “hardware” dos ativos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICACGAO’”, e as licengas BNDES | 222%: de aplicagao de “software” “WINDOWS 10 PROFESSIONAL”, instalado sobre 0 “hardware” dos ativos da categoria “HARDWARE”, subcategoria “ESTACAO DE TRABALHO”; 3.2.A tabela abaixo descreve de forma detalhada a classificagao dos equipamentos e aplicagdes componentes do sistema de CFTV, dentro da categorizagao descrita no item 3.1. CATEGORIA SUBCATEGORIA EQUIPAMENTO/APLICACAO _| FABRICANTE CAMERA DIGITAL DOMO ("IP MINI- DOME CAMERA") HIKVISION CHINA CO. DISPOSITIVO DE CAMERA DIGITAL CANHAO ("IP CODIFICAGAO BULLET CAMERA") HIKVISION GHINA GO. INJETOR DE ENERGIA ("PoE INJECTOR? HIKVISION CHINA CO. GRAVADOR DIGITAL ("NVR HARDWARE GRAVADOR DIGITAL APPLIANCE" HIKVISION CHINA CO. i SERVIDOR DE GRAVACAOE | NORION TECNOLOGIA DA SERVIDOR DE APLICAGAO GERENCIAMENTO INFORMAGAO INDUSTRIA ESTACAO DE MONITORAMENTO | NORION TECNOLOGIA DA ESTAGAO DE TRABALHO ESTACGAO bE HONTORAMENTO eee eee MONITOR LG ELECTRONICS BRASIL COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH”) | TP-LINK CHINA HIKCENTRAL PROFESSIONAL _| HIKVISION CHINA CO. P HIKCENTRAL PSTOR HIKVISION CHINA CO. SOFTWARE APLICAGAO DE CFTV ROSE REPLICATOR OVERSEAS _ | HIKVISION CHINA CO. / ROSE FOR HIKVISION DATASYSTEMS INC. WINDOWS SERVER 2016 MICROSOFT CORP SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL _| MICROSOFT CORP Tabela B — Categoria / Subcategoria / Equipamento / Fabricante').
et_source_paragraph('et_ocs_389_2025',18,'3.3. A distribuigao fisica (por localidade) atual dos equipamentos e aplicagdes instalados, bem como seus quantitativos segue abaixo: SUBCATEGORIA EQUIPAMENTOS / APLICACAO See TOTAL DISPOSITIVO DE CAMERA DIGITAL DOMO (‘IP MINI-DOME CAMERA’) __| 113 /0/10/9|13| 145 | CODIFICACAO CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”) [21 [ololfolo|{ at | INJETOR DE ENERGIA (“PoE INJECTOR’) fai lolololo|] 21 | GRAVADOR DIGITAL GRAVADOR DIGITAL (“NVR APPLIANCE” fi [olifi{i1{[ 4 | SERVIDOR DE APLICACAO SERVIDOR DE GRAVACAO E GERENCIAMENTO. [i [i1fofolo{ 2 | x ESTAGAO DE MONITORAMENTO (GABINETE: [2 fololojo| 2 | ESTAGAO DE TRABALHO ESTAGAO DE MONITORAMENTO (MONITOR) [4 jo|ofolo| 4 | COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH” [3 [olofolfo{ 3 | 7 HIKCENTRAL PROFESSIONAL fi [t;ofolo{ 2 | APLICACAO DE CFTV HIKCENTRAL PSTOR fa /1/ofojo/ 2 | ROSE REPLICATOR OVERSEAS FOR HIKVISION fi [ifofolo{ 2 | SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL. [2 fololfojo| 2 | Tabela C — Quantitativo Instalado de Equipamentos por Localidade').
et_source_item('et_ocs_389_2025',18,'3.3').
et_source_location('et_ocs_389_2025',18,pages([25])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0018','Anexo I – item 3.3','3.3. A distribuigao fisica (por localidade) atual dos equipamentos e aplicagdes instalados, bem como seus quantitativos segue abaixo: SUBCATEGORIA EQUIPAMENTOS / APLICACAO See TOTAL DISPOSITIVO DE CAMERA DIGITAL DOMO (‘IP MINI-DOME CAMERA’) __| 113 /0/10/9|13| 145 | CODIFICACAO CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”) [21 [ololfolo|{ at | INJETOR DE ENERGIA (“PoE INJECTOR’) fai lolololo|] 21 | GRAVADOR DIGITAL GRAVADOR DIGITAL (“NVR APPLIANCE” fi [olifi{i1{[ 4 | SERVIDOR DE APLICACAO SERVIDOR DE GRAVACAO E GERENCIAMENTO. [i [i1fofolo{ 2 | x ESTAGAO DE MONITORAMENTO (GABINETE: [2 fololojo| 2 | ESTAGAO DE TRABALHO ESTAGAO DE MONITORAMENTO (MONITOR) [4 jo|ofolo| 4 | COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH” [3 [olofolfo{ 3 | 7 HIKCENTRAL PROFESSIONAL fi [t;ofolo{ 2 | APLICACAO DE CFTV HIKCENTRAL PSTOR fa /1/ofojo/ 2 | ROSE REPLICATOR OVERSEAS FOR HIKVISION fi [ifofolo{ 2 | SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL. [2 fololfojo| 2 | Tabela C — Quantitativo Instalado de Equipamentos por Localidade').
clause_of('c389_2025_et_0018','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0018','et_ocs_389_2025',paragraphs([18])).
et_provenance_page('c389_2025_et_0018','et_ocs_389_2025',pages([25])).
et_specification('et_ocs_389_2025',18,'suporte_manutencao_cftv','documented_item','3.3. A distribuigao fisica (por localidade) atual dos equipamentos e aplicagdes instalados, bem como seus quantitativos segue abaixo: SUBCATEGORIA EQUIPAMENTOS / APLICACAO See TOTAL DISPOSITIVO DE CAMERA DIGITAL DOMO (‘IP MINI-DOME CAMERA’) __| 113 /0/10/9|13| 145 | CODIFICACAO CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”) [21 [ololfolo|{ at | INJETOR DE ENERGIA (“PoE INJECTOR’) fai lolololo|] 21 | GRAVADOR DIGITAL GRAVADOR DIGITAL (“NVR APPLIANCE” fi [olifi{i1{[ 4 | SERVIDOR DE APLICACAO SERVIDOR DE GRAVACAO E GERENCIAMENTO. [i [i1fofolo{ 2 | x ESTAGAO DE MONITORAMENTO (GABINETE: [2 fololojo| 2 | ESTAGAO DE TRABALHO ESTAGAO DE MONITORAMENTO (MONITOR) [4 jo|ofolo| 4 | COMUTADOR DE REDE COMUTADOR DE REDE (“SWITCH” [3 [olofolfo{ 3 | 7 HIKCENTRAL PROFESSIONAL fi [t;ofolo{ 2 | APLICACAO DE CFTV HIKCENTRAL PSTOR fa /1/ofojo/ 2 | ROSE REPLICATOR OVERSEAS FOR HIKVISION fi [ifofolo{ 2 | SISTEMA OPERACIONAL WINDOWS 10 PROFESSIONAL. [2 fololfojo| 2 | Tabela C — Quantitativo Instalado de Equipamentos por Localidade').
et_source_paragraph('et_ocs_389_2025',19,'3.4. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solucao entre as suas unidades sem prejuizo aos servicos prestados pelo CONTRATADO. apés, Ostensivo').
et_source_item('et_ocs_389_2025',19,'3.4').
et_source_location('et_ocs_389_2025',19,pages([25,26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0019','Anexo I – item 3.4','3.4. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solucao entre as suas unidades sem prejuizo aos servicos prestados pelo CONTRATADO. apés, Ostensivo').
clause_of('c389_2025_et_0019','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0019','et_ocs_389_2025',paragraphs([19])).
et_provenance_page('c389_2025_et_0019','et_ocs_389_2025',pages([25,26])).
et_specification('et_ocs_389_2025',19,'suporte_manutencao_cftv','documented_item','3.4. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solucao entre as suas unidades sem prejuizo aos servicos prestados pelo CONTRATADO. apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',20,'3.5. As Especificagdes Técnicas dos ativos (equipamentos e aplicagées) da solugao atualmente implantada so as seguintes:').
et_source_item('et_ocs_389_2025',20,'3.5').
et_source_location('et_ocs_389_2025',20,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0020','Anexo I – item 3.5','3.5. As Especificagdes Técnicas dos ativos (equipamentos e aplicagées) da solugao atualmente implantada so as seguintes:').
clause_of('c389_2025_et_0020','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0020','et_ocs_389_2025',paragraphs([20])).
et_provenance_page('c389_2025_et_0020','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',20,'suporte_manutencao_cftv','documented_item','3.5. As Especificagdes Técnicas dos ativos (equipamentos e aplicagées) da solugao atualmente implantada so as seguintes:').
et_source_paragraph('et_ocs_389_2025',21,'3.5.1. Categoria “HARDWARE”:').
et_source_item('et_ocs_389_2025',21,'3.5.1').
et_source_location('et_ocs_389_2025',21,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0021','Anexo I – item 3.5.1','3.5.1. Categoria “HARDWARE”:').
clause_of('c389_2025_et_0021','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0021','et_ocs_389_2025',paragraphs([21])).
et_provenance_page('c389_2025_et_0021','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',21,'suporte_manutencao_cftv','documented_item','3.5.1. Categoria “HARDWARE”:').
et_source_paragraph('et_ocs_389_2025',22,'3.5.1.1. Subcategoria “DISPOSITIVO DE CODIFICACAO”:').
et_source_item('et_ocs_389_2025',22,'3.5.1.1').
et_source_location('et_ocs_389_2025',22,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0022','Anexo I – item 3.5.1.1','3.5.1.1. Subcategoria “DISPOSITIVO DE CODIFICACAO”:').
clause_of('c389_2025_et_0022','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0022','et_ocs_389_2025',paragraphs([22])).
et_provenance_page('c389_2025_et_0022','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',22,'suporte_manutencao_cftv','documented_item','3.5.1.1. Subcategoria “DISPOSITIVO DE CODIFICACAO”:').
et_source_paragraph('et_ocs_389_2025',23,'3.5.1.1.1. Equipamento CAMERA DIGITAL DOMO (“IP MINI DOME CAMERA’)').
et_source_item('et_ocs_389_2025',23,'3.5.1.1.1').
et_source_location('et_ocs_389_2025',23,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0023','Anexo I – item 3.5.1.1.1','3.5.1.1.1. Equipamento CAMERA DIGITAL DOMO (“IP MINI DOME CAMERA’)').
clause_of('c389_2025_et_0023','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0023','et_ocs_389_2025',paragraphs([23])).
et_provenance_page('c389_2025_et_0023','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',23,'suporte_manutencao_cftv','documented_item','3.5.1.1.1. Equipamento CAMERA DIGITAL DOMO (“IP MINI DOME CAMERA’)').
et_source_paragraph('et_ocs_389_2025',24,'3.5.1.1.1.1. Da marca “Hikvision China’, modelo “DS-2CD3126G2-IS”;').
et_source_item('et_ocs_389_2025',24,'3.5.1.1.1.1').
et_source_location('et_ocs_389_2025',24,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0024','Anexo I – item 3.5.1.1.1.1','3.5.1.1.1.1. Da marca “Hikvision China’, modelo “DS-2CD3126G2-IS”;').
clause_of('c389_2025_et_0024','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0024','et_ocs_389_2025',paragraphs([24])).
et_provenance_page('c389_2025_et_0024','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',24,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.1. Da marca “Hikvision China’, modelo “DS-2CD3126G2-IS”;').
et_source_paragraph('et_ocs_389_2025',25,'3.5.1.1.1.2. Sensores 1/2.8 pol. (“Progressive Scan CMOS");').
et_source_item('et_ocs_389_2025',25,'3.5.1.1.1.2').
et_source_location('et_ocs_389_2025',25,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0025','Anexo I – item 3.5.1.1.1.2','3.5.1.1.1.2. Sensores 1/2.8 pol. (“Progressive Scan CMOS");').
clause_of('c389_2025_et_0025','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0025','et_ocs_389_2025',paragraphs([25])).
et_provenance_page('c389_2025_et_0025','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',25,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.2. Sensores 1/2.8 pol. (“Progressive Scan CMOS");').
et_source_paragraph('et_ocs_389_2025',26,'3.5.1.1.1.3. Resolugao Maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
et_source_item('et_ocs_389_2025',26,'3.5.1.1.1.3').
et_source_location('et_ocs_389_2025',26,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0026','Anexo I – item 3.5.1.1.1.3','3.5.1.1.1.3. Resolugao Maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
clause_of('c389_2025_et_0026','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0026','et_ocs_389_2025',paragraphs([26])).
et_provenance_page('c389_2025_et_0026','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',26,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.3. Resolugao Maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
et_source_paragraph('et_ocs_389_2025',27,'3.5.1.1.1.4. Lentes tipo “Fixed Focal’, distancia focal fixa de 2.8 mm, abertura F1.4;').
et_source_item('et_ocs_389_2025',27,'3.5.1.1.1.4').
et_source_location('et_ocs_389_2025',27,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0027','Anexo I – item 3.5.1.1.1.4','3.5.1.1.1.4. Lentes tipo “Fixed Focal’, distancia focal fixa de 2.8 mm, abertura F1.4;').
clause_of('c389_2025_et_0027','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0027','et_ocs_389_2025',paragraphs([27])).
et_provenance_page('c389_2025_et_0027','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',27,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.4. Lentes tipo “Fixed Focal’, distancia focal fixa de 2.8 mm, abertura F1.4;').
et_source_paragraph('et_ocs_389_2025',28,'3.5.1.1.1.5. Até seis canais de visualizagao direta, sem auxilio de servidor de fluxo;').
et_source_item('et_ocs_389_2025',28,'3.5.1.1.1.5').
et_source_location('et_ocs_389_2025',28,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0028','Anexo I – item 3.5.1.1.1.5','3.5.1.1.1.5. Até seis canais de visualizagao direta, sem auxilio de servidor de fluxo;').
clause_of('c389_2025_et_0028','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0028','et_ocs_389_2025',paragraphs([28])).
et_provenance_page('c389_2025_et_0028','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',28,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.5. Até seis canais de visualizagao direta, sem auxilio de servidor de fluxo;').
et_source_paragraph('et_ocs_389_2025',29,'3.5.1.1.1.6. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, com maxima de 8 Kbps;').
et_source_item('et_ocs_389_2025',29,'3.5.1.1.1.6').
et_source_location('et_ocs_389_2025',29,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0029','Anexo I – item 3.5.1.1.1.6','3.5.1.1.1.6. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, com maxima de 8 Kbps;').
clause_of('c389_2025_et_0029','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0029','et_ocs_389_2025',paragraphs([29])).
et_provenance_page('c389_2025_et_0029','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',29,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.6. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, com maxima de 8 Kbps;').
et_source_paragraph('et_ocs_389_2025',30,'3.5.1.1.1.7. Detecgao dia/noite manual ou automatica;').
et_source_item('et_ocs_389_2025',30,'3.5.1.1.1.7').
et_source_location('et_ocs_389_2025',30,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0030','Anexo I – item 3.5.1.1.1.7','3.5.1.1.1.7. Detecgao dia/noite manual ou automatica;').
clause_of('c389_2025_et_0030','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0030','et_ocs_389_2025',paragraphs([30])).
et_provenance_page('c389_2025_et_0030','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',30,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.7. Detecgao dia/noite manual ou automatica;').
et_source_paragraph('et_ocs_389_2025',31,'3.5.1.1.1.8. Detegao de eventos de movimento (“motion detect’), e encobrimento de imagens (“video tamper’);').
et_source_item('et_ocs_389_2025',31,'3.5.1.1.1.8').
et_source_location('et_ocs_389_2025',31,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0031','Anexo I – item 3.5.1.1.1.8','3.5.1.1.1.8. Detegao de eventos de movimento (“motion detect’), e encobrimento de imagens (“video tamper’);').
clause_of('c389_2025_et_0031','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0031','et_ocs_389_2025',paragraphs([31])).
et_provenance_page('c389_2025_et_0031','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',31,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.8. Detegao de eventos de movimento (“motion detect’), e encobrimento de imagens (“video tamper’);').
et_source_paragraph('et_ocs_389_2025',32,'3.5.1.1.1.9. Suporte a alarmes de contato seco (maximo de um contato);').
et_source_item('et_ocs_389_2025',32,'3.5.1.1.1.9').
et_source_location('et_ocs_389_2025',32,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0032','Anexo I – item 3.5.1.1.1.9','3.5.1.1.1.9. Suporte a alarmes de contato seco (maximo de um contato);').
clause_of('c389_2025_et_0032','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0032','et_ocs_389_2025',paragraphs([32])).
et_provenance_page('c389_2025_et_0032','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',32,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.9. Suporte a alarmes de contato seco (maximo de um contato);').
et_source_paragraph('et_ocs_389_2025',33,'3.5.1.1.1.10. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbps);').
et_source_item('et_ocs_389_2025',33,'3.5.1.1.1.10').
et_source_location('et_ocs_389_2025',33,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0033','Anexo I – item 3.5.1.1.1.10','3.5.1.1.1.10. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbps);').
clause_of('c389_2025_et_0033','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0033','et_ocs_389_2025',paragraphs([33])).
et_provenance_page('c389_2025_et_0033','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',33,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.10. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbps);').
et_source_paragraph('et_ocs_389_2025',34,'3.5.1.1.1.11. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE Switch’), com consumo maximo de 1,2W;').
et_source_item('et_ocs_389_2025',34,'3.5.1.1.1.11').
et_source_location('et_ocs_389_2025',34,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0034','Anexo I – item 3.5.1.1.1.11','3.5.1.1.1.11. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE Switch’), com consumo maximo de 1,2W;').
clause_of('c389_2025_et_0034','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0034','et_ocs_389_2025',paragraphs([34])).
et_provenance_page('c389_2025_et_0034','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',34,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.11. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE Switch’), com consumo maximo de 1,2W;').
et_source_paragraph('et_ocs_389_2025',35,'3.5.1.1.1.12. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
et_source_item('et_ocs_389_2025',35,'3.5.1.1.1.12').
et_source_location('et_ocs_389_2025',35,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0035','Anexo I – item 3.5.1.1.1.12','3.5.1.1.1.12. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
clause_of('c389_2025_et_0035','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0035','et_ocs_389_2025',paragraphs([35])).
et_provenance_page('c389_2025_et_0035','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',35,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.12. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
et_source_paragraph('et_ocs_389_2025',36,'3.5.1.1.1.13. Niveis de protegdo IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
et_source_item('et_ocs_389_2025',36,'3.5.1.1.1.13').
et_source_location('et_ocs_389_2025',36,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0036','Anexo I – item 3.5.1.1.1.13','3.5.1.1.1.13. Niveis de protegdo IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
clause_of('c389_2025_et_0036','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0036','et_ocs_389_2025',paragraphs([36])).
et_provenance_page('c389_2025_et_0036','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',36,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.13. Niveis de protegdo IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
et_source_paragraph('et_ocs_389_2025',37,'3.5.1.1.1.14. Peso de 0,82 kg;').
et_source_item('et_ocs_389_2025',37,'3.5.1.1.1.14').
et_source_location('et_ocs_389_2025',37,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0037','Anexo I – item 3.5.1.1.1.14','3.5.1.1.1.14. Peso de 0,82 kg;').
clause_of('c389_2025_et_0037','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0037','et_ocs_389_2025',paragraphs([37])).
et_provenance_page('c389_2025_et_0037','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',37,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.14. Peso de 0,82 kg;').
et_source_paragraph('et_ocs_389_2025',38,'3.5.1.1.1.15. Todas as cameras IP do tipo domo instaladas recebem energizagao por rede cabeada, via “PoE”, nao sendo utilizado nenhum injetor para suprir tal fungao;').
et_source_item('et_ocs_389_2025',38,'3.5.1.1.1.15').
et_source_location('et_ocs_389_2025',38,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0038','Anexo I – item 3.5.1.1.1.15','3.5.1.1.1.15. Todas as cameras IP do tipo domo instaladas recebem energizagao por rede cabeada, via “PoE”, nao sendo utilizado nenhum injetor para suprir tal fungao;').
clause_of('c389_2025_et_0038','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0038','et_ocs_389_2025',paragraphs([38])).
et_provenance_page('c389_2025_et_0038','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',38,'suporte_manutencao_cftv','documented_item','3.5.1.1.1.15. Todas as cameras IP do tipo domo instaladas recebem energizagao por rede cabeada, via “PoE”, nao sendo utilizado nenhum injetor para suprir tal fungao;').
et_source_paragraph('et_ocs_389_2025',39,'3.5.1.1.2. Equipamento CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”)').
et_source_item('et_ocs_389_2025',39,'3.5.1.1.2').
et_source_location('et_ocs_389_2025',39,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0039','Anexo I – item 3.5.1.1.2','3.5.1.1.2. Equipamento CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”)').
clause_of('c389_2025_et_0039','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0039','et_ocs_389_2025',paragraphs([39])).
et_provenance_page('c389_2025_et_0039','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',39,'suporte_manutencao_cftv','documented_item','3.5.1.1.2. Equipamento CAMERA DIGITAL CANHAO (“IP BULLET CAMERA”)').
et_source_paragraph('et_ocs_389_2025',40,'3.5.1.1.2.1. Da marca “Hikvision China”, modelo “DS-2CD3626G2T-IZS”;').
et_source_item('et_ocs_389_2025',40,'3.5.1.1.2.1').
et_source_location('et_ocs_389_2025',40,pages([26])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0040','Anexo I – item 3.5.1.1.2.1','3.5.1.1.2.1. Da marca “Hikvision China”, modelo “DS-2CD3626G2T-IZS”;').
clause_of('c389_2025_et_0040','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0040','et_ocs_389_2025',paragraphs([40])).
et_provenance_page('c389_2025_et_0040','et_ocs_389_2025',pages([26])).
et_specification('et_ocs_389_2025',40,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.1. Da marca “Hikvision China”, modelo “DS-2CD3626G2T-IZS”;').
et_source_paragraph('et_ocs_389_2025',41,'3.5.1.1.2.2. Sensores 1/2.8” “Progressive Scan CMOS’; BNDES ee').
et_source_item('et_ocs_389_2025',41,'3.5.1.1.2.2').
et_source_location('et_ocs_389_2025',41,pages([26,27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0041','Anexo I – item 3.5.1.1.2.2','3.5.1.1.2.2. Sensores 1/2.8” “Progressive Scan CMOS’; BNDES ee').
clause_of('c389_2025_et_0041','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0041','et_ocs_389_2025',paragraphs([41])).
et_provenance_page('c389_2025_et_0041','et_ocs_389_2025',pages([26,27])).
et_specification('et_ocs_389_2025',41,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.2. Sensores 1/2.8” “Progressive Scan CMOS’; BNDES ee').
et_source_paragraph('et_ocs_389_2025',42,'3.5.1.1.2.3. lluminador suplementar tipo “/R Cut Filter’, comprimento de onda maximo de 850 nm;').
et_source_item('et_ocs_389_2025',42,'3.5.1.1.2.3').
et_source_location('et_ocs_389_2025',42,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0042','Anexo I – item 3.5.1.1.2.3','3.5.1.1.2.3. lluminador suplementar tipo “/R Cut Filter’, comprimento de onda maximo de 850 nm;').
clause_of('c389_2025_et_0042','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0042','et_ocs_389_2025',paragraphs([42])).
et_provenance_page('c389_2025_et_0042','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',42,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.3. lluminador suplementar tipo “/R Cut Filter’, comprimento de onda maximo de 850 nm;').
et_source_paragraph('et_ocs_389_2025',43,'3.5.1.1.2.4. Resolugao maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
et_source_item('et_ocs_389_2025',43,'3.5.1.1.2.4').
et_source_location('et_ocs_389_2025',43,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0043','Anexo I – item 3.5.1.1.2.4','3.5.1.1.2.4. Resolugao maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
clause_of('c389_2025_et_0043','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0043','et_ocs_389_2025',paragraphs([43])).
et_provenance_page('c389_2025_et_0043','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',43,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.4. Resolugao maxima 1920x1080 (“FullHD”), em frequéncia de 60 Hz;').
et_source_paragraph('et_ocs_389_2025',44,'3.5.1.1.2.5. Lentes tipo “Varifocal”, acionamento por motor, distancia focal variavel de 2.7 até 13.5 mm, abertura F1.4;').
et_source_item('et_ocs_389_2025',44,'3.5.1.1.2.5').
et_source_location('et_ocs_389_2025',44,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0044','Anexo I – item 3.5.1.1.2.5','3.5.1.1.2.5. Lentes tipo “Varifocal”, acionamento por motor, distancia focal variavel de 2.7 até 13.5 mm, abertura F1.4;').
clause_of('c389_2025_et_0044','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0044','et_ocs_389_2025',paragraphs([44])).
et_provenance_page('c389_2025_et_0044','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',44,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.5. Lentes tipo “Varifocal”, acionamento por motor, distancia focal variavel de 2.7 até 13.5 mm, abertura F1.4;').
et_source_paragraph('et_ocs_389_2025',45,'3.5.1.1.2.6. Até seis canais de visualizacao direta, sem servidor de fluxo;').
et_source_item('et_ocs_389_2025',45,'3.5.1.1.2.6').
et_source_location('et_ocs_389_2025',45,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0045','Anexo I – item 3.5.1.1.2.6','3.5.1.1.2.6. Até seis canais de visualizacao direta, sem servidor de fluxo;').
clause_of('c389_2025_et_0045','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0045','et_ocs_389_2025',paragraphs([45])).
et_provenance_page('c389_2025_et_0045','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',45,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.6. Até seis canais de visualizacao direta, sem servidor de fluxo;').
et_source_paragraph('et_ocs_389_2025',46,'3.5.1.1.2.7. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, maxima de 8 Kbps;').
et_source_item('et_ocs_389_2025',46,'3.5.1.1.2.7').
et_source_location('et_ocs_389_2025',46,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0046','Anexo I – item 3.5.1.1.2.7','3.5.1.1.2.7. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, maxima de 8 Kbps;').
clause_of('c389_2025_et_0046','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0046','et_ocs_389_2025',paragraphs([46])).
et_provenance_page('c389_2025_et_0046','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',46,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.7. Suporte aos padrées ITU-T H.264 (“MPEG-4 AVC”) e ITU-T H265 (“HEVC”), com taxa de bits variavel ou constante, maxima de 8 Kbps;').
et_source_paragraph('et_ocs_389_2025',47,'3.5.1.1.2.8. Detecgao dia/noite manual ou automatica;').
et_source_item('et_ocs_389_2025',47,'3.5.1.1.2.8').
et_source_location('et_ocs_389_2025',47,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0047','Anexo I – item 3.5.1.1.2.8','3.5.1.1.2.8. Detecgao dia/noite manual ou automatica;').
clause_of('c389_2025_et_0047','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0047','et_ocs_389_2025',paragraphs([47])).
et_provenance_page('c389_2025_et_0047','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',47,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.8. Detecgao dia/noite manual ou automatica;').
et_source_paragraph('et_ocs_389_2025',48,'3.5.1.1.2.9. Detecao de eventos de movimento (“motion detect’) e encobrimento de imagens (“video tamper’);').
et_source_item('et_ocs_389_2025',48,'3.5.1.1.2.9').
et_source_location('et_ocs_389_2025',48,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0048','Anexo I – item 3.5.1.1.2.9','3.5.1.1.2.9. Detecao de eventos de movimento (“motion detect’) e encobrimento de imagens (“video tamper’);').
clause_of('c389_2025_et_0048','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0048','et_ocs_389_2025',paragraphs([48])).
et_provenance_page('c389_2025_et_0048','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',48,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.9. Detecao de eventos de movimento (“motion detect’) e encobrimento de imagens (“video tamper’);').
et_source_paragraph('et_ocs_389_2025',49,'3.5.1.1.2.10. Suporte a alarmes de contato seco (maximo de dois contatos);').
et_source_item('et_ocs_389_2025',49,'3.5.1.1.2.10').
et_source_location('et_ocs_389_2025',49,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0049','Anexo I – item 3.5.1.1.2.10','3.5.1.1.2.10. Suporte a alarmes de contato seco (maximo de dois contatos);').
clause_of('c389_2025_et_0049','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0049','et_ocs_389_2025',paragraphs([49])).
et_provenance_page('c389_2025_et_0049','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',49,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.10. Suporte a alarmes de contato seco (maximo de dois contatos);').
et_source_paragraph('et_ocs_389_2025',50,'3.5.1.1.2.11. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbits)').
et_source_item('et_ocs_389_2025',50,'3.5.1.1.2.11').
et_source_location('et_ocs_389_2025',50,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0050','Anexo I – item 3.5.1.1.2.11','3.5.1.1.2.11. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbits)').
clause_of('c389_2025_et_0050','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0050','et_ocs_389_2025',paragraphs([50])).
et_provenance_page('c389_2025_et_0050','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',50,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.11. Conexao de rede cabeada padrao IEEE 802.3u (“Ethernet’ 10/100 Mbits)').
et_source_paragraph('et_ocs_389_2025',51,'3.5.1.1.2.12. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE switch”) ou fonte injetora, com consumo maximo de 15W;').
et_source_item('et_ocs_389_2025',51,'3.5.1.1.2.12').
et_source_location('et_ocs_389_2025',51,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0051','Anexo I – item 3.5.1.1.2.12','3.5.1.1.2.12. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE switch”) ou fonte injetora, com consumo maximo de 15W;').
clause_of('c389_2025_et_0051','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0051','et_ocs_389_2025',paragraphs([51])).
et_provenance_page('c389_2025_et_0051','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',51,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.12. Alimentagao por rede cabeada (“PoE”) padrao IEEE 802.3at, Classe 4, via comutador de rede principal (“PoE switch”) ou fonte injetora, com consumo maximo de 15W;').
et_source_paragraph('et_ocs_389_2025',52,'3.5.1.1.2.13. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
et_source_item('et_ocs_389_2025',52,'3.5.1.1.2.13').
et_source_location('et_ocs_389_2025',52,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0052','Anexo I – item 3.5.1.1.2.13','3.5.1.1.2.13. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
clause_of('c389_2025_et_0052','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0052','et_ocs_389_2025',paragraphs([52])).
et_provenance_page('c389_2025_et_0052','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',52,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.13. Aceita conexao nativa de cartao MicroSD, SDHC ou SDXC, de até 512 GB;').
et_source_paragraph('et_ocs_389_2025',53,'3.5.1.1.2.14. Niveis de protecao IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
et_source_item('et_ocs_389_2025',53,'3.5.1.1.2.14').
et_source_location('et_ocs_389_2025',53,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0053','Anexo I – item 3.5.1.1.2.14','3.5.1.1.2.14. Niveis de protecao IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
clause_of('c389_2025_et_0053','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0053','et_ocs_389_2025',paragraphs([53])).
et_provenance_page('c389_2025_et_0053','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',53,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.14. Niveis de protecao IP67 (IEC 60529-2013) e IK10 (IEC 62262:2002);').
et_source_paragraph('et_ocs_389_2025',54,'3.5.1.1.2.15. Peso de 1,335 kg;').
et_source_item('et_ocs_389_2025',54,'3.5.1.1.2.15').
et_source_location('et_ocs_389_2025',54,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0054','Anexo I – item 3.5.1.1.2.15','3.5.1.1.2.15. Peso de 1,335 kg;').
clause_of('c389_2025_et_0054','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0054','et_ocs_389_2025',paragraphs([54])).
et_provenance_page('c389_2025_et_0054','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',54,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.15. Peso de 1,335 kg;').
et_source_paragraph('et_ocs_389_2025',55,'3.5.1.1.2.16. Todas as cameras IP do tipo canhao, se encontram em areas suscetiveis as intempéries provenientes de ambiente externo;').
et_source_item('et_ocs_389_2025',55,'3.5.1.1.2.16').
et_source_location('et_ocs_389_2025',55,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0055','Anexo I – item 3.5.1.1.2.16','3.5.1.1.2.16. Todas as cameras IP do tipo canhao, se encontram em areas suscetiveis as intempéries provenientes de ambiente externo;').
clause_of('c389_2025_et_0055','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0055','et_ocs_389_2025',paragraphs([55])).
et_provenance_page('c389_2025_et_0055','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',55,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.16. Todas as cameras IP do tipo canhao, se encontram em areas suscetiveis as intempéries provenientes de ambiente externo;').
et_source_paragraph('et_ocs_389_2025',56,'3.5.1.1.2.17. Cada uma das cameras IP do tipo canhao veio acompanhada de um injetor de energia (“PoE Injector”), especificado no item 3.5.1.1.3;').
et_source_item('et_ocs_389_2025',56,'3.5.1.1.2.17').
et_source_location('et_ocs_389_2025',56,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0056','Anexo I – item 3.5.1.1.2.17','3.5.1.1.2.17. Cada uma das cameras IP do tipo canhao veio acompanhada de um injetor de energia (“PoE Injector”), especificado no item 3.5.1.1.3;').
clause_of('c389_2025_et_0056','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0056','et_ocs_389_2025',paragraphs([56])).
et_provenance_page('c389_2025_et_0056','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',56,'suporte_manutencao_cftv','documented_item','3.5.1.1.2.17. Cada uma das cameras IP do tipo canhao veio acompanhada de um injetor de energia (“PoE Injector”), especificado no item 3.5.1.1.3;').
et_source_paragraph('et_ocs_389_2025',57,'3.5.1.1.3. Equipamento INJETOR DE ENERGIA (“POE INJECTOR”)').
et_source_item('et_ocs_389_2025',57,'3.5.1.1.3').
et_source_location('et_ocs_389_2025',57,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0057','Anexo I – item 3.5.1.1.3','3.5.1.1.3. Equipamento INJETOR DE ENERGIA (“POE INJECTOR”)').
clause_of('c389_2025_et_0057','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0057','et_ocs_389_2025',paragraphs([57])).
et_provenance_page('c389_2025_et_0057','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',57,'suporte_manutencao_cftv','documented_item','3.5.1.1.3. Equipamento INJETOR DE ENERGIA (“POE INJECTOR”)').
et_source_paragraph('et_ocs_389_2025',58,'3.5.1.1.3.1. Da marca “Hikvision China”, modelo “DS-2PA6000-POE”;').
et_source_item('et_ocs_389_2025',58,'3.5.1.1.3.1').
et_source_location('et_ocs_389_2025',58,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0058','Anexo I – item 3.5.1.1.3.1','3.5.1.1.3.1. Da marca “Hikvision China”, modelo “DS-2PA6000-POE”;').
clause_of('c389_2025_et_0058','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0058','et_ocs_389_2025',paragraphs([58])).
et_provenance_page('c389_2025_et_0058','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',58,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.1. Da marca “Hikvision China”, modelo “DS-2PA6000-POE”;').
et_source_paragraph('et_ocs_389_2025',59,'3.5.1.1.3.2. Suporte para transferéncia de dados nos padrées IEEE 802.3i (10BASE-T), IEEE 802.3u (100BASE-TX) e IEEE 802.3ab (1000BASE-T);').
et_source_item('et_ocs_389_2025',59,'3.5.1.1.3.2').
et_source_location('et_ocs_389_2025',59,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0059','Anexo I – item 3.5.1.1.3.2','3.5.1.1.3.2. Suporte para transferéncia de dados nos padrées IEEE 802.3i (10BASE-T), IEEE 802.3u (100BASE-TX) e IEEE 802.3ab (1000BASE-T);').
clause_of('c389_2025_et_0059','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0059','et_ocs_389_2025',paragraphs([59])).
et_provenance_page('c389_2025_et_0059','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',59,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.2. Suporte para transferéncia de dados nos padrées IEEE 802.3i (10BASE-T), IEEE 802.3u (100BASE-TX) e IEEE 802.3ab (1000BASE-T);').
et_source_paragraph('et_ocs_389_2025',60,'3.5.1.1.3.3. Corrente de entrada de 2 A;').
et_source_item('et_ocs_389_2025',60,'3.5.1.1.3.3').
et_source_location('et_ocs_389_2025',60,pages([27])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0060','Anexo I – item 3.5.1.1.3.3','3.5.1.1.3.3. Corrente de entrada de 2 A;').
clause_of('c389_2025_et_0060','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0060','et_ocs_389_2025',paragraphs([60])).
et_provenance_page('c389_2025_et_0060','et_ocs_389_2025',pages([27])).
et_specification('et_ocs_389_2025',60,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.3. Corrente de entrada de 2 A;').
et_source_paragraph('et_ocs_389_2025',61,'3.5.1.1.3.4. Tensao de saida admitida entre 54 V e 57 V DC; BNDES Se |').
et_source_item('et_ocs_389_2025',61,'3.5.1.1.3.4').
et_source_location('et_ocs_389_2025',61,pages([27,28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0061','Anexo I – item 3.5.1.1.3.4','3.5.1.1.3.4. Tensao de saida admitida entre 54 V e 57 V DC; BNDES Se |').
clause_of('c389_2025_et_0061','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0061','et_ocs_389_2025',paragraphs([61])).
et_provenance_page('c389_2025_et_0061','et_ocs_389_2025',pages([27,28])).
et_specification('et_ocs_389_2025',61,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.4. Tensao de saida admitida entre 54 V e 57 V DC; BNDES Se |').
et_source_paragraph('et_ocs_389_2025',62,'3.5.1.1.3.5. Temperatura de trabalho entre -20°C e 60°C;').
et_source_item('et_ocs_389_2025',62,'3.5.1.1.3.5').
et_source_location('et_ocs_389_2025',62,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0062','Anexo I – item 3.5.1.1.3.5','3.5.1.1.3.5. Temperatura de trabalho entre -20°C e 60°C;').
clause_of('c389_2025_et_0062','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0062','et_ocs_389_2025',paragraphs([62])).
et_provenance_page('c389_2025_et_0062','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',62,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.5. Temperatura de trabalho entre -20°C e 60°C;').
et_source_paragraph('et_ocs_389_2025',63,'3.5.1.1.3.6. Compativel com os padrées IEEE 802.3af (“PoE”) e IEEE 802.3at (“PoE+”) para energizagao via rede de dados cabeada;').
et_source_item('et_ocs_389_2025',63,'3.5.1.1.3.6').
et_source_location('et_ocs_389_2025',63,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0063','Anexo I – item 3.5.1.1.3.6','3.5.1.1.3.6. Compativel com os padrées IEEE 802.3af (“PoE”) e IEEE 802.3at (“PoE+”) para energizagao via rede de dados cabeada;').
clause_of('c389_2025_et_0063','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0063','et_ocs_389_2025',paragraphs([63])).
et_provenance_page('c389_2025_et_0063','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',63,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.6. Compativel com os padrées IEEE 802.3af (“PoE”) e IEEE 802.3at (“PoE+”) para energizagao via rede de dados cabeada;').
et_source_paragraph('et_ocs_389_2025',64,'3.5.1.1.3.7. Voltagem de entrada alternada AC admitida na faixa de 90V até 264V;').
et_source_item('et_ocs_389_2025',64,'3.5.1.1.3.7').
et_source_location('et_ocs_389_2025',64,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0064','Anexo I – item 3.5.1.1.3.7','3.5.1.1.3.7. Voltagem de entrada alternada AC admitida na faixa de 90V até 264V;').
clause_of('c389_2025_et_0064','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0064','et_ocs_389_2025',paragraphs([64])).
et_provenance_page('c389_2025_et_0064','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',64,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.7. Voltagem de entrada alternada AC admitida na faixa de 90V até 264V;').
et_source_paragraph('et_ocs_389_2025',65,'3.5.1.1.3.8. Protegao contra sobretensao e curto-circuito;').
et_source_item('et_ocs_389_2025',65,'3.5.1.1.3.8').
et_source_location('et_ocs_389_2025',65,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0065','Anexo I – item 3.5.1.1.3.8','3.5.1.1.3.8. Protegao contra sobretensao e curto-circuito;').
clause_of('c389_2025_et_0065','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0065','et_ocs_389_2025',paragraphs([65])).
et_provenance_page('c389_2025_et_0065','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',65,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.8. Protegao contra sobretensao e curto-circuito;').
et_source_paragraph('et_ocs_389_2025',66,'3.5.1.1.3.9. Peso de 0,473 Kg.').
et_source_item('et_ocs_389_2025',66,'3.5.1.1.3.9').
et_source_location('et_ocs_389_2025',66,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0066','Anexo I – item 3.5.1.1.3.9','3.5.1.1.3.9. Peso de 0,473 Kg.').
clause_of('c389_2025_et_0066','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0066','et_ocs_389_2025',paragraphs([66])).
et_provenance_page('c389_2025_et_0066','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',66,'suporte_manutencao_cftv','documented_item','3.5.1.1.3.9. Peso de 0,473 Kg.').
et_source_paragraph('et_ocs_389_2025',67,'3.5.1.2. Subcategoria “GRAVADOR DIGITAL”:').
et_source_item('et_ocs_389_2025',67,'3.5.1.2').
et_source_location('et_ocs_389_2025',67,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0067','Anexo I – item 3.5.1.2','3.5.1.2. Subcategoria “GRAVADOR DIGITAL”:').
clause_of('c389_2025_et_0067','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0067','et_ocs_389_2025',paragraphs([67])).
et_provenance_page('c389_2025_et_0067','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',67,'suporte_manutencao_cftv','documented_item','3.5.1.2. Subcategoria “GRAVADOR DIGITAL”:').
et_source_paragraph('et_ocs_389_2025',68,'3.5.1.2.1. Equipamento GRAVADOR DIGITAL (“NVR APPLIANCE’)').
et_source_item('et_ocs_389_2025',68,'3.5.1.2.1').
et_source_location('et_ocs_389_2025',68,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0068','Anexo I – item 3.5.1.2.1','3.5.1.2.1. Equipamento GRAVADOR DIGITAL (“NVR APPLIANCE’)').
clause_of('c389_2025_et_0068','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0068','et_ocs_389_2025',paragraphs([68])).
et_provenance_page('c389_2025_et_0068','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',68,'suporte_manutencao_cftv','documented_item','3.5.1.2.1. Equipamento GRAVADOR DIGITAL (“NVR APPLIANCE’)').
et_source_paragraph('et_ocs_389_2025',69,'3.5.1.2.1.1. Da marca “Hikvision China”, modelo “iVMS-Blazer Pro/128/16H”;').
et_source_item('et_ocs_389_2025',69,'3.5.1.2.1.1').
et_source_location('et_ocs_389_2025',69,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0069','Anexo I – item 3.5.1.2.1.1','3.5.1.2.1.1. Da marca “Hikvision China”, modelo “iVMS-Blazer Pro/128/16H”;').
clause_of('c389_2025_et_0069','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0069','et_ocs_389_2025',paragraphs([69])).
et_provenance_page('c389_2025_et_0069','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',69,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.1. Da marca “Hikvision China”, modelo “iVMS-Blazer Pro/128/16H”;').
et_source_paragraph('et_ocs_389_2025',70,'3.5.1.2.1.2. Composto por duas placas de servidor (“blade server’), a saber:').
et_source_item('et_ocs_389_2025',70,'3.5.1.2.1.2').
et_source_location('et_ocs_389_2025',70,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0070','Anexo I – item 3.5.1.2.1.2','3.5.1.2.1.2. Composto por duas placas de servidor (“blade server’), a saber:').
clause_of('c389_2025_et_0070','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0070','et_ocs_389_2025',paragraphs([70])).
et_provenance_page('c389_2025_et_0070','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',70,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.2. Composto por duas placas de servidor (“blade server’), a saber:').
et_source_paragraph('et_ocs_389_2025',71,'3.5.1.2.1.2.1. Placa de Gerenciamento da marca Intel, CPU da marca Intel modelo “Xeon Quad- Core (64-bit) E3-1225V5", frequéncia 3,30GHz, memoria DDR4 ECC, capacidade 8GB, 4 (quatro) conex6es de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, sistema operacional embarcado Microsoft Windows Server;').
et_source_item('et_ocs_389_2025',71,'3.5.1.2.1.2.1').
et_source_location('et_ocs_389_2025',71,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0071','Anexo I – item 3.5.1.2.1.2.1','3.5.1.2.1.2.1. Placa de Gerenciamento da marca Intel, CPU da marca Intel modelo “Xeon Quad- Core (64-bit) E3-1225V5", frequéncia 3,30GHz, memoria DDR4 ECC, capacidade 8GB, 4 (quatro) conex6es de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, sistema operacional embarcado Microsoft Windows Server;').
clause_of('c389_2025_et_0071','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0071','et_ocs_389_2025',paragraphs([71])).
et_provenance_page('c389_2025_et_0071','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',71,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.2.1. Placa de Gerenciamento da marca Intel, CPU da marca Intel modelo “Xeon Quad- Core (64-bit) E3-1225V5", frequéncia 3,30GHz, memoria DDR4 ECC, capacidade 8GB, 4 (quatro) conex6es de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, sistema operacional embarcado Microsoft Windows Server;').
et_source_paragraph('et_ocs_389_2025',72,'3.5.1.2.1.2.2. Placa de Armazenamento marca Intel, CPU da marca Intel, modelo “Core 13-6100”, 4 (quatro) conexGes de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, Capacidade de armazenamento de 1TB até 8TB, op¢ao de RAID 0, RAID 1, RAID 5, RAID 6, RAID 10 e reposic¢ao (“Hot Spare”), conector SATA;').
et_source_item('et_ocs_389_2025',72,'3.5.1.2.1.2.2').
et_source_location('et_ocs_389_2025',72,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0072','Anexo I – item 3.5.1.2.1.2.2','3.5.1.2.1.2.2. Placa de Armazenamento marca Intel, CPU da marca Intel, modelo “Core 13-6100”, 4 (quatro) conexGes de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, Capacidade de armazenamento de 1TB até 8TB, op¢ao de RAID 0, RAID 1, RAID 5, RAID 6, RAID 10 e reposic¢ao (“Hot Spare”), conector SATA;').
clause_of('c389_2025_et_0072','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0072','et_ocs_389_2025',paragraphs([72])).
et_provenance_page('c389_2025_et_0072','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',72,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.2.2. Placa de Armazenamento marca Intel, CPU da marca Intel, modelo “Core 13-6100”, 4 (quatro) conexGes de rede tipo Ethernet, conector RJ-45 10/100/1000 Mbps, Capacidade de armazenamento de 1TB até 8TB, op¢ao de RAID 0, RAID 1, RAID 5, RAID 6, RAID 10 e reposic¢ao (“Hot Spare”), conector SATA;').
et_source_paragraph('et_ocs_389_2025',73,'3.5.1.2.1.3. Licenciado para até 128 canais, 1 camera por canal;').
et_source_item('et_ocs_389_2025',73,'3.5.1.2.1.3').
et_source_location('et_ocs_389_2025',73,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0073','Anexo I – item 3.5.1.2.1.3','3.5.1.2.1.3. Licenciado para até 128 canais, 1 camera por canal;').
clause_of('c389_2025_et_0073','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0073','et_ocs_389_2025',paragraphs([73])).
et_provenance_page('c389_2025_et_0073','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',73,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.3. Licenciado para até 128 canais, 1 camera por canal;').
et_source_paragraph('et_ocs_389_2025',74,'3.5.1.2.1.4. Fonte alimentagao dupla, do tipo fixa (sem “hot-swap”), faixa de voltagem de 100V até 240V AC, frequéncia de trabalho de 50Hz ou 60Hz, consumo maximo de 225W (por fonte), consumo médio total de 150W (por fonte);').
et_source_item('et_ocs_389_2025',74,'3.5.1.2.1.4').
et_source_location('et_ocs_389_2025',74,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0074','Anexo I – item 3.5.1.2.1.4','3.5.1.2.1.4. Fonte alimentagao dupla, do tipo fixa (sem “hot-swap”), faixa de voltagem de 100V até 240V AC, frequéncia de trabalho de 50Hz ou 60Hz, consumo maximo de 225W (por fonte), consumo médio total de 150W (por fonte);').
clause_of('c389_2025_et_0074','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0074','et_ocs_389_2025',paragraphs([74])).
et_provenance_page('c389_2025_et_0074','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',74,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.4. Fonte alimentagao dupla, do tipo fixa (sem “hot-swap”), faixa de voltagem de 100V até 240V AC, frequéncia de trabalho de 50Hz ou 60Hz, consumo maximo de 225W (por fonte), consumo médio total de 150W (por fonte);').
et_source_paragraph('et_ocs_389_2025',75,'3.5.1.2.1.5. Temperatura de trabalho entre 0°C e 50°C;').
et_source_item('et_ocs_389_2025',75,'3.5.1.2.1.5').
et_source_location('et_ocs_389_2025',75,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0075','Anexo I – item 3.5.1.2.1.5','3.5.1.2.1.5. Temperatura de trabalho entre 0°C e 50°C;').
clause_of('c389_2025_et_0075','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0075','et_ocs_389_2025',paragraphs([75])).
et_provenance_page('c389_2025_et_0075','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',75,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.5. Temperatura de trabalho entre 0°C e 50°C;').
et_source_paragraph('et_ocs_389_2025',76,'3.5.1.2.1.6. Umidade de trabalho entre 10% e 90% (UR);').
et_source_item('et_ocs_389_2025',76,'3.5.1.2.1.6').
et_source_location('et_ocs_389_2025',76,pages([28])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0076','Anexo I – item 3.5.1.2.1.6','3.5.1.2.1.6. Umidade de trabalho entre 10% e 90% (UR);').
clause_of('c389_2025_et_0076','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0076','et_ocs_389_2025',paragraphs([76])).
et_provenance_page('c389_2025_et_0076','et_ocs_389_2025',pages([28])).
et_specification('et_ocs_389_2025',76,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.6. Umidade de trabalho entre 10% e 90% (UR);').
et_source_paragraph('et_ocs_389_2025',77,'3.5.1.2.1.7. Dimensées (LxPxA) de 487mm x 560mm x 133mm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “front’ x 3 “rack units”); BNDES Se |').
et_source_item('et_ocs_389_2025',77,'3.5.1.2.1.7').
et_source_location('et_ocs_389_2025',77,pages([28,29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0077','Anexo I – item 3.5.1.2.1.7','3.5.1.2.1.7. Dimensées (LxPxA) de 487mm x 560mm x 133mm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “front’ x 3 “rack units”); BNDES Se |').
clause_of('c389_2025_et_0077','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0077','et_ocs_389_2025',paragraphs([77])).
et_provenance_page('c389_2025_et_0077','et_ocs_389_2025',pages([28,29])).
et_specification('et_ocs_389_2025',77,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.7. Dimensées (LxPxA) de 487mm x 560mm x 133mm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “front’ x 3 “rack units”); BNDES Se |').
et_source_paragraph('et_ocs_389_2025',78,'3.5.1.2.1.8. Peso maximo entre 20Kg e 25Kg (dependendo da quantidade de discos de gravacao instalados);').
et_source_item('et_ocs_389_2025',78,'3.5.1.2.1.8').
et_source_location('et_ocs_389_2025',78,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0078','Anexo I – item 3.5.1.2.1.8','3.5.1.2.1.8. Peso maximo entre 20Kg e 25Kg (dependendo da quantidade de discos de gravacao instalados);').
clause_of('c389_2025_et_0078','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0078','et_ocs_389_2025',paragraphs([78])).
et_provenance_page('c389_2025_et_0078','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',78,'suporte_manutencao_cftv','documented_item','3.5.1.2.1.8. Peso maximo entre 20Kg e 25Kg (dependendo da quantidade de discos de gravacao instalados);').
et_source_paragraph('et_ocs_389_2025',79,'3.5.1.3. Subcategoria “SERVIDOR DE APLICAGAO” 3.5.1.3.1.Da Marca NORION, modelo “K-Stor 12 X2 Professional’, Numero de Peca “K12X2421016G100T3G”;').
et_source_item('et_ocs_389_2025',79,'3.5.1.3').
et_source_location('et_ocs_389_2025',79,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0079','Anexo I – item 3.5.1.3','3.5.1.3. Subcategoria “SERVIDOR DE APLICAGAO” 3.5.1.3.1.Da Marca NORION, modelo “K-Stor 12 X2 Professional’, Numero de Peca “K12X2421016G100T3G”;').
clause_of('c389_2025_et_0079','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0079','et_ocs_389_2025',paragraphs([79])).
et_provenance_page('c389_2025_et_0079','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',79,'suporte_manutencao_cftv','documented_item','3.5.1.3. Subcategoria “SERVIDOR DE APLICAGAO” 3.5.1.3.1.Da Marca NORION, modelo “K-Stor 12 X2 Professional’, Numero de Peca “K12X2421016G100T3G”;').
et_source_paragraph('et_ocs_389_2025',80,'3.5.1.3.2. Placa principal com dois processadores “Intel Xeon” Geracao 2, com até 28 nucleos por processador;').
et_source_item('et_ocs_389_2025',80,'3.5.1.3.2').
et_source_location('et_ocs_389_2025',80,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0080','Anexo I – item 3.5.1.3.2','3.5.1.3.2. Placa principal com dois processadores “Intel Xeon” Geracao 2, com até 28 nucleos por processador;').
clause_of('c389_2025_et_0080','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0080','et_ocs_389_2025',paragraphs([80])).
et_provenance_page('c389_2025_et_0080','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',80,'suporte_manutencao_cftv','documented_item','3.5.1.3.2. Placa principal com dois processadores “Intel Xeon” Geracao 2, com até 28 nucleos por processador;').
et_source_paragraph('et_ocs_389_2025',81,'3.5.1.3.3. Memoria RAM instalada de 256GB, 8 soquetes DIMM DDR4 de 32GB, corregao ECC;').
et_source_item('et_ocs_389_2025',81,'3.5.1.3.3').
et_source_location('et_ocs_389_2025',81,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0081','Anexo I – item 3.5.1.3.3','3.5.1.3.3. Memoria RAM instalada de 256GB, 8 soquetes DIMM DDR4 de 32GB, corregao ECC;').
clause_of('c389_2025_et_0081','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0081','et_ocs_389_2025',paragraphs([81])).
et_provenance_page('c389_2025_et_0081','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',81,'suporte_manutencao_cftv','documented_item','3.5.1.3.3. Memoria RAM instalada de 256GB, 8 soquetes DIMM DDR4 de 32GB, corregao ECC;').
et_source_paragraph('et_ocs_389_2025',82,'3.5.1.3.4. Armazenamento de um disco de NVMe de capacidade de 256GB, para sistema operacional, e 12 (doze) discos SAS, montados em gavetas “Hot-Swap”, SAS/SATA de 3,5 pol., opc¢ao RAID, para armazenamento de gravagées;').
et_source_item('et_ocs_389_2025',82,'3.5.1.3.4').
et_source_location('et_ocs_389_2025',82,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0082','Anexo I – item 3.5.1.3.4','3.5.1.3.4. Armazenamento de um disco de NVMe de capacidade de 256GB, para sistema operacional, e 12 (doze) discos SAS, montados em gavetas “Hot-Swap”, SAS/SATA de 3,5 pol., opc¢ao RAID, para armazenamento de gravagées;').
clause_of('c389_2025_et_0082','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0082','et_ocs_389_2025',paragraphs([82])).
et_provenance_page('c389_2025_et_0082','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',82,'suporte_manutencao_cftv','documented_item','3.5.1.3.4. Armazenamento de um disco de NVMe de capacidade de 256GB, para sistema operacional, e 12 (doze) discos SAS, montados em gavetas “Hot-Swap”, SAS/SATA de 3,5 pol., opc¢ao RAID, para armazenamento de gravagées;').
et_source_paragraph('et_ocs_389_2025',83,'3.5.1.3.5. Acesso de rede com 2 (duas) placas “/ntel Network Adapter’, velocidade “Gigabit Ethernet’, mais 2 (dois) adaptadores SFP para conexao “10 Gigabit Ethernet’;').
et_source_item('et_ocs_389_2025',83,'3.5.1.3.5').
et_source_location('et_ocs_389_2025',83,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0083','Anexo I – item 3.5.1.3.5','3.5.1.3.5. Acesso de rede com 2 (duas) placas “/ntel Network Adapter’, velocidade “Gigabit Ethernet’, mais 2 (dois) adaptadores SFP para conexao “10 Gigabit Ethernet’;').
clause_of('c389_2025_et_0083','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0083','et_ocs_389_2025',paragraphs([83])).
et_provenance_page('c389_2025_et_0083','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',83,'suporte_manutencao_cftv','documented_item','3.5.1.3.5. Acesso de rede com 2 (duas) placas “/ntel Network Adapter’, velocidade “Gigabit Ethernet’, mais 2 (dois) adaptadores SFP para conexao “10 Gigabit Ethernet’;').
et_source_paragraph('et_ocs_389_2025',84,'3.5.1.3.6. Alimentagao por 2 (duas) fontes de 800W, modo redundante 1+1, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
et_source_item('et_ocs_389_2025',84,'3.5.1.3.6').
et_source_location('et_ocs_389_2025',84,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0084','Anexo I – item 3.5.1.3.6','3.5.1.3.6. Alimentagao por 2 (duas) fontes de 800W, modo redundante 1+1, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
clause_of('c389_2025_et_0084','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0084','et_ocs_389_2025',paragraphs([84])).
et_provenance_page('c389_2025_et_0084','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',84,'suporte_manutencao_cftv','documented_item','3.5.1.3.6. Alimentagao por 2 (duas) fontes de 800W, modo redundante 1+1, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
et_source_paragraph('et_ocs_389_2025',85,'3.5.1.3.7. Temperatura de trabalho entre 0°C e 70°C;').
et_source_item('et_ocs_389_2025',85,'3.5.1.3.7').
et_source_location('et_ocs_389_2025',85,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0085','Anexo I – item 3.5.1.3.7','3.5.1.3.7. Temperatura de trabalho entre 0°C e 70°C;').
clause_of('c389_2025_et_0085','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0085','et_ocs_389_2025',paragraphs([85])).
et_provenance_page('c389_2025_et_0085','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',85,'suporte_manutencao_cftv','documented_item','3.5.1.3.7. Temperatura de trabalho entre 0°C e 70°C;').
et_source_paragraph('et_ocs_389_2025',86,'3.5.1.3.8. Dimensdes (L x P x A) de 44cm x 65cm x 8,9cm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “fronf’ x 2 “rack units”);').
et_source_item('et_ocs_389_2025',86,'3.5.1.3.8').
et_source_location('et_ocs_389_2025',86,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0086','Anexo I – item 3.5.1.3.8','3.5.1.3.8. Dimensdes (L x P x A) de 44cm x 65cm x 8,9cm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “fronf’ x 2 “rack units”);').
clause_of('c389_2025_et_0086','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0086','et_ocs_389_2025',paragraphs([86])).
et_provenance_page('c389_2025_et_0086','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',86,'suporte_manutencao_cftv','documented_item','3.5.1.3.8. Dimensdes (L x P x A) de 44cm x 65cm x 8,9cm, chassi para montagem em rack padrao ECA/EIA-310-D (19 pol. “fronf’ x 2 “rack units”);').
et_source_paragraph('et_ocs_389_2025',87,'3.5.1.3.9. Peso de até 22Kg (aproximadamente), com todos os discos montados;').
et_source_item('et_ocs_389_2025',87,'3.5.1.3.9').
et_source_location('et_ocs_389_2025',87,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0087','Anexo I – item 3.5.1.3.9','3.5.1.3.9. Peso de até 22Kg (aproximadamente), com todos os discos montados;').
clause_of('c389_2025_et_0087','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0087','et_ocs_389_2025',paragraphs([87])).
et_provenance_page('c389_2025_et_0087','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',87,'suporte_manutencao_cftv','documented_item','3.5.1.3.9. Peso de até 22Kg (aproximadamente), com todos os discos montados;').
et_source_paragraph('et_ocs_389_2025',88,'3.5.1.3.10. Pré-instalado com sistema operacional “Microsoft Windows Server 2016 Essentials Edition”.').
et_source_item('et_ocs_389_2025',88,'3.5.1.3.10').
et_source_location('et_ocs_389_2025',88,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0088','Anexo I – item 3.5.1.3.10','3.5.1.3.10. Pré-instalado com sistema operacional “Microsoft Windows Server 2016 Essentials Edition”.').
clause_of('c389_2025_et_0088','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0088','et_ocs_389_2025',paragraphs([88])).
et_provenance_page('c389_2025_et_0088','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',88,'suporte_manutencao_cftv','documented_item','3.5.1.3.10. Pré-instalado com sistema operacional “Microsoft Windows Server 2016 Essentials Edition”.').
et_source_paragraph('et_ocs_389_2025',89,'3.5.1.4. Subcategoria “ESTAGAO DE TRABALHO”').
et_source_item('et_ocs_389_2025',89,'3.5.1.4').
et_source_location('et_ocs_389_2025',89,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0089','Anexo I – item 3.5.1.4','3.5.1.4. Subcategoria “ESTAGAO DE TRABALHO”').
clause_of('c389_2025_et_0089','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0089','et_ocs_389_2025',paragraphs([89])).
et_provenance_page('c389_2025_et_0089','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',89,'suporte_manutencao_cftv','documented_item','3.5.1.4. Subcategoria “ESTAGAO DE TRABALHO”').
et_source_paragraph('et_ocs_389_2025',90,'3.5.1.4.1. Equipamento “ESTAGAO DE MONITORAMENTO (GABINETE)”').
et_source_item('et_ocs_389_2025',90,'3.5.1.4.1').
et_source_location('et_ocs_389_2025',90,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0090','Anexo I – item 3.5.1.4.1','3.5.1.4.1. Equipamento “ESTAGAO DE MONITORAMENTO (GABINETE)”').
clause_of('c389_2025_et_0090','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0090','et_ocs_389_2025',paragraphs([90])).
et_provenance_page('c389_2025_et_0090','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',90,'suporte_manutencao_cftv','documented_item','3.5.1.4.1. Equipamento “ESTAGAO DE MONITORAMENTO (GABINETE)”').
et_source_paragraph('et_ocs_389_2025',91,'3.5.1.4.1.1. Da marca NORION, série “1T Optimus”, modelo “1TVI594008G14T”;').
et_source_item('et_ocs_389_2025',91,'3.5.1.4.1.1').
et_source_location('et_ocs_389_2025',91,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0091','Anexo I – item 3.5.1.4.1.1','3.5.1.4.1.1. Da marca NORION, série “1T Optimus”, modelo “1TVI594008G14T”;').
clause_of('c389_2025_et_0091','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0091','et_ocs_389_2025',paragraphs([91])).
et_provenance_page('c389_2025_et_0091','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',91,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.1. Da marca NORION, série “1T Optimus”, modelo “1TVI594008G14T”;').
et_source_paragraph('et_ocs_389_2025',92,'3.5.1.4.1.2. Placa principal com processador “/nte! Core X Series’, modelo LGA2066;').
et_source_item('et_ocs_389_2025',92,'3.5.1.4.1.2').
et_source_location('et_ocs_389_2025',92,pages([29])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0092','Anexo I – item 3.5.1.4.1.2','3.5.1.4.1.2. Placa principal com processador “/nte! Core X Series’, modelo LGA2066;').
clause_of('c389_2025_et_0092','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0092','et_ocs_389_2025',paragraphs([92])).
et_provenance_page('c389_2025_et_0092','et_ocs_389_2025',pages([29])).
et_specification('et_ocs_389_2025',92,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.2. Placa principal com processador “/nte! Core X Series’, modelo LGA2066;').
et_source_paragraph('et_ocs_389_2025',93,'3.5.1.4.1.3. Memoria RAM instalada de 64GB, 4 soquetes DIMM DDR4 de 16GB; BNDES ee').
et_source_item('et_ocs_389_2025',93,'3.5.1.4.1.3').
et_source_location('et_ocs_389_2025',93,pages([29,30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0093','Anexo I – item 3.5.1.4.1.3','3.5.1.4.1.3. Memoria RAM instalada de 64GB, 4 soquetes DIMM DDR4 de 16GB; BNDES ee').
clause_of('c389_2025_et_0093','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0093','et_ocs_389_2025',paragraphs([93])).
et_provenance_page('c389_2025_et_0093','et_ocs_389_2025',pages([29,30])).
et_specification('et_ocs_389_2025',93,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.3. Memoria RAM instalada de 64GB, 4 soquetes DIMM DDR4 de 16GB; BNDES ee').
et_source_paragraph('et_ocs_389_2025',94,'3.5.1.4.1.4. Placa de video (GPU) marca NVIDIA, modelo P2000, 1 (uma) saida HDMI, 2 (duas) saidas “DisplayPort’ (DP), capacidade maxima de resolucgao nativa de 3840px x 2160px (UHD);').
et_source_item('et_ocs_389_2025',94,'3.5.1.4.1.4').
et_source_location('et_ocs_389_2025',94,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0094','Anexo I – item 3.5.1.4.1.4','3.5.1.4.1.4. Placa de video (GPU) marca NVIDIA, modelo P2000, 1 (uma) saida HDMI, 2 (duas) saidas “DisplayPort’ (DP), capacidade maxima de resolucgao nativa de 3840px x 2160px (UHD);').
clause_of('c389_2025_et_0094','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0094','et_ocs_389_2025',paragraphs([94])).
et_provenance_page('c389_2025_et_0094','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',94,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.4. Placa de video (GPU) marca NVIDIA, modelo P2000, 1 (uma) saida HDMI, 2 (duas) saidas “DisplayPort’ (DP), capacidade maxima de resolucgao nativa de 3840px x 2160px (UHD);').
et_source_paragraph('et_ocs_389_2025',95,'3.5.1.4.1.5. Armazenamento com 2 (dois) discos SATA, com capacidade combinada de 512GB;').
et_source_item('et_ocs_389_2025',95,'3.5.1.4.1.5').
et_source_location('et_ocs_389_2025',95,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0095','Anexo I – item 3.5.1.4.1.5','3.5.1.4.1.5. Armazenamento com 2 (dois) discos SATA, com capacidade combinada de 512GB;').
clause_of('c389_2025_et_0095','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0095','et_ocs_389_2025',paragraphs([95])).
et_provenance_page('c389_2025_et_0095','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',95,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.5. Armazenamento com 2 (dois) discos SATA, com capacidade combinada de 512GB;').
et_source_paragraph('et_ocs_389_2025',96,'3.5.1.4.1.6. Acesso de rede com 2 (duas) placas “Intel Network Adapter’, velocidade “Gigabit Ethernet’;').
et_source_item('et_ocs_389_2025',96,'3.5.1.4.1.6').
et_source_location('et_ocs_389_2025',96,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0096','Anexo I – item 3.5.1.4.1.6','3.5.1.4.1.6. Acesso de rede com 2 (duas) placas “Intel Network Adapter’, velocidade “Gigabit Ethernet’;').
clause_of('c389_2025_et_0096','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0096','et_ocs_389_2025',paragraphs([96])).
et_provenance_page('c389_2025_et_0096','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',96,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.6. Acesso de rede com 2 (duas) placas “Intel Network Adapter’, velocidade “Gigabit Ethernet’;').
et_source_paragraph('et_ocs_389_2025',97,'3.5.1.4.1.7. Alimentagao por 1 (uma) fonte de alimentagao 750W, PFC Ativo, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
et_source_item('et_ocs_389_2025',97,'3.5.1.4.1.7').
et_source_location('et_ocs_389_2025',97,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0097','Anexo I – item 3.5.1.4.1.7','3.5.1.4.1.7. Alimentagao por 1 (uma) fonte de alimentagao 750W, PFC Ativo, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
clause_of('c389_2025_et_0097','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0097','et_ocs_389_2025',paragraphs([97])).
et_provenance_page('c389_2025_et_0097','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',97,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.7. Alimentagao por 1 (uma) fonte de alimentagao 750W, PFC Ativo, entrada AC entre 100V e 240V, 50Hz até 60Hz;').
et_source_paragraph('et_ocs_389_2025',98,'3.5.1.4.1.8. Temperatura de trabalho entre 0°C e 70°C;').
et_source_item('et_ocs_389_2025',98,'3.5.1.4.1.8').
et_source_location('et_ocs_389_2025',98,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0098','Anexo I – item 3.5.1.4.1.8','3.5.1.4.1.8. Temperatura de trabalho entre 0°C e 70°C;').
clause_of('c389_2025_et_0098','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0098','et_ocs_389_2025',paragraphs([98])).
et_provenance_page('c389_2025_et_0098','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',98,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.8. Temperatura de trabalho entre 0°C e 70°C;').
et_source_paragraph('et_ocs_389_2025',99,'3.5.1.4.1.9. Peso de até 15Kg (aproximadamente);').
et_source_item('et_ocs_389_2025',99,'3.5.1.4.1.9').
et_source_location('et_ocs_389_2025',99,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0099','Anexo I – item 3.5.1.4.1.9','3.5.1.4.1.9. Peso de até 15Kg (aproximadamente);').
clause_of('c389_2025_et_0099','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0099','et_ocs_389_2025',paragraphs([99])).
et_provenance_page('c389_2025_et_0099','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',99,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.9. Peso de até 15Kg (aproximadamente);').
et_source_paragraph('et_ocs_389_2025',100,'3.5.1.4.1.10. Suporte a regime de operagao 24h/dia;').
et_source_item('et_ocs_389_2025',100,'3.5.1.4.1.10').
et_source_location('et_ocs_389_2025',100,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0100','Anexo I – item 3.5.1.4.1.10','3.5.1.4.1.10. Suporte a regime de operagao 24h/dia;').
clause_of('c389_2025_et_0100','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0100','et_ocs_389_2025',paragraphs([100])).
et_provenance_page('c389_2025_et_0100','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',100,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.10. Suporte a regime de operagao 24h/dia;').
et_source_paragraph('et_ocs_389_2025',101,'3.5.1.4.1.11. Pré-instalado com sistema operacional “Microsoft Windows 10 Professional Edition”.').
et_source_item('et_ocs_389_2025',101,'3.5.1.4.1.11').
et_source_location('et_ocs_389_2025',101,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0101','Anexo I – item 3.5.1.4.1.11','3.5.1.4.1.11. Pré-instalado com sistema operacional “Microsoft Windows 10 Professional Edition”.').
clause_of('c389_2025_et_0101','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0101','et_ocs_389_2025',paragraphs([101])).
et_provenance_page('c389_2025_et_0101','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',101,'suporte_manutencao_cftv','documented_item','3.5.1.4.1.11. Pré-instalado com sistema operacional “Microsoft Windows 10 Professional Edition”.').
et_source_paragraph('et_ocs_389_2025',102,'3.5.1.4.2. Equipamento “ESTAGAO DE MONITORAMENTO (MONITOR)”').
et_source_item('et_ocs_389_2025',102,'3.5.1.4.2').
et_source_location('et_ocs_389_2025',102,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0102','Anexo I – item 3.5.1.4.2','3.5.1.4.2. Equipamento “ESTAGAO DE MONITORAMENTO (MONITOR)”').
clause_of('c389_2025_et_0102','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0102','et_ocs_389_2025',paragraphs([102])).
et_provenance_page('c389_2025_et_0102','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',102,'suporte_manutencao_cftv','documented_item','3.5.1.4.2. Equipamento “ESTAGAO DE MONITORAMENTO (MONITOR)”').
et_source_paragraph('et_ocs_389_2025',103,'3.5.1.4.2.1. Do fabricante “LG ELECTRONICS BR”, modelo “UH7F-B”;').
et_source_item('et_ocs_389_2025',103,'3.5.1.4.2.1').
et_source_location('et_ocs_389_2025',103,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0103','Anexo I – item 3.5.1.4.2.1','3.5.1.4.2.1. Do fabricante “LG ELECTRONICS BR”, modelo “UH7F-B”;').
clause_of('c389_2025_et_0103','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0103','et_ocs_389_2025',paragraphs([103])).
et_provenance_page('c389_2025_et_0103','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',103,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.1. Do fabricante “LG ELECTRONICS BR”, modelo “UH7F-B”;').
et_source_paragraph('et_ocs_389_2025',104,'3.5.1.4.2.2. Possui tela ("Display") de tamanho padrao 55 pol., relagado de aspecto 16:9;').
et_source_item('et_ocs_389_2025',104,'3.5.1.4.2.2').
et_source_location('et_ocs_389_2025',104,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0104','Anexo I – item 3.5.1.4.2.2','3.5.1.4.2.2. Possui tela ("Display") de tamanho padrao 55 pol., relagado de aspecto 16:9;').
clause_of('c389_2025_et_0104','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0104','et_ocs_389_2025',paragraphs([104])).
et_provenance_page('c389_2025_et_0104','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',104,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.2. Possui tela ("Display") de tamanho padrao 55 pol., relagado de aspecto 16:9;').
et_source_paragraph('et_ocs_389_2025',105,'3.5.1.4.2.3. Capacidade maxima de resolugao nativa de 3840px x 2160px (UHD);').
et_source_item('et_ocs_389_2025',105,'3.5.1.4.2.3').
et_source_location('et_ocs_389_2025',105,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0105','Anexo I – item 3.5.1.4.2.3','3.5.1.4.2.3. Capacidade maxima de resolugao nativa de 3840px x 2160px (UHD);').
clause_of('c389_2025_et_0105','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0105','et_ocs_389_2025',paragraphs([105])).
et_provenance_page('c389_2025_et_0105','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',105,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.3. Capacidade maxima de resolugao nativa de 3840px x 2160px (UHD);').
et_source_paragraph('et_ocs_389_2025',106,'3.5.1.4.2.4. Suporte a regime de operacao 24h/dia;').
et_source_item('et_ocs_389_2025',106,'3.5.1.4.2.4').
et_source_location('et_ocs_389_2025',106,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0106','Anexo I – item 3.5.1.4.2.4','3.5.1.4.2.4. Suporte a regime de operacao 24h/dia;').
clause_of('c389_2025_et_0106','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0106','et_ocs_389_2025',paragraphs([106])).
et_provenance_page('c389_2025_et_0106','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',106,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.4. Suporte a regime de operacao 24h/dia;').
et_source_paragraph('et_ocs_389_2025',107,'3.5.1.4.2.5. Possui as seguintes entradas para conexao de dispositivos:').
et_source_item('et_ocs_389_2025',107,'3.5.1.4.2.5').
et_source_location('et_ocs_389_2025',107,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0107','Anexo I – item 3.5.1.4.2.5','3.5.1.4.2.5. Possui as seguintes entradas para conexao de dispositivos:').
clause_of('c389_2025_et_0107','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0107','et_ocs_389_2025',paragraphs([107])).
et_provenance_page('c389_2025_et_0107','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',107,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.5. Possui as seguintes entradas para conexao de dispositivos:').
et_source_paragraph('et_ocs_389_2025',108,'3.5.1.4.2.5.1. 3 (trés) entradas tipo HDMI;').
et_source_item('et_ocs_389_2025',108,'3.5.1.4.2.5.1').
et_source_location('et_ocs_389_2025',108,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0108','Anexo I – item 3.5.1.4.2.5.1','3.5.1.4.2.5.1. 3 (trés) entradas tipo HDMI;').
clause_of('c389_2025_et_0108','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0108','et_ocs_389_2025',paragraphs([108])).
et_provenance_page('c389_2025_et_0108','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',108,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.5.1. 3 (trés) entradas tipo HDMI;').
et_source_paragraph('et_ocs_389_2025',109,'3.5.1.4.2.5.2. 1 (uma) entrada tipo DP ("Display Port");').
et_source_item('et_ocs_389_2025',109,'3.5.1.4.2.5.2').
et_source_location('et_ocs_389_2025',109,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0109','Anexo I – item 3.5.1.4.2.5.2','3.5.1.4.2.5.2. 1 (uma) entrada tipo DP ("Display Port");').
clause_of('c389_2025_et_0109','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0109','et_ocs_389_2025',paragraphs([109])).
et_provenance_page('c389_2025_et_0109','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',109,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.5.2. 1 (uma) entrada tipo DP ("Display Port");').
et_source_paragraph('et_ocs_389_2025',110,'3.5.1.4.2.5.3. 1 (uma) entrada tipo DVI-D;').
et_source_item('et_ocs_389_2025',110,'3.5.1.4.2.5.3').
et_source_location('et_ocs_389_2025',110,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0110','Anexo I – item 3.5.1.4.2.5.3','3.5.1.4.2.5.3. 1 (uma) entrada tipo DVI-D;').
clause_of('c389_2025_et_0110','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0110','et_ocs_389_2025',paragraphs([110])).
et_provenance_page('c389_2025_et_0110','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',110,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.5.3. 1 (uma) entrada tipo DVI-D;').
et_source_paragraph('et_ocs_389_2025',111,'3.5.1.4.2.5.4. 2 (duas) entradas USB 2.0;').
et_source_item('et_ocs_389_2025',111,'3.5.1.4.2.5.4').
et_source_location('et_ocs_389_2025',111,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0111','Anexo I – item 3.5.1.4.2.5.4','3.5.1.4.2.5.4. 2 (duas) entradas USB 2.0;').
clause_of('c389_2025_et_0111','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0111','et_ocs_389_2025',paragraphs([111])).
et_provenance_page('c389_2025_et_0111','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',111,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.5.4. 2 (duas) entradas USB 2.0;').
et_source_paragraph('et_ocs_389_2025',112,'3.5.1.4.2.6. Temperatura de trabalho entre 0°C e 40°C, e umidade de trabalho (RH) entre 10% e 80%;').
et_source_item('et_ocs_389_2025',112,'3.5.1.4.2.6').
et_source_location('et_ocs_389_2025',112,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0112','Anexo I – item 3.5.1.4.2.6','3.5.1.4.2.6. Temperatura de trabalho entre 0°C e 40°C, e umidade de trabalho (RH) entre 10% e 80%;').
clause_of('c389_2025_et_0112','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0112','et_ocs_389_2025',paragraphs([112])).
et_provenance_page('c389_2025_et_0112','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',112,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.6. Temperatura de trabalho entre 0°C e 40°C, e umidade de trabalho (RH) entre 10% e 80%;').
et_source_paragraph('et_ocs_389_2025',113,'3.5.1.4.2.7. Alimentagao com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz;').
et_source_item('et_ocs_389_2025',113,'3.5.1.4.2.7').
et_source_location('et_ocs_389_2025',113,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0113','Anexo I – item 3.5.1.4.2.7','3.5.1.4.2.7. Alimentagao com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz;').
clause_of('c389_2025_et_0113','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0113','et_ocs_389_2025',paragraphs([113])).
et_provenance_page('c389_2025_et_0113','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',113,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.7. Alimentagao com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz;').
et_source_paragraph('et_ocs_389_2025',114,'3.5.1.4.2.8. Consumo de energia da ordem de 110W (tipico) e 160W (maximo);').
et_source_item('et_ocs_389_2025',114,'3.5.1.4.2.8').
et_source_location('et_ocs_389_2025',114,pages([30])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0114','Anexo I – item 3.5.1.4.2.8','3.5.1.4.2.8. Consumo de energia da ordem de 110W (tipico) e 160W (maximo);').
clause_of('c389_2025_et_0114','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0114','et_ocs_389_2025',paragraphs([114])).
et_provenance_page('c389_2025_et_0114','et_ocs_389_2025',pages([30])).
et_specification('et_ocs_389_2025',114,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.8. Consumo de energia da ordem de 110W (tipico) e 160W (maximo);').
et_source_paragraph('et_ocs_389_2025',115,'3.5.1.4.2.9. Peso estimado de 19Kg; apés, Ostensivo').
et_source_item('et_ocs_389_2025',115,'3.5.1.4.2.9').
et_source_location('et_ocs_389_2025',115,pages([30,31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0115','Anexo I – item 3.5.1.4.2.9','3.5.1.4.2.9. Peso estimado de 19Kg; apés, Ostensivo').
clause_of('c389_2025_et_0115','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0115','et_ocs_389_2025',paragraphs([115])).
et_provenance_page('c389_2025_et_0115','et_ocs_389_2025',pages([30,31])).
et_specification('et_ocs_389_2025',115,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.9. Peso estimado de 19Kg; apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',116,'3.5.1.4.2.10. Responsavel pela exibigao de imagens produzidas pelo equipamento "ESTACAO DE MONITORAMENTO (GABINETE)", estando conectado por 2 (duas) de suas portas HDMI;').
et_source_item('et_ocs_389_2025',116,'3.5.1.4.2.10').
et_source_location('et_ocs_389_2025',116,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0116','Anexo I – item 3.5.1.4.2.10','3.5.1.4.2.10. Responsavel pela exibigao de imagens produzidas pelo equipamento "ESTACAO DE MONITORAMENTO (GABINETE)", estando conectado por 2 (duas) de suas portas HDMI;').
clause_of('c389_2025_et_0116','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0116','et_ocs_389_2025',paragraphs([116])).
et_provenance_page('c389_2025_et_0116','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',116,'suporte_manutencao_cftv','documented_item','3.5.1.4.2.10. Responsavel pela exibigao de imagens produzidas pelo equipamento "ESTACAO DE MONITORAMENTO (GABINETE)", estando conectado por 2 (duas) de suas portas HDMI;').
et_source_paragraph('et_ocs_389_2025',117,'3.5.1.5. Subcategoria “COMUTADOR DE REDE”').
et_source_item('et_ocs_389_2025',117,'3.5.1.5').
et_source_location('et_ocs_389_2025',117,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0117','Anexo I – item 3.5.1.5','3.5.1.5. Subcategoria “COMUTADOR DE REDE”').
clause_of('c389_2025_et_0117','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0117','et_ocs_389_2025',paragraphs([117])).
et_provenance_page('c389_2025_et_0117','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',117,'suporte_manutencao_cftv','documented_item','3.5.1.5. Subcategoria “COMUTADOR DE REDE”').
et_source_paragraph('et_ocs_389_2025',118,'3.5.1.5.1. Equipamento “COMUTADOR DE REDE (“SWITCH”)').
et_source_item('et_ocs_389_2025',118,'3.5.1.5.1').
et_source_location('et_ocs_389_2025',118,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0118','Anexo I – item 3.5.1.5.1','3.5.1.5.1. Equipamento “COMUTADOR DE REDE (“SWITCH”)').
clause_of('c389_2025_et_0118','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0118','et_ocs_389_2025',paragraphs([118])).
et_provenance_page('c389_2025_et_0118','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',118,'suporte_manutencao_cftv','documented_item','3.5.1.5.1. Equipamento “COMUTADOR DE REDE (“SWITCH”)').
et_source_paragraph('et_ocs_389_2025',119,'3.5.1.5.1.1. Da marca TP-LINK, modelo "TL-SG2210P";').
et_source_item('et_ocs_389_2025',119,'3.5.1.5.1.1').
et_source_location('et_ocs_389_2025',119,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0119','Anexo I – item 3.5.1.5.1.1','3.5.1.5.1.1. Da marca TP-LINK, modelo "TL-SG2210P";').
clause_of('c389_2025_et_0119','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0119','et_ocs_389_2025',paragraphs([119])).
et_provenance_page('c389_2025_et_0119','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',119,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.1. Da marca TP-LINK, modelo "TL-SG2210P";').
et_source_paragraph('et_ocs_389_2025',120,'3.5.1.5.1.2. Possui 2 slots tipo SFP, com capacidade maxima IEEE 802.3ab ("Gigabit Ethernet"), e 8 portas com conector RJ45, também tipo "Gigabit Ethernet", com suporte a IEEE 802.3at ("Ethernet PoE");').
et_source_item('et_ocs_389_2025',120,'3.5.1.5.1.2').
et_source_location('et_ocs_389_2025',120,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0120','Anexo I – item 3.5.1.5.1.2','3.5.1.5.1.2. Possui 2 slots tipo SFP, com capacidade maxima IEEE 802.3ab ("Gigabit Ethernet"), e 8 portas com conector RJ45, também tipo "Gigabit Ethernet", com suporte a IEEE 802.3at ("Ethernet PoE");').
clause_of('c389_2025_et_0120','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0120','et_ocs_389_2025',paragraphs([120])).
et_provenance_page('c389_2025_et_0120','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',120,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.2. Possui 2 slots tipo SFP, com capacidade maxima IEEE 802.3ab ("Gigabit Ethernet"), e 8 portas com conector RJ45, também tipo "Gigabit Ethernet", com suporte a IEEE 802.3at ("Ethernet PoE");').
et_source_paragraph('et_ocs_389_2025',121,'3.5.1.5.1.3. Adaptador de energia externo AC/DC com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz, e saida DC regulada de 54V com 1.3A;').
et_source_item('et_ocs_389_2025',121,'3.5.1.5.1.3').
et_source_location('et_ocs_389_2025',121,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0121','Anexo I – item 3.5.1.5.1.3','3.5.1.5.1.3. Adaptador de energia externo AC/DC com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz, e saida DC regulada de 54V com 1.3A;').
clause_of('c389_2025_et_0121','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0121','et_ocs_389_2025',paragraphs([121])).
et_provenance_page('c389_2025_et_0121','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',121,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.3. Adaptador de energia externo AC/DC com voltagem de entrada AC entre 100V e 240V, frequéncia de 50Hz ou 60Hz, e saida DC regulada de 54V com 1.3A;').
et_source_paragraph('et_ocs_389_2025',122,'3.5.1.5.1.4. Consumo de energia da ordem de 76.5W com todos os dispositivos conectados as portas RJ45;').
et_source_item('et_ocs_389_2025',122,'3.5.1.5.1.4').
et_source_location('et_ocs_389_2025',122,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0122','Anexo I – item 3.5.1.5.1.4','3.5.1.5.1.4. Consumo de energia da ordem de 76.5W com todos os dispositivos conectados as portas RJ45;').
clause_of('c389_2025_et_0122','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0122','et_ocs_389_2025',paragraphs([122])).
et_provenance_page('c389_2025_et_0122','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',122,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.4. Consumo de energia da ordem de 76.5W com todos os dispositivos conectados as portas RJ45;').
et_source_paragraph('et_ocs_389_2025',123,'3.5.1.5.1.5. Temperatura de trabalho entre 0°C e 40°C;').
et_source_item('et_ocs_389_2025',123,'3.5.1.5.1.5').
et_source_location('et_ocs_389_2025',123,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0123','Anexo I – item 3.5.1.5.1.5','3.5.1.5.1.5. Temperatura de trabalho entre 0°C e 40°C;').
clause_of('c389_2025_et_0123','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0123','et_ocs_389_2025',paragraphs([123])).
et_provenance_page('c389_2025_et_0123','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',123,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.5. Temperatura de trabalho entre 0°C e 40°C;').
et_source_paragraph('et_ocs_389_2025',124,'3.5.1.5.1.6. Armazenados em caixas de protegao metalica, nao instalados em regiao aberta;').
et_source_item('et_ocs_389_2025',124,'3.5.1.5.1.6').
et_source_location('et_ocs_389_2025',124,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0124','Anexo I – item 3.5.1.5.1.6','3.5.1.5.1.6. Armazenados em caixas de protegao metalica, nao instalados em regiao aberta;').
clause_of('c389_2025_et_0124','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0124','et_ocs_389_2025',paragraphs([124])).
et_provenance_page('c389_2025_et_0124','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',124,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.6. Armazenados em caixas de protegao metalica, nao instalados em regiao aberta;').
et_source_paragraph('et_ocs_389_2025',125,'3.5.1.5.1.7. Responsavel, ao mesmo tempo, pela conexao de rede e alimentacao elétrica da(s) "CAMERA(s) DIGITAL(IS) DOMO", descritas no item 3.5.1.1.1;').
et_source_item('et_ocs_389_2025',125,'3.5.1.5.1.7').
et_source_location('et_ocs_389_2025',125,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0125','Anexo I – item 3.5.1.5.1.7','3.5.1.5.1.7. Responsavel, ao mesmo tempo, pela conexao de rede e alimentacao elétrica da(s) "CAMERA(s) DIGITAL(IS) DOMO", descritas no item 3.5.1.1.1;').
clause_of('c389_2025_et_0125','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0125','et_ocs_389_2025',paragraphs([125])).
et_provenance_page('c389_2025_et_0125','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',125,'suporte_manutencao_cftv','documented_item','3.5.1.5.1.7. Responsavel, ao mesmo tempo, pela conexao de rede e alimentacao elétrica da(s) "CAMERA(s) DIGITAL(IS) DOMO", descritas no item 3.5.1.1.1;').
et_source_paragraph('et_ocs_389_2025',126,'3.5.2. Categoria “SOFTWARE”:').
et_source_item('et_ocs_389_2025',126,'3.5.2').
et_source_location('et_ocs_389_2025',126,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0126','Anexo I – item 3.5.2','3.5.2. Categoria “SOFTWARE”:').
clause_of('c389_2025_et_0126','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0126','et_ocs_389_2025',paragraphs([126])).
et_provenance_page('c389_2025_et_0126','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',126,'suporte_manutencao_cftv','documented_item','3.5.2. Categoria “SOFTWARE”:').
et_source_paragraph('et_ocs_389_2025',127,'3.5.2.1. Subcategoria “APLICACAO DE CFTV”:').
et_source_item('et_ocs_389_2025',127,'3.5.2.1').
et_source_location('et_ocs_389_2025',127,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0127','Anexo I – item 3.5.2.1','3.5.2.1. Subcategoria “APLICACAO DE CFTV”:').
clause_of('c389_2025_et_0127','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0127','et_ocs_389_2025',paragraphs([127])).
et_provenance_page('c389_2025_et_0127','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',127,'suporte_manutencao_cftv','documented_item','3.5.2.1. Subcategoria “APLICACAO DE CFTV”:').
et_source_paragraph('et_ocs_389_2025',128,'3.5.2.1.1. Aplicagao “HIKCENTRAL PROFESSIONAL”:').
et_source_item('et_ocs_389_2025',128,'3.5.2.1.1').
et_source_location('et_ocs_389_2025',128,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0128','Anexo I – item 3.5.2.1.1','3.5.2.1.1. Aplicagao “HIKCENTRAL PROFESSIONAL”:').
clause_of('c389_2025_et_0128','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0128','et_ocs_389_2025',paragraphs([128])).
et_provenance_page('c389_2025_et_0128','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',128,'suporte_manutencao_cftv','documented_item','3.5.2.1.1. Aplicagao “HIKCENTRAL PROFESSIONAL”:').
et_source_paragraph('et_ocs_389_2025',129,'3.5.2.1.1.1. Do fabricante “HIKVISION CHINA”;').
et_source_item('et_ocs_389_2025',129,'3.5.2.1.1.1').
et_source_location('et_ocs_389_2025',129,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0129','Anexo I – item 3.5.2.1.1.1','3.5.2.1.1.1. Do fabricante “HIKVISION CHINA”;').
clause_of('c389_2025_et_0129','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0129','et_ocs_389_2025',paragraphs([129])).
et_provenance_page('c389_2025_et_0129','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',129,'suporte_manutencao_cftv','documented_item','3.5.2.1.1.1. Do fabricante “HIKVISION CHINA”;').
et_source_paragraph('et_ocs_389_2025',130,'3.5.2.1.1.2. Aplicagado responsavel pelo gerenciamento da solugao de CFTV como um todo, tendo conexées ldgicas com os ativos da categoria “HARDWARE”, subcategorias "DISPOSITIVO DE CODIFICAGAO", "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (GABINETE)", e os demais ativos da categoria “SOFTWARE”, subcategoria “APLICACAO DE CFTV” ;').
et_source_item('et_ocs_389_2025',130,'3.5.2.1.1.2').
et_source_location('et_ocs_389_2025',130,pages([31])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0130','Anexo I – item 3.5.2.1.1.2','3.5.2.1.1.2. Aplicagado responsavel pelo gerenciamento da solugao de CFTV como um todo, tendo conexées ldgicas com os ativos da categoria “HARDWARE”, subcategorias "DISPOSITIVO DE CODIFICAGAO", "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (GABINETE)", e os demais ativos da categoria “SOFTWARE”, subcategoria “APLICACAO DE CFTV” ;').
clause_of('c389_2025_et_0130','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0130','et_ocs_389_2025',paragraphs([130])).
et_provenance_page('c389_2025_et_0130','et_ocs_389_2025',pages([31])).
et_specification('et_ocs_389_2025',130,'suporte_manutencao_cftv','documented_item','3.5.2.1.1.2. Aplicagado responsavel pelo gerenciamento da solugao de CFTV como um todo, tendo conexées ldgicas com os ativos da categoria “HARDWARE”, subcategorias "DISPOSITIVO DE CODIFICAGAO", "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (GABINETE)", e os demais ativos da categoria “SOFTWARE”, subcategoria “APLICACAO DE CFTV” ;').
et_source_paragraph('et_ocs_389_2025',131,'3.5.2.1.1.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-secundario, com esquema ativo-inativo; apés, Ostensivo').
et_source_item('et_ocs_389_2025',131,'3.5.2.1.1.3').
et_source_location('et_ocs_389_2025',131,pages([31,32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0131','Anexo I – item 3.5.2.1.1.3','3.5.2.1.1.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-secundario, com esquema ativo-inativo; apés, Ostensivo').
clause_of('c389_2025_et_0131','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0131','et_ocs_389_2025',paragraphs([131])).
et_provenance_page('c389_2025_et_0131','et_ocs_389_2025',pages([31,32])).
et_specification('et_ocs_389_2025',131,'suporte_manutencao_cftv','documented_item','3.5.2.1.1.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-secundario, com esquema ativo-inativo; apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',132,'3.5.2.1.2. Aplicagao “HIKCENTRAL PSTOR”:').
et_source_item('et_ocs_389_2025',132,'3.5.2.1.2').
et_source_location('et_ocs_389_2025',132,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0132','Anexo I – item 3.5.2.1.2','3.5.2.1.2. Aplicagao “HIKCENTRAL PSTOR”:').
clause_of('c389_2025_et_0132','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0132','et_ocs_389_2025',paragraphs([132])).
et_provenance_page('c389_2025_et_0132','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',132,'suporte_manutencao_cftv','documented_item','3.5.2.1.2. Aplicagao “HIKCENTRAL PSTOR”:').
et_source_paragraph('et_ocs_389_2025',133,'3.5.2.1.2.1. Do fabricante “HIKVISION CHINA”;').
et_source_item('et_ocs_389_2025',133,'3.5.2.1.2.1').
et_source_location('et_ocs_389_2025',133,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0133','Anexo I – item 3.5.2.1.2.1','3.5.2.1.2.1. Do fabricante “HIKVISION CHINA”;').
clause_of('c389_2025_et_0133','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0133','et_ocs_389_2025',paragraphs([133])).
et_provenance_page('c389_2025_et_0133','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',133,'suporte_manutencao_cftv','documented_item','3.5.2.1.2.1. Do fabricante “HIKVISION CHINA”;').
et_source_paragraph('et_ocs_389_2025',134,'3.5.2.1.2.2. Aplicagado responsavel pela gravacao de imagens oriundas dos ativos da categoria “HARDWARE”, subcategorias “DISPOSITIVOS DE CODIFICAGAO’ e “GRAVADOR DIGITAL’;').
et_source_item('et_ocs_389_2025',134,'3.5.2.1.2.2').
et_source_location('et_ocs_389_2025',134,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0134','Anexo I – item 3.5.2.1.2.2','3.5.2.1.2.2. Aplicagado responsavel pela gravacao de imagens oriundas dos ativos da categoria “HARDWARE”, subcategorias “DISPOSITIVOS DE CODIFICAGAO’ e “GRAVADOR DIGITAL’;').
clause_of('c389_2025_et_0134','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0134','et_ocs_389_2025',paragraphs([134])).
et_provenance_page('c389_2025_et_0134','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',134,'suporte_manutencao_cftv','documented_item','3.5.2.1.2.2. Aplicagado responsavel pela gravacao de imagens oriundas dos ativos da categoria “HARDWARE”, subcategorias “DISPOSITIVOS DE CODIFICAGAO’ e “GRAVADOR DIGITAL’;').
et_source_paragraph('et_ocs_389_2025',135,'3.5.2.1.2.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-primario, com esquema ativo- ativo;').
et_source_item('et_ocs_389_2025',135,'3.5.2.1.2.3').
et_source_location('et_ocs_389_2025',135,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0135','Anexo I – item 3.5.2.1.2.3','3.5.2.1.2.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-primario, com esquema ativo- ativo;').
clause_of('c389_2025_et_0135','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0135','et_ocs_389_2025',paragraphs([135])).
et_provenance_page('c389_2025_et_0135','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',135,'suporte_manutencao_cftv','documented_item','3.5.2.1.2.3. E executada em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDORES DE APLICAGAO”, em regime de trabalho primario-primario, com esquema ativo- ativo;').
et_source_paragraph('et_ocs_389_2025',136,'3.5.2.1.3. Aplicagao “ROSE REPLICATOR OVERSEAS FOR HIKVISION”:').
et_source_item('et_ocs_389_2025',136,'3.5.2.1.3').
et_source_location('et_ocs_389_2025',136,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0136','Anexo I – item 3.5.2.1.3','3.5.2.1.3. Aplicagao “ROSE REPLICATOR OVERSEAS FOR HIKVISION”:').
clause_of('c389_2025_et_0136','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0136','et_ocs_389_2025',paragraphs([136])).
et_provenance_page('c389_2025_et_0136','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',136,'suporte_manutencao_cftv','documented_item','3.5.2.1.3. Aplicagao “ROSE REPLICATOR OVERSEAS FOR HIKVISION”:').
et_source_paragraph('et_ocs_389_2025',137,'3.5.2.1.3.1. Do fabricante “ROSE DATASYSTEMS INC’;').
et_source_item('et_ocs_389_2025',137,'3.5.2.1.3.1').
et_source_location('et_ocs_389_2025',137,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0137','Anexo I – item 3.5.2.1.3.1','3.5.2.1.3.1. Do fabricante “ROSE DATASYSTEMS INC’;').
clause_of('c389_2025_et_0137','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0137','et_ocs_389_2025',paragraphs([137])).
et_provenance_page('c389_2025_et_0137','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',137,'suporte_manutencao_cftv','documented_item','3.5.2.1.3.1. Do fabricante “ROSE DATASYSTEMS INC’;').
et_source_paragraph('et_ocs_389_2025',138,'3.5.2.1.3.2. Responsavel pela organizagao do regime de trabalho da aplicagado “HIKCENTRAL PROFESSIONAL”, descrito no item 3.5.2.1.1.3;').
et_source_item('et_ocs_389_2025',138,'3.5.2.1.3.2').
et_source_location('et_ocs_389_2025',138,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0138','Anexo I – item 3.5.2.1.3.2','3.5.2.1.3.2. Responsavel pela organizagao do regime de trabalho da aplicagado “HIKCENTRAL PROFESSIONAL”, descrito no item 3.5.2.1.1.3;').
clause_of('c389_2025_et_0138','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0138','et_ocs_389_2025',paragraphs([138])).
et_provenance_page('c389_2025_et_0138','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',138,'suporte_manutencao_cftv','documented_item','3.5.2.1.3.2. Responsavel pela organizagao do regime de trabalho da aplicagado “HIKCENTRAL PROFESSIONAL”, descrito no item 3.5.2.1.1.3;').
et_source_paragraph('et_ocs_389_2025',139,'3.5.2.1.3.3. Fornece a aplicagao caracteristicas de resiliéncia e disponibilidade, fornecendo transferéncia automatica para o servidor secundario, em caso de falha do primario;').
et_source_item('et_ocs_389_2025',139,'3.5.2.1.3.3').
et_source_location('et_ocs_389_2025',139,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0139','Anexo I – item 3.5.2.1.3.3','3.5.2.1.3.3. Fornece a aplicagao caracteristicas de resiliéncia e disponibilidade, fornecendo transferéncia automatica para o servidor secundario, em caso de falha do primario;').
clause_of('c389_2025_et_0139','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0139','et_ocs_389_2025',paragraphs([139])).
et_provenance_page('c389_2025_et_0139','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',139,'suporte_manutencao_cftv','documented_item','3.5.2.1.3.3. Fornece a aplicagao caracteristicas de resiliéncia e disponibilidade, fornecendo transferéncia automatica para o servidor secundario, em caso de falha do primario;').
et_source_paragraph('et_ocs_389_2025',140,'3.5.2.2. Subcategoria “SISTEMA OPERACIONAL”:').
et_source_item('et_ocs_389_2025',140,'3.5.2.2').
et_source_location('et_ocs_389_2025',140,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0140','Anexo I – item 3.5.2.2','3.5.2.2. Subcategoria “SISTEMA OPERACIONAL”:').
clause_of('c389_2025_et_0140','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0140','et_ocs_389_2025',paragraphs([140])).
et_provenance_page('c389_2025_et_0140','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',140,'suporte_manutencao_cftv','documented_item','3.5.2.2. Subcategoria “SISTEMA OPERACIONAL”:').
et_source_paragraph('et_ocs_389_2025',141,'3.5.2.2.1. Aplicagdo “WINDOWS SERVER 2016”:').
et_source_item('et_ocs_389_2025',141,'3.5.2.2.1').
et_source_location('et_ocs_389_2025',141,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0141','Anexo I – item 3.5.2.2.1','3.5.2.2.1. Aplicagdo “WINDOWS SERVER 2016”:').
clause_of('c389_2025_et_0141','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0141','et_ocs_389_2025',paragraphs([141])).
et_provenance_page('c389_2025_et_0141','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',141,'suporte_manutencao_cftv','documented_item','3.5.2.2.1. Aplicagdo “WINDOWS SERVER 2016”:').
et_source_paragraph('et_ocs_389_2025',142,'3.5.2.2.1.1. Do fabricante “MICROSOFT CORP”;').
et_source_item('et_ocs_389_2025',142,'3.5.2.2.1.1').
et_source_location('et_ocs_389_2025',142,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0142','Anexo I – item 3.5.2.2.1.1','3.5.2.2.1.1. Do fabricante “MICROSOFT CORP”;').
clause_of('c389_2025_et_0142','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0142','et_ocs_389_2025',paragraphs([142])).
et_provenance_page('c389_2025_et_0142','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',142,'suporte_manutencao_cftv','documented_item','3.5.2.2.1.1. Do fabricante “MICROSOFT CORP”;').
et_source_paragraph('et_ocs_389_2025',143,'3.5.2.2.1.2. Licenca especifica do tipo “Microsoft Windows Server 2016 Essentials Edition’; 3.5.2.2.1.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICAGAO”;').
et_source_item('et_ocs_389_2025',143,'3.5.2.2.1.2').
et_source_location('et_ocs_389_2025',143,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0143','Anexo I – item 3.5.2.2.1.2','3.5.2.2.1.2. Licenca especifica do tipo “Microsoft Windows Server 2016 Essentials Edition’; 3.5.2.2.1.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICAGAO”;').
clause_of('c389_2025_et_0143','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0143','et_ocs_389_2025',paragraphs([143])).
et_provenance_page('c389_2025_et_0143','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',143,'suporte_manutencao_cftv','documented_item','3.5.2.2.1.2. Licenca especifica do tipo “Microsoft Windows Server 2016 Essentials Edition’; 3.5.2.2.1.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “SERVIDOR DE APLICAGAO”;').
et_source_paragraph('et_ocs_389_2025',144,'3.5.2.2.2. Aplicagao “WINDOWS 10 PROFESSIONAL”:').
et_source_item('et_ocs_389_2025',144,'3.5.2.2.2').
et_source_location('et_ocs_389_2025',144,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0144','Anexo I – item 3.5.2.2.2','3.5.2.2.2. Aplicagao “WINDOWS 10 PROFESSIONAL”:').
clause_of('c389_2025_et_0144','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0144','et_ocs_389_2025',paragraphs([144])).
et_provenance_page('c389_2025_et_0144','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',144,'suporte_manutencao_cftv','documented_item','3.5.2.2.2. Aplicagao “WINDOWS 10 PROFESSIONAL”:').
et_source_paragraph('et_ocs_389_2025',145,'3.5.2.2.2.1. Do fabricante “MICROSOFT CORP”;').
et_source_item('et_ocs_389_2025',145,'3.5.2.2.2.1').
et_source_location('et_ocs_389_2025',145,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0145','Anexo I – item 3.5.2.2.2.1','3.5.2.2.2.1. Do fabricante “MICROSOFT CORP”;').
clause_of('c389_2025_et_0145','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0145','et_ocs_389_2025',paragraphs([145])).
et_provenance_page('c389_2025_et_0145','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',145,'suporte_manutencao_cftv','documented_item','3.5.2.2.2.1. Do fabricante “MICROSOFT CORP”;').
et_source_paragraph('et_ocs_389_2025',146,'3.5.2.2.2.2. Licenga especifica do tipo “Microsoft Windows 10 Professional OEM”; 3.5.2.2.2.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “ESTACAO DE MONITORAMENTO”;').
et_source_item('et_ocs_389_2025',146,'3.5.2.2.2.2').
et_source_location('et_ocs_389_2025',146,pages([32])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0146','Anexo I – item 3.5.2.2.2.2','3.5.2.2.2.2. Licenga especifica do tipo “Microsoft Windows 10 Professional OEM”; 3.5.2.2.2.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “ESTACAO DE MONITORAMENTO”;').
clause_of('c389_2025_et_0146','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0146','et_ocs_389_2025',paragraphs([146])).
et_provenance_page('c389_2025_et_0146','et_ocs_389_2025',pages([32])).
et_specification('et_ocs_389_2025',146,'suporte_manutencao_cftv','documented_item','3.5.2.2.2.2. Licenga especifica do tipo “Microsoft Windows 10 Professional OEM”; 3.5.2.2.2.3.E 0 sistema operacional instalado em ambos os equipamentos da categoria “HARDWARE”, subcategoria “ESTACAO DE MONITORAMENTO”;').
et_source_paragraph('et_ocs_389_2025',147,'3.6. Dentro da solugao de CFTV existente, os componentes da categoria "HARDWARE", subcategoria "DISPOSITIVO DE CODIFICAGAO", equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", e da categoria “SOFTWARE”, subcategoria "APLICAGAO DE CFTV", foram fornecidos de apés, Ostensivo modo que, devido a necessidade de atendimento das exigéncias previstas em Edital de contratagao a €poca, apresentassem na versao entregue personalizagdes (denominadas pelo fabricante como "customizagdes"), que foram realizadas por sua equipe técnica, apenas para atendimento destas exigéncias. Isto decorreu do fato que a solugao originalmente projetada e disponibilizada para “download” nao possuia esses recursos de forma nativa. A descrigao de cada uma das personalizagédes realizadas pelo fabricante é a seguinte:').
et_source_item('et_ocs_389_2025',147,'3.6').
et_source_location('et_ocs_389_2025',147,pages([32,33])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0147','Anexo I – item 3.6','3.6. Dentro da solugao de CFTV existente, os componentes da categoria "HARDWARE", subcategoria "DISPOSITIVO DE CODIFICAGAO", equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", e da categoria “SOFTWARE”, subcategoria "APLICAGAO DE CFTV", foram fornecidos de apés, Ostensivo modo que, devido a necessidade de atendimento das exigéncias previstas em Edital de contratagao a €poca, apresentassem na versao entregue personalizagdes (denominadas pelo fabricante como "customizagdes"), que foram realizadas por sua equipe técnica, apenas para atendimento destas exigéncias. Isto decorreu do fato que a solugao originalmente projetada e disponibilizada para “download” nao possuia esses recursos de forma nativa. A descrigao de cada uma das personalizagédes realizadas pelo fabricante é a seguinte:').
clause_of('c389_2025_et_0147','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0147','et_ocs_389_2025',paragraphs([147])).
et_provenance_page('c389_2025_et_0147','et_ocs_389_2025',pages([32,33])).
et_specification('et_ocs_389_2025',147,'suporte_manutencao_cftv','documented_item','3.6. Dentro da solugao de CFTV existente, os componentes da categoria "HARDWARE", subcategoria "DISPOSITIVO DE CODIFICAGAO", equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", e da categoria “SOFTWARE”, subcategoria "APLICAGAO DE CFTV", foram fornecidos de apés, Ostensivo modo que, devido a necessidade de atendimento das exigéncias previstas em Edital de contratagao a €poca, apresentassem na versao entregue personalizagdes (denominadas pelo fabricante como "customizagdes"), que foram realizadas por sua equipe técnica, apenas para atendimento destas exigéncias. Isto decorreu do fato que a solugao originalmente projetada e disponibilizada para “download” nao possuia esses recursos de forma nativa. A descrigao de cada uma das personalizagédes realizadas pelo fabricante é a seguinte:').
et_source_paragraph('et_ocs_389_2025',148,'3.6.1. A solugao é capaz de, para todos os equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", fisicamente instalados na LOCALIDADE A, efetuar a gravagaéo das imagens produzidas pelos mesmos em todos os equipamentos "SERVIDOR DE GRAVACAO E GERENCIAMENTO", ao mesmo tempo;').
et_source_item('et_ocs_389_2025',148,'3.6.1').
et_source_location('et_ocs_389_2025',148,pages([33])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0148','Anexo I – item 3.6.1','3.6.1. A solugao é capaz de, para todos os equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", fisicamente instalados na LOCALIDADE A, efetuar a gravagaéo das imagens produzidas pelos mesmos em todos os equipamentos "SERVIDOR DE GRAVACAO E GERENCIAMENTO", ao mesmo tempo;').
clause_of('c389_2025_et_0148','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0148','et_ocs_389_2025',paragraphs([148])).
et_provenance_page('c389_2025_et_0148','et_ocs_389_2025',pages([33])).
et_specification('et_ocs_389_2025',148,'suporte_manutencao_cftv','documented_item','3.6.1. A solugao é capaz de, para todos os equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO", fisicamente instalados na LOCALIDADE A, efetuar a gravagaéo das imagens produzidas pelos mesmos em todos os equipamentos "SERVIDOR DE GRAVACAO E GERENCIAMENTO", ao mesmo tempo;').
et_source_paragraph('et_ocs_389_2025',149,'3.6.2. A solugdo é capaz de, para todos os equipamentos do tipo "DISPOSITIVO DE CODIFICAGAO", fisicamente instalados nas LOCALIDADES C, D e E, efetuar a gravagao das imagens produzidas pelos mesmos no equipamento "GRAVADOR DIGITAL", instalado na mesma LOCALIDADE da respectiva camera, e também em, pelo menos, 1 (um) dos equipamentos "SERVIDOR DE GRAVAGAO E GERENCIAMENTO", instalado na(s) LOCALIDADE(s) A ou B;').
et_source_item('et_ocs_389_2025',149,'3.6.2').
et_source_location('et_ocs_389_2025',149,pages([33])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0149','Anexo I – item 3.6.2','3.6.2. A solugdo é capaz de, para todos os equipamentos do tipo "DISPOSITIVO DE CODIFICAGAO", fisicamente instalados nas LOCALIDADES C, D e E, efetuar a gravagao das imagens produzidas pelos mesmos no equipamento "GRAVADOR DIGITAL", instalado na mesma LOCALIDADE da respectiva camera, e também em, pelo menos, 1 (um) dos equipamentos "SERVIDOR DE GRAVAGAO E GERENCIAMENTO", instalado na(s) LOCALIDADE(s) A ou B;').
clause_of('c389_2025_et_0149','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0149','et_ocs_389_2025',paragraphs([149])).
et_provenance_page('c389_2025_et_0149','et_ocs_389_2025',pages([33])).
et_specification('et_ocs_389_2025',149,'suporte_manutencao_cftv','documented_item','3.6.2. A solugdo é capaz de, para todos os equipamentos do tipo "DISPOSITIVO DE CODIFICAGAO", fisicamente instalados nas LOCALIDADES C, D e E, efetuar a gravagao das imagens produzidas pelos mesmos no equipamento "GRAVADOR DIGITAL", instalado na mesma LOCALIDADE da respectiva camera, e também em, pelo menos, 1 (um) dos equipamentos "SERVIDOR DE GRAVAGAO E GERENCIAMENTO", instalado na(s) LOCALIDADE(s) A ou B;').
et_source_paragraph('et_ocs_389_2025',150,'3.6.3. Todos os equipamentos ou aplicagdes componentes da solugao, com excegao de "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (MONITOR)", sao capazes de atualizar o horario com servidores de horario localizados na rede interna do BNDES, através de seus nomes do tipo “DNS”, registrados em servidores da mesma rede;').
et_source_item('et_ocs_389_2025',150,'3.6.3').
et_source_location('et_ocs_389_2025',150,pages([33])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0150','Anexo I – item 3.6.3','3.6.3. Todos os equipamentos ou aplicagdes componentes da solugao, com excegao de "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (MONITOR)", sao capazes de atualizar o horario com servidores de horario localizados na rede interna do BNDES, através de seus nomes do tipo “DNS”, registrados em servidores da mesma rede;').
clause_of('c389_2025_et_0150','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0150','et_ocs_389_2025',paragraphs([150])).
et_provenance_page('c389_2025_et_0150','et_ocs_389_2025',pages([33])).
et_specification('et_ocs_389_2025',150,'suporte_manutencao_cftv','documented_item','3.6.3. Todos os equipamentos ou aplicagdes componentes da solugao, com excegao de "GRAVADOR DIGITAL" e "ESTAGAO DE MONITORAMENTO (MONITOR)", sao capazes de atualizar o horario com servidores de horario localizados na rede interna do BNDES, através de seus nomes do tipo “DNS”, registrados em servidores da mesma rede;').
et_source_paragraph('et_ocs_389_2025',151,'3.6.4. A aplicagado "HIKCENTRAL PROFESSIONAL" é capaz de enviar mensagens dentro do protocolo SYSLOG, definido RFC 5424 do IETF, para os servidores internos do BNDES, através de seus nomes internos, especificos para esse proposito;').
et_source_item('et_ocs_389_2025',151,'3.6.4').
et_source_location('et_ocs_389_2025',151,pages([33])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0151','Anexo I – item 3.6.4','3.6.4. A aplicagado "HIKCENTRAL PROFESSIONAL" é capaz de enviar mensagens dentro do protocolo SYSLOG, definido RFC 5424 do IETF, para os servidores internos do BNDES, através de seus nomes internos, especificos para esse proposito;').
clause_of('c389_2025_et_0151','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0151','et_ocs_389_2025',paragraphs([151])).
et_provenance_page('c389_2025_et_0151','et_ocs_389_2025',pages([33])).
et_specification('et_ocs_389_2025',151,'suporte_manutencao_cftv','documented_item','3.6.4. A aplicagado "HIKCENTRAL PROFESSIONAL" é capaz de enviar mensagens dentro do protocolo SYSLOG, definido RFC 5424 do IETF, para os servidores internos do BNDES, através de seus nomes internos, especificos para esse proposito;').
et_source_paragraph('et_ocs_389_2025',152,'3.6.5. Os equipamentos "CAMERA DIGITAL DOMO", "CAMERA DIGITAL CANHAO", "GRAVADOR DIGITAL", "SERVIDOR DE GRAVAGAO E GERENCIAMENTO" e "COMUTADOR DE REDE" sao capazes de atender as solicitagdes de status de funcionamento pelo protocolo SNMP, definido na RFC 1157 do IETF, utilizado pelos sistemas de monitoramento de ativos interno do BNDES; apés, Ostensivo').
et_source_item('et_ocs_389_2025',152,'3.6.5').
et_source_location('et_ocs_389_2025',152,pages([33,34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0152','Anexo I – item 3.6.5','3.6.5. Os equipamentos "CAMERA DIGITAL DOMO", "CAMERA DIGITAL CANHAO", "GRAVADOR DIGITAL", "SERVIDOR DE GRAVAGAO E GERENCIAMENTO" e "COMUTADOR DE REDE" sao capazes de atender as solicitagdes de status de funcionamento pelo protocolo SNMP, definido na RFC 1157 do IETF, utilizado pelos sistemas de monitoramento de ativos interno do BNDES; apés, Ostensivo').
clause_of('c389_2025_et_0152','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0152','et_ocs_389_2025',paragraphs([152])).
et_provenance_page('c389_2025_et_0152','et_ocs_389_2025',pages([33,34])).
et_specification('et_ocs_389_2025',152,'suporte_manutencao_cftv','documented_item','3.6.5. Os equipamentos "CAMERA DIGITAL DOMO", "CAMERA DIGITAL CANHAO", "GRAVADOR DIGITAL", "SERVIDOR DE GRAVAGAO E GERENCIAMENTO" e "COMUTADOR DE REDE" sao capazes de atender as solicitagdes de status de funcionamento pelo protocolo SNMP, definido na RFC 1157 do IETF, utilizado pelos sistemas de monitoramento de ativos interno do BNDES; apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',153,'3.6.6. Alguns equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO" foram instalados com uma interconexao, através de ligagao elétrica direta (contato "seco"), com o sistema de controle de acesso instalado em algumas das dependéncias do BNDES;').
et_source_item('et_ocs_389_2025',153,'3.6.6').
et_source_location('et_ocs_389_2025',153,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0153','Anexo I – item 3.6.6','3.6.6. Alguns equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO" foram instalados com uma interconexao, através de ligagao elétrica direta (contato "seco"), com o sistema de controle de acesso instalado em algumas das dependéncias do BNDES;').
clause_of('c389_2025_et_0153','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0153','et_ocs_389_2025',paragraphs([153])).
et_provenance_page('c389_2025_et_0153','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',153,'suporte_manutencao_cftv','documented_item','3.6.6. Alguns equipamentos "CAMERA DIGITAL DOMO" e "CAMERA DIGITAL CANHAO" foram instalados com uma interconexao, através de ligagao elétrica direta (contato "seco"), com o sistema de controle de acesso instalado em algumas das dependéncias do BNDES;').
et_source_paragraph('et_ocs_389_2025',154,'4. DESCRIGAO DOS SERVIGOS RELACIONADOS AO OBJETO DESTE DOCUMENTO DE ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_389_2025',154,'4').
et_source_location('et_ocs_389_2025',154,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0154','Anexo I – item 4','4. DESCRIGAO DOS SERVIGOS RELACIONADOS AO OBJETO DESTE DOCUMENTO DE ESPECIFICAGOES TECNICAS').
clause_of('c389_2025_et_0154','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0154','et_ocs_389_2025',paragraphs([154])).
et_provenance_page('c389_2025_et_0154','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',154,'suporte_manutencao_cftv','documented_item','4. DESCRIGAO DOS SERVIGOS RELACIONADOS AO OBJETO DESTE DOCUMENTO DE ESPECIFICAGOES TECNICAS').
et_source_paragraph('et_ocs_389_2025',155,'4.1. CONDICOES GERAIS').
et_source_item('et_ocs_389_2025',155,'4.1').
et_source_location('et_ocs_389_2025',155,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0155','Anexo I – item 4.1','4.1. CONDICOES GERAIS').
clause_of('c389_2025_et_0155','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0155','et_ocs_389_2025',paragraphs([155])).
et_provenance_page('c389_2025_et_0155','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',155,'suporte_manutencao_cftv','documented_item','4.1. CONDICOES GERAIS').
et_source_paragraph('et_ocs_389_2025',156,'4.1.1. O Objeto proposto deste Edital se destinara a suprir servigos para a solugao de CFTV atualmente implantada, conforme item 1.1. 4.1.2.Os servigos em especificagao a serem contratados deverao ser prestados em todos os equipamentos, softwares e componentes acessorios, tanto aqueles constantes do item 2.2, quanto aqueles que vierem a ser fornecidos ao BNDES, como parte da prestagao dos mesmos;').
et_source_item('et_ocs_389_2025',156,'4.1.1').
et_source_location('et_ocs_389_2025',156,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0156','Anexo I – item 4.1.1','4.1.1. O Objeto proposto deste Edital se destinara a suprir servigos para a solugao de CFTV atualmente implantada, conforme item 1.1. 4.1.2.Os servigos em especificagao a serem contratados deverao ser prestados em todos os equipamentos, softwares e componentes acessorios, tanto aqueles constantes do item 2.2, quanto aqueles que vierem a ser fornecidos ao BNDES, como parte da prestagao dos mesmos;').
clause_of('c389_2025_et_0156','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0156','et_ocs_389_2025',paragraphs([156])).
et_provenance_page('c389_2025_et_0156','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',156,'suporte_manutencao_cftv','documented_item','4.1.1. O Objeto proposto deste Edital se destinara a suprir servigos para a solugao de CFTV atualmente implantada, conforme item 1.1. 4.1.2.Os servigos em especificagao a serem contratados deverao ser prestados em todos os equipamentos, softwares e componentes acessorios, tanto aqueles constantes do item 2.2, quanto aqueles que vierem a ser fornecidos ao BNDES, como parte da prestagao dos mesmos;').
et_source_paragraph('et_ocs_389_2025',157,'4.1.3. Os servigos a serem contratados deverao ser prestados nas instalagdes do BNDES, discriminadas no item 2, quando necessario, e a critério do BNDES;').
et_source_item('et_ocs_389_2025',157,'4.1.3').
et_source_location('et_ocs_389_2025',157,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0157','Anexo I – item 4.1.3','4.1.3. Os servigos a serem contratados deverao ser prestados nas instalagdes do BNDES, discriminadas no item 2, quando necessario, e a critério do BNDES;').
clause_of('c389_2025_et_0157','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0157','et_ocs_389_2025',paragraphs([157])).
et_provenance_page('c389_2025_et_0157','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',157,'suporte_manutencao_cftv','documented_item','4.1.3. Os servigos a serem contratados deverao ser prestados nas instalagdes do BNDES, discriminadas no item 2, quando necessario, e a critério do BNDES;').
et_source_paragraph('et_ocs_389_2025',158,'4.1.4. Com relagao a comunicagao, os servigos deverao contar com:').
et_source_item('et_ocs_389_2025',158,'4.1.4').
et_source_location('et_ocs_389_2025',158,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0158','Anexo I – item 4.1.4','4.1.4. Com relagao a comunicagao, os servigos deverao contar com:').
clause_of('c389_2025_et_0158','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0158','et_ocs_389_2025',paragraphs([158])).
et_provenance_page('c389_2025_et_0158','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',158,'suporte_manutencao_cftv','documented_item','4.1.4. Com relagao a comunicagao, os servigos deverao contar com:').
et_source_paragraph('et_ocs_389_2025',159,'4.1.4.1. Disponibilizagao pela CONTRATADA de meio confiavel de comunicagao, de modo a viabilizar 0 acionamento do servigo pelo BNDES, tendo sua formatagao definida pelo item 5.1.2;').
et_source_item('et_ocs_389_2025',159,'4.1.4.1').
et_source_location('et_ocs_389_2025',159,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0159','Anexo I – item 4.1.4.1','4.1.4.1. Disponibilizagao pela CONTRATADA de meio confiavel de comunicagao, de modo a viabilizar 0 acionamento do servigo pelo BNDES, tendo sua formatagao definida pelo item 5.1.2;').
clause_of('c389_2025_et_0159','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0159','et_ocs_389_2025',paragraphs([159])).
et_provenance_page('c389_2025_et_0159','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',159,'suporte_manutencao_cftv','documented_item','4.1.4.1. Disponibilizagao pela CONTRATADA de meio confiavel de comunicagao, de modo a viabilizar 0 acionamento do servigo pelo BNDES, tendo sua formatagao definida pelo item 5.1.2;').
et_source_paragraph('et_ocs_389_2025',160,'4.1.4.2. Disponibilizagao pela CONTRATADA do requisito definido no item 4.1.4.1 em regime de disponibilidade de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados;').
et_source_item('et_ocs_389_2025',160,'4.1.4.2').
et_source_location('et_ocs_389_2025',160,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0160','Anexo I – item 4.1.4.2','4.1.4.2. Disponibilizagao pela CONTRATADA do requisito definido no item 4.1.4.1 em regime de disponibilidade de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados;').
clause_of('c389_2025_et_0160','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0160','et_ocs_389_2025',paragraphs([160])).
et_provenance_page('c389_2025_et_0160','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',160,'suporte_manutencao_cftv','documented_item','4.1.4.2. Disponibilizagao pela CONTRATADA do requisito definido no item 4.1.4.1 em regime de disponibilidade de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados;').
et_source_paragraph('et_ocs_389_2025',161,'4.1.5. Cabera a CONTRATADA 0 custeamento de todas as despesas decorrentes da prestagao do servico descrito no item 4.1.4;').
et_source_item('et_ocs_389_2025',161,'4.1.5').
et_source_location('et_ocs_389_2025',161,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0161','Anexo I – item 4.1.5','4.1.5. Cabera a CONTRATADA 0 custeamento de todas as despesas decorrentes da prestagao do servico descrito no item 4.1.4;').
clause_of('c389_2025_et_0161','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0161','et_ocs_389_2025',paragraphs([161])).
et_provenance_page('c389_2025_et_0161','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',161,'suporte_manutencao_cftv','documented_item','4.1.5. Cabera a CONTRATADA 0 custeamento de todas as despesas decorrentes da prestagao do servico descrito no item 4.1.4;').
et_source_paragraph('et_ocs_389_2025',162,'4.1.6. Os servigos a serem contratados se dividirao em 2 (dois) tipos:').
et_source_item('et_ocs_389_2025',162,'4.1.6').
et_source_location('et_ocs_389_2025',162,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0162','Anexo I – item 4.1.6','4.1.6. Os servigos a serem contratados se dividirao em 2 (dois) tipos:').
clause_of('c389_2025_et_0162','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0162','et_ocs_389_2025',paragraphs([162])).
et_provenance_page('c389_2025_et_0162','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',162,'suporte_manutencao_cftv','documented_item','4.1.6. Os servigos a serem contratados se dividirao em 2 (dois) tipos:').
et_source_paragraph('et_ocs_389_2025',163,'4.1.6.1. SERVIGOS BASICOS, composto pelo servigo de SUPORTE TECNICO, descrito no item 4.2.1, e pelo servigo de MANUTENGAO CORRETIVA, descrito no item 4.2.2;').
et_source_item('et_ocs_389_2025',163,'4.1.6.1').
et_source_location('et_ocs_389_2025',163,pages([34])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0163','Anexo I – item 4.1.6.1','4.1.6.1. SERVIGOS BASICOS, composto pelo servigo de SUPORTE TECNICO, descrito no item 4.2.1, e pelo servigo de MANUTENGAO CORRETIVA, descrito no item 4.2.2;').
clause_of('c389_2025_et_0163','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0163','et_ocs_389_2025',paragraphs([163])).
et_provenance_page('c389_2025_et_0163','et_ocs_389_2025',pages([34])).
et_specification('et_ocs_389_2025',163,'suporte_manutencao_cftv','documented_item','4.1.6.1. SERVIGOS BASICOS, composto pelo servigo de SUPORTE TECNICO, descrito no item 4.2.1, e pelo servigo de MANUTENGAO CORRETIVA, descrito no item 4.2.2;').
et_source_paragraph('et_ocs_389_2025',164,'4.1.6.2. SERVICOS SOB DEMANDA, composto pelo servigo de REMANEJAMENTO DE ATIVOS, descrito no item 4.3.1; 4.1.7.A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos atendimentos solicitados pelo BNDES. Cabera a este profissional supervisionar os técnicos da BNDES 3 | CONTRATADA responsaveis pelo andamento dos trabalhos. Este profissional sera o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos servigos prestados;').
et_source_item('et_ocs_389_2025',164,'4.1.6.2').
et_source_location('et_ocs_389_2025',164,pages([34,35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0164','Anexo I – item 4.1.6.2','4.1.6.2. SERVICOS SOB DEMANDA, composto pelo servigo de REMANEJAMENTO DE ATIVOS, descrito no item 4.3.1; 4.1.7.A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos atendimentos solicitados pelo BNDES. Cabera a este profissional supervisionar os técnicos da BNDES 3 | CONTRATADA responsaveis pelo andamento dos trabalhos. Este profissional sera o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos servigos prestados;').
clause_of('c389_2025_et_0164','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0164','et_ocs_389_2025',paragraphs([164])).
et_provenance_page('c389_2025_et_0164','et_ocs_389_2025',pages([34,35])).
et_specification('et_ocs_389_2025',164,'suporte_manutencao_cftv','documented_item','4.1.6.2. SERVICOS SOB DEMANDA, composto pelo servigo de REMANEJAMENTO DE ATIVOS, descrito no item 4.3.1; 4.1.7.A CONTRATADA devera designar um profissional responsavel pelo acompanhamento dos atendimentos solicitados pelo BNDES. Cabera a este profissional supervisionar os técnicos da BNDES 3 | CONTRATADA responsaveis pelo andamento dos trabalhos. Este profissional sera o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos servigos prestados;').
et_source_paragraph('et_ocs_389_2025',165,'4.1.8. Cabera a CONTRATADA, sempre que disponivel, a instalagao ou atualizagao de todas as novas versées (“releases”) de seus componentes, disponibilizados pelo(s) fabricante(s), bem como a aplicagao de corregdes ("patches") dos “softwares” e “firmwares” instalados. Para qualquer atualizagao, o BNDES podera exigir a manutengao das personalizagées descritas no item 3.6;').
et_source_item('et_ocs_389_2025',165,'4.1.8').
et_source_location('et_ocs_389_2025',165,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0165','Anexo I – item 4.1.8','4.1.8. Cabera a CONTRATADA, sempre que disponivel, a instalagao ou atualizagao de todas as novas versées (“releases”) de seus componentes, disponibilizados pelo(s) fabricante(s), bem como a aplicagao de corregdes ("patches") dos “softwares” e “firmwares” instalados. Para qualquer atualizagao, o BNDES podera exigir a manutengao das personalizagées descritas no item 3.6;').
clause_of('c389_2025_et_0165','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0165','et_ocs_389_2025',paragraphs([165])).
et_provenance_page('c389_2025_et_0165','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',165,'suporte_manutencao_cftv','documented_item','4.1.8. Cabera a CONTRATADA, sempre que disponivel, a instalagao ou atualizagao de todas as novas versées (“releases”) de seus componentes, disponibilizados pelo(s) fabricante(s), bem como a aplicagao de corregdes ("patches") dos “softwares” e “firmwares” instalados. Para qualquer atualizagao, o BNDES podera exigir a manutengao das personalizagées descritas no item 3.6;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0024','Anexo I – item 4.1.8','4.1.8. Cabera a CONTRATADA, sempre que disponivel, a instalagao ou atualizagao de todas as novas versées (“releases”) de seus componentes, disponibilizados pelo(s) fabricante(s), bem como a aplicagao de corregdes ("patches") dos “softwares” e “firmwares” instalados. Para qualquer atualizagao, o BNDES podera exigir a manutengao das personalizagées descritas no item 3.6;').
clause_of('c389_2025_norm_0024','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0024','et_ocs_389_2025',paragraphs([165])).
et_provenance_page('c389_2025_norm_0024','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0024','c389_2025_et_0165').
action_type('install_and_update_cftv_software_and_firmware').
action_label('install_and_update_cftv_software_and_firmware','install and update cftv software and firmware').
et_legal_relation('c389_2025_norm_0024','duty_to_act','c389_2025_provider','install_and_update_cftv_software_and_firmware','if_updates_available_from_manufacturer','general').
et_action_target('c389_2025_norm_0024','install_and_update_cftv_software_and_firmware','cftv_software').
et_clause_scope('c389_2025_norm_0024','general').
instance_of('c389_2025_lm_0024','duty_to_act').
instance_of('c389_2025_lm_0024','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0024','c389_2025_norm_0024').
legal_moment_bearer('c389_2025_lm_0024','c389_2025_provider').
legal_moment_action('c389_2025_lm_0024','install_and_update_cftv_software_and_firmware').
legal_moment_condition('c389_2025_lm_0024','if_updates_available_from_manufacturer').
legal_moment_part_of_agreement('c389_2025_lm_0024','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',166,'4.1.9. A CONTRATADA devera se responsabilizar integralmente pela garantia da prestagao do servico de SUPORTE TECNICO, descrito no item 4.2.1, para a versdo de aplicagao fornecida pelo fabricante ao BNDES no momento atual, sendo vedado a CONTRATADA, consequentemente, a alegagao de impossibilidade dessa prestagao em fungao das personalizagées dos componentes da solugao de CFTV, e detalhadas no item 3.6;').
et_source_item('et_ocs_389_2025',166,'4.1.9').
et_source_location('et_ocs_389_2025',166,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0166','Anexo I – item 4.1.9','4.1.9. A CONTRATADA devera se responsabilizar integralmente pela garantia da prestagao do servico de SUPORTE TECNICO, descrito no item 4.2.1, para a versdo de aplicagao fornecida pelo fabricante ao BNDES no momento atual, sendo vedado a CONTRATADA, consequentemente, a alegagao de impossibilidade dessa prestagao em fungao das personalizagées dos componentes da solugao de CFTV, e detalhadas no item 3.6;').
clause_of('c389_2025_et_0166','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0166','et_ocs_389_2025',paragraphs([166])).
et_provenance_page('c389_2025_et_0166','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',166,'suporte_manutencao_cftv','documented_item','4.1.9. A CONTRATADA devera se responsabilizar integralmente pela garantia da prestagao do servico de SUPORTE TECNICO, descrito no item 4.2.1, para a versdo de aplicagao fornecida pelo fabricante ao BNDES no momento atual, sendo vedado a CONTRATADA, consequentemente, a alegagao de impossibilidade dessa prestagao em fungao das personalizagées dos componentes da solugao de CFTV, e detalhadas no item 3.6;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0025','Anexo I – item 4.1.9','4.1.9. A CONTRATADA devera se responsabilizar integralmente pela garantia da prestagao do servico de SUPORTE TECNICO, descrito no item 4.2.1, para a versdo de aplicagao fornecida pelo fabricante ao BNDES no momento atual, sendo vedado a CONTRATADA, consequentemente, a alegagao de impossibilidade dessa prestagao em fungao das personalizagées dos componentes da solugao de CFTV, e detalhadas no item 3.6;').
clause_of('c389_2025_norm_0025','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0025','et_ocs_389_2025',paragraphs([166])).
et_provenance_page('c389_2025_norm_0025','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0025','c389_2025_et_0166').
action_type('ensure_support_for_installed_application_version').
action_label('ensure_support_for_installed_application_version','ensure support for installed application version').
et_legal_relation('c389_2025_norm_0025','duty_to_act','c389_2025_provider','ensure_support_for_installed_application_version','none','general').
et_action_target('c389_2025_norm_0025','ensure_support_for_installed_application_version','cftv_software').
et_clause_scope('c389_2025_norm_0025','general').
instance_of('c389_2025_lm_0025','duty_to_act').
instance_of('c389_2025_lm_0025','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0025','c389_2025_norm_0025').
legal_moment_bearer('c389_2025_lm_0025','c389_2025_provider').
legal_moment_action('c389_2025_lm_0025','ensure_support_for_installed_application_version').
legal_moment_condition('c389_2025_lm_0025','none').
legal_moment_part_of_agreement('c389_2025_lm_0025','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0025','duty_to_act','c389_2025_provider','ensure_support_for_installed_application_version').
et_source_paragraph('et_ocs_389_2025',167,'4.1.10. A CONTRATADA devera fornecer diretamente ou disponibilizar 0 acesso as novas versdes, langamentos e corregdes dos ativos de “software”, descritos no item 3.5.2, durante todo o prazo de vigéncia do Contrato.').
et_source_item('et_ocs_389_2025',167,'4.1.10').
et_source_location('et_ocs_389_2025',167,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0167','Anexo I – item 4.1.10','4.1.10. A CONTRATADA devera fornecer diretamente ou disponibilizar 0 acesso as novas versdes, langamentos e corregdes dos ativos de “software”, descritos no item 3.5.2, durante todo o prazo de vigéncia do Contrato.').
clause_of('c389_2025_et_0167','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0167','et_ocs_389_2025',paragraphs([167])).
et_provenance_page('c389_2025_et_0167','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',167,'suporte_manutencao_cftv','documented_item','4.1.10. A CONTRATADA devera fornecer diretamente ou disponibilizar 0 acesso as novas versdes, langamentos e corregdes dos ativos de “software”, descritos no item 3.5.2, durante todo o prazo de vigéncia do Contrato.').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0026','Anexo I – item 4.1.10','4.1.10. A CONTRATADA devera fornecer diretamente ou disponibilizar 0 acesso as novas versdes, langamentos e corregdes dos ativos de “software”, descritos no item 3.5.2, durante todo o prazo de vigéncia do Contrato.').
clause_of('c389_2025_norm_0026','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0026','et_ocs_389_2025',paragraphs([167])).
et_provenance_page('c389_2025_norm_0026','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0026','c389_2025_et_0167').
action_type('provide_software_updates_and_corrections').
action_label('provide_software_updates_and_corrections','provide software updates and corrections').
et_legal_relation('c389_2025_norm_0026','duty_to_act','c389_2025_provider','provide_software_updates_and_corrections','none','general').
et_action_target('c389_2025_norm_0026','provide_software_updates_and_corrections','cftv_software').
et_clause_scope('c389_2025_norm_0026','general').
instance_of('c389_2025_lm_0026','duty_to_act').
instance_of('c389_2025_lm_0026','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0026','c389_2025_norm_0026').
legal_moment_bearer('c389_2025_lm_0026','c389_2025_provider').
legal_moment_action('c389_2025_lm_0026','provide_software_updates_and_corrections').
legal_moment_condition('c389_2025_lm_0026','none').
legal_moment_part_of_agreement('c389_2025_lm_0026','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0026','duty_to_act','c389_2025_provider','provide_software_updates_and_corrections').
et_source_paragraph('et_ocs_389_2025',168,'4.1.11. A realizagao das atividades decorrentes da prestagdo dos servigos, quando da necessidade de intervengao direta da CONTRATADA sobre o(s) ativo(s) listados no item 3.4, devera atender os seguintes critérios:').
et_source_item('et_ocs_389_2025',168,'4.1.11').
et_source_location('et_ocs_389_2025',168,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0168','Anexo I – item 4.1.11','4.1.11. A realizagao das atividades decorrentes da prestagdo dos servigos, quando da necessidade de intervengao direta da CONTRATADA sobre o(s) ativo(s) listados no item 3.4, devera atender os seguintes critérios:').
clause_of('c389_2025_et_0168','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0168','et_ocs_389_2025',paragraphs([168])).
et_provenance_page('c389_2025_et_0168','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',168,'suporte_manutencao_cftv','documented_item','4.1.11. A realizagao das atividades decorrentes da prestagdo dos servigos, quando da necessidade de intervengao direta da CONTRATADA sobre o(s) ativo(s) listados no item 3.4, devera atender os seguintes critérios:').
et_source_paragraph('et_ocs_389_2025',169,'4.1.11.1. Podera ser realizada de forma PRESENCIAL, em qualquer das localidades descritas no item 2.1;').
et_source_item('et_ocs_389_2025',169,'4.1.11.1').
et_source_location('et_ocs_389_2025',169,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0169','Anexo I – item 4.1.11.1','4.1.11.1. Podera ser realizada de forma PRESENCIAL, em qualquer das localidades descritas no item 2.1;').
clause_of('c389_2025_et_0169','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0169','et_ocs_389_2025',paragraphs([169])).
et_provenance_page('c389_2025_et_0169','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',169,'suporte_manutencao_cftv','documented_item','4.1.11.1. Podera ser realizada de forma PRESENCIAL, em qualquer das localidades descritas no item 2.1;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0027','Anexo I – item 4.1.11.1','4.1.11.1. Podera ser realizada de forma PRESENCIAL, em qualquer das localidades descritas no item 2.1;').
clause_of('c389_2025_norm_0027','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0027','et_ocs_389_2025',paragraphs([169])).
et_provenance_page('c389_2025_norm_0027','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0027','c389_2025_et_0169').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
et_legal_relation('c389_2025_norm_0027','permission_to_act','c389_2025_provider','perform_on_site_service','when_direct_intervention_required','general').
et_action_target('c389_2025_norm_0027','perform_on_site_service','bndes_facilities').
et_clause_scope('c389_2025_norm_0027','general').
instance_of('c389_2025_lm_0027','permission_to_act').
instance_of('c389_2025_lm_0027','hsp_entitlement').
legal_moment_source('c389_2025_lm_0027','c389_2025_norm_0027').
legal_moment_bearer('c389_2025_lm_0027','c389_2025_provider').
legal_moment_action('c389_2025_lm_0027','perform_on_site_service').
legal_moment_condition('c389_2025_lm_0027','when_direct_intervention_required').
legal_moment_part_of_agreement('c389_2025_lm_0027','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',170,'4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.;').
et_source_item('et_ocs_389_2025',170,'4.1.11.2').
et_source_location('et_ocs_389_2025',170,pages([35])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0170','Anexo I – item 4.1.11.2','4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.;').
clause_of('c389_2025_et_0170','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0170','et_ocs_389_2025',paragraphs([170])).
et_provenance_page('c389_2025_et_0170','et_ocs_389_2025',pages([35])).
et_specification('et_ocs_389_2025',170,'suporte_manutencao_cftv','documented_item','4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0028','Anexo I – item 4.1.11.2','4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.;').
clause_of('c389_2025_norm_0028','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0028','et_ocs_389_2025',paragraphs([170])).
et_provenance_page('c389_2025_norm_0028','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0028','c389_2025_et_0170').
action_type('perform_on_site_service_at_alternative_customer_unit').
action_label('perform_on_site_service_at_alternative_customer_unit','perform on site service at alternative customer unit').
et_legal_relation('c389_2025_norm_0028','permission_to_act','c389_2025_provider','perform_on_site_service_at_alternative_customer_unit','subject_to_customer_approval','general').
et_action_target('c389_2025_norm_0028','perform_on_site_service_at_alternative_customer_unit','bndes_facilities').
et_clause_scope('c389_2025_norm_0028','general').
instance_of('c389_2025_lm_0028','permission_to_act').
instance_of('c389_2025_lm_0028','hsp_entitlement').
legal_moment_source('c389_2025_lm_0028','c389_2025_norm_0028').
legal_moment_bearer('c389_2025_lm_0028','c389_2025_provider').
legal_moment_action('c389_2025_lm_0028','perform_on_site_service_at_alternative_customer_unit').
legal_moment_condition('c389_2025_lm_0028','subject_to_customer_approval').
legal_moment_part_of_agreement('c389_2025_lm_0028','contrato_ocs_389_2025').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0029','Anexo I – item 4.1.11.2','4.1.11.2. A depender do servico a ser realizado, e a critério do BNDES, podera excepcionalmente ser facultado a CONTRATADA a realizagao de atendimentos de forma presencial em uma unidade funcional do BNDES, distinta Aquela onde se faz necessario 0 atendimento, ficando o BNDES responsavel pelo provimento de infraestrutura de acesso remoto necessaria a realizagao dessa tarefa pela CONTRATADA, tais como estagao de trabalho, permiss6es de acesso etc.;').
clause_of('c389_2025_norm_0029','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0029','et_ocs_389_2025',paragraphs([170])).
et_provenance_page('c389_2025_norm_0029','et_ocs_389_2025',pages([35])).
document_unit_parent('c389_2025_norm_0029','c389_2025_et_0170').
action_type('provide_remote_access_infrastructure_and_permissions').
action_label('provide_remote_access_infrastructure_and_permissions','provide remote access infrastructure and permissions').
et_legal_relation('c389_2025_norm_0029','duty_to_act','c389_2025_customer','provide_remote_access_infrastructure_and_permissions','if_customer_authorizes_alternative_unit','general').
et_action_target('c389_2025_norm_0029','provide_remote_access_infrastructure_and_permissions','customer_it_resources').
et_clause_scope('c389_2025_norm_0029','general').
instance_of('c389_2025_lm_0029','duty_to_act').
instance_of('c389_2025_lm_0029','sc_burden_or_lack').
legal_moment_source('c389_2025_lm_0029','c389_2025_norm_0029').
legal_moment_bearer('c389_2025_lm_0029','c389_2025_customer').
legal_moment_action('c389_2025_lm_0029','provide_remote_access_infrastructure_and_permissions').
legal_moment_condition('c389_2025_lm_0029','if_customer_authorizes_alternative_unit').
legal_moment_part_of_agreement('c389_2025_lm_0029','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',171,'4.1.12. Nao sera permitido a CONTRATADA o(s) atendimento(s) realizado(s) de modo distinto ao descrito no item 4.1.11 e subitens, exceto nos casos em que nao houver a necessidade de intervengao direta da CONTRATADA; BNDES 3 |').
et_source_item('et_ocs_389_2025',171,'4.1.12').
et_source_location('et_ocs_389_2025',171,pages([35,36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0171','Anexo I – item 4.1.12','4.1.12. Nao sera permitido a CONTRATADA o(s) atendimento(s) realizado(s) de modo distinto ao descrito no item 4.1.11 e subitens, exceto nos casos em que nao houver a necessidade de intervengao direta da CONTRATADA; BNDES 3 |').
clause_of('c389_2025_et_0171','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0171','et_ocs_389_2025',paragraphs([171])).
et_provenance_page('c389_2025_et_0171','et_ocs_389_2025',pages([35,36])).
et_specification('et_ocs_389_2025',171,'suporte_manutencao_cftv','documented_item','4.1.12. Nao sera permitido a CONTRATADA o(s) atendimento(s) realizado(s) de modo distinto ao descrito no item 4.1.11 e subitens, exceto nos casos em que nao houver a necessidade de intervengao direta da CONTRATADA; BNDES 3 |').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0030','Anexo I – item 4.1.12','4.1.12. Nao sera permitido a CONTRATADA o(s) atendimento(s) realizado(s) de modo distinto ao descrito no item 4.1.11 e subitens, exceto nos casos em que nao houver a necessidade de intervengao direta da CONTRATADA; BNDES 3 |').
clause_of('c389_2025_norm_0030','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0030','et_ocs_389_2025',paragraphs([171])).
et_provenance_page('c389_2025_norm_0030','et_ocs_389_2025',pages([35,36])).
document_unit_parent('c389_2025_norm_0030','c389_2025_et_0171').
action_type('perform_service_outside_allowed_modes').
action_label('perform_service_outside_allowed_modes','perform service outside allowed modes').
et_legal_relation('c389_2025_norm_0030','duty_to_omit','c389_2025_provider','perform_service_outside_allowed_modes','when_direct_intervention_required','general').
et_action_target('c389_2025_norm_0030','perform_service_outside_allowed_modes','cftv_solution').
et_clause_scope('c389_2025_norm_0030','general').
instance_of('c389_2025_lm_0030','duty_to_omit').
instance_of('c389_2025_lm_0030','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0030','c389_2025_norm_0030').
legal_moment_bearer('c389_2025_lm_0030','c389_2025_provider').
legal_moment_action('c389_2025_lm_0030','perform_service_outside_allowed_modes').
legal_moment_condition('c389_2025_lm_0030','when_direct_intervention_required').
legal_moment_part_of_agreement('c389_2025_lm_0030','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',172,'4.1.13. A Contratada devera sempre que possivel enviar documentos digitais e assinados digitalmente, evitando 0 uso de documentos em papel.').
et_source_item('et_ocs_389_2025',172,'4.1.13').
et_source_location('et_ocs_389_2025',172,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0172','Anexo I – item 4.1.13','4.1.13. A Contratada devera sempre que possivel enviar documentos digitais e assinados digitalmente, evitando 0 uso de documentos em papel.').
clause_of('c389_2025_et_0172','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0172','et_ocs_389_2025',paragraphs([172])).
et_provenance_page('c389_2025_et_0172','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',172,'suporte_manutencao_cftv','documented_item','4.1.13. A Contratada devera sempre que possivel enviar documentos digitais e assinados digitalmente, evitando 0 uso de documentos em papel.').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0031','Anexo I – item 4.1.13','4.1.13. A Contratada devera sempre que possivel enviar documentos digitais e assinados digitalmente, evitando 0 uso de documentos em papel.').
clause_of('c389_2025_norm_0031','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0031','et_ocs_389_2025',paragraphs([172])).
et_provenance_page('c389_2025_norm_0031','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0031','c389_2025_et_0172').
action_type('send_digital_signed_documents').
action_label('send_digital_signed_documents','send digital signed documents').
et_legal_relation('c389_2025_norm_0031','duty_to_act','c389_2025_provider','send_digital_signed_documents','when_possible','general').
et_action_target('c389_2025_norm_0031','send_digital_signed_documents','contract_documentation').
et_clause_scope('c389_2025_norm_0031','general').
instance_of('c389_2025_lm_0031','duty_to_act').
instance_of('c389_2025_lm_0031','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0031','c389_2025_norm_0031').
legal_moment_bearer('c389_2025_lm_0031','c389_2025_provider').
legal_moment_action('c389_2025_lm_0031','send_digital_signed_documents').
legal_moment_condition('c389_2025_lm_0031','when_possible').
legal_moment_part_of_agreement('c389_2025_lm_0031','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',173,'4.2. SERVICOS BASICOS').
et_source_item('et_ocs_389_2025',173,'4.2').
et_source_location('et_ocs_389_2025',173,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0173','Anexo I – item 4.2','4.2. SERVICOS BASICOS').
clause_of('c389_2025_et_0173','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0173','et_ocs_389_2025',paragraphs([173])).
et_provenance_page('c389_2025_et_0173','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',173,'suporte_manutencao_cftv','documented_item','4.2. SERVICOS BASICOS').
et_source_paragraph('et_ocs_389_2025',174,'4.2.1. SUPORTE TECNICO').
et_source_item('et_ocs_389_2025',174,'4.2.1').
et_source_location('et_ocs_389_2025',174,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0174','Anexo I – item 4.2.1','4.2.1. SUPORTE TECNICO').
clause_of('c389_2025_et_0174','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0174','et_ocs_389_2025',paragraphs([174])).
et_provenance_page('c389_2025_et_0174','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',174,'suporte_manutencao_cftv','documented_item','4.2.1. SUPORTE TECNICO').
et_source_paragraph('et_ocs_389_2025',175,'4.2.1.1. O servigo de Suporte Técnico devera abranger um ou mais dos seguintes itens em atendimento realizado pela CONTRATADA:').
et_source_item('et_ocs_389_2025',175,'4.2.1.1').
et_source_location('et_ocs_389_2025',175,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0175','Anexo I – item 4.2.1.1','4.2.1.1. O servigo de Suporte Técnico devera abranger um ou mais dos seguintes itens em atendimento realizado pela CONTRATADA:').
clause_of('c389_2025_et_0175','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0175','et_ocs_389_2025',paragraphs([175])).
et_provenance_page('c389_2025_et_0175','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',175,'suporte_manutencao_cftv','documented_item','4.2.1.1. O servigo de Suporte Técnico devera abranger um ou mais dos seguintes itens em atendimento realizado pela CONTRATADA:').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0032','Anexo I – item 4.2.1.1','4.2.1.1. O servigo de Suporte Técnico devera abranger um ou mais dos seguintes itens em atendimento realizado pela CONTRATADA:').
clause_of('c389_2025_norm_0032','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0032','et_ocs_389_2025',paragraphs([175])).
et_provenance_page('c389_2025_norm_0032','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0032','c389_2025_et_0175').
et_legal_relation('c389_2025_norm_0032','duty_to_act','c389_2025_provider','provide_technical_support','none','general').
et_action_target('c389_2025_norm_0032','provide_technical_support','customer_it_equipment').
et_clause_scope('c389_2025_norm_0032','general').
instance_of('c389_2025_lm_0032','duty_to_act').
instance_of('c389_2025_lm_0032','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0032','c389_2025_norm_0032').
legal_moment_bearer('c389_2025_lm_0032','c389_2025_provider').
legal_moment_action('c389_2025_lm_0032','provide_technical_support').
legal_moment_condition('c389_2025_lm_0032','none').
legal_moment_part_of_agreement('c389_2025_lm_0032','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0032','duty_to_act','c389_2025_provider','provide_technical_support').
et_source_paragraph('et_ocs_389_2025',176,'4.2.1.1.1. Resolugaéo de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades da solugao;').
et_source_item('et_ocs_389_2025',176,'4.2.1.1.1').
et_source_location('et_ocs_389_2025',176,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0176','Anexo I – item 4.2.1.1.1','4.2.1.1.1. Resolugaéo de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades da solugao;').
clause_of('c389_2025_et_0176','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0176','et_ocs_389_2025',paragraphs([176])).
et_provenance_page('c389_2025_et_0176','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',176,'suporte_manutencao_cftv','documented_item','4.2.1.1.1. Resolugaéo de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades da solugao;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0033','Anexo I – item 4.2.1.1.1','4.2.1.1.1. Resolugaéo de duvidas e fornecimento de esclarecimentos relativos a utilizagao e configuragao das funcionalidades da solugao;').
clause_of('c389_2025_norm_0033','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0033','et_ocs_389_2025',paragraphs([176])).
et_provenance_page('c389_2025_norm_0033','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0033','c389_2025_et_0176').
action_type('clarify_use_and_configuration').
action_label('clarify_use_and_configuration','clarify use and configuration').
et_legal_relation('c389_2025_norm_0033','duty_to_act','c389_2025_provider','clarify_use_and_configuration','if_requested','general').
et_action_target('c389_2025_norm_0033','clarify_use_and_configuration','cftv_solution').
et_clause_scope('c389_2025_norm_0033','general').
instance_of('c389_2025_lm_0033','duty_to_act').
instance_of('c389_2025_lm_0033','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0033','c389_2025_norm_0033').
legal_moment_bearer('c389_2025_lm_0033','c389_2025_provider').
legal_moment_action('c389_2025_lm_0033','clarify_use_and_configuration').
legal_moment_condition('c389_2025_lm_0033','if_requested').
legal_moment_part_of_agreement('c389_2025_lm_0033','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',177,'4.2.1.1.2. Resolugao de duvidas relativas ao desempenho da solugao;').
et_source_item('et_ocs_389_2025',177,'4.2.1.1.2').
et_source_location('et_ocs_389_2025',177,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0177','Anexo I – item 4.2.1.1.2','4.2.1.1.2. Resolugao de duvidas relativas ao desempenho da solugao;').
clause_of('c389_2025_et_0177','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0177','et_ocs_389_2025',paragraphs([177])).
et_provenance_page('c389_2025_et_0177','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',177,'suporte_manutencao_cftv','documented_item','4.2.1.1.2. Resolugao de duvidas relativas ao desempenho da solugao;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0034','Anexo I – item 4.2.1.1.2','4.2.1.1.2. Resolugao de duvidas relativas ao desempenho da solugao;').
clause_of('c389_2025_norm_0034','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0034','et_ocs_389_2025',paragraphs([177])).
et_provenance_page('c389_2025_norm_0034','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0034','c389_2025_et_0177').
action_type('resolve_performance_questions').
action_label('resolve_performance_questions','resolve performance questions').
et_legal_relation('c389_2025_norm_0034','duty_to_act','c389_2025_provider','resolve_performance_questions','if_requested','general').
et_action_target('c389_2025_norm_0034','resolve_performance_questions','cftv_solution').
et_clause_scope('c389_2025_norm_0034','general').
instance_of('c389_2025_lm_0034','duty_to_act').
instance_of('c389_2025_lm_0034','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0034','c389_2025_norm_0034').
legal_moment_bearer('c389_2025_lm_0034','c389_2025_provider').
legal_moment_action('c389_2025_lm_0034','resolve_performance_questions').
legal_moment_condition('c389_2025_lm_0034','if_requested').
legal_moment_part_of_agreement('c389_2025_lm_0034','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',178,'4.2.1.1.3. Atualizagao de versdes de todas as aplicagdes da categoria SOFTWARE, seja por obsolescéncia, descontinuidade ou vulnerabilidades de seguranga detectadas, com provimento de verses atualizadas, sem custo de licenciamento para o BNDES;').
et_source_item('et_ocs_389_2025',178,'4.2.1.1.3').
et_source_location('et_ocs_389_2025',178,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0178','Anexo I – item 4.2.1.1.3','4.2.1.1.3. Atualizagao de versdes de todas as aplicagdes da categoria SOFTWARE, seja por obsolescéncia, descontinuidade ou vulnerabilidades de seguranga detectadas, com provimento de verses atualizadas, sem custo de licenciamento para o BNDES;').
clause_of('c389_2025_et_0178','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0178','et_ocs_389_2025',paragraphs([178])).
et_provenance_page('c389_2025_et_0178','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',178,'suporte_manutencao_cftv','documented_item','4.2.1.1.3. Atualizagao de versdes de todas as aplicagdes da categoria SOFTWARE, seja por obsolescéncia, descontinuidade ou vulnerabilidades de seguranga detectadas, com provimento de verses atualizadas, sem custo de licenciamento para o BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0035','Anexo I – item 4.2.1.1.3','4.2.1.1.3. Atualizagao de versdes de todas as aplicagdes da categoria SOFTWARE, seja por obsolescéncia, descontinuidade ou vulnerabilidades de seguranga detectadas, com provimento de verses atualizadas, sem custo de licenciamento para o BNDES;').
clause_of('c389_2025_norm_0035','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0035','et_ocs_389_2025',paragraphs([178])).
et_provenance_page('c389_2025_norm_0035','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0035','c389_2025_et_0178').
action_type('update_application_versions').
action_label('update_application_versions','update application versions').
et_legal_relation('c389_2025_norm_0035','duty_to_act','c389_2025_provider','update_application_versions','if_obsolescence_discontinuation_or_security_vulnerability','general').
et_action_target('c389_2025_norm_0035','update_application_versions','cftv_software').
et_clause_scope('c389_2025_norm_0035','general').
instance_of('c389_2025_lm_0035','duty_to_act').
instance_of('c389_2025_lm_0035','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0035','c389_2025_norm_0035').
legal_moment_bearer('c389_2025_lm_0035','c389_2025_provider').
legal_moment_action('c389_2025_lm_0035','update_application_versions').
legal_moment_condition('c389_2025_lm_0035','if_obsolescence_discontinuation_or_security_vulnerability').
legal_moment_part_of_agreement('c389_2025_lm_0035','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',179,'4.2.1.1.4. Mudangas na arquitetura da solugao implantada, tais como:').
et_source_item('et_ocs_389_2025',179,'4.2.1.1.4').
et_source_location('et_ocs_389_2025',179,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0179','Anexo I – item 4.2.1.1.4','4.2.1.1.4. Mudangas na arquitetura da solugao implantada, tais como:').
clause_of('c389_2025_et_0179','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0179','et_ocs_389_2025',paragraphs([179])).
et_provenance_page('c389_2025_et_0179','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',179,'suporte_manutencao_cftv','documented_item','4.2.1.1.4. Mudangas na arquitetura da solugao implantada, tais como:').
et_source_paragraph('et_ocs_389_2025',180,'4.2.1.1.4.1. Instalagdo e ativagao de componentes armazenados em reserva técnica, com alteracao de topologia instalada, caso necessario, por deliberagao do BNDES;').
et_source_item('et_ocs_389_2025',180,'4.2.1.1.4.1').
et_source_location('et_ocs_389_2025',180,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0180','Anexo I – item 4.2.1.1.4.1','4.2.1.1.4.1. Instalagdo e ativagao de componentes armazenados em reserva técnica, com alteracao de topologia instalada, caso necessario, por deliberagao do BNDES;').
clause_of('c389_2025_et_0180','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0180','et_ocs_389_2025',paragraphs([180])).
et_provenance_page('c389_2025_et_0180','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',180,'suporte_manutencao_cftv','documented_item','4.2.1.1.4.1. Instalagdo e ativagao de componentes armazenados em reserva técnica, com alteracao de topologia instalada, caso necessario, por deliberagao do BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0036','Anexo I – item 4.2.1.1.4.1','4.2.1.1.4.1. Instalagdo e ativagao de componentes armazenados em reserva técnica, com alteracao de topologia instalada, caso necessario, por deliberagao do BNDES;').
clause_of('c389_2025_norm_0036','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0036','et_ocs_389_2025',paragraphs([180])).
et_provenance_page('c389_2025_norm_0036','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0036','c389_2025_et_0180').
action_type('install_and_activate_reserve_components').
action_label('install_and_activate_reserve_components','install and activate reserve components').
et_legal_relation('c389_2025_norm_0036','duty_to_act','c389_2025_provider','install_and_activate_reserve_components','if_customer_requests','general').
et_action_target('c389_2025_norm_0036','install_and_activate_reserve_components','cftv_equipment').
et_clause_scope('c389_2025_norm_0036','general').
instance_of('c389_2025_lm_0036','duty_to_act').
instance_of('c389_2025_lm_0036','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0036','c389_2025_norm_0036').
legal_moment_bearer('c389_2025_lm_0036','c389_2025_provider').
legal_moment_action('c389_2025_lm_0036','install_and_activate_reserve_components').
legal_moment_condition('c389_2025_lm_0036','if_customer_requests').
legal_moment_part_of_agreement('c389_2025_lm_0036','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',181,'4.2.1.1.4.2. Instalagao de programas adicionais as aplicagdes da categoria "SOFTWARE", subcategoria "SISTEMA OPERACIONAL", provendo servigos auxiliares como, por exemplo, "backup", monitoramento de disponibilidade e desempenho, geréncia remota etc., por deliberagao do BNDES;').
et_source_item('et_ocs_389_2025',181,'4.2.1.1.4.2').
et_source_location('et_ocs_389_2025',181,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0181','Anexo I – item 4.2.1.1.4.2','4.2.1.1.4.2. Instalagao de programas adicionais as aplicagdes da categoria "SOFTWARE", subcategoria "SISTEMA OPERACIONAL", provendo servigos auxiliares como, por exemplo, "backup", monitoramento de disponibilidade e desempenho, geréncia remota etc., por deliberagao do BNDES;').
clause_of('c389_2025_et_0181','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0181','et_ocs_389_2025',paragraphs([181])).
et_provenance_page('c389_2025_et_0181','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',181,'suporte_manutencao_cftv','documented_item','4.2.1.1.4.2. Instalagao de programas adicionais as aplicagdes da categoria "SOFTWARE", subcategoria "SISTEMA OPERACIONAL", provendo servigos auxiliares como, por exemplo, "backup", monitoramento de disponibilidade e desempenho, geréncia remota etc., por deliberagao do BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0037','Anexo I – item 4.2.1.1.4.2','4.2.1.1.4.2. Instalagao de programas adicionais as aplicagdes da categoria "SOFTWARE", subcategoria "SISTEMA OPERACIONAL", provendo servigos auxiliares como, por exemplo, "backup", monitoramento de disponibilidade e desempenho, geréncia remota etc., por deliberagao do BNDES;').
clause_of('c389_2025_norm_0037','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0037','et_ocs_389_2025',paragraphs([181])).
et_provenance_page('c389_2025_norm_0037','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0037','c389_2025_et_0181').
action_type('install_additional_operating_system_programs').
action_label('install_additional_operating_system_programs','install additional operating system programs').
et_legal_relation('c389_2025_norm_0037','duty_to_act','c389_2025_provider','install_additional_operating_system_programs','if_customer_requests','general').
et_action_target('c389_2025_norm_0037','install_additional_operating_system_programs','cftv_software').
et_clause_scope('c389_2025_norm_0037','general').
instance_of('c389_2025_lm_0037','duty_to_act').
instance_of('c389_2025_lm_0037','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0037','c389_2025_norm_0037').
legal_moment_bearer('c389_2025_lm_0037','c389_2025_provider').
legal_moment_action('c389_2025_lm_0037','install_additional_operating_system_programs').
legal_moment_condition('c389_2025_lm_0037','if_customer_requests').
legal_moment_part_of_agreement('c389_2025_lm_0037','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',182,'4.2.1.1.4.3. Utilizagao de novo "hardware", fisico, podendo ser virtualizado, a ser provido pelo BNDES.').
et_source_item('et_ocs_389_2025',182,'4.2.1.1.4.3').
et_source_location('et_ocs_389_2025',182,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0182','Anexo I – item 4.2.1.1.4.3','4.2.1.1.4.3. Utilizagao de novo "hardware", fisico, podendo ser virtualizado, a ser provido pelo BNDES.').
clause_of('c389_2025_et_0182','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0182','et_ocs_389_2025',paragraphs([182])).
et_provenance_page('c389_2025_et_0182','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',182,'suporte_manutencao_cftv','documented_item','4.2.1.1.4.3. Utilizagao de novo "hardware", fisico, podendo ser virtualizado, a ser provido pelo BNDES.').
et_source_paragraph('et_ocs_389_2025',183,'4.2.1.1.5. Verificagao das configuragées, garantindo que estao corretas e consistentes;').
et_source_item('et_ocs_389_2025',183,'4.2.1.1.5').
et_source_location('et_ocs_389_2025',183,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0183','Anexo I – item 4.2.1.1.5','4.2.1.1.5. Verificagao das configuragées, garantindo que estao corretas e consistentes;').
clause_of('c389_2025_et_0183','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0183','et_ocs_389_2025',paragraphs([183])).
et_provenance_page('c389_2025_et_0183','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',183,'suporte_manutencao_cftv','documented_item','4.2.1.1.5. Verificagao das configuragées, garantindo que estao corretas e consistentes;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0038','Anexo I – item 4.2.1.1.5','4.2.1.1.5. Verificagao das configuragées, garantindo que estao corretas e consistentes;').
clause_of('c389_2025_norm_0038','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0038','et_ocs_389_2025',paragraphs([183])).
et_provenance_page('c389_2025_norm_0038','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0038','c389_2025_et_0183').
action_type('verify_configuration_consistency').
action_label('verify_configuration_consistency','verify configuration consistency').
et_legal_relation('c389_2025_norm_0038','duty_to_act','c389_2025_provider','verify_configuration_consistency','none','general').
et_action_target('c389_2025_norm_0038','verify_configuration_consistency','cftv_solution').
et_clause_scope('c389_2025_norm_0038','general').
instance_of('c389_2025_lm_0038','duty_to_act').
instance_of('c389_2025_lm_0038','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0038','c389_2025_norm_0038').
legal_moment_bearer('c389_2025_lm_0038','c389_2025_provider').
legal_moment_action('c389_2025_lm_0038','verify_configuration_consistency').
legal_moment_condition('c389_2025_lm_0038','none').
legal_moment_part_of_agreement('c389_2025_lm_0038','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0038','duty_to_act','c389_2025_provider','verify_configuration_consistency').
et_source_paragraph('et_ocs_389_2025',184,'4.2.1.1.6. Implementagao de ajustes ou novas configuragdes na solucao;').
et_source_item('et_ocs_389_2025',184,'4.2.1.1.6').
et_source_location('et_ocs_389_2025',184,pages([36])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0184','Anexo I – item 4.2.1.1.6','4.2.1.1.6. Implementagao de ajustes ou novas configuragdes na solucao;').
clause_of('c389_2025_et_0184','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0184','et_ocs_389_2025',paragraphs([184])).
et_provenance_page('c389_2025_et_0184','et_ocs_389_2025',pages([36])).
et_specification('et_ocs_389_2025',184,'suporte_manutencao_cftv','documented_item','4.2.1.1.6. Implementagao de ajustes ou novas configuragdes na solucao;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0039','Anexo I – item 4.2.1.1.6','4.2.1.1.6. Implementagao de ajustes ou novas configuragdes na solucao;').
clause_of('c389_2025_norm_0039','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0039','et_ocs_389_2025',paragraphs([184])).
et_provenance_page('c389_2025_norm_0039','et_ocs_389_2025',pages([36])).
document_unit_parent('c389_2025_norm_0039','c389_2025_et_0184').
action_type('implement_configuration_adjustments').
action_label('implement_configuration_adjustments','implement configuration adjustments').
et_legal_relation('c389_2025_norm_0039','duty_to_act','c389_2025_provider','implement_configuration_adjustments','none','general').
et_action_target('c389_2025_norm_0039','implement_configuration_adjustments','cftv_solution').
et_clause_scope('c389_2025_norm_0039','general').
instance_of('c389_2025_lm_0039','duty_to_act').
instance_of('c389_2025_lm_0039','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0039','c389_2025_norm_0039').
legal_moment_bearer('c389_2025_lm_0039','c389_2025_provider').
legal_moment_action('c389_2025_lm_0039','implement_configuration_adjustments').
legal_moment_condition('c389_2025_lm_0039','none').
legal_moment_part_of_agreement('c389_2025_lm_0039','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0039','duty_to_act','c389_2025_provider','implement_configuration_adjustments').
et_source_paragraph('et_ocs_389_2025',185,'4.2.1.2. A CONTRATADA podera ser instada a informar ao BNDES, quando solicitado, as datas de langamento de novas versdes de “softwares” e “firmwares’, com a descrigaéo de todas as modificagdes implementadas pelo fabricante da solugao implantada. Devera ser encaminhado também todo o material necessario a atualizagao da solugao implantada, considerando o(s) modo(s) BNDES 3 | de instalagdo no BNDES, e a geragao de novas licengas, caso seja necessario gera-las para a implantagao de nova versao, sem custo adicional para o BNDES;').
et_source_item('et_ocs_389_2025',185,'4.2.1.2').
et_source_location('et_ocs_389_2025',185,pages([36,37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0185','Anexo I – item 4.2.1.2','4.2.1.2. A CONTRATADA podera ser instada a informar ao BNDES, quando solicitado, as datas de langamento de novas versdes de “softwares” e “firmwares’, com a descrigaéo de todas as modificagdes implementadas pelo fabricante da solugao implantada. Devera ser encaminhado também todo o material necessario a atualizagao da solugao implantada, considerando o(s) modo(s) BNDES 3 | de instalagdo no BNDES, e a geragao de novas licengas, caso seja necessario gera-las para a implantagao de nova versao, sem custo adicional para o BNDES;').
clause_of('c389_2025_et_0185','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0185','et_ocs_389_2025',paragraphs([185])).
et_provenance_page('c389_2025_et_0185','et_ocs_389_2025',pages([36,37])).
et_specification('et_ocs_389_2025',185,'suporte_manutencao_cftv','documented_item','4.2.1.2. A CONTRATADA podera ser instada a informar ao BNDES, quando solicitado, as datas de langamento de novas versdes de “softwares” e “firmwares’, com a descrigaéo de todas as modificagdes implementadas pelo fabricante da solugao implantada. Devera ser encaminhado também todo o material necessario a atualizagao da solugao implantada, considerando o(s) modo(s) BNDES 3 | de instalagdo no BNDES, e a geragao de novas licengas, caso seja necessario gera-las para a implantagao de nova versao, sem custo adicional para o BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0040','Anexo I – item 4.2.1.2','4.2.1.2. A CONTRATADA podera ser instada a informar ao BNDES, quando solicitado, as datas de langamento de novas versdes de “softwares” e “firmwares’, com a descrigaéo de todas as modificagdes implementadas pelo fabricante da solugao implantada. Devera ser encaminhado também todo o material necessario a atualizagao da solugao implantada, considerando o(s) modo(s) BNDES 3 | de instalagdo no BNDES, e a geragao de novas licengas, caso seja necessario gera-las para a implantagao de nova versao, sem custo adicional para o BNDES;').
clause_of('c389_2025_norm_0040','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0040','et_ocs_389_2025',paragraphs([185])).
et_provenance_page('c389_2025_norm_0040','et_ocs_389_2025',pages([36,37])).
document_unit_parent('c389_2025_norm_0040','c389_2025_et_0185').
action_type('inform_release_dates_and_supply_update_material').
action_label('inform_release_dates_and_supply_update_material','inform release dates and supply update material').
et_legal_relation('c389_2025_norm_0040','duty_to_act','c389_2025_provider','inform_release_dates_and_supply_update_material','if_customer_requests','general').
et_action_target('c389_2025_norm_0040','inform_release_dates_and_supply_update_material','cftv_solution').
et_clause_scope('c389_2025_norm_0040','general').
instance_of('c389_2025_lm_0040','duty_to_act').
instance_of('c389_2025_lm_0040','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0040','c389_2025_norm_0040').
legal_moment_bearer('c389_2025_lm_0040','c389_2025_provider').
legal_moment_action('c389_2025_lm_0040','inform_release_dates_and_supply_update_material').
legal_moment_condition('c389_2025_lm_0040','if_customer_requests').
legal_moment_part_of_agreement('c389_2025_lm_0040','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',186,'4.2.1.3. O BNDES podera realizar atualizagdes no software e hardware, com apoio da CONTRATADA, pala efetuar mudangas de topologia e melhorar a qualidade dos servigos. ACONTRATADA devera garantir a continuidade do suporte apés a atualizagao;').
et_source_item('et_ocs_389_2025',186,'4.2.1.3').
et_source_location('et_ocs_389_2025',186,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0186','Anexo I – item 4.2.1.3','4.2.1.3. O BNDES podera realizar atualizagdes no software e hardware, com apoio da CONTRATADA, pala efetuar mudangas de topologia e melhorar a qualidade dos servigos. ACONTRATADA devera garantir a continuidade do suporte apés a atualizagao;').
clause_of('c389_2025_et_0186','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0186','et_ocs_389_2025',paragraphs([186])).
et_provenance_page('c389_2025_et_0186','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',186,'suporte_manutencao_cftv','documented_item','4.2.1.3. O BNDES podera realizar atualizagdes no software e hardware, com apoio da CONTRATADA, pala efetuar mudangas de topologia e melhorar a qualidade dos servigos. ACONTRATADA devera garantir a continuidade do suporte apés a atualizagao;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0041','Anexo I – item 4.2.1.3','4.2.1.3. O BNDES podera realizar atualizagdes no software e hardware, com apoio da CONTRATADA, pala efetuar mudangas de topologia e melhorar a qualidade dos servigos. ACONTRATADA devera garantir a continuidade do suporte apés a atualizagao;').
clause_of('c389_2025_norm_0041','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0041','et_ocs_389_2025',paragraphs([186])).
et_provenance_page('c389_2025_norm_0041','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0041','c389_2025_et_0186').
action_type('ensure_support_continuity_after_customer_update').
action_label('ensure_support_continuity_after_customer_update','ensure support continuity after customer update').
et_legal_relation('c389_2025_norm_0041','duty_to_act','c389_2025_provider','ensure_support_continuity_after_customer_update','if_customer_updates_solution','general').
et_action_target('c389_2025_norm_0041','ensure_support_continuity_after_customer_update','cftv_solution').
et_clause_scope('c389_2025_norm_0041','general').
instance_of('c389_2025_lm_0041','duty_to_act').
instance_of('c389_2025_lm_0041','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0041','c389_2025_norm_0041').
legal_moment_bearer('c389_2025_lm_0041','c389_2025_provider').
legal_moment_action('c389_2025_lm_0041','ensure_support_continuity_after_customer_update').
legal_moment_condition('c389_2025_lm_0041','if_customer_updates_solution').
legal_moment_part_of_agreement('c389_2025_lm_0041','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',187,'4.2.1.4. Todas as atividades exercidas no ambito do servico de suporte técnico e manutengao corretiva serao registrados através de abertura de CHAMADOS, conforme definido no item 5, estando com isso sujeito a aplicagao de Niveis de Servigo, especificados no item 6;').
et_source_item('et_ocs_389_2025',187,'4.2.1.4').
et_source_location('et_ocs_389_2025',187,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0187','Anexo I – item 4.2.1.4','4.2.1.4. Todas as atividades exercidas no ambito do servico de suporte técnico e manutengao corretiva serao registrados através de abertura de CHAMADOS, conforme definido no item 5, estando com isso sujeito a aplicagao de Niveis de Servigo, especificados no item 6;').
clause_of('c389_2025_et_0187','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0187','et_ocs_389_2025',paragraphs([187])).
et_provenance_page('c389_2025_et_0187','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',187,'suporte_manutencao_cftv','documented_item','4.2.1.4. Todas as atividades exercidas no ambito do servico de suporte técnico e manutengao corretiva serao registrados através de abertura de CHAMADOS, conforme definido no item 5, estando com isso sujeito a aplicagao de Niveis de Servigo, especificados no item 6;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0042','Anexo I – item 4.2.1.4','4.2.1.4. Todas as atividades exercidas no ambito do servico de suporte técnico e manutengao corretiva serao registrados através de abertura de CHAMADOS, conforme definido no item 5, estando com isso sujeito a aplicagao de Niveis de Servigo, especificados no item 6;').
clause_of('c389_2025_norm_0042','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0042','et_ocs_389_2025',paragraphs([187])).
et_provenance_page('c389_2025_norm_0042','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0042','c389_2025_et_0187').
action_type('register_service_activities_as_tickets').
action_label('register_service_activities_as_tickets','register service activities as tickets').
et_legal_relation('c389_2025_norm_0042','duty_to_act','c389_2025_provider','register_service_activities_as_tickets','none','general').
et_action_target('c389_2025_norm_0042','register_service_activities_as_tickets','contracted_technical_support').
et_clause_scope('c389_2025_norm_0042','general').
instance_of('c389_2025_lm_0042','duty_to_act').
instance_of('c389_2025_lm_0042','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0042','c389_2025_norm_0042').
legal_moment_bearer('c389_2025_lm_0042','c389_2025_provider').
legal_moment_action('c389_2025_lm_0042','register_service_activities_as_tickets').
legal_moment_condition('c389_2025_lm_0042','none').
legal_moment_part_of_agreement('c389_2025_lm_0042','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0042','duty_to_act','c389_2025_provider','register_service_activities_as_tickets').
et_source_paragraph('et_ocs_389_2025',188,'4.2.2. MANUTENGAO CORRETIVA').
et_source_item('et_ocs_389_2025',188,'4.2.2').
et_source_location('et_ocs_389_2025',188,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0188','Anexo I – item 4.2.2','4.2.2. MANUTENGAO CORRETIVA').
clause_of('c389_2025_et_0188','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0188','et_ocs_389_2025',paragraphs([188])).
et_provenance_page('c389_2025_et_0188','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',188,'suporte_manutencao_cftv','documented_item','4.2.2. MANUTENGAO CORRETIVA').
et_source_paragraph('et_ocs_389_2025',189,'4.2.2.1. O servigo de Manutengao Corretiva dos componentes da solugao, descritos no item 2.2, sera feito de acordo com os padrées estabelecidos pelo fabricante de cada um dos componentes, e seguindo também padrées de seguranga e qualidade, bem como procedimentos e boas praticas que podem ser estabelecidos pelo BNDES;').
et_source_item('et_ocs_389_2025',189,'4.2.2.1').
et_source_location('et_ocs_389_2025',189,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0189','Anexo I – item 4.2.2.1','4.2.2.1. O servigo de Manutengao Corretiva dos componentes da solugao, descritos no item 2.2, sera feito de acordo com os padrées estabelecidos pelo fabricante de cada um dos componentes, e seguindo também padrées de seguranga e qualidade, bem como procedimentos e boas praticas que podem ser estabelecidos pelo BNDES;').
clause_of('c389_2025_et_0189','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0189','et_ocs_389_2025',paragraphs([189])).
et_provenance_page('c389_2025_et_0189','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',189,'suporte_manutencao_cftv','documented_item','4.2.2.1. O servigo de Manutengao Corretiva dos componentes da solugao, descritos no item 2.2, sera feito de acordo com os padrées estabelecidos pelo fabricante de cada um dos componentes, e seguindo também padrées de seguranga e qualidade, bem como procedimentos e boas praticas que podem ser estabelecidos pelo BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0043','Anexo I – item 4.2.2.1','4.2.2.1. O servigo de Manutengao Corretiva dos componentes da solugao, descritos no item 2.2, sera feito de acordo com os padrées estabelecidos pelo fabricante de cada um dos componentes, e seguindo também padrées de seguranga e qualidade, bem como procedimentos e boas praticas que podem ser estabelecidos pelo BNDES;').
clause_of('c389_2025_norm_0043','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0043','et_ocs_389_2025',paragraphs([189])).
et_provenance_page('c389_2025_norm_0043','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0043','c389_2025_et_0189').
et_legal_relation('c389_2025_norm_0043','duty_to_act','c389_2025_provider','perform_corrective_maintenance','none','general').
et_action_target('c389_2025_norm_0043','perform_corrective_maintenance','cftv_solution').
et_clause_scope('c389_2025_norm_0043','general').
instance_of('c389_2025_lm_0043','duty_to_act').
instance_of('c389_2025_lm_0043','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0043','c389_2025_norm_0043').
legal_moment_bearer('c389_2025_lm_0043','c389_2025_provider').
legal_moment_action('c389_2025_lm_0043','perform_corrective_maintenance').
legal_moment_condition('c389_2025_lm_0043','none').
legal_moment_part_of_agreement('c389_2025_lm_0043','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0043','duty_to_act','c389_2025_provider','perform_corrective_maintenance').
et_source_paragraph('et_ocs_389_2025',190,'4.2.2.2. O servigo de Manutengao Corretiva inclui quaisquer agdes necessarias para restabelecer 0 funcionamento adequado dos ativos do sistema de CFTV;').
et_source_item('et_ocs_389_2025',190,'4.2.2.2').
et_source_location('et_ocs_389_2025',190,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0190','Anexo I – item 4.2.2.2','4.2.2.2. O servigo de Manutengao Corretiva inclui quaisquer agdes necessarias para restabelecer 0 funcionamento adequado dos ativos do sistema de CFTV;').
clause_of('c389_2025_et_0190','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0190','et_ocs_389_2025',paragraphs([190])).
et_provenance_page('c389_2025_et_0190','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',190,'suporte_manutencao_cftv','documented_item','4.2.2.2. O servigo de Manutengao Corretiva inclui quaisquer agdes necessarias para restabelecer 0 funcionamento adequado dos ativos do sistema de CFTV;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0044','Anexo I – item 4.2.2.2','4.2.2.2. O servigo de Manutengao Corretiva inclui quaisquer agdes necessarias para restabelecer 0 funcionamento adequado dos ativos do sistema de CFTV;').
clause_of('c389_2025_norm_0044','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0044','et_ocs_389_2025',paragraphs([190])).
et_provenance_page('c389_2025_norm_0044','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0044','c389_2025_et_0190').
action_type('restore_adequate_cftv_asset_operation').
action_label('restore_adequate_cftv_asset_operation','restore adequate cftv asset operation').
et_legal_relation('c389_2025_norm_0044','duty_to_act','c389_2025_provider','restore_adequate_cftv_asset_operation','none','general').
et_action_target('c389_2025_norm_0044','restore_adequate_cftv_asset_operation','cftv_solution').
et_clause_scope('c389_2025_norm_0044','general').
instance_of('c389_2025_lm_0044','duty_to_act').
instance_of('c389_2025_lm_0044','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0044','c389_2025_norm_0044').
legal_moment_bearer('c389_2025_lm_0044','c389_2025_provider').
legal_moment_action('c389_2025_lm_0044','restore_adequate_cftv_asset_operation').
legal_moment_condition('c389_2025_lm_0044','none').
legal_moment_part_of_agreement('c389_2025_lm_0044','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0044','duty_to_act','c389_2025_provider','restore_adequate_cftv_asset_operation').
et_source_paragraph('et_ocs_389_2025',191,'4.2.2.3. A CONTRATADA podera realizar, a critério do BNDES, a troca de algum equipamento defeituoso por equipamento substituto, de forma temporaria, desde que o substituto possua caracteristicas iguais ou superiores ao original;').
et_source_item('et_ocs_389_2025',191,'4.2.2.3').
et_source_location('et_ocs_389_2025',191,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0191','Anexo I – item 4.2.2.3','4.2.2.3. A CONTRATADA podera realizar, a critério do BNDES, a troca de algum equipamento defeituoso por equipamento substituto, de forma temporaria, desde que o substituto possua caracteristicas iguais ou superiores ao original;').
clause_of('c389_2025_et_0191','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0191','et_ocs_389_2025',paragraphs([191])).
et_provenance_page('c389_2025_et_0191','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',191,'suporte_manutencao_cftv','documented_item','4.2.2.3. A CONTRATADA podera realizar, a critério do BNDES, a troca de algum equipamento defeituoso por equipamento substituto, de forma temporaria, desde que o substituto possua caracteristicas iguais ou superiores ao original;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0045','Anexo I – item 4.2.2.3','4.2.2.3. A CONTRATADA podera realizar, a critério do BNDES, a troca de algum equipamento defeituoso por equipamento substituto, de forma temporaria, desde que o substituto possua caracteristicas iguais ou superiores ao original;').
clause_of('c389_2025_norm_0045','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0045','et_ocs_389_2025',paragraphs([191])).
et_provenance_page('c389_2025_norm_0045','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0045','c389_2025_et_0191').
action_type('temporarily_replace_defective_equipment').
action_label('temporarily_replace_defective_equipment','temporarily replace defective equipment').
et_legal_relation('c389_2025_norm_0045','permission_to_act','c389_2025_provider','temporarily_replace_defective_equipment','subject_to_customer_approval','general').
et_action_target('c389_2025_norm_0045','temporarily_replace_defective_equipment','cftv_equipment').
et_clause_scope('c389_2025_norm_0045','general').
instance_of('c389_2025_lm_0045','permission_to_act').
instance_of('c389_2025_lm_0045','hsp_entitlement').
legal_moment_source('c389_2025_lm_0045','c389_2025_norm_0045').
legal_moment_bearer('c389_2025_lm_0045','c389_2025_provider').
legal_moment_action('c389_2025_lm_0045','temporarily_replace_defective_equipment').
legal_moment_condition('c389_2025_lm_0045','subject_to_customer_approval').
legal_moment_part_of_agreement('c389_2025_lm_0045','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',192,'4.2.2.3.1. O equipamento temporario, fornecido pela CONTRATADA, podera ou nao ser aceito como substituto, a critério do BNDES;').
et_source_item('et_ocs_389_2025',192,'4.2.2.3.1').
et_source_location('et_ocs_389_2025',192,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0192','Anexo I – item 4.2.2.3.1','4.2.2.3.1. O equipamento temporario, fornecido pela CONTRATADA, podera ou nao ser aceito como substituto, a critério do BNDES;').
clause_of('c389_2025_et_0192','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0192','et_ocs_389_2025',paragraphs([192])).
et_provenance_page('c389_2025_et_0192','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',192,'suporte_manutencao_cftv','documented_item','4.2.2.3.1. O equipamento temporario, fornecido pela CONTRATADA, podera ou nao ser aceito como substituto, a critério do BNDES;').
et_source_paragraph('et_ocs_389_2025',193,'4.2.2.4. Caso seja necessaria a troca definitiva de algum equipamento defeituoso, devera ser entregue ao BNDES em seu lugar equipamento novo, com caracteristicas iguais ou superiores ao original, sem Onus para o BNDES; 4.2.2.4.1.O novo equipamento, fornecido pela CONTRATADA, se diferente do original, podera ou nao ser aceito como substituto, a critério do BNDES, de forma justificada;').
et_source_item('et_ocs_389_2025',193,'4.2.2.4').
et_source_location('et_ocs_389_2025',193,pages([37])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0193','Anexo I – item 4.2.2.4','4.2.2.4. Caso seja necessaria a troca definitiva de algum equipamento defeituoso, devera ser entregue ao BNDES em seu lugar equipamento novo, com caracteristicas iguais ou superiores ao original, sem Onus para o BNDES; 4.2.2.4.1.O novo equipamento, fornecido pela CONTRATADA, se diferente do original, podera ou nao ser aceito como substituto, a critério do BNDES, de forma justificada;').
clause_of('c389_2025_et_0193','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0193','et_ocs_389_2025',paragraphs([193])).
et_provenance_page('c389_2025_et_0193','et_ocs_389_2025',pages([37])).
et_specification('et_ocs_389_2025',193,'suporte_manutencao_cftv','documented_item','4.2.2.4. Caso seja necessaria a troca definitiva de algum equipamento defeituoso, devera ser entregue ao BNDES em seu lugar equipamento novo, com caracteristicas iguais ou superiores ao original, sem Onus para o BNDES; 4.2.2.4.1.O novo equipamento, fornecido pela CONTRATADA, se diferente do original, podera ou nao ser aceito como substituto, a critério do BNDES, de forma justificada;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0046','Anexo I – item 4.2.2.4','4.2.2.4. Caso seja necessaria a troca definitiva de algum equipamento defeituoso, devera ser entregue ao BNDES em seu lugar equipamento novo, com caracteristicas iguais ou superiores ao original, sem Onus para o BNDES; 4.2.2.4.1.O novo equipamento, fornecido pela CONTRATADA, se diferente do original, podera ou nao ser aceito como substituto, a critério do BNDES, de forma justificada;').
clause_of('c389_2025_norm_0046','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0046','et_ocs_389_2025',paragraphs([193])).
et_provenance_page('c389_2025_norm_0046','et_ocs_389_2025',pages([37])).
document_unit_parent('c389_2025_norm_0046','c389_2025_et_0193').
action_type('provide_new_equivalent_replacement_equipment').
action_label('provide_new_equivalent_replacement_equipment','provide new equivalent replacement equipment').
et_legal_relation('c389_2025_norm_0046','duty_to_act','c389_2025_provider','provide_new_equivalent_replacement_equipment','if_definitive_replacement_needed','general').
et_action_target('c389_2025_norm_0046','provide_new_equivalent_replacement_equipment','cftv_equipment').
et_clause_scope('c389_2025_norm_0046','general').
instance_of('c389_2025_lm_0046','duty_to_act').
instance_of('c389_2025_lm_0046','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0046','c389_2025_norm_0046').
legal_moment_bearer('c389_2025_lm_0046','c389_2025_provider').
legal_moment_action('c389_2025_lm_0046','provide_new_equivalent_replacement_equipment').
legal_moment_condition('c389_2025_lm_0046','if_definitive_replacement_needed').
legal_moment_part_of_agreement('c389_2025_lm_0046','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',194,'4.2.2.4.2. O novo equipamento, fornecido pela CONTRATADA, em face do contrato em vigor, devera permanecer sob as mesmas condigées contratuais das que estado previstas neste documento; BNDES ee').
et_source_item('et_ocs_389_2025',194,'4.2.2.4.2').
et_source_location('et_ocs_389_2025',194,pages([37,38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0194','Anexo I – item 4.2.2.4.2','4.2.2.4.2. O novo equipamento, fornecido pela CONTRATADA, em face do contrato em vigor, devera permanecer sob as mesmas condigées contratuais das que estado previstas neste documento; BNDES ee').
clause_of('c389_2025_et_0194','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0194','et_ocs_389_2025',paragraphs([194])).
et_provenance_page('c389_2025_et_0194','et_ocs_389_2025',pages([37,38])).
et_specification('et_ocs_389_2025',194,'suporte_manutencao_cftv','documented_item','4.2.2.4.2. O novo equipamento, fornecido pela CONTRATADA, em face do contrato em vigor, devera permanecer sob as mesmas condigées contratuais das que estado previstas neste documento; BNDES ee').
et_source_paragraph('et_ocs_389_2025',195,'4.2.2.5. A CONTRATADA sera responsavel pelos servicos de transporte e remessa necessarios, seja na remocgao de equipamentos defeituosos ou no envio de equipamentos novos para substituigao;').
et_source_item('et_ocs_389_2025',195,'4.2.2.5').
et_source_location('et_ocs_389_2025',195,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0195','Anexo I – item 4.2.2.5','4.2.2.5. A CONTRATADA sera responsavel pelos servicos de transporte e remessa necessarios, seja na remocgao de equipamentos defeituosos ou no envio de equipamentos novos para substituigao;').
clause_of('c389_2025_et_0195','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0195','et_ocs_389_2025',paragraphs([195])).
et_provenance_page('c389_2025_et_0195','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',195,'suporte_manutencao_cftv','documented_item','4.2.2.5. A CONTRATADA sera responsavel pelos servicos de transporte e remessa necessarios, seja na remocgao de equipamentos defeituosos ou no envio de equipamentos novos para substituigao;').
et_source_paragraph('et_ocs_389_2025',196,'4.2.2.6. A CONTRATADA devera executar a coleta de informagées, investigagao, diagndstico e resolugao do problema, com a emiss4@o de relatorio conclusivo; 4.2.2.6.1.O relatorio devera ser entregue de forma eletrénica e estar assinado digitalmente pelo técnico responsavel. Devera conter, minimamente: indicagao do equipamento em falha (tipo, modelo, fabricante); local exato da instalagao; motivo da falha (incluindo a causa raiz e outras falhas decorrentes dela); relagdo de pegas e partes substituidas, incluindo numero de série e numero de inventario, quando aplicavel; nome do técnico responsavel pelo trabalho; numero do chamado; indicagao se a mesma falha ocorreu no mesmo ou em outros equipamentos nos Ultimos 30 dias e agdes a serem implementadas para prevenir a ocorréncia de novas falhas.').
et_source_item('et_ocs_389_2025',196,'4.2.2.6').
et_source_location('et_ocs_389_2025',196,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0196','Anexo I – item 4.2.2.6','4.2.2.6. A CONTRATADA devera executar a coleta de informagées, investigagao, diagndstico e resolugao do problema, com a emiss4@o de relatorio conclusivo; 4.2.2.6.1.O relatorio devera ser entregue de forma eletrénica e estar assinado digitalmente pelo técnico responsavel. Devera conter, minimamente: indicagao do equipamento em falha (tipo, modelo, fabricante); local exato da instalagao; motivo da falha (incluindo a causa raiz e outras falhas decorrentes dela); relagdo de pegas e partes substituidas, incluindo numero de série e numero de inventario, quando aplicavel; nome do técnico responsavel pelo trabalho; numero do chamado; indicagao se a mesma falha ocorreu no mesmo ou em outros equipamentos nos Ultimos 30 dias e agdes a serem implementadas para prevenir a ocorréncia de novas falhas.').
clause_of('c389_2025_et_0196','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0196','et_ocs_389_2025',paragraphs([196])).
et_provenance_page('c389_2025_et_0196','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',196,'suporte_manutencao_cftv','documented_item','4.2.2.6. A CONTRATADA devera executar a coleta de informagées, investigagao, diagndstico e resolugao do problema, com a emiss4@o de relatorio conclusivo; 4.2.2.6.1.O relatorio devera ser entregue de forma eletrénica e estar assinado digitalmente pelo técnico responsavel. Devera conter, minimamente: indicagao do equipamento em falha (tipo, modelo, fabricante); local exato da instalagao; motivo da falha (incluindo a causa raiz e outras falhas decorrentes dela); relagdo de pegas e partes substituidas, incluindo numero de série e numero de inventario, quando aplicavel; nome do técnico responsavel pelo trabalho; numero do chamado; indicagao se a mesma falha ocorreu no mesmo ou em outros equipamentos nos Ultimos 30 dias e agdes a serem implementadas para prevenir a ocorréncia de novas falhas.').
et_source_paragraph('et_ocs_389_2025',197,'4.2.2.7. Todas as adequa¢ées e os acessoérios necessarios para manuten¢ao da infraestrutura fisica e ldgica tais como: parafusos, buchas, jungdes, terminagdes, emendas, fiagdes, derivacdes, “software”, “firmware”, etc. deverao ser providenciados pela CONTRATADA, sem incumbéncia de qualquer 6nus adicional ao BNDES;').
et_source_item('et_ocs_389_2025',197,'4.2.2.7').
et_source_location('et_ocs_389_2025',197,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0197','Anexo I – item 4.2.2.7','4.2.2.7. Todas as adequa¢ées e os acessoérios necessarios para manuten¢ao da infraestrutura fisica e ldgica tais como: parafusos, buchas, jungdes, terminagdes, emendas, fiagdes, derivacdes, “software”, “firmware”, etc. deverao ser providenciados pela CONTRATADA, sem incumbéncia de qualquer 6nus adicional ao BNDES;').
clause_of('c389_2025_et_0197','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0197','et_ocs_389_2025',paragraphs([197])).
et_provenance_page('c389_2025_et_0197','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',197,'suporte_manutencao_cftv','documented_item','4.2.2.7. Todas as adequa¢ées e os acessoérios necessarios para manuten¢ao da infraestrutura fisica e ldgica tais como: parafusos, buchas, jungdes, terminagdes, emendas, fiagdes, derivacdes, “software”, “firmware”, etc. deverao ser providenciados pela CONTRATADA, sem incumbéncia de qualquer 6nus adicional ao BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0047','Anexo I – item 4.2.2.7','4.2.2.7. Todas as adequa¢ées e os acessoérios necessarios para manuten¢ao da infraestrutura fisica e ldgica tais como: parafusos, buchas, jungdes, terminagdes, emendas, fiagdes, derivacdes, “software”, “firmware”, etc. deverao ser providenciados pela CONTRATADA, sem incumbéncia de qualquer 6nus adicional ao BNDES;').
clause_of('c389_2025_norm_0047','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0047','et_ocs_389_2025',paragraphs([197])).
et_provenance_page('c389_2025_norm_0047','et_ocs_389_2025',pages([38])).
document_unit_parent('c389_2025_norm_0047','c389_2025_et_0197').
action_type('provide_accessories_and_adjustments_for_maintenance').
action_label('provide_accessories_and_adjustments_for_maintenance','provide accessories and adjustments for maintenance').
et_legal_relation('c389_2025_norm_0047','duty_to_act','c389_2025_provider','provide_accessories_and_adjustments_for_maintenance','none','general').
et_action_target('c389_2025_norm_0047','provide_accessories_and_adjustments_for_maintenance','cftv_infrastructure').
et_clause_scope('c389_2025_norm_0047','general').
instance_of('c389_2025_lm_0047','duty_to_act').
instance_of('c389_2025_lm_0047','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0047','c389_2025_norm_0047').
legal_moment_bearer('c389_2025_lm_0047','c389_2025_provider').
legal_moment_action('c389_2025_lm_0047','provide_accessories_and_adjustments_for_maintenance').
legal_moment_condition('c389_2025_lm_0047','none').
legal_moment_part_of_agreement('c389_2025_lm_0047','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0047','duty_to_act','c389_2025_provider','provide_accessories_and_adjustments_for_maintenance').
et_source_paragraph('et_ocs_389_2025',198,'4.2.2.8. Nao sera permitida a retirada de pegas internas dos itens mantidos em estoque pelo BNDES para reparo de qualquer item ja instalado.').
et_source_item('et_ocs_389_2025',198,'4.2.2.8').
et_source_location('et_ocs_389_2025',198,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0198','Anexo I – item 4.2.2.8','4.2.2.8. Nao sera permitida a retirada de pegas internas dos itens mantidos em estoque pelo BNDES para reparo de qualquer item ja instalado.').
clause_of('c389_2025_et_0198','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0198','et_ocs_389_2025',paragraphs([198])).
et_provenance_page('c389_2025_et_0198','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',198,'suporte_manutencao_cftv','documented_item','4.2.2.8. Nao sera permitida a retirada de pegas internas dos itens mantidos em estoque pelo BNDES para reparo de qualquer item ja instalado.').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0048','Anexo I – item 4.2.2.8','4.2.2.8. Nao sera permitida a retirada de pegas internas dos itens mantidos em estoque pelo BNDES para reparo de qualquer item ja instalado.').
clause_of('c389_2025_norm_0048','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0048','et_ocs_389_2025',paragraphs([198])).
et_provenance_page('c389_2025_norm_0048','et_ocs_389_2025',pages([38])).
document_unit_parent('c389_2025_norm_0048','c389_2025_et_0198').
action_type('remove_internal_stock_parts_for_installed_equipment_repair').
action_label('remove_internal_stock_parts_for_installed_equipment_repair','remove internal stock parts for installed equipment repair').
et_legal_relation('c389_2025_norm_0048','duty_to_omit','c389_2025_provider','remove_internal_stock_parts_for_installed_equipment_repair','none','general').
et_action_target('c389_2025_norm_0048','remove_internal_stock_parts_for_installed_equipment_repair','cftv_equipment').
et_clause_scope('c389_2025_norm_0048','general').
instance_of('c389_2025_lm_0048','duty_to_omit').
instance_of('c389_2025_lm_0048','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0048','c389_2025_norm_0048').
legal_moment_bearer('c389_2025_lm_0048','c389_2025_provider').
legal_moment_action('c389_2025_lm_0048','remove_internal_stock_parts_for_installed_equipment_repair').
legal_moment_condition('c389_2025_lm_0048','none').
legal_moment_part_of_agreement('c389_2025_lm_0048','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0048','duty_to_omit','c389_2025_provider','remove_internal_stock_parts_for_installed_equipment_repair').
et_source_paragraph('et_ocs_389_2025',199,'4.3. SERVICOS SOB DEMANDA').
et_source_item('et_ocs_389_2025',199,'4.3').
et_source_location('et_ocs_389_2025',199,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0199','Anexo I – item 4.3','4.3. SERVICOS SOB DEMANDA').
clause_of('c389_2025_et_0199','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0199','et_ocs_389_2025',paragraphs([199])).
et_provenance_page('c389_2025_et_0199','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',199,'suporte_manutencao_cftv','documented_item','4.3. SERVICOS SOB DEMANDA').
et_source_paragraph('et_ocs_389_2025',200,'4.3.1. REMANEJAMENTO DE ATIVOS').
et_source_item('et_ocs_389_2025',200,'4.3.1').
et_source_location('et_ocs_389_2025',200,pages([38])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0200','Anexo I – item 4.3.1','4.3.1. REMANEJAMENTO DE ATIVOS').
clause_of('c389_2025_et_0200','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0200','et_ocs_389_2025',paragraphs([200])).
et_provenance_page('c389_2025_et_0200','et_ocs_389_2025',pages([38])).
et_specification('et_ocs_389_2025',200,'suporte_manutencao_cftv','documented_item','4.3.1. REMANEJAMENTO DE ATIVOS').
et_source_paragraph('et_ocs_389_2025',201,'4.3.1.1. O BNDES podera solicitar a CONTRATADA, a qualquer tempo durante a vigéncia do Contrato a ser celebrado, o servigo de REMANEJAMENTO DE ATIVOS, consistindo na alteragao de localidade ou local de instalagado de qualquer dos ativos da categoria "HARDWARE", descritos no item 3.2. Este remanejamento inclui a desinstalagao fisica e légica do ativo de seu ambiente de instalagao atual, assim como a reinstalacao fisica e l6gica do mesmo em novo local, definido pelo BNDES, de forma que continue operando de modo idéntico a como operava no local de instalagado anterior; BNDES 3 |').
et_source_item('et_ocs_389_2025',201,'4.3.1.1').
et_source_location('et_ocs_389_2025',201,pages([38,39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0201','Anexo I – item 4.3.1.1','4.3.1.1. O BNDES podera solicitar a CONTRATADA, a qualquer tempo durante a vigéncia do Contrato a ser celebrado, o servigo de REMANEJAMENTO DE ATIVOS, consistindo na alteragao de localidade ou local de instalagado de qualquer dos ativos da categoria "HARDWARE", descritos no item 3.2. Este remanejamento inclui a desinstalagao fisica e légica do ativo de seu ambiente de instalagao atual, assim como a reinstalacao fisica e l6gica do mesmo em novo local, definido pelo BNDES, de forma que continue operando de modo idéntico a como operava no local de instalagado anterior; BNDES 3 |').
clause_of('c389_2025_et_0201','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0201','et_ocs_389_2025',paragraphs([201])).
et_provenance_page('c389_2025_et_0201','et_ocs_389_2025',pages([38,39])).
et_specification('et_ocs_389_2025',201,'suporte_manutencao_cftv','documented_item','4.3.1.1. O BNDES podera solicitar a CONTRATADA, a qualquer tempo durante a vigéncia do Contrato a ser celebrado, o servigo de REMANEJAMENTO DE ATIVOS, consistindo na alteragao de localidade ou local de instalagado de qualquer dos ativos da categoria "HARDWARE", descritos no item 3.2. Este remanejamento inclui a desinstalagao fisica e légica do ativo de seu ambiente de instalagao atual, assim como a reinstalacao fisica e l6gica do mesmo em novo local, definido pelo BNDES, de forma que continue operando de modo idéntico a como operava no local de instalagado anterior; BNDES 3 |').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0049','Anexo I – item 4.3.1.1','4.3.1.1. O BNDES podera solicitar a CONTRATADA, a qualquer tempo durante a vigéncia do Contrato a ser celebrado, o servigo de REMANEJAMENTO DE ATIVOS, consistindo na alteragao de localidade ou local de instalagado de qualquer dos ativos da categoria "HARDWARE", descritos no item 3.2. Este remanejamento inclui a desinstalagao fisica e légica do ativo de seu ambiente de instalagao atual, assim como a reinstalacao fisica e l6gica do mesmo em novo local, definido pelo BNDES, de forma que continue operando de modo idéntico a como operava no local de instalagado anterior; BNDES 3 |').
clause_of('c389_2025_norm_0049','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0049','et_ocs_389_2025',paragraphs([201])).
et_provenance_page('c389_2025_norm_0049','et_ocs_389_2025',pages([38,39])).
document_unit_parent('c389_2025_norm_0049','c389_2025_et_0201').
action_type('request_asset_relocation').
action_label('request_asset_relocation','request asset relocation').
et_legal_relation('c389_2025_norm_0049','right_to_action','c389_2025_customer','request_asset_relocation','none','general').
et_action_target('c389_2025_norm_0049','request_asset_relocation','cftv_equipment').
et_clause_scope('c389_2025_norm_0049','general').
instance_of('c389_2025_lm_0049','right_to_action').
instance_of('c389_2025_lm_0049','sc_entitlement').
legal_moment_source('c389_2025_lm_0049','c389_2025_norm_0049').
legal_moment_bearer('c389_2025_lm_0049','c389_2025_customer').
legal_moment_action('c389_2025_lm_0049','request_asset_relocation').
legal_moment_condition('c389_2025_lm_0049','none').
legal_moment_part_of_agreement('c389_2025_lm_0049','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0049','right_to_action','c389_2025_customer','request_asset_relocation').
et_source_paragraph('et_ocs_389_2025',202,'4.3.1.2. Cada servigo de Remanejamento de Ativos devera ser tratado pela CONTRATADA como um CHAMADO de prioridade BAIXA, cuja descrigao se encontra no item 5.2;').
et_source_item('et_ocs_389_2025',202,'4.3.1.2').
et_source_location('et_ocs_389_2025',202,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0202','Anexo I – item 4.3.1.2','4.3.1.2. Cada servigo de Remanejamento de Ativos devera ser tratado pela CONTRATADA como um CHAMADO de prioridade BAIXA, cuja descrigao se encontra no item 5.2;').
clause_of('c389_2025_et_0202','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0202','et_ocs_389_2025',paragraphs([202])).
et_provenance_page('c389_2025_et_0202','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',202,'suporte_manutencao_cftv','documented_item','4.3.1.2. Cada servigo de Remanejamento de Ativos devera ser tratado pela CONTRATADA como um CHAMADO de prioridade BAIXA, cuja descrigao se encontra no item 5.2;').
et_source_paragraph('et_ocs_389_2025',203,'4.3.1.3. A solicitagéo de Remanejamento de Ativos devera discriminar os equipamentos a serem remanejados, bem como sua localizacao atual e futura, além da data prevista para a atividade, de forma que este servico possa ser planejado, tanto pelo BNDES quanto pela CONTRATADA;').
et_source_item('et_ocs_389_2025',203,'4.3.1.3').
et_source_location('et_ocs_389_2025',203,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0203','Anexo I – item 4.3.1.3','4.3.1.3. A solicitagéo de Remanejamento de Ativos devera discriminar os equipamentos a serem remanejados, bem como sua localizacao atual e futura, além da data prevista para a atividade, de forma que este servico possa ser planejado, tanto pelo BNDES quanto pela CONTRATADA;').
clause_of('c389_2025_et_0203','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0203','et_ocs_389_2025',paragraphs([203])).
et_provenance_page('c389_2025_et_0203','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',203,'suporte_manutencao_cftv','documented_item','4.3.1.3. A solicitagéo de Remanejamento de Ativos devera discriminar os equipamentos a serem remanejados, bem como sua localizacao atual e futura, além da data prevista para a atividade, de forma que este servico possa ser planejado, tanto pelo BNDES quanto pela CONTRATADA;').
et_source_paragraph('et_ocs_389_2025',204,'4.3.1.4. O remanejamento podera ocorrer de duas formas:').
et_source_item('et_ocs_389_2025',204,'4.3.1.4').
et_source_location('et_ocs_389_2025',204,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0204','Anexo I – item 4.3.1.4','4.3.1.4. O remanejamento podera ocorrer de duas formas:').
clause_of('c389_2025_et_0204','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0204','et_ocs_389_2025',paragraphs([204])).
et_provenance_page('c389_2025_et_0204','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',204,'suporte_manutencao_cftv','documented_item','4.3.1.4. O remanejamento podera ocorrer de duas formas:').
et_source_paragraph('et_ocs_389_2025',205,'4.3.1.4.1.1. Remanejamento Interno, ou seja, a movimentagao dar-se-a dentro de uma das localidades do BNDES, descritas no item 2.1, apenas em areas diferentes da mesma localidade;').
et_source_item('et_ocs_389_2025',205,'4.3.1.4.1.1').
et_source_location('et_ocs_389_2025',205,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0205','Anexo I – item 4.3.1.4.1.1','4.3.1.4.1.1. Remanejamento Interno, ou seja, a movimentagao dar-se-a dentro de uma das localidades do BNDES, descritas no item 2.1, apenas em areas diferentes da mesma localidade;').
clause_of('c389_2025_et_0205','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0205','et_ocs_389_2025',paragraphs([205])).
et_provenance_page('c389_2025_et_0205','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',205,'suporte_manutencao_cftv','documented_item','4.3.1.4.1.1. Remanejamento Interno, ou seja, a movimentagao dar-se-a dentro de uma das localidades do BNDES, descritas no item 2.1, apenas em areas diferentes da mesma localidade;').
et_source_paragraph('et_ocs_389_2025',206,'4.3.1.4.1.2. Remanejamento Externo, ou seja, entre duas localidades distintas, desde que constantes do mesmo item 2.1; 4.3.1.4.1.2.1.Em caso de Remanejamento Externo, caberaé a CONTRATADA as custas de execucao segura do transporte dos ativos a serem remanejados, bem como também cabera a CONTRATADA a tomada das devidas providéncias para embalagem e armazenamento dos ativos, ainda dentro das dependéncias do BNDES, de modo a manté-los protegidos durante o transporte;').
et_source_item('et_ocs_389_2025',206,'4.3.1.4.1.2').
et_source_location('et_ocs_389_2025',206,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0206','Anexo I – item 4.3.1.4.1.2','4.3.1.4.1.2. Remanejamento Externo, ou seja, entre duas localidades distintas, desde que constantes do mesmo item 2.1; 4.3.1.4.1.2.1.Em caso de Remanejamento Externo, caberaé a CONTRATADA as custas de execucao segura do transporte dos ativos a serem remanejados, bem como também cabera a CONTRATADA a tomada das devidas providéncias para embalagem e armazenamento dos ativos, ainda dentro das dependéncias do BNDES, de modo a manté-los protegidos durante o transporte;').
clause_of('c389_2025_et_0206','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0206','et_ocs_389_2025',paragraphs([206])).
et_provenance_page('c389_2025_et_0206','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',206,'suporte_manutencao_cftv','documented_item','4.3.1.4.1.2. Remanejamento Externo, ou seja, entre duas localidades distintas, desde que constantes do mesmo item 2.1; 4.3.1.4.1.2.1.Em caso de Remanejamento Externo, caberaé a CONTRATADA as custas de execucao segura do transporte dos ativos a serem remanejados, bem como também cabera a CONTRATADA a tomada das devidas providéncias para embalagem e armazenamento dos ativos, ainda dentro das dependéncias do BNDES, de modo a manté-los protegidos durante o transporte;').
et_source_paragraph('et_ocs_389_2025',207,'4.3.1.5. Ao BNDES cabera 0 fornecimento da infraestrutura elétrica no local de destino, que seja similar a do local de origem, de forma a viabilizar 0 servigo de remanejamento;').
et_source_item('et_ocs_389_2025',207,'4.3.1.5').
et_source_location('et_ocs_389_2025',207,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0207','Anexo I – item 4.3.1.5','4.3.1.5. Ao BNDES cabera 0 fornecimento da infraestrutura elétrica no local de destino, que seja similar a do local de origem, de forma a viabilizar 0 servigo de remanejamento;').
clause_of('c389_2025_et_0207','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0207','et_ocs_389_2025',paragraphs([207])).
et_provenance_page('c389_2025_et_0207','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',207,'suporte_manutencao_cftv','documented_item','4.3.1.5. Ao BNDES cabera 0 fornecimento da infraestrutura elétrica no local de destino, que seja similar a do local de origem, de forma a viabilizar 0 servigo de remanejamento;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0050','Anexo I – item 4.3.1.5','4.3.1.5. Ao BNDES cabera 0 fornecimento da infraestrutura elétrica no local de destino, que seja similar a do local de origem, de forma a viabilizar 0 servigo de remanejamento;').
clause_of('c389_2025_norm_0050','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0050','et_ocs_389_2025',paragraphs([207])).
et_provenance_page('c389_2025_norm_0050','et_ocs_389_2025',pages([39])).
document_unit_parent('c389_2025_norm_0050','c389_2025_et_0207').
action_type('provide_electrical_infrastructure_at_destination').
action_label('provide_electrical_infrastructure_at_destination','provide electrical infrastructure at destination').
et_legal_relation('c389_2025_norm_0050','duty_to_act','c389_2025_customer','provide_electrical_infrastructure_at_destination','if_relocation_requested','general').
et_action_target('c389_2025_norm_0050','provide_electrical_infrastructure_at_destination','cftv_equipment').
et_clause_scope('c389_2025_norm_0050','general').
instance_of('c389_2025_lm_0050','duty_to_act').
instance_of('c389_2025_lm_0050','sc_burden_or_lack').
legal_moment_source('c389_2025_lm_0050','c389_2025_norm_0050').
legal_moment_bearer('c389_2025_lm_0050','c389_2025_customer').
legal_moment_action('c389_2025_lm_0050','provide_electrical_infrastructure_at_destination').
legal_moment_condition('c389_2025_lm_0050','if_relocation_requested').
legal_moment_part_of_agreement('c389_2025_lm_0050','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',208,'4.3.1.6. Qualquer recurso adicional, decorrente daquele descrito no item 4.3.1.5, para a realizagao do servigo, correra sem 6nus para o BNDES;').
et_source_item('et_ocs_389_2025',208,'4.3.1.6').
et_source_location('et_ocs_389_2025',208,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0208','Anexo I – item 4.3.1.6','4.3.1.6. Qualquer recurso adicional, decorrente daquele descrito no item 4.3.1.5, para a realizagao do servigo, correra sem 6nus para o BNDES;').
clause_of('c389_2025_et_0208','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0208','et_ocs_389_2025',paragraphs([208])).
et_provenance_page('c389_2025_et_0208','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',208,'suporte_manutencao_cftv','documented_item','4.3.1.6. Qualquer recurso adicional, decorrente daquele descrito no item 4.3.1.5, para a realizagao do servigo, correra sem 6nus para o BNDES;').
et_source_paragraph('et_ocs_389_2025',209,'4.3.1.7. Apés a autorizagao, pelo BNDES, de fechamento do respectivo CHAMADO, e recebimento de Termo de Recebimento de Remanejamento, a CONTRATADA podera incluir no préximo faturamento, o valor do remanejamento, conforme precificado na planilha de pregos do item 17.1.').
et_source_item('et_ocs_389_2025',209,'4.3.1.7').
et_source_location('et_ocs_389_2025',209,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0209','Anexo I – item 4.3.1.7','4.3.1.7. Apés a autorizagao, pelo BNDES, de fechamento do respectivo CHAMADO, e recebimento de Termo de Recebimento de Remanejamento, a CONTRATADA podera incluir no préximo faturamento, o valor do remanejamento, conforme precificado na planilha de pregos do item 17.1.').
clause_of('c389_2025_et_0209','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0209','et_ocs_389_2025',paragraphs([209])).
et_provenance_page('c389_2025_et_0209','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',209,'suporte_manutencao_cftv','documented_item','4.3.1.7. Apés a autorizagao, pelo BNDES, de fechamento do respectivo CHAMADO, e recebimento de Termo de Recebimento de Remanejamento, a CONTRATADA podera incluir no préximo faturamento, o valor do remanejamento, conforme precificado na planilha de pregos do item 17.1.').
et_source_paragraph('et_ocs_389_2025',210,'5. TRATATIVAS PARA ABERTURA DE CHAMADO').
et_source_item('et_ocs_389_2025',210,'5').
et_source_location('et_ocs_389_2025',210,pages([39])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0210','Anexo I – item 5','5. TRATATIVAS PARA ABERTURA DE CHAMADO').
clause_of('c389_2025_et_0210','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0210','et_ocs_389_2025',paragraphs([210])).
et_provenance_page('c389_2025_et_0210','et_ocs_389_2025',pages([39])).
et_specification('et_ocs_389_2025',210,'suporte_manutencao_cftv','documented_item','5. TRATATIVAS PARA ABERTURA DE CHAMADO').
et_source_paragraph('et_ocs_389_2025',211,'5.1. Quaisquer dos servigos a que se refere o Objeto desta contratagao, da forma como descrito no item 4, serao univocamente identificados através de abertura de um pedido de servigo, em cuja vigéncia do contrato sera denominado como CHAMADO, onde cada um sera regido pelas seguintes regras: apés, Ostensivo').
et_source_item('et_ocs_389_2025',211,'5.1').
et_source_location('et_ocs_389_2025',211,pages([39,40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0211','Anexo I – item 5.1','5.1. Quaisquer dos servigos a que se refere o Objeto desta contratagao, da forma como descrito no item 4, serao univocamente identificados através de abertura de um pedido de servigo, em cuja vigéncia do contrato sera denominado como CHAMADO, onde cada um sera regido pelas seguintes regras: apés, Ostensivo').
clause_of('c389_2025_et_0211','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0211','et_ocs_389_2025',paragraphs([211])).
et_provenance_page('c389_2025_et_0211','et_ocs_389_2025',pages([39,40])).
et_specification('et_ocs_389_2025',211,'suporte_manutencao_cftv','documented_item','5.1. Quaisquer dos servigos a que se refere o Objeto desta contratagao, da forma como descrito no item 4, serao univocamente identificados através de abertura de um pedido de servigo, em cuja vigéncia do contrato sera denominado como CHAMADO, onde cada um sera regido pelas seguintes regras: apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',212,'5.1.1. Cada CHAMADO que for registrado, tanto pela CONTRATADA, quanto pelo BNDES, devera possuir, no minimo, os seguintes elementos obrigatdrios:').
et_source_item('et_ocs_389_2025',212,'5.1.1').
et_source_location('et_ocs_389_2025',212,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0212','Anexo I – item 5.1.1','5.1.1. Cada CHAMADO que for registrado, tanto pela CONTRATADA, quanto pelo BNDES, devera possuir, no minimo, os seguintes elementos obrigatdrios:').
clause_of('c389_2025_et_0212','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0212','et_ocs_389_2025',paragraphs([212])).
et_provenance_page('c389_2025_et_0212','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',212,'suporte_manutencao_cftv','documented_item','5.1.1. Cada CHAMADO que for registrado, tanto pela CONTRATADA, quanto pelo BNDES, devera possuir, no minimo, os seguintes elementos obrigatdrios:').
et_source_paragraph('et_ocs_389_2025',213,'5.1.1.1. CODIGO DE IDENTIFICAGAO, que devera ser identificador Unico para cada CHAMADO durante, pelo menos, toda a vigéncia do Contrato;').
et_source_item('et_ocs_389_2025',213,'5.1.1.1').
et_source_location('et_ocs_389_2025',213,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0213','Anexo I – item 5.1.1.1','5.1.1.1. CODIGO DE IDENTIFICAGAO, que devera ser identificador Unico para cada CHAMADO durante, pelo menos, toda a vigéncia do Contrato;').
clause_of('c389_2025_et_0213','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0213','et_ocs_389_2025',paragraphs([213])).
et_provenance_page('c389_2025_et_0213','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',213,'suporte_manutencao_cftv','documented_item','5.1.1.1. CODIGO DE IDENTIFICAGAO, que devera ser identificador Unico para cada CHAMADO durante, pelo menos, toda a vigéncia do Contrato;').
et_source_paragraph('et_ocs_389_2025',214,'5.1.1.2. DESCRITIVO, que devera armazenar a descrigao resumida do propdsito da abertura do chamado;').
et_source_item('et_ocs_389_2025',214,'5.1.1.2').
et_source_location('et_ocs_389_2025',214,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0214','Anexo I – item 5.1.1.2','5.1.1.2. DESCRITIVO, que devera armazenar a descrigao resumida do propdsito da abertura do chamado;').
clause_of('c389_2025_et_0214','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0214','et_ocs_389_2025',paragraphs([214])).
et_provenance_page('c389_2025_et_0214','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',214,'suporte_manutencao_cftv','documented_item','5.1.1.2. DESCRITIVO, que devera armazenar a descrigao resumida do propdsito da abertura do chamado;').
et_source_paragraph('et_ocs_389_2025',215,'5.1.1.3. SEVERIDADE, para registro de um dos niveis, definidos no item 5.2, conforme a urgéncia ou impacto do CHAMADO a ser aberto;').
et_source_item('et_ocs_389_2025',215,'5.1.1.3').
et_source_location('et_ocs_389_2025',215,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0215','Anexo I – item 5.1.1.3','5.1.1.3. SEVERIDADE, para registro de um dos niveis, definidos no item 5.2, conforme a urgéncia ou impacto do CHAMADO a ser aberto;').
clause_of('c389_2025_et_0215','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0215','et_ocs_389_2025',paragraphs([215])).
et_provenance_page('c389_2025_et_0215','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',215,'suporte_manutencao_cftv','documented_item','5.1.1.3. SEVERIDADE, para registro de um dos niveis, definidos no item 5.2, conforme a urgéncia ou impacto do CHAMADO a ser aberto;').
et_source_paragraph('et_ocs_389_2025',216,'5.1.1.4. DATA DE ABERTURA, registrada em formato de dia do ano, hora e minuto, em que o chamado foi aberto;').
et_source_item('et_ocs_389_2025',216,'5.1.1.4').
et_source_location('et_ocs_389_2025',216,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0216','Anexo I – item 5.1.1.4','5.1.1.4. DATA DE ABERTURA, registrada em formato de dia do ano, hora e minuto, em que o chamado foi aberto;').
clause_of('c389_2025_et_0216','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0216','et_ocs_389_2025',paragraphs([216])).
et_provenance_page('c389_2025_et_0216','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',216,'suporte_manutencao_cftv','documented_item','5.1.1.4. DATA DE ABERTURA, registrada em formato de dia do ano, hora e minuto, em que o chamado foi aberto;').
et_source_paragraph('et_ocs_389_2025',217,'5.1.1.5. DATA DE ENCERRAMENTO, registrado da mesma forma que a DATA DE ABERTURA;').
et_source_item('et_ocs_389_2025',217,'5.1.1.5').
et_source_location('et_ocs_389_2025',217,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0217','Anexo I – item 5.1.1.5','5.1.1.5. DATA DE ENCERRAMENTO, registrado da mesma forma que a DATA DE ABERTURA;').
clause_of('c389_2025_et_0217','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0217','et_ocs_389_2025',paragraphs([217])).
et_provenance_page('c389_2025_et_0217','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',217,'suporte_manutencao_cftv','documented_item','5.1.1.5. DATA DE ENCERRAMENTO, registrado da mesma forma que a DATA DE ABERTURA;').
et_source_paragraph('et_ocs_389_2025',218,'5.1.2. A CONTRATADA devera dispor de, no minimo, 1 (um) dos seguintes instrumentos para que 0 BNDES possa formalizar 0 registro (e consequente abertura) de un CHAMADO:').
et_source_item('et_ocs_389_2025',218,'5.1.2').
et_source_location('et_ocs_389_2025',218,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0218','Anexo I – item 5.1.2','5.1.2. A CONTRATADA devera dispor de, no minimo, 1 (um) dos seguintes instrumentos para que 0 BNDES possa formalizar 0 registro (e consequente abertura) de un CHAMADO:').
clause_of('c389_2025_et_0218','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0218','et_ocs_389_2025',paragraphs([218])).
et_provenance_page('c389_2025_et_0218','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',218,'suporte_manutencao_cftv','documented_item','5.1.2. A CONTRATADA devera dispor de, no minimo, 1 (um) dos seguintes instrumentos para que 0 BNDES possa formalizar 0 registro (e consequente abertura) de un CHAMADO:').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0051','Anexo I – item 5.1.2','5.1.2. A CONTRATADA devera dispor de, no minimo, 1 (um) dos seguintes instrumentos para que 0 BNDES possa formalizar 0 registro (e consequente abertura) de un CHAMADO:').
clause_of('c389_2025_norm_0051','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0051','et_ocs_389_2025',paragraphs([218])).
et_provenance_page('c389_2025_norm_0051','et_ocs_389_2025',pages([40])).
document_unit_parent('c389_2025_norm_0051','c389_2025_et_0218').
action_type('provide_service_ticket_channel').
action_label('provide_service_ticket_channel','provide service ticket channel').
et_legal_relation('c389_2025_norm_0051','duty_to_act','c389_2025_provider','provide_service_ticket_channel','none','general').
et_action_target('c389_2025_norm_0051','provide_service_ticket_channel','contracted_technical_support').
et_clause_scope('c389_2025_norm_0051','general').
instance_of('c389_2025_lm_0051','duty_to_act').
instance_of('c389_2025_lm_0051','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0051','c389_2025_norm_0051').
legal_moment_bearer('c389_2025_lm_0051','c389_2025_provider').
legal_moment_action('c389_2025_lm_0051','provide_service_ticket_channel').
legal_moment_condition('c389_2025_lm_0051','none').
legal_moment_part_of_agreement('c389_2025_lm_0051','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0051','duty_to_act','c389_2025_provider','provide_service_ticket_channel').
et_source_paragraph('et_ocs_389_2025',219,'5.1.2.1. Através de um numero telefénico, fixo (nado mével), localizado no Brasil;').
et_source_item('et_ocs_389_2025',219,'5.1.2.1').
et_source_location('et_ocs_389_2025',219,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0219','Anexo I – item 5.1.2.1','5.1.2.1. Através de um numero telefénico, fixo (nado mével), localizado no Brasil;').
clause_of('c389_2025_et_0219','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0219','et_ocs_389_2025',paragraphs([219])).
et_provenance_page('c389_2025_et_0219','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',219,'suporte_manutencao_cftv','documented_item','5.1.2.1. Através de um numero telefénico, fixo (nado mével), localizado no Brasil;').
et_source_paragraph('et_ocs_389_2025',220,'5.1.2.2. Através de portal web, na internet, com acesso regulado por autenticacao, a ser fornecida pela CONTRATADA, para que o BNDES possa utilizar. 5.1.2.2.1.O BNDES podera solicitar até 5 (cinco) usuarios de acesso autenticado distintos, para utilizagao do instrumento definido no item 5.1.2.2;').
et_source_item('et_ocs_389_2025',220,'5.1.2.2').
et_source_location('et_ocs_389_2025',220,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0220','Anexo I – item 5.1.2.2','5.1.2.2. Através de portal web, na internet, com acesso regulado por autenticacao, a ser fornecida pela CONTRATADA, para que o BNDES possa utilizar. 5.1.2.2.1.O BNDES podera solicitar até 5 (cinco) usuarios de acesso autenticado distintos, para utilizagao do instrumento definido no item 5.1.2.2;').
clause_of('c389_2025_et_0220','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0220','et_ocs_389_2025',paragraphs([220])).
et_provenance_page('c389_2025_et_0220','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',220,'suporte_manutencao_cftv','documented_item','5.1.2.2. Através de portal web, na internet, com acesso regulado por autenticacao, a ser fornecida pela CONTRATADA, para que o BNDES possa utilizar. 5.1.2.2.1.O BNDES podera solicitar até 5 (cinco) usuarios de acesso autenticado distintos, para utilizagao do instrumento definido no item 5.1.2.2;').
et_source_paragraph('et_ocs_389_2025',221,'5.1.3. No momento da abertura de um CHAMADO, cabera ao BNDES informar a CONTRATADA os elementos DESCRITIVO (descrito no item 5.1.1.2) e SEVERIDADE (descrito no item 5.1.1.3). De modo a evitar divergéncias de horarios, no caso de chamados por telefone, o BNDES podera também informar a DATA DE ABERTURA (descrito no item 5.1.1.4);').
et_source_item('et_ocs_389_2025',221,'5.1.3').
et_source_location('et_ocs_389_2025',221,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0221','Anexo I – item 5.1.3','5.1.3. No momento da abertura de um CHAMADO, cabera ao BNDES informar a CONTRATADA os elementos DESCRITIVO (descrito no item 5.1.1.2) e SEVERIDADE (descrito no item 5.1.1.3). De modo a evitar divergéncias de horarios, no caso de chamados por telefone, o BNDES podera também informar a DATA DE ABERTURA (descrito no item 5.1.1.4);').
clause_of('c389_2025_et_0221','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0221','et_ocs_389_2025',paragraphs([221])).
et_provenance_page('c389_2025_et_0221','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',221,'suporte_manutencao_cftv','documented_item','5.1.3. No momento da abertura de um CHAMADO, cabera ao BNDES informar a CONTRATADA os elementos DESCRITIVO (descrito no item 5.1.1.2) e SEVERIDADE (descrito no item 5.1.1.3). De modo a evitar divergéncias de horarios, no caso de chamados por telefone, o BNDES podera também informar a DATA DE ABERTURA (descrito no item 5.1.1.4);').
et_source_paragraph('et_ocs_389_2025',222,'5.1.4. Ao registrar a abertura de um CHAMADO, a CONTRATADA devera informar ao BNDES, imediatamente, o CODIGO DE IDENTIFICAGAO (descrito no item 5.1.1.1);').
et_source_item('et_ocs_389_2025',222,'5.1.4').
et_source_location('et_ocs_389_2025',222,pages([40])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0222','Anexo I – item 5.1.4','5.1.4. Ao registrar a abertura de um CHAMADO, a CONTRATADA devera informar ao BNDES, imediatamente, o CODIGO DE IDENTIFICAGAO (descrito no item 5.1.1.1);').
clause_of('c389_2025_et_0222','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0222','et_ocs_389_2025',paragraphs([222])).
et_provenance_page('c389_2025_et_0222','et_ocs_389_2025',pages([40])).
et_specification('et_ocs_389_2025',222,'suporte_manutencao_cftv','documented_item','5.1.4. Ao registrar a abertura de um CHAMADO, a CONTRATADA devera informar ao BNDES, imediatamente, o CODIGO DE IDENTIFICAGAO (descrito no item 5.1.1.1);').
et_source_paragraph('et_ocs_389_2025',223,'5.1.5. Em quaisquer das formas descritas no item 5.1.2, cabera unicamente a CONTRATADA 0 controle do funcionamento dos recursos oferecidos, nao podendo ser considerado uma falha no(s) mesmo(s) um impeditivo para que o chamado nao seja aberto, ou seja, em caso de indisponibilidade do(s) recurso(s) disponibilizado(s) no item 5.1.2, sera considerada como sendo de abertura do(s) respectivo(s) chamado(s) a data e a hora em que a falha foi detectada pelo BNDES;').
et_source_item('et_ocs_389_2025',223,'5.1.5').
et_source_location('et_ocs_389_2025',223,pages([40,41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0223','Anexo I – item 5.1.5','5.1.5. Em quaisquer das formas descritas no item 5.1.2, cabera unicamente a CONTRATADA 0 controle do funcionamento dos recursos oferecidos, nao podendo ser considerado uma falha no(s) mesmo(s) um impeditivo para que o chamado nao seja aberto, ou seja, em caso de indisponibilidade do(s) recurso(s) disponibilizado(s) no item 5.1.2, sera considerada como sendo de abertura do(s) respectivo(s) chamado(s) a data e a hora em que a falha foi detectada pelo BNDES;').
clause_of('c389_2025_et_0223','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0223','et_ocs_389_2025',paragraphs([223])).
et_provenance_page('c389_2025_et_0223','et_ocs_389_2025',pages([40,41])).
et_specification('et_ocs_389_2025',223,'suporte_manutencao_cftv','documented_item','5.1.5. Em quaisquer das formas descritas no item 5.1.2, cabera unicamente a CONTRATADA 0 controle do funcionamento dos recursos oferecidos, nao podendo ser considerado uma falha no(s) mesmo(s) um impeditivo para que o chamado nao seja aberto, ou seja, em caso de indisponibilidade do(s) recurso(s) disponibilizado(s) no item 5.1.2, sera considerada como sendo de abertura do(s) respectivo(s) chamado(s) a data e a hora em que a falha foi detectada pelo BNDES;').
et_source_paragraph('et_ocs_389_2025',224,'5.1.6. A CONTRATADA devera disponibilizar uma matriz de escalonamento (“escalation list’) para 0 BNDES, de modo que a CONTRATADA possa ser contactada em caso de incidentes graves ou falha no funcionamento dos canais de atendimento;').
et_source_item('et_ocs_389_2025',224,'5.1.6').
et_source_location('et_ocs_389_2025',224,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0224','Anexo I – item 5.1.6','5.1.6. A CONTRATADA devera disponibilizar uma matriz de escalonamento (“escalation list’) para 0 BNDES, de modo que a CONTRATADA possa ser contactada em caso de incidentes graves ou falha no funcionamento dos canais de atendimento;').
clause_of('c389_2025_et_0224','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0224','et_ocs_389_2025',paragraphs([224])).
et_provenance_page('c389_2025_et_0224','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',224,'suporte_manutencao_cftv','documented_item','5.1.6. A CONTRATADA devera disponibilizar uma matriz de escalonamento (“escalation list’) para 0 BNDES, de modo que a CONTRATADA possa ser contactada em caso de incidentes graves ou falha no funcionamento dos canais de atendimento;').
et_source_paragraph('et_ocs_389_2025',225,'5.2. A titulo de exemplificagao, alguns dos critérios que serao utilizados pelo BNDES para a classificagao da SEVERIDADE dos chamados, no instante de sua abertura, sao apresentados na Tabela, a seguir: SEVERIDADE | DESCRICAO EXEMPLOS 1) Indisponibilidade na visualizagao de todas em CHAMADOS referentes a falhas na solugdo que | cameras, de qualquer localidade; 2) Falha na resultem em indisponibilidade dos servigos no gravagao de todas as cameras, de qualquer ALTA ambiente de produgao, para qualquer localidade. | localidade; 3) Falha que deixe indisponivel a Falhas que afetem simultaneamente 3 (trés) ou | reprodugao de todas as cameras, de qualquer mais cameras também serao consideradas de localidade; 3) Falha simultanea em trés ou mais severidade ALTA. cameras, em virtude de falha de hardware ou software. CHAMADOS referentes a falhas na solugao que | 1) Falha na gravagao de um dos gravadores; 2) . nao resultem em indisponibilidade dos servigos | Falha total em duas das cameras de uma das MEDIA no ambiente de produgao, mas que resultem em | localidades. degradacao dos servigos ou perda do sistema de alta disponibilidade da solugao. CHAMADOS nfo relacionados a 1) Solicitagao de Remanejamento de uma indisponibilidade ou degradagao do desempenho | camera para outro local; 2) Questionamento BAIXA do ambiente de produgao, Remanejamento de sobre a capacidade de um dos componentes da cameras, CHAMADOS relativos a solugao; 3) Solicitagao de troca de uma questionamentos técnicos. determinada configuragao em todas as cameras; Tabela D - Classificagao de Severidade de Chamados').
et_source_item('et_ocs_389_2025',225,'5.2').
et_source_location('et_ocs_389_2025',225,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0225','Anexo I – item 5.2','5.2. A titulo de exemplificagao, alguns dos critérios que serao utilizados pelo BNDES para a classificagao da SEVERIDADE dos chamados, no instante de sua abertura, sao apresentados na Tabela, a seguir: SEVERIDADE | DESCRICAO EXEMPLOS 1) Indisponibilidade na visualizagao de todas em CHAMADOS referentes a falhas na solugdo que | cameras, de qualquer localidade; 2) Falha na resultem em indisponibilidade dos servigos no gravagao de todas as cameras, de qualquer ALTA ambiente de produgao, para qualquer localidade. | localidade; 3) Falha que deixe indisponivel a Falhas que afetem simultaneamente 3 (trés) ou | reprodugao de todas as cameras, de qualquer mais cameras também serao consideradas de localidade; 3) Falha simultanea em trés ou mais severidade ALTA. cameras, em virtude de falha de hardware ou software. CHAMADOS referentes a falhas na solugao que | 1) Falha na gravagao de um dos gravadores; 2) . nao resultem em indisponibilidade dos servigos | Falha total em duas das cameras de uma das MEDIA no ambiente de produgao, mas que resultem em | localidades. degradacao dos servigos ou perda do sistema de alta disponibilidade da solugao. CHAMADOS nfo relacionados a 1) Solicitagao de Remanejamento de uma indisponibilidade ou degradagao do desempenho | camera para outro local; 2) Questionamento BAIXA do ambiente de produgao, Remanejamento de sobre a capacidade de um dos componentes da cameras, CHAMADOS relativos a solugao; 3) Solicitagao de troca de uma questionamentos técnicos. determinada configuragao em todas as cameras; Tabela D - Classificagao de Severidade de Chamados').
clause_of('c389_2025_et_0225','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0225','et_ocs_389_2025',paragraphs([225])).
et_provenance_page('c389_2025_et_0225','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',225,'suporte_manutencao_cftv','documented_item','5.2. A titulo de exemplificagao, alguns dos critérios que serao utilizados pelo BNDES para a classificagao da SEVERIDADE dos chamados, no instante de sua abertura, sao apresentados na Tabela, a seguir: SEVERIDADE | DESCRICAO EXEMPLOS 1) Indisponibilidade na visualizagao de todas em CHAMADOS referentes a falhas na solugdo que | cameras, de qualquer localidade; 2) Falha na resultem em indisponibilidade dos servigos no gravagao de todas as cameras, de qualquer ALTA ambiente de produgao, para qualquer localidade. | localidade; 3) Falha que deixe indisponivel a Falhas que afetem simultaneamente 3 (trés) ou | reprodugao de todas as cameras, de qualquer mais cameras também serao consideradas de localidade; 3) Falha simultanea em trés ou mais severidade ALTA. cameras, em virtude de falha de hardware ou software. CHAMADOS referentes a falhas na solugao que | 1) Falha na gravagao de um dos gravadores; 2) . nao resultem em indisponibilidade dos servigos | Falha total em duas das cameras de uma das MEDIA no ambiente de produgao, mas que resultem em | localidades. degradacao dos servigos ou perda do sistema de alta disponibilidade da solugao. CHAMADOS nfo relacionados a 1) Solicitagao de Remanejamento de uma indisponibilidade ou degradagao do desempenho | camera para outro local; 2) Questionamento BAIXA do ambiente de produgao, Remanejamento de sobre a capacidade de um dos componentes da cameras, CHAMADOS relativos a solugao; 3) Solicitagao de troca de uma questionamentos técnicos. determinada configuragao em todas as cameras; Tabela D - Classificagao de Severidade de Chamados').
et_source_paragraph('et_ocs_389_2025',226,'5.3. ACONTRATADA devera informar sobre a finalizagao de cada atendimento de un CHAMADO, porém, a finalizagao do cada CHAMADO s6 ocorrera com anuéncia formal da equipe técnico do BNDES;').
et_source_item('et_ocs_389_2025',226,'5.3').
et_source_location('et_ocs_389_2025',226,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0226','Anexo I – item 5.3','5.3. ACONTRATADA devera informar sobre a finalizagao de cada atendimento de un CHAMADO, porém, a finalizagao do cada CHAMADO s6 ocorrera com anuéncia formal da equipe técnico do BNDES;').
clause_of('c389_2025_et_0226','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0226','et_ocs_389_2025',paragraphs([226])).
et_provenance_page('c389_2025_et_0226','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',226,'suporte_manutencao_cftv','documented_item','5.3. ACONTRATADA devera informar sobre a finalizagao de cada atendimento de un CHAMADO, porém, a finalizagao do cada CHAMADO s6 ocorrera com anuéncia formal da equipe técnico do BNDES;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0052','Anexo I – item 5.3','5.3. ACONTRATADA devera informar sobre a finalizagao de cada atendimento de un CHAMADO, porém, a finalizagao do cada CHAMADO s6 ocorrera com anuéncia formal da equipe técnico do BNDES;').
clause_of('c389_2025_norm_0052','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0052','et_ocs_389_2025',paragraphs([226])).
et_provenance_page('c389_2025_norm_0052','et_ocs_389_2025',pages([41])).
document_unit_parent('c389_2025_norm_0052','c389_2025_et_0226').
action_type('notify_completion_of_ticket').
action_label('notify_completion_of_ticket','notify completion of ticket').
et_legal_relation('c389_2025_norm_0052','duty_to_act','c389_2025_provider','notify_completion_of_ticket','none','general').
et_action_target('c389_2025_norm_0052','notify_completion_of_ticket','contracted_technical_support').
et_clause_scope('c389_2025_norm_0052','general').
instance_of('c389_2025_lm_0052','duty_to_act').
instance_of('c389_2025_lm_0052','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0052','c389_2025_norm_0052').
legal_moment_bearer('c389_2025_lm_0052','c389_2025_provider').
legal_moment_action('c389_2025_lm_0052','notify_completion_of_ticket').
legal_moment_condition('c389_2025_lm_0052','none').
legal_moment_part_of_agreement('c389_2025_lm_0052','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0052','duty_to_act','c389_2025_provider','notify_completion_of_ticket').
et_source_paragraph('et_ocs_389_2025',227,'5.3.1. Caso o BNDES concorde com a finalizagao do chamado, valera como data e hora de término aquela na qual a Contratada informou que o chamado foi concluido.').
et_source_item('et_ocs_389_2025',227,'5.3.1').
et_source_location('et_ocs_389_2025',227,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0227','Anexo I – item 5.3.1','5.3.1. Caso o BNDES concorde com a finalizagao do chamado, valera como data e hora de término aquela na qual a Contratada informou que o chamado foi concluido.').
clause_of('c389_2025_et_0227','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0227','et_ocs_389_2025',paragraphs([227])).
et_provenance_page('c389_2025_et_0227','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',227,'suporte_manutencao_cftv','documented_item','5.3.1. Caso o BNDES concorde com a finalizagao do chamado, valera como data e hora de término aquela na qual a Contratada informou que o chamado foi concluido.').
et_source_paragraph('et_ocs_389_2025',228,'5.4. Ao pedir a finalizagéo de um chamado, a CONTRATADA devera também incluir laudo técnico contendo, no minimo:').
et_source_item('et_ocs_389_2025',228,'5.4').
et_source_location('et_ocs_389_2025',228,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0228','Anexo I – item 5.4','5.4. Ao pedir a finalizagéo de um chamado, a CONTRATADA devera também incluir laudo técnico contendo, no minimo:').
clause_of('c389_2025_et_0228','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0228','et_ocs_389_2025',paragraphs([228])).
et_provenance_page('c389_2025_et_0228','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',228,'suporte_manutencao_cftv','documented_item','5.4. Ao pedir a finalizagéo de um chamado, a CONTRATADA devera também incluir laudo técnico contendo, no minimo:').
et_source_paragraph('et_ocs_389_2025',229,'5.4.1. Os seguintes elementos contidos nos subitens do item 5.1.1: CODIGO DE IDENTIFICAGAO (item 5.1.1.1), DESCRITIVO (item 5.1.1.2), SEVERIDADE (5.1.1.3) e DATADE ABERTURA (item 5.1.1.4);').
et_source_item('et_ocs_389_2025',229,'5.4.1').
et_source_location('et_ocs_389_2025',229,pages([41])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0229','Anexo I – item 5.4.1','5.4.1. Os seguintes elementos contidos nos subitens do item 5.1.1: CODIGO DE IDENTIFICAGAO (item 5.1.1.1), DESCRITIVO (item 5.1.1.2), SEVERIDADE (5.1.1.3) e DATADE ABERTURA (item 5.1.1.4);').
clause_of('c389_2025_et_0229','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0229','et_ocs_389_2025',paragraphs([229])).
et_provenance_page('c389_2025_et_0229','et_ocs_389_2025',pages([41])).
et_specification('et_ocs_389_2025',229,'suporte_manutencao_cftv','documented_item','5.4.1. Os seguintes elementos contidos nos subitens do item 5.1.1: CODIGO DE IDENTIFICAGAO (item 5.1.1.1), DESCRITIVO (item 5.1.1.2), SEVERIDADE (5.1.1.3) e DATADE ABERTURA (item 5.1.1.4);').
et_source_paragraph('et_ocs_389_2025',230,'5.4.2. Resumo de identificagao do defeito ou problema encontrado, contendo também a identificagado univoca do(s) componente(s) que apresentou(aram) problema(s). Caso seja um chamado de Suporte Técnico, resumo do que foi feito ou resposta a respectiva consulta;').
et_source_item('et_ocs_389_2025',230,'5.4.2').
et_source_location('et_ocs_389_2025',230,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0230','Anexo I – item 5.4.2','5.4.2. Resumo de identificagao do defeito ou problema encontrado, contendo também a identificagado univoca do(s) componente(s) que apresentou(aram) problema(s). Caso seja um chamado de Suporte Técnico, resumo do que foi feito ou resposta a respectiva consulta;').
clause_of('c389_2025_et_0230','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0230','et_ocs_389_2025',paragraphs([230])).
et_provenance_page('c389_2025_et_0230','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',230,'suporte_manutencao_cftv','documented_item','5.4.2. Resumo de identificagao do defeito ou problema encontrado, contendo também a identificagado univoca do(s) componente(s) que apresentou(aram) problema(s). Caso seja um chamado de Suporte Técnico, resumo do que foi feito ou resposta a respectiva consulta;').
et_source_paragraph('et_ocs_389_2025',231,'5.4.3. Em caso de CHAMADO de Manutengao Corretiva, envio de relagado detalhada das evidéncias colhidas, solugdes de contorno e das providéncias adotadas, de modo a gerar base de conhecimento para aplicagao na solugao em caso de repeti¢ao da(s) falha(s) no futuro.').
et_source_item('et_ocs_389_2025',231,'5.4.3').
et_source_location('et_ocs_389_2025',231,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0231','Anexo I – item 5.4.3','5.4.3. Em caso de CHAMADO de Manutengao Corretiva, envio de relagado detalhada das evidéncias colhidas, solugdes de contorno e das providéncias adotadas, de modo a gerar base de conhecimento para aplicagao na solugao em caso de repeti¢ao da(s) falha(s) no futuro.').
clause_of('c389_2025_et_0231','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0231','et_ocs_389_2025',paragraphs([231])).
et_provenance_page('c389_2025_et_0231','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',231,'suporte_manutencao_cftv','documented_item','5.4.3. Em caso de CHAMADO de Manutengao Corretiva, envio de relagado detalhada das evidéncias colhidas, solugdes de contorno e das providéncias adotadas, de modo a gerar base de conhecimento para aplicagao na solugao em caso de repeti¢ao da(s) falha(s) no futuro.').
et_source_paragraph('et_ocs_389_2025',232,'6. ACORDO DE NiVEIS DE SERVICO').
et_source_item('et_ocs_389_2025',232,'6').
et_source_location('et_ocs_389_2025',232,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0232','Anexo I – item 6','6. ACORDO DE NiVEIS DE SERVICO').
clause_of('c389_2025_et_0232','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0232','et_ocs_389_2025',paragraphs([232])).
et_provenance_page('c389_2025_et_0232','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',232,'suporte_manutencao_cftv','documented_item','6. ACORDO DE NiVEIS DE SERVICO').
et_source_paragraph('et_ocs_389_2025',233,'6.1. Na abertura de um CHAMADO, o BNDES ira classifica-lo segundo os critérios previstos do item 5.2, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo obrigatoriamente observar os prazos de atendimento decorrentes da SEVERIDADE previamente determinada;').
et_source_item('et_ocs_389_2025',233,'6.1').
et_source_location('et_ocs_389_2025',233,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0233','Anexo I – item 6.1','6.1. Na abertura de um CHAMADO, o BNDES ira classifica-lo segundo os critérios previstos do item 5.2, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo obrigatoriamente observar os prazos de atendimento decorrentes da SEVERIDADE previamente determinada;').
clause_of('c389_2025_et_0233','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0233','et_ocs_389_2025',paragraphs([233])).
et_provenance_page('c389_2025_et_0233','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',233,'suporte_manutencao_cftv','documented_item','6.1. Na abertura de um CHAMADO, o BNDES ira classifica-lo segundo os critérios previstos do item 5.2, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo obrigatoriamente observar os prazos de atendimento decorrentes da SEVERIDADE previamente determinada;').
et_source_paragraph('et_ocs_389_2025',234,'6.2. Para cada nivel de SEVERIDADE de CHAMADO, descrito no item 5.2, sera definido seu TEMPO MAXIMO DE ATENDIMENTO INICIAL, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE ATENDIMENTO INICIAL ALTA Até 4 (quatro) horas corridas da abertura do chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 5 (cinco) dias corridos da abertura do chamado Tabela E - Prazos Maximos para Atendimento Inicial').
et_source_item('et_ocs_389_2025',234,'6.2').
et_source_location('et_ocs_389_2025',234,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0234','Anexo I – item 6.2','6.2. Para cada nivel de SEVERIDADE de CHAMADO, descrito no item 5.2, sera definido seu TEMPO MAXIMO DE ATENDIMENTO INICIAL, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE ATENDIMENTO INICIAL ALTA Até 4 (quatro) horas corridas da abertura do chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 5 (cinco) dias corridos da abertura do chamado Tabela E - Prazos Maximos para Atendimento Inicial').
clause_of('c389_2025_et_0234','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0234','et_ocs_389_2025',paragraphs([234])).
et_provenance_page('c389_2025_et_0234','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',234,'suporte_manutencao_cftv','documented_item','6.2. Para cada nivel de SEVERIDADE de CHAMADO, descrito no item 5.2, sera definido seu TEMPO MAXIMO DE ATENDIMENTO INICIAL, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE ATENDIMENTO INICIAL ALTA Até 4 (quatro) horas corridas da abertura do chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 5 (cinco) dias corridos da abertura do chamado Tabela E - Prazos Maximos para Atendimento Inicial').
et_source_paragraph('et_ocs_389_2025',235,'6.3. No item 6.2, a coluna "TEMPO MAXIMO DE ATENDIMENTO INICIAL" contera o valor de tempo maximo tolerado para que seja dado o primeiro atendimento, relativo a resolugao do CHAMADO;').
et_source_item('et_ocs_389_2025',235,'6.3').
et_source_location('et_ocs_389_2025',235,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0235','Anexo I – item 6.3','6.3. No item 6.2, a coluna "TEMPO MAXIMO DE ATENDIMENTO INICIAL" contera o valor de tempo maximo tolerado para que seja dado o primeiro atendimento, relativo a resolugao do CHAMADO;').
clause_of('c389_2025_et_0235','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0235','et_ocs_389_2025',paragraphs([235])).
et_provenance_page('c389_2025_et_0235','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',235,'suporte_manutencao_cftv','documented_item','6.3. No item 6.2, a coluna "TEMPO MAXIMO DE ATENDIMENTO INICIAL" contera o valor de tempo maximo tolerado para que seja dado o primeiro atendimento, relativo a resolugao do CHAMADO;').
et_source_paragraph('et_ocs_389_2025',236,'6.4. Para cada nivel de SEVERIDADE do CHAMADO sera definido seu TEMPO MAXIMO DE RESOLUGAO, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE RESOLUCAO ALTA Até 12 (doze) horas corridas da abertura do chamado MEDIA Até 3 (trés) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado Tabela F - Prazos Maximos de Encerramento por Severidade').
et_source_item('et_ocs_389_2025',236,'6.4').
et_source_location('et_ocs_389_2025',236,pages([42])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0236','Anexo I – item 6.4','6.4. Para cada nivel de SEVERIDADE do CHAMADO sera definido seu TEMPO MAXIMO DE RESOLUGAO, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE RESOLUCAO ALTA Até 12 (doze) horas corridas da abertura do chamado MEDIA Até 3 (trés) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado Tabela F - Prazos Maximos de Encerramento por Severidade').
clause_of('c389_2025_et_0236','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0236','et_ocs_389_2025',paragraphs([236])).
et_provenance_page('c389_2025_et_0236','et_ocs_389_2025',pages([42])).
et_specification('et_ocs_389_2025',236,'suporte_manutencao_cftv','documented_item','6.4. Para cada nivel de SEVERIDADE do CHAMADO sera definido seu TEMPO MAXIMO DE RESOLUGAO, apresentado na tabela a seguir: SEVERIDADE TEMPO MAXIMO DE RESOLUCAO ALTA Até 12 (doze) horas corridas da abertura do chamado MEDIA Até 3 (trés) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado Tabela F - Prazos Maximos de Encerramento por Severidade').
et_source_paragraph('et_ocs_389_2025',237,'6.5. No item 6.4 a coluna "TEMPO MAXIMO DE RESOLUGAO" contera o valor de tempo maximo tolerado para resolugao definitiva do evento que originou o CHAMADO; BNDES 3 |').
et_source_item('et_ocs_389_2025',237,'6.5').
et_source_location('et_ocs_389_2025',237,pages([42,43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0237','Anexo I – item 6.5','6.5. No item 6.4 a coluna "TEMPO MAXIMO DE RESOLUGAO" contera o valor de tempo maximo tolerado para resolugao definitiva do evento que originou o CHAMADO; BNDES 3 |').
clause_of('c389_2025_et_0237','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0237','et_ocs_389_2025',paragraphs([237])).
et_provenance_page('c389_2025_et_0237','et_ocs_389_2025',pages([42,43])).
et_specification('et_ocs_389_2025',237,'suporte_manutencao_cftv','documented_item','6.5. No item 6.4 a coluna "TEMPO MAXIMO DE RESOLUGAO" contera o valor de tempo maximo tolerado para resolugao definitiva do evento que originou o CHAMADO; BNDES 3 |').
et_source_paragraph('et_ocs_389_2025',238,'6.6. Ao Gestor de Contrato designado pelo BNDES, bem como a seus prepostos, designados para a Fiscalizagao Técnica, serao permitidas as seguintes modificagdes nos atributos de qualquer CHAMADO:').
et_source_item('et_ocs_389_2025',238,'6.6').
et_source_location('et_ocs_389_2025',238,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0238','Anexo I – item 6.6','6.6. Ao Gestor de Contrato designado pelo BNDES, bem como a seus prepostos, designados para a Fiscalizagao Técnica, serao permitidas as seguintes modificagdes nos atributos de qualquer CHAMADO:').
clause_of('c389_2025_et_0238','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0238','et_ocs_389_2025',paragraphs([238])).
et_provenance_page('c389_2025_et_0238','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',238,'suporte_manutencao_cftv','documented_item','6.6. Ao Gestor de Contrato designado pelo BNDES, bem como a seus prepostos, designados para a Fiscalizagao Técnica, serao permitidas as seguintes modificagdes nos atributos de qualquer CHAMADO:').
et_source_paragraph('et_ocs_389_2025',239,'6.6.1. Suspensao ou Interrupgao da contagem de tempo no decorrer do atendimento do CHAMADO, por prazo determinado ou indeterminado, a critério do BNDES ou por solicitagao da CONTRATADA, desde que apresente justificativa plausivel;').
et_source_item('et_ocs_389_2025',239,'6.6.1').
et_source_location('et_ocs_389_2025',239,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0239','Anexo I – item 6.6.1','6.6.1. Suspensao ou Interrupgao da contagem de tempo no decorrer do atendimento do CHAMADO, por prazo determinado ou indeterminado, a critério do BNDES ou por solicitagao da CONTRATADA, desde que apresente justificativa plausivel;').
clause_of('c389_2025_et_0239','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0239','et_ocs_389_2025',paragraphs([239])).
et_provenance_page('c389_2025_et_0239','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',239,'suporte_manutencao_cftv','documented_item','6.6.1. Suspensao ou Interrupgao da contagem de tempo no decorrer do atendimento do CHAMADO, por prazo determinado ou indeterminado, a critério do BNDES ou por solicitagao da CONTRATADA, desde que apresente justificativa plausivel;').
et_source_paragraph('et_ocs_389_2025',240,'6.6.1.1. A justificativa a ser apresentada pela CONTRATADA para a suspens€o solicitada devera comprovar, de forma inequivoca, que a impossibilidade de realizagao do servigo descrito para o CHAMADO tenha ocorrido por decisdéo do BNDES, ou por evento externo, nao relacionado as atividades da CONTRATADA no decorrer dos atendimentos;').
et_source_item('et_ocs_389_2025',240,'6.6.1.1').
et_source_location('et_ocs_389_2025',240,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0240','Anexo I – item 6.6.1.1','6.6.1.1. A justificativa a ser apresentada pela CONTRATADA para a suspens€o solicitada devera comprovar, de forma inequivoca, que a impossibilidade de realizagao do servigo descrito para o CHAMADO tenha ocorrido por decisdéo do BNDES, ou por evento externo, nao relacionado as atividades da CONTRATADA no decorrer dos atendimentos;').
clause_of('c389_2025_et_0240','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0240','et_ocs_389_2025',paragraphs([240])).
et_provenance_page('c389_2025_et_0240','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',240,'suporte_manutencao_cftv','documented_item','6.6.1.1. A justificativa a ser apresentada pela CONTRATADA para a suspens€o solicitada devera comprovar, de forma inequivoca, que a impossibilidade de realizagao do servigo descrito para o CHAMADO tenha ocorrido por decisdéo do BNDES, ou por evento externo, nao relacionado as atividades da CONTRATADA no decorrer dos atendimentos;').
et_source_paragraph('et_ocs_389_2025',241,'6.6.1.2. Ao fim da Suspensao ou Interrup¢ao, o tempo remanescente para resolugao do CHAMADO sera obrigatoriamente o mesmo de quando do inicio da Suspensao ou Interrupgao;').
et_source_item('et_ocs_389_2025',241,'6.6.1.2').
et_source_location('et_ocs_389_2025',241,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0241','Anexo I – item 6.6.1.2','6.6.1.2. Ao fim da Suspensao ou Interrup¢ao, o tempo remanescente para resolugao do CHAMADO sera obrigatoriamente o mesmo de quando do inicio da Suspensao ou Interrupgao;').
clause_of('c389_2025_et_0241','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0241','et_ocs_389_2025',paragraphs([241])).
et_provenance_page('c389_2025_et_0241','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',241,'suporte_manutencao_cftv','documented_item','6.6.1.2. Ao fim da Suspensao ou Interrup¢ao, o tempo remanescente para resolugao do CHAMADO sera obrigatoriamente o mesmo de quando do inicio da Suspensao ou Interrupgao;').
et_source_paragraph('et_ocs_389_2025',242,'6.6.2. Extensao do tempo de atendimento do CHAMADO, por prazo nao maior do que o tempo maximo de resolugao definido paraa SEVERIDADE atual do CHAMADO, e apos apresentacao de justificativas formais da CONTRATADA e aceite do BNDES;').
et_source_item('et_ocs_389_2025',242,'6.6.2').
et_source_location('et_ocs_389_2025',242,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0242','Anexo I – item 6.6.2','6.6.2. Extensao do tempo de atendimento do CHAMADO, por prazo nao maior do que o tempo maximo de resolugao definido paraa SEVERIDADE atual do CHAMADO, e apos apresentacao de justificativas formais da CONTRATADA e aceite do BNDES;').
clause_of('c389_2025_et_0242','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0242','et_ocs_389_2025',paragraphs([242])).
et_provenance_page('c389_2025_et_0242','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',242,'suporte_manutencao_cftv','documented_item','6.6.2. Extensao do tempo de atendimento do CHAMADO, por prazo nao maior do que o tempo maximo de resolugao definido paraa SEVERIDADE atual do CHAMADO, e apos apresentacao de justificativas formais da CONTRATADA e aceite do BNDES;').
et_source_paragraph('et_ocs_389_2025',243,'6.6.2.1. Caso um CHAMADO tenha seu tempo de atendimento estendido em momento posterior ao TEMPO MAXIMO DE RESOLUGAO definido para o mesmo, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e o momento em que a Extensao de Tempo de Atendimento efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
et_source_item('et_ocs_389_2025',243,'6.6.2.1').
et_source_location('et_ocs_389_2025',243,pages([43])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0243','Anexo I – item 6.6.2.1','6.6.2.1. Caso um CHAMADO tenha seu tempo de atendimento estendido em momento posterior ao TEMPO MAXIMO DE RESOLUGAO definido para o mesmo, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e o momento em que a Extensao de Tempo de Atendimento efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
clause_of('c389_2025_et_0243','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0243','et_ocs_389_2025',paragraphs([243])).
et_provenance_page('c389_2025_et_0243','et_ocs_389_2025',pages([43])).
et_specification('et_ocs_389_2025',243,'suporte_manutencao_cftv','documented_item','6.6.2.1. Caso um CHAMADO tenha seu tempo de atendimento estendido em momento posterior ao TEMPO MAXIMO DE RESOLUGAO definido para o mesmo, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e o momento em que a Extensao de Tempo de Atendimento efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
et_source_paragraph('et_ocs_389_2025',244,'6.6.3. Alteragao de SEVERIDADE do CHAMADO, nos casos em que se entender que as premissas e condigdes que levaram a classificagao de SEVERIDADE mudaram, conforme item 5.2; 6.6.3.1.Em caso de alteragao de SEVERIDADE de um CHAMADO, sera ignorado o tempo remanescente para a resolugao do mesmo, passando a ser considerado como prazo 0 TEMPO MAXIMO DE RESOLUGAO DO CHAMADO definido para a nova SEVERIDADE, conforme definido no item 6.4, contado a partir do momento em que a nova SEVERIDADE foi atribuida; apés, Ostensivo').
et_source_item('et_ocs_389_2025',244,'6.6.3').
et_source_location('et_ocs_389_2025',244,pages([43,44])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0244','Anexo I – item 6.6.3','6.6.3. Alteragao de SEVERIDADE do CHAMADO, nos casos em que se entender que as premissas e condigdes que levaram a classificagao de SEVERIDADE mudaram, conforme item 5.2; 6.6.3.1.Em caso de alteragao de SEVERIDADE de um CHAMADO, sera ignorado o tempo remanescente para a resolugao do mesmo, passando a ser considerado como prazo 0 TEMPO MAXIMO DE RESOLUGAO DO CHAMADO definido para a nova SEVERIDADE, conforme definido no item 6.4, contado a partir do momento em que a nova SEVERIDADE foi atribuida; apés, Ostensivo').
clause_of('c389_2025_et_0244','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0244','et_ocs_389_2025',paragraphs([244])).
et_provenance_page('c389_2025_et_0244','et_ocs_389_2025',pages([43,44])).
et_specification('et_ocs_389_2025',244,'suporte_manutencao_cftv','documented_item','6.6.3. Alteragao de SEVERIDADE do CHAMADO, nos casos em que se entender que as premissas e condigdes que levaram a classificagao de SEVERIDADE mudaram, conforme item 5.2; 6.6.3.1.Em caso de alteragao de SEVERIDADE de um CHAMADO, sera ignorado o tempo remanescente para a resolugao do mesmo, passando a ser considerado como prazo 0 TEMPO MAXIMO DE RESOLUGAO DO CHAMADO definido para a nova SEVERIDADE, conforme definido no item 6.4, contado a partir do momento em que a nova SEVERIDADE foi atribuida; apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',245,'6.6.3.2. Caso um CHAMADO tenha sua SEVERIDADE alterada apds seu TEMPO MAXIMO DE RESOLUGAO ja ter se expirado, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e © momento em que a alteragao de SEVERIDADE efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
et_source_item('et_ocs_389_2025',245,'6.6.3.2').
et_source_location('et_ocs_389_2025',245,pages([44])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0245','Anexo I – item 6.6.3.2','6.6.3.2. Caso um CHAMADO tenha sua SEVERIDADE alterada apds seu TEMPO MAXIMO DE RESOLUGAO ja ter se expirado, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e © momento em que a alteragao de SEVERIDADE efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
clause_of('c389_2025_et_0245','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0245','et_ocs_389_2025',paragraphs([245])).
et_provenance_page('c389_2025_et_0245','et_ocs_389_2025',pages([44])).
et_specification('et_ocs_389_2025',245,'suporte_manutencao_cftv','documented_item','6.6.3.2. Caso um CHAMADO tenha sua SEVERIDADE alterada apds seu TEMPO MAXIMO DE RESOLUGAO ja ter se expirado, o tempo decorrido entre o TEMPO MAXIMO DE RESOLUGAO e © momento em que a alteragao de SEVERIDADE efetivamente tenha ocorrido nao sera abonado, para efeitos de descumprimento de Nivel de Servico, definido no item 6.7.').
et_source_paragraph('et_ocs_389_2025',246,'6.7. Todo CHAMADO em que tenha sido apurado que 0 TEMPO MAXIMO DE RESOLUGAO DE CHAMADO ja esteja ultrapassado, sem que haja qualquer tipo de Suspensao ou Extensao desse prazo, estara automaticamente em estado de descumprimento de Nivel de Servigo;').
et_source_item('et_ocs_389_2025',246,'6.7').
et_source_location('et_ocs_389_2025',246,pages([44])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0246','Anexo I – item 6.7','6.7. Todo CHAMADO em que tenha sido apurado que 0 TEMPO MAXIMO DE RESOLUGAO DE CHAMADO ja esteja ultrapassado, sem que haja qualquer tipo de Suspensao ou Extensao desse prazo, estara automaticamente em estado de descumprimento de Nivel de Servigo;').
clause_of('c389_2025_et_0246','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0246','et_ocs_389_2025',paragraphs([246])).
et_provenance_page('c389_2025_et_0246','et_ocs_389_2025',pages([44])).
et_specification('et_ocs_389_2025',246,'suporte_manutencao_cftv','documented_item','6.7. Todo CHAMADO em que tenha sido apurado que 0 TEMPO MAXIMO DE RESOLUGAO DE CHAMADO ja esteja ultrapassado, sem que haja qualquer tipo de Suspensao ou Extensao desse prazo, estara automaticamente em estado de descumprimento de Nivel de Servigo;').
et_source_paragraph('et_ocs_389_2025',247,'7. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_389_2025',247,'7').
et_source_location('et_ocs_389_2025',247,pages([44])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0247','Anexo I – item 7','7. AJUSTES DE PAGAMENTO').
clause_of('c389_2025_et_0247','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0247','et_ocs_389_2025',paragraphs([247])).
et_provenance_page('c389_2025_et_0247','et_ocs_389_2025',pages([44])).
et_specification('et_ocs_389_2025',247,'suporte_manutencao_cftv','documented_item','7. AJUSTES DE PAGAMENTO').
et_source_paragraph('et_ocs_389_2025',248,'7.1. Na hipdtese do nao atendimento dos Niveis de Servicgo estabelecidos no item 6.2, “TEMPO MAXIMO DE ATENDIMENTO INICIAL”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver SEUSS descumprimento) , ALTA Redugao de 3% (cinco por cento) do pagamento referente ao Valor Mensal do Servigo. MEDIA Redugao de 2% (dois por cento) do pagamento referente ao Valor Mensal do Servigo. BAIXA Redugao de 1% (um por cento) do pagamento referente ao Valor Mensal do Servigo. Tabela G - Ajustes de Pagamento por nao cumprimento do prazo de Atendimento Inicial').
et_source_item('et_ocs_389_2025',248,'7.1').
et_source_location('et_ocs_389_2025',248,pages([44])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0248','Anexo I – item 7.1','7.1. Na hipdtese do nao atendimento dos Niveis de Servicgo estabelecidos no item 6.2, “TEMPO MAXIMO DE ATENDIMENTO INICIAL”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver SEUSS descumprimento) , ALTA Redugao de 3% (cinco por cento) do pagamento referente ao Valor Mensal do Servigo. MEDIA Redugao de 2% (dois por cento) do pagamento referente ao Valor Mensal do Servigo. BAIXA Redugao de 1% (um por cento) do pagamento referente ao Valor Mensal do Servigo. Tabela G - Ajustes de Pagamento por nao cumprimento do prazo de Atendimento Inicial').
clause_of('c389_2025_et_0248','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0248','et_ocs_389_2025',paragraphs([248])).
et_provenance_page('c389_2025_et_0248','et_ocs_389_2025',pages([44])).
et_specification('et_ocs_389_2025',248,'suporte_manutencao_cftv','documented_item','7.1. Na hipdtese do nao atendimento dos Niveis de Servicgo estabelecidos no item 6.2, “TEMPO MAXIMO DE ATENDIMENTO INICIAL”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver SEUSS descumprimento) , ALTA Redugao de 3% (cinco por cento) do pagamento referente ao Valor Mensal do Servigo. MEDIA Redugao de 2% (dois por cento) do pagamento referente ao Valor Mensal do Servigo. BAIXA Redugao de 1% (um por cento) do pagamento referente ao Valor Mensal do Servigo. Tabela G - Ajustes de Pagamento por nao cumprimento do prazo de Atendimento Inicial').
et_source_paragraph('et_ocs_389_2025',249,'7.2. Adicionalmente, na hipdtese do nao atendimento dos Niveis de Servico estabelecidos no item 6.4, “TEMPO MAXIMO DE RESOLUGAO”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: SEVERIDADE Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver descumprimento) ALTA Redugao de 0,5% (um por cento) do pagamento referente ao Valor Mensal do Servigo para cada hora corrida, ou fragdo de hora, do descumprimento do Nivel de Servigo. MEDIA Redugao de 4% (oito por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. BAIXA Redugao de 1% (dois por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. Tabela H - Ajustes de Pagamento por nao cumprimento do Tempo Maximo de Resolugao BNDES ee').
et_source_item('et_ocs_389_2025',249,'7.2').
et_source_location('et_ocs_389_2025',249,pages([44,45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0249','Anexo I – item 7.2','7.2. Adicionalmente, na hipdtese do nao atendimento dos Niveis de Servico estabelecidos no item 6.4, “TEMPO MAXIMO DE RESOLUGAO”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: SEVERIDADE Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver descumprimento) ALTA Redugao de 0,5% (um por cento) do pagamento referente ao Valor Mensal do Servigo para cada hora corrida, ou fragdo de hora, do descumprimento do Nivel de Servigo. MEDIA Redugao de 4% (oito por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. BAIXA Redugao de 1% (dois por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. Tabela H - Ajustes de Pagamento por nao cumprimento do Tempo Maximo de Resolugao BNDES ee').
clause_of('c389_2025_et_0249','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0249','et_ocs_389_2025',paragraphs([249])).
et_provenance_page('c389_2025_et_0249','et_ocs_389_2025',pages([44,45])).
et_specification('et_ocs_389_2025',249,'suporte_manutencao_cftv','documented_item','7.2. Adicionalmente, na hipdtese do nao atendimento dos Niveis de Servico estabelecidos no item 6.4, “TEMPO MAXIMO DE RESOLUGAO”, serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal de pagamento pelos servigos que sao objeto do CONTRATO: SEVERIDADE Valor de Ajuste de Pagamento dos Servicos, para cada CHAMADO (onde houver descumprimento) ALTA Redugao de 0,5% (um por cento) do pagamento referente ao Valor Mensal do Servigo para cada hora corrida, ou fragdo de hora, do descumprimento do Nivel de Servigo. MEDIA Redugao de 4% (oito por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. BAIXA Redugao de 1% (dois por cento) do pagamento referente ao Valor Mensal do Servigo para cada dia corrido, ou fragao de dia, do descumprimento do Nivel de Servigo. Tabela H - Ajustes de Pagamento por nao cumprimento do Tempo Maximo de Resolugao BNDES ee').
et_source_paragraph('et_ocs_389_2025',250,'7.3. O ajuste de pagamento mensal maximo é de 30% (trinta por cento). Caso o somatorio dos percentuais de ajuste, relacionado aos servigos, ultrapasse 0 maximo definido do Valor Mensal de Pagamento referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a multa prevista no item 8.1, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_389_2025',250,'7.3').
et_source_location('et_ocs_389_2025',250,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0250','Anexo I – item 7.3','7.3. O ajuste de pagamento mensal maximo é de 30% (trinta por cento). Caso o somatorio dos percentuais de ajuste, relacionado aos servigos, ultrapasse 0 maximo definido do Valor Mensal de Pagamento referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a multa prevista no item 8.1, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c389_2025_et_0250','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0250','et_ocs_389_2025',paragraphs([250])).
et_provenance_page('c389_2025_et_0250','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',250,'suporte_manutencao_cftv','documented_item','7.3. O ajuste de pagamento mensal maximo é de 30% (trinta por cento). Caso o somatorio dos percentuais de ajuste, relacionado aos servigos, ultrapasse 0 maximo definido do Valor Mensal de Pagamento referente ao més que tenham ocorrido os descumprimentos dos niveis de servigo, a CONTRATADA estara sujeita, além dos ajustes de pagamentos, a multa prevista no item 8.1, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_paragraph('et_ocs_389_2025',251,'7.3.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_389_2025',251,'7.3.1').
et_source_location('et_ocs_389_2025',251,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0251','Anexo I – item 7.3.1','7.3.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c389_2025_et_0251','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0251','et_ocs_389_2025',paragraphs([251])).
et_provenance_page('c389_2025_et_0251','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',251,'suporte_manutencao_cftv','documented_item','7.3.1. Os prejuizos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_paragraph('et_ocs_389_2025',252,'7.3.2. A CONTRATADA tenha, durante 3 (trés) meses, consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado 0 ajuste maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servi¢o prestado.').
et_source_item('et_ocs_389_2025',252,'7.3.2').
et_source_location('et_ocs_389_2025',252,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0252','Anexo I – item 7.3.2','7.3.2. A CONTRATADA tenha, durante 3 (trés) meses, consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado 0 ajuste maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servi¢o prestado.').
clause_of('c389_2025_et_0252','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0252','et_ocs_389_2025',paragraphs([252])).
et_provenance_page('c389_2025_et_0252','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',252,'suporte_manutencao_cftv','documented_item','7.3.2. A CONTRATADA tenha, durante 3 (trés) meses, consecutivos ou nao, dentro de um periodo de avaliagdo de 6 (seis) meses, superado 0 ajuste maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servi¢o prestado.').
et_source_paragraph('et_ocs_389_2025',253,'7.4. Os descontos de ajuste serao efetuados na fatura mensal que corresponde ao més de competéncia quando o nivel de servico foi violado, ou em faturas posteriores, de forma retroativa;').
et_source_item('et_ocs_389_2025',253,'7.4').
et_source_location('et_ocs_389_2025',253,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0253','Anexo I – item 7.4','7.4. Os descontos de ajuste serao efetuados na fatura mensal que corresponde ao més de competéncia quando o nivel de servico foi violado, ou em faturas posteriores, de forma retroativa;').
clause_of('c389_2025_et_0253','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0253','et_ocs_389_2025',paragraphs([253])).
et_provenance_page('c389_2025_et_0253','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',253,'suporte_manutencao_cftv','documented_item','7.4. Os descontos de ajuste serao efetuados na fatura mensal que corresponde ao més de competéncia quando o nivel de servico foi violado, ou em faturas posteriores, de forma retroativa;').
et_source_paragraph('et_ocs_389_2025',254,'7.4.1. Em cada CHAMADO, a partir do momento em que incide o descumprimento dos Niveis de Servico estabelecidos no item 6.2, incidira o desconto relativo, sobre o Valor Mensal de Pagamento;').
et_source_item('et_ocs_389_2025',254,'7.4.1').
et_source_location('et_ocs_389_2025',254,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0254','Anexo I – item 7.4.1','7.4.1. Em cada CHAMADO, a partir do momento em que incide o descumprimento dos Niveis de Servico estabelecidos no item 6.2, incidira o desconto relativo, sobre o Valor Mensal de Pagamento;').
clause_of('c389_2025_et_0254','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0254','et_ocs_389_2025',paragraphs([254])).
et_provenance_page('c389_2025_et_0254','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',254,'suporte_manutencao_cftv','documented_item','7.4.1. Em cada CHAMADO, a partir do momento em que incide o descumprimento dos Niveis de Servico estabelecidos no item 6.2, incidira o desconto relativo, sobre o Valor Mensal de Pagamento;').
et_source_paragraph('et_ocs_389_2025',255,'7.4.2. Em cada CHAMADO, a partir do momento em que se encontra em descumprimento dos Niveis de Servico estabelecidos no item 6.4, incidira 0 desconto relativo, a ser apurado pelo tempo total onde o CHAMADO permaneceu em descumprimento, sobre o Valor Mensal de Pagamento;').
et_source_item('et_ocs_389_2025',255,'7.4.2').
et_source_location('et_ocs_389_2025',255,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0255','Anexo I – item 7.4.2','7.4.2. Em cada CHAMADO, a partir do momento em que se encontra em descumprimento dos Niveis de Servico estabelecidos no item 6.4, incidira 0 desconto relativo, a ser apurado pelo tempo total onde o CHAMADO permaneceu em descumprimento, sobre o Valor Mensal de Pagamento;').
clause_of('c389_2025_et_0255','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0255','et_ocs_389_2025',paragraphs([255])).
et_provenance_page('c389_2025_et_0255','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',255,'suporte_manutencao_cftv','documented_item','7.4.2. Em cada CHAMADO, a partir do momento em que se encontra em descumprimento dos Niveis de Servico estabelecidos no item 6.4, incidira 0 desconto relativo, a ser apurado pelo tempo total onde o CHAMADO permaneceu em descumprimento, sobre o Valor Mensal de Pagamento;').
et_source_paragraph('et_ocs_389_2025',256,'7.5. Ao se realizar a apuragao mensal dos Niveis de Servigo, durante a vigéncia do Contrato, para cada CHAMADO que se encontrou, ou ainda se encontra, em situagao de descumprimento das metas estabelecidas no item 6.4, sera aplicado o desconto relativo ao Ajuste de Pagamento, conforme definido no item 7.4.2, da seguinte forma:').
et_source_item('et_ocs_389_2025',256,'7.5').
et_source_location('et_ocs_389_2025',256,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0256','Anexo I – item 7.5','7.5. Ao se realizar a apuragao mensal dos Niveis de Servigo, durante a vigéncia do Contrato, para cada CHAMADO que se encontrou, ou ainda se encontra, em situagao de descumprimento das metas estabelecidas no item 6.4, sera aplicado o desconto relativo ao Ajuste de Pagamento, conforme definido no item 7.4.2, da seguinte forma:').
clause_of('c389_2025_et_0256','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0256','et_ocs_389_2025',paragraphs([256])).
et_provenance_page('c389_2025_et_0256','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',256,'suporte_manutencao_cftv','documented_item','7.5. Ao se realizar a apuragao mensal dos Niveis de Servigo, durante a vigéncia do Contrato, para cada CHAMADO que se encontrou, ou ainda se encontra, em situagao de descumprimento das metas estabelecidas no item 6.4, sera aplicado o desconto relativo ao Ajuste de Pagamento, conforme definido no item 7.4.2, da seguinte forma:').
et_source_paragraph('et_ocs_389_2025',257,'7.5.1. O momento inicial da contagem de tempo de descumprimento sera:').
et_source_item('et_ocs_389_2025',257,'7.5.1').
et_source_location('et_ocs_389_2025',257,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0257','Anexo I – item 7.5.1','7.5.1. O momento inicial da contagem de tempo de descumprimento sera:').
clause_of('c389_2025_et_0257','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0257','et_ocs_389_2025',paragraphs([257])).
et_provenance_page('c389_2025_et_0257','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',257,'suporte_manutencao_cftv','documented_item','7.5.1. O momento inicial da contagem de tempo de descumprimento sera:').
et_source_paragraph('et_ocs_389_2025',258,'7.5.1.1. Adata e hora em que se expira o prazo definido pelo TEMPO MAXIMO DE RESOLUGAO do CHAMADO, quando ele entrou em descumprimento no més de apuragao, ou; 7.5.1.2.0 primeiro dia do més em apuragao, as 00:00h, para CHAMADOS que entraram em descumprimento no més anterior.').
et_source_item('et_ocs_389_2025',258,'7.5.1.1').
et_source_location('et_ocs_389_2025',258,pages([45])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0258','Anexo I – item 7.5.1.1','7.5.1.1. Adata e hora em que se expira o prazo definido pelo TEMPO MAXIMO DE RESOLUGAO do CHAMADO, quando ele entrou em descumprimento no més de apuragao, ou; 7.5.1.2.0 primeiro dia do més em apuragao, as 00:00h, para CHAMADOS que entraram em descumprimento no més anterior.').
clause_of('c389_2025_et_0258','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0258','et_ocs_389_2025',paragraphs([258])).
et_provenance_page('c389_2025_et_0258','et_ocs_389_2025',pages([45])).
et_specification('et_ocs_389_2025',258,'suporte_manutencao_cftv','documented_item','7.5.1.1. Adata e hora em que se expira o prazo definido pelo TEMPO MAXIMO DE RESOLUGAO do CHAMADO, quando ele entrou em descumprimento no més de apuragao, ou; 7.5.1.2.0 primeiro dia do més em apuragao, as 00:00h, para CHAMADOS que entraram em descumprimento no més anterior.').
et_source_paragraph('et_ocs_389_2025',259,'7.5.2. O momento final da contagem de tempo de descumprimento sera: BNDES 3 |').
et_source_item('et_ocs_389_2025',259,'7.5.2').
et_source_location('et_ocs_389_2025',259,pages([45,46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0259','Anexo I – item 7.5.2','7.5.2. O momento final da contagem de tempo de descumprimento sera: BNDES 3 |').
clause_of('c389_2025_et_0259','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0259','et_ocs_389_2025',paragraphs([259])).
et_provenance_page('c389_2025_et_0259','et_ocs_389_2025',pages([45,46])).
et_specification('et_ocs_389_2025',259,'suporte_manutencao_cftv','documented_item','7.5.2. O momento final da contagem de tempo de descumprimento sera: BNDES 3 |').
et_source_paragraph('et_ocs_389_2025',260,'7.5.2.1. A data e hora de fechamento do CHAMADO, caso ele tenha sido FECHADO no més em apuracao, ou;').
et_source_item('et_ocs_389_2025',260,'7.5.2.1').
et_source_location('et_ocs_389_2025',260,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0260','Anexo I – item 7.5.2.1','7.5.2.1. A data e hora de fechamento do CHAMADO, caso ele tenha sido FECHADO no més em apuracao, ou;').
clause_of('c389_2025_et_0260','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0260','et_ocs_389_2025',paragraphs([260])).
et_provenance_page('c389_2025_et_0260','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',260,'suporte_manutencao_cftv','documented_item','7.5.2.1. A data e hora de fechamento do CHAMADO, caso ele tenha sido FECHADO no més em apuracao, ou;').
et_source_paragraph('et_ocs_389_2025',261,'7.5.2.2. O ultimo dia do més, as 23:59h, caso o CHAMADO ainda esteja ABERTO;').
et_source_item('et_ocs_389_2025',261,'7.5.2.2').
et_source_location('et_ocs_389_2025',261,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0261','Anexo I – item 7.5.2.2','7.5.2.2. O ultimo dia do més, as 23:59h, caso o CHAMADO ainda esteja ABERTO;').
clause_of('c389_2025_et_0261','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0261','et_ocs_389_2025',paragraphs([261])).
et_provenance_page('c389_2025_et_0261','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',261,'suporte_manutencao_cftv','documented_item','7.5.2.2. O ultimo dia do més, as 23:59h, caso o CHAMADO ainda esteja ABERTO;').
et_source_paragraph('et_ocs_389_2025',262,'7.6. Os descontos de Ajuste incidiraéo SOMENTE no Valor de Pagamento Mensal referente as localidades afetadas pelo descumprimento.').
et_source_item('et_ocs_389_2025',262,'7.6').
et_source_location('et_ocs_389_2025',262,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0262','Anexo I – item 7.6','7.6. Os descontos de Ajuste incidiraéo SOMENTE no Valor de Pagamento Mensal referente as localidades afetadas pelo descumprimento.').
clause_of('c389_2025_et_0262','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0262','et_ocs_389_2025',paragraphs([262])).
et_provenance_page('c389_2025_et_0262','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',262,'suporte_manutencao_cftv','documented_item','7.6. Os descontos de Ajuste incidiraéo SOMENTE no Valor de Pagamento Mensal referente as localidades afetadas pelo descumprimento.').
et_source_paragraph('et_ocs_389_2025',263,'8. PENALIDADES 8.1.Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigagdes contratuais ou legais, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_389_2025',263,'8').
et_source_location('et_ocs_389_2025',263,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0263','Anexo I – item 8','8. PENALIDADES 8.1.Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigagdes contratuais ou legais, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades:').
clause_of('c389_2025_et_0263','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0263','et_ocs_389_2025',paragraphs([263])).
et_provenance_page('c389_2025_et_0263','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',263,'suporte_manutencao_cftv','documented_item','8. PENALIDADES 8.1.Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer das demais obrigagdes contratuais ou legais, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_source_paragraph('et_ocs_389_2025',264,'8.1.1. Adverténcia;').
et_source_item('et_ocs_389_2025',264,'8.1.1').
et_source_location('et_ocs_389_2025',264,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0264','Anexo I – item 8.1.1','8.1.1. Adverténcia;').
clause_of('c389_2025_et_0264','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0264','et_ocs_389_2025',paragraphs([264])).
et_provenance_page('c389_2025_et_0264','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',264,'suporte_manutencao_cftv','documented_item','8.1.1. Adverténcia;').
et_source_paragraph('et_ocs_389_2025',265,'8.1.2. Multa de 0,5% (meio por cento) a 4% (quatro por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nivel de servico estabelecidos enseje ajustes de pagamento superiores aos limites previstos para ajustes de pagamento, definidos no item 7.3;').
et_source_item('et_ocs_389_2025',265,'8.1.2').
et_source_location('et_ocs_389_2025',265,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0265','Anexo I – item 8.1.2','8.1.2. Multa de 0,5% (meio por cento) a 4% (quatro por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nivel de servico estabelecidos enseje ajustes de pagamento superiores aos limites previstos para ajustes de pagamento, definidos no item 7.3;').
clause_of('c389_2025_et_0265','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0265','et_ocs_389_2025',paragraphs([265])).
et_provenance_page('c389_2025_et_0265','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',265,'suporte_manutencao_cftv','documented_item','8.1.2. Multa de 0,5% (meio por cento) a 4% (quatro por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nivel de servico estabelecidos enseje ajustes de pagamento superiores aos limites previstos para ajustes de pagamento, definidos no item 7.3;').
et_source_paragraph('et_ocs_389_2025',266,'8.1.3. Multa de 4% (quatro por cento) a 10% (dez por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagées contratuais, nado previstas nos itens acima; e').
et_source_item('et_ocs_389_2025',266,'8.1.3').
et_source_location('et_ocs_389_2025',266,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0266','Anexo I – item 8.1.3','8.1.3. Multa de 4% (quatro por cento) a 10% (dez por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagées contratuais, nado previstas nos itens acima; e').
clause_of('c389_2025_et_0266','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0266','et_ocs_389_2025',paragraphs([266])).
et_provenance_page('c389_2025_et_0266','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',266,'suporte_manutencao_cftv','documented_item','8.1.3. Multa de 4% (quatro por cento) a 10% (dez por cento), sobre o Valor Global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagées contratuais, nado previstas nos itens acima; e').
et_source_paragraph('et_ocs_389_2025',267,'8.1.4. Suspensao temporaria de participagao em licitagdes e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infracao cometida. 8.2.Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA o contraditério e a ampla defesa;').
et_source_item('et_ocs_389_2025',267,'8.1.4').
et_source_location('et_ocs_389_2025',267,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0267','Anexo I – item 8.1.4','8.1.4. Suspensao temporaria de participagao em licitagdes e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infracao cometida. 8.2.Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA o contraditério e a ampla defesa;').
clause_of('c389_2025_et_0267','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0267','et_ocs_389_2025',paragraphs([267])).
et_provenance_page('c389_2025_et_0267','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',267,'suporte_manutencao_cftv','documented_item','8.1.4. Suspensao temporaria de participagao em licitagdes e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infracao cometida. 8.2.Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA o contraditério e a ampla defesa;').
et_source_paragraph('et_ocs_389_2025',268,'8.3. A aplicagado das sangées previstas nao impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_389_2025',268,'8.3').
et_source_location('et_ocs_389_2025',268,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0268','Anexo I – item 8.3','8.3. A aplicagado das sangées previstas nao impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c389_2025_et_0268','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0268','et_ocs_389_2025',paragraphs([268])).
et_provenance_page('c389_2025_et_0268','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',268,'suporte_manutencao_cftv','documented_item','8.3. A aplicagado das sangées previstas nao impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_paragraph('et_ocs_389_2025',269,'9. CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_389_2025',269,'9').
et_source_location('et_ocs_389_2025',269,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0269','Anexo I – item 9','9. CONDICOES DE PAGAMENTO').
clause_of('c389_2025_et_0269','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0269','et_ocs_389_2025',paragraphs([269])).
et_provenance_page('c389_2025_et_0269','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',269,'suporte_manutencao_cftv','documented_item','9. CONDICOES DE PAGAMENTO').
et_source_paragraph('et_ocs_389_2025',270,'9.1. Serao observados os seguintes procedimentos de aceite e pagamento:').
et_source_item('et_ocs_389_2025',270,'9.1').
et_source_location('et_ocs_389_2025',270,pages([46])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0270','Anexo I – item 9.1','9.1. Serao observados os seguintes procedimentos de aceite e pagamento:').
clause_of('c389_2025_et_0270','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0270','et_ocs_389_2025',paragraphs([270])).
et_provenance_page('c389_2025_et_0270','et_ocs_389_2025',pages([46])).
et_specification('et_ocs_389_2025',270,'suporte_manutencao_cftv','documented_item','9.1. Serao observados os seguintes procedimentos de aceite e pagamento:').
et_source_paragraph('et_ocs_389_2025',271,'9.1.1. Termo de Recebimento do Remanejamento, a ser emitido pelo BNDES apoés o término de um CHAMADO de Remanejamento de um ou mais Ativos, descritos no item 2.2, e para pagamento. BNDES 3 |').
et_source_item('et_ocs_389_2025',271,'9.1.1').
et_source_location('et_ocs_389_2025',271,pages([46,47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0271','Anexo I – item 9.1.1','9.1.1. Termo de Recebimento do Remanejamento, a ser emitido pelo BNDES apoés o término de um CHAMADO de Remanejamento de um ou mais Ativos, descritos no item 2.2, e para pagamento. BNDES 3 |').
clause_of('c389_2025_et_0271','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0271','et_ocs_389_2025',paragraphs([271])).
et_provenance_page('c389_2025_et_0271','et_ocs_389_2025',pages([46,47])).
et_specification('et_ocs_389_2025',271,'suporte_manutencao_cftv','documented_item','9.1.1. Termo de Recebimento do Remanejamento, a ser emitido pelo BNDES apoés o término de um CHAMADO de Remanejamento de um ou mais Ativos, descritos no item 2.2, e para pagamento. BNDES 3 |').
et_source_paragraph('et_ocs_389_2025',272,'9.1.1.1. O pagamento referente aos remanejamentos sera realizado apés a emissao de cada Termo de Recebimento do Remanejamento, correspondente ao valor unitario de cada remanejamento para a respectiva localidade (itens da Planilha de Formagao de Pregos: A2A, A2B, A2C, A2D, A2E, B2A, C2A, C2B, D2A, D2B, E2A ou E2B).').
et_source_item('et_ocs_389_2025',272,'9.1.1.1').
et_source_location('et_ocs_389_2025',272,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0272','Anexo I – item 9.1.1.1','9.1.1.1. O pagamento referente aos remanejamentos sera realizado apés a emissao de cada Termo de Recebimento do Remanejamento, correspondente ao valor unitario de cada remanejamento para a respectiva localidade (itens da Planilha de Formagao de Pregos: A2A, A2B, A2C, A2D, A2E, B2A, C2A, C2B, D2A, D2B, E2A ou E2B).').
clause_of('c389_2025_et_0272','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0272','et_ocs_389_2025',paragraphs([272])).
et_provenance_page('c389_2025_et_0272','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',272,'suporte_manutencao_cftv','documented_item','9.1.1.1. O pagamento referente aos remanejamentos sera realizado apés a emissao de cada Termo de Recebimento do Remanejamento, correspondente ao valor unitario de cada remanejamento para a respectiva localidade (itens da Planilha de Formagao de Pregos: A2A, A2B, A2C, A2D, A2E, B2A, C2A, C2B, D2A, D2B, E2A ou E2B).').
et_source_paragraph('et_ocs_389_2025',273,'9.2. Demais condigées de pagamento:').
et_source_item('et_ocs_389_2025',273,'9.2').
et_source_location('et_ocs_389_2025',273,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0273','Anexo I – item 9.2','9.2. Demais condigées de pagamento:').
clause_of('c389_2025_et_0273','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0273','et_ocs_389_2025',paragraphs([273])).
et_provenance_page('c389_2025_et_0273','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',273,'suporte_manutencao_cftv','documented_item','9.2. Demais condigées de pagamento:').
et_source_paragraph('et_ocs_389_2025',274,'9.2.1. Adata base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do Ultimo més de prestagao dos Servigos cobrados proporcionalmente ao tempo de prestagao dos Servicos;').
et_source_item('et_ocs_389_2025',274,'9.2.1').
et_source_location('et_ocs_389_2025',274,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0274','Anexo I – item 9.2.1','9.2.1. Adata base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do Ultimo més de prestagao dos Servigos cobrados proporcionalmente ao tempo de prestagao dos Servicos;').
clause_of('c389_2025_et_0274','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0274','et_ocs_389_2025',paragraphs([274])).
et_provenance_page('c389_2025_et_0274','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',274,'suporte_manutencao_cftv','documented_item','9.2.1. Adata base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do Ultimo més de prestagao dos Servigos cobrados proporcionalmente ao tempo de prestagao dos Servicos;').
et_source_paragraph('et_ocs_389_2025',275,'9.2.2. Para toda efetivagao de pagamento, o BNDES devera receber a nota fiscal e/ou fatura, segundo procedimentos internos do Banco, a serem informados, com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento. Deve ainda indicar o numero do Contrato e do Pedido, a serem informados pelo BNDES;').
et_source_item('et_ocs_389_2025',275,'9.2.2').
et_source_location('et_ocs_389_2025',275,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0275','Anexo I – item 9.2.2','9.2.2. Para toda efetivagao de pagamento, o BNDES devera receber a nota fiscal e/ou fatura, segundo procedimentos internos do Banco, a serem informados, com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento. Deve ainda indicar o numero do Contrato e do Pedido, a serem informados pelo BNDES;').
clause_of('c389_2025_et_0275','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0275','et_ocs_389_2025',paragraphs([275])).
et_provenance_page('c389_2025_et_0275','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',275,'suporte_manutencao_cftv','documented_item','9.2.2. Para toda efetivagao de pagamento, o BNDES devera receber a nota fiscal e/ou fatura, segundo procedimentos internos do Banco, a serem informados, com antecedéncia minima de 10 (dez) dias Uteis contados da data de seu vencimento. Deve ainda indicar o numero do Contrato e do Pedido, a serem informados pelo BNDES;').
et_source_paragraph('et_ocs_389_2025',276,'9.2.3. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com 0(s) valor(es) correto(s), ou comprovar a corregao do(s) valor(es) contestado(s) pelo BNDES;').
et_source_item('et_ocs_389_2025',276,'9.2.3').
et_source_location('et_ocs_389_2025',276,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0276','Anexo I – item 9.2.3','9.2.3. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com 0(s) valor(es) correto(s), ou comprovar a corregao do(s) valor(es) contestado(s) pelo BNDES;').
clause_of('c389_2025_et_0276','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0276','et_ocs_389_2025',paragraphs([276])).
et_provenance_page('c389_2025_et_0276','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',276,'suporte_manutencao_cftv','documented_item','9.2.3. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com 0(s) valor(es) correto(s), ou comprovar a corregao do(s) valor(es) contestado(s) pelo BNDES;').
et_source_paragraph('et_ocs_389_2025',277,'9.2.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada acorregao dos valores, sera facultado 4a CONTRATADA emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_389_2025',277,'9.2.4').
et_source_location('et_ocs_389_2025',277,pages([47])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0277','Anexo I – item 9.2.4','9.2.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada acorregao dos valores, sera facultado 4a CONTRATADA emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c389_2025_et_0277','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0277','et_ocs_389_2025',paragraphs([277])).
et_provenance_page('c389_2025_et_0277','et_ocs_389_2025',pages([47])).
et_specification('et_ocs_389_2025',277,'suporte_manutencao_cftv','documented_item','9.2.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada acorregao dos valores, sera facultado 4a CONTRATADA emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_paragraph('et_ocs_389_2025',278,'10. VISTORIA').
et_source_item('et_ocs_389_2025',278,'10').
et_source_location('et_ocs_389_2025',278,pages([47])).
et_tender_requirement('et_ocs_389_2025',278,'10. VISTORIA').
et_source_paragraph('et_ocs_389_2025',279,'10.1. Cada empresa licitante podera vistoriar, opcionalmente, em quaisquer das Unidades Funcionais, descritas no item 2, nos locais especificos onde o sistema CFTV atualmente instalado encontra algum de seus itens, de modo a melhor compreender a estrutura de solugao implantada; BNDES 3 |').
et_source_item('et_ocs_389_2025',279,'10.1').
et_source_location('et_ocs_389_2025',279,pages([47,48])).
et_tender_requirement('et_ocs_389_2025',279,'10.1. Cada empresa licitante podera vistoriar, opcionalmente, em quaisquer das Unidades Funcionais, descritas no item 2, nos locais especificos onde o sistema CFTV atualmente instalado encontra algum de seus itens, de modo a melhor compreender a estrutura de solugao implantada; BNDES 3 |').
et_source_paragraph('et_ocs_389_2025',280,'10.2. As vistorias serao realizadas entre 10h e 18h, em dias Uteis, de segunda a sexta, devendo ser previamente agendadas através do e-mail licitacoes.infra@bndes.gov.br, com antecedéncia minima de 2 (dois) dia uteis;').
et_source_item('et_ocs_389_2025',280,'10.2').
et_source_location('et_ocs_389_2025',280,pages([48])).
et_tender_requirement('et_ocs_389_2025',280,'10.2. As vistorias serao realizadas entre 10h e 18h, em dias Uteis, de segunda a sexta, devendo ser previamente agendadas através do e-mail licitacoes.infra@bndes.gov.br, com antecedéncia minima de 2 (dois) dia uteis;').
et_source_paragraph('et_ocs_389_2025',281,'10.3. A solicitagao de agendamento devera conter:').
et_source_item('et_ocs_389_2025',281,'10.3').
et_source_location('et_ocs_389_2025',281,pages([48])).
et_tender_requirement('et_ocs_389_2025',281,'10.3. A solicitagao de agendamento devera conter:').
et_source_paragraph('et_ocs_389_2025',282,'10.3.1. Dados de identificagao da empresa licitante, a saber: nome ou razao social, e CNPJ;').
et_source_item('et_ocs_389_2025',282,'10.3.1').
et_source_location('et_ocs_389_2025',282,pages([48])).
et_tender_requirement('et_ocs_389_2025',282,'10.3.1. Dados de identificagao da empresa licitante, a saber: nome ou razao social, e CNPJ;').
et_source_paragraph('et_ocs_389_2025',283,'10.3.2. Dados de identificagao de seu empregado representante, bem como eventuais auxiliares, a saber: nome e CPF;').
et_source_item('et_ocs_389_2025',283,'10.3.2').
et_source_location('et_ocs_389_2025',283,pages([48])).
et_tender_requirement('et_ocs_389_2025',283,'10.3.2. Dados de identificagao de seu empregado representante, bem como eventuais auxiliares, a saber: nome e CPF;').
et_source_paragraph('et_ocs_389_2025',284,'10.4. Sera permitida a realizagao de Vistoria até, no maximo, o dia util anterior 4 data da sessao publica inaugural;').
et_source_item('et_ocs_389_2025',284,'10.4').
et_source_location('et_ocs_389_2025',284,pages([48])).
et_tender_requirement('et_ocs_389_2025',284,'10.4. Sera permitida a realizagao de Vistoria até, no maximo, o dia util anterior 4 data da sessao publica inaugural;').
et_source_paragraph('et_ocs_389_2025',285,'10.5. Na vistoria, o representante devera visitar pessoalmente os ambientes e devem:').
et_source_item('et_ocs_389_2025',285,'10.5').
et_source_location('et_ocs_389_2025',285,pages([48])).
et_tender_requirement('et_ocs_389_2025',285,'10.5. Na vistoria, o representante devera visitar pessoalmente os ambientes e devem:').
et_source_paragraph('et_ocs_389_2025',286,'10.5.1. Observar os tipos, modelos, licengas e numeros de séries de hardwares e softwares que compéem o sistema de CFTV;').
et_source_item('et_ocs_389_2025',286,'10.5.1').
et_source_location('et_ocs_389_2025',286,pages([48])).
et_tender_requirement('et_ocs_389_2025',286,'10.5.1. Observar os tipos, modelos, licengas e numeros de séries de hardwares e softwares que compéem o sistema de CFTV;').
et_source_paragraph('et_ocs_389_2025',287,'10.5.2. Locais de instalagdes de cameras, servidores e demais dispositivos, descritos no item 2.1;').
et_source_item('et_ocs_389_2025',287,'10.5.2').
et_source_location('et_ocs_389_2025',287,pages([48])).
et_tender_requirement('et_ocs_389_2025',287,'10.5.2. Locais de instalagdes de cameras, servidores e demais dispositivos, descritos no item 2.1;').
et_source_paragraph('et_ocs_389_2025',288,'10.5.3. Infraestrutura de instalagao: cabeamento de rede, conectorizagao, montagem em “Data Center” etc.;').
et_source_item('et_ocs_389_2025',288,'10.5.3').
et_source_location('et_ocs_389_2025',288,pages([48])).
et_tender_requirement('et_ocs_389_2025',288,'10.5.3. Infraestrutura de instalagao: cabeamento de rede, conectorizagao, montagem em “Data Center” etc.;').
et_source_paragraph('et_ocs_389_2025',289,'10.5.4. Observar as caracteristicas, configuragdes e funcionamento do sistema CFTV, onde aplicavel;').
et_source_item('et_ocs_389_2025',289,'10.5.4').
et_source_location('et_ocs_389_2025',289,pages([48])).
et_tender_requirement('et_ocs_389_2025',289,'10.5.4. Observar as caracteristicas, configuragdes e funcionamento do sistema CFTV, onde aplicavel;').
et_source_paragraph('et_ocs_389_2025',290,'10.5.5. Observar estado de conservacao dos componentes de hardware do sistema CFTV;').
et_source_item('et_ocs_389_2025',290,'10.5.5').
et_source_location('et_ocs_389_2025',290,pages([48])).
et_tender_requirement('et_ocs_389_2025',290,'10.5.5. Observar estado de conservacao dos componentes de hardware do sistema CFTV;').
et_source_paragraph('et_ocs_389_2025',291,'10.5.6. Efetuar exames e medicdes que julgarem necessarios, onde aplicavel e permitido;').
et_source_item('et_ocs_389_2025',291,'10.5.6').
et_source_location('et_ocs_389_2025',291,pages([48])).
et_tender_requirement('et_ocs_389_2025',291,'10.5.6. Efetuar exames e medicdes que julgarem necessarios, onde aplicavel e permitido;').
et_source_paragraph('et_ocs_389_2025',292,'10.5.7. Sanar todas as eventuais duvidas necessarias a prestacao dos servi¢gos;').
et_source_item('et_ocs_389_2025',292,'10.5.7').
et_source_location('et_ocs_389_2025',292,pages([48])).
et_tender_requirement('et_ocs_389_2025',292,'10.5.7. Sanar todas as eventuais duvidas necessarias a prestacao dos servi¢gos;').
et_source_paragraph('et_ocs_389_2025',293,'10.5.8. Obter demais informagées que a licitante entender necessarias para a elaboragao da proposta de prego;').
et_source_item('et_ocs_389_2025',293,'10.5.8').
et_source_location('et_ocs_389_2025',293,pages([48])).
et_tender_requirement('et_ocs_389_2025',293,'10.5.8. Obter demais informagées que a licitante entender necessarias para a elaboragao da proposta de prego;').
et_source_paragraph('et_ocs_389_2025',294,'10.6. O Licitante declarado como vencedor do certame que eventualmente nao tiver realizado a Vistoria em quaisquer das Unidades Funcionais, mencionadas no item 10.1, nao podera alegar qualquer desconhecimento de caracteristica(s) da solugado que impossibilite(m) a perfeita compreensao do Objeto, bem como a integral execucao contratual nos termos previstos nas Especificagdes Técnicas.').
et_source_item('et_ocs_389_2025',294,'10.6').
et_source_location('et_ocs_389_2025',294,pages([48])).
et_tender_requirement('et_ocs_389_2025',294,'10.6. O Licitante declarado como vencedor do certame que eventualmente nao tiver realizado a Vistoria em quaisquer das Unidades Funcionais, mencionadas no item 10.1, nao podera alegar qualquer desconhecimento de caracteristica(s) da solugado que impossibilite(m) a perfeita compreensao do Objeto, bem como a integral execucao contratual nos termos previstos nas Especificagdes Técnicas.').
et_source_paragraph('et_ocs_389_2025',295,'10.7. Nao sera permitia a subcontratagao de nenhum servico objeto desta contratagao.').
et_source_item('et_ocs_389_2025',295,'10.7').
et_source_location('et_ocs_389_2025',295,pages([48])).
et_tender_requirement('et_ocs_389_2025',295,'10.7. Nao sera permitia a subcontratagao de nenhum servico objeto desta contratagao.').
et_source_paragraph('et_ocs_389_2025',296,'11. PROPOSTA DE PREGOS apés, Ostensivo').
et_source_item('et_ocs_389_2025',296,'11').
et_source_location('et_ocs_389_2025',296,pages([48,49])).
et_tender_requirement('et_ocs_389_2025',296,'11. PROPOSTA DE PREGOS apés, Ostensivo').
et_source_paragraph('et_ocs_389_2025',297,'11.1. O Licitante devera cotar, em valores unitarios, mensais e globais, os valores relativos aos Servicos definidos no Objeto deste certame, acrescidos de eventuais custos mensais e globais, que sejam obrigatorios para o licenciamento de todos os componentes da solucao implantada, e necessarios a operacao plena do conjunto, de acordo com as exigéncias especificadas nestas Especificagées Técnicas e seus anexos.').
et_source_item('et_ocs_389_2025',297,'11.1').
et_source_location('et_ocs_389_2025',297,pages([49])).
et_tender_requirement('et_ocs_389_2025',297,'11.1. O Licitante devera cotar, em valores unitarios, mensais e globais, os valores relativos aos Servicos definidos no Objeto deste certame, acrescidos de eventuais custos mensais e globais, que sejam obrigatorios para o licenciamento de todos os componentes da solucao implantada, e necessarios a operacao plena do conjunto, de acordo com as exigéncias especificadas nestas Especificagées Técnicas e seus anexos.').
et_source_paragraph('et_ocs_389_2025',298,'11.2. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha constante do edital cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), cabendo a equipe do BNDES, responsavel pela analise técnica das propostas, a validacgao dos resultados dos calculos apresentados pela licitante.').
et_source_item('et_ocs_389_2025',298,'11.2').
et_source_location('et_ocs_389_2025',298,pages([49])).
et_tender_requirement('et_ocs_389_2025',298,'11.2. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha constante do edital cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), cabendo a equipe do BNDES, responsavel pela analise técnica das propostas, a validacgao dos resultados dos calculos apresentados pela licitante.').
et_source_paragraph('et_ocs_389_2025',299,'11.3. As descrigdes constantes da Planilha de Formagao de Precos (cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), estao apresentadas sob forma resumida, sendo obrigatoria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos. 11.4.0 Valor Global da Proposta Comercial correspondera ao somatdrio dos valores dos servigos, conforme consta na Planilha de Formagao de Pregos, contida no edital, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes).').
et_source_item('et_ocs_389_2025',299,'11.3').
et_source_location('et_ocs_389_2025',299,pages([49])).
et_tender_requirement('et_ocs_389_2025',299,'11.3. As descrigdes constantes da Planilha de Formagao de Precos (cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes), estao apresentadas sob forma resumida, sendo obrigatoria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos. 11.4.0 Valor Global da Proposta Comercial correspondera ao somatdrio dos valores dos servigos, conforme consta na Planilha de Formagao de Pregos, contida no edital, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes).').
et_source_paragraph('et_ocs_389_2025',300,'11.5. As Licitantes nao poderao alterar a estrutura da Planilha de pregos, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes).').
et_source_item('et_ocs_389_2025',300,'11.5').
et_source_location('et_ocs_389_2025',300,pages([49])).
et_tender_requirement('et_ocs_389_2025',300,'11.5. As Licitantes nao poderao alterar a estrutura da Planilha de pregos, cujo arquivo encontra-se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes).').
et_source_paragraph('et_ocs_389_2025',301,'11.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressGes técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de pregos ou qualquer outra condi¢ao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$).').
et_source_item('et_ocs_389_2025',301,'11.6').
et_source_location('et_ocs_389_2025',301,pages([49])).
et_tender_requirement('et_ocs_389_2025',301,'11.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressGes técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de pregos ou qualquer outra condi¢ao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$).').
et_source_paragraph('et_ocs_389_2025',302,'11.7. A Proposta devera ter prazo de validade n€o inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_389_2025',302,'11.7').
et_source_location('et_ocs_389_2025',302,pages([49])).
et_tender_requirement('et_ocs_389_2025',302,'11.7. A Proposta devera ter prazo de validade n€o inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_paragraph('et_ocs_389_2025',303,'12. DOCUMENTAGAO PARA HABILITAGAO DE LICITANTE:').
et_source_item('et_ocs_389_2025',303,'12').
et_source_location('et_ocs_389_2025',303,pages([49])).
et_tender_requirement('et_ocs_389_2025',303,'12. DOCUMENTAGAO PARA HABILITAGAO DE LICITANTE:').
et_source_paragraph('et_ocs_389_2025',304,'12.1. Considerando a relevancia dos servigos para o BNDES, serao exigidos os indices econdémico- financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral apés, Ostensivo (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, 0 Licitante devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor anual da contratagao.').
et_source_item('et_ocs_389_2025',304,'12.1').
et_source_location('et_ocs_389_2025',304,pages([49,50])).
et_tender_requirement('et_ocs_389_2025',304,'12.1. Considerando a relevancia dos servigos para o BNDES, serao exigidos os indices econdémico- financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral apés, Ostensivo (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, 0 Licitante devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor anual da contratagao.').
et_source_paragraph('et_ocs_389_2025',305,'12.2. Atestado de Capacidade Técnica, emitido por um ou mais clientes do Licitante, contendo as seguintes caracteristicas:').
et_source_item('et_ocs_389_2025',305,'12.2').
et_source_location('et_ocs_389_2025',305,pages([50])).
et_tender_requirement('et_ocs_389_2025',305,'12.2. Atestado de Capacidade Técnica, emitido por um ou mais clientes do Licitante, contendo as seguintes caracteristicas:').
et_source_paragraph('et_ocs_389_2025',306,'12.2.1. Emitido em nome do Licitante, e contendo a Razao Social e o CNPJ do mesmo;').
et_source_item('et_ocs_389_2025',306,'12.2.1').
et_source_location('et_ocs_389_2025',306,pages([50])).
et_tender_requirement('et_ocs_389_2025',306,'12.2.1. Emitido em nome do Licitante, e contendo a Razao Social e o CNPJ do mesmo;').
et_source_paragraph('et_ocs_389_2025',307,'12.2.2. Emitido por pessoa juridica de direito publico ou privado, contendo o CNPW e Razao Social da mesma, e também de seu agente emissor, com nome e CPF;').
et_source_item('et_ocs_389_2025',307,'12.2.2').
et_source_location('et_ocs_389_2025',307,pages([50])).
et_tender_requirement('et_ocs_389_2025',307,'12.2.2. Emitido por pessoa juridica de direito publico ou privado, contendo o CNPW e Razao Social da mesma, e também de seu agente emissor, com nome e CPF;').
et_source_paragraph('et_ocs_389_2025',308,'12.2.3. Apresentar de forma clara os dados de contato com a emissora, de modo a permitir sua validagao;').
et_source_item('et_ocs_389_2025',308,'12.2.3').
et_source_location('et_ocs_389_2025',308,pages([50])).
et_tender_requirement('et_ocs_389_2025',308,'12.2.3. Apresentar de forma clara os dados de contato com a emissora, de modo a permitir sua validagao;').
et_source_paragraph('et_ocs_389_2025',309,'12.2.4. Apresentar indicacao clara e inequivoca de que ja tenha firmado contrato com o Licitante, indicando que exerce, ou ja exerceu, a prestagao de servigos de manutengao em sistema de CFTV (videomonitoramento), atendendo aos seguintes requisitos:').
et_source_item('et_ocs_389_2025',309,'12.2.4').
et_source_location('et_ocs_389_2025',309,pages([50])).
et_tender_requirement('et_ocs_389_2025',309,'12.2.4. Apresentar indicacao clara e inequivoca de que ja tenha firmado contrato com o Licitante, indicando que exerce, ou ja exerceu, a prestagao de servigos de manutengao em sistema de CFTV (videomonitoramento), atendendo aos seguintes requisitos:').
et_source_paragraph('et_ocs_389_2025',310,'12.2.4.1. Manutengao de parque de CFTV com, no minimo, 60 (sessenta) cameras, 0 que corresponde aproximadamente a 50% (cinquenta por cento) do total de cameras cuja manutengao é objeto desta contratagao;').
et_source_item('et_ocs_389_2025',310,'12.2.4.1').
et_source_location('et_ocs_389_2025',310,pages([50])).
et_tender_requirement('et_ocs_389_2025',310,'12.2.4.1. Manutengao de parque de CFTV com, no minimo, 60 (sessenta) cameras, 0 que corresponde aproximadamente a 50% (cinquenta por cento) do total de cameras cuja manutengao é objeto desta contratagao;').
et_source_paragraph('et_ocs_389_2025',311,'12.2.4.2. Exercicio da atividade mencionada no item 12.2.4.1 pelo periodo minimo de 1 (um) ano, de forma continua e sem ressalvas quanto a qualidade do servico prestado.').
et_source_item('et_ocs_389_2025',311,'12.2.4.2').
et_source_location('et_ocs_389_2025',311,pages([50])).
et_tender_requirement('et_ocs_389_2025',311,'12.2.4.2. Exercicio da atividade mencionada no item 12.2.4.1 pelo periodo minimo de 1 (um) ano, de forma continua e sem ressalvas quanto a qualidade do servico prestado.').
et_source_paragraph('et_ocs_389_2025',312,'12.2.5. Nao poderao ser somados atestados para comprovacao dos requisitos exigidos no item 12.2.4;').
et_source_item('et_ocs_389_2025',312,'12.2.5').
et_source_location('et_ocs_389_2025',312,pages([50])).
et_tender_requirement('et_ocs_389_2025',312,'12.2.5. Nao poderao ser somados atestados para comprovacao dos requisitos exigidos no item 12.2.4;').
et_source_paragraph('et_ocs_389_2025',313,'13. DOCUMENTAGAO ACEITAGAO DE PROPOSTA:').
et_source_item('et_ocs_389_2025',313,'13').
et_source_location('et_ocs_389_2025',313,pages([50])).
et_tender_requirement('et_ocs_389_2025',313,'13. DOCUMENTAGAO ACEITAGAO DE PROPOSTA:').
et_source_paragraph('et_ocs_389_2025',314,'13.1. O LICITANTE detentor da melhor Proposta devera apresentar os documentos abaixo descritos, de modo a ter sua Proposta aceita:').
et_source_item('et_ocs_389_2025',314,'13.1').
et_source_location('et_ocs_389_2025',314,pages([50])).
et_tender_requirement('et_ocs_389_2025',314,'13.1. O LICITANTE detentor da melhor Proposta devera apresentar os documentos abaixo descritos, de modo a ter sua Proposta aceita:').
et_source_paragraph('et_ocs_389_2025',315,'13.1.1. Apresentar a Planilha de Pregos, conforme modelo constante nesse Edital, cujo arquivo encontra- se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes);').
et_source_item('et_ocs_389_2025',315,'13.1.1').
et_source_location('et_ocs_389_2025',315,pages([50])).
et_tender_requirement('et_ocs_389_2025',315,'13.1.1. Apresentar a Planilha de Pregos, conforme modelo constante nesse Edital, cujo arquivo encontra- se disponivel no site do BNDES (http://www.bndes.gov.br/licitacoes);').
et_source_paragraph('et_ocs_389_2025',316,'13.1.2. Caso o Licitante detentor da melhor Proposta nao seja o prdprio fabricante principal da solugao atualmente integrante do Objeto destas Especificagdes Técnicas ("HIKVISION CHINA CO"), devera ser apresentada Declaragao do proprio Licitante, informando que é credenciado junto ao fabricante e BNDES 3 | que nao obteve vantagens comerciais junto ao fabricante (registro de oportunidade). O BNDES realizara confirmagao pelo "site" do fabricante, e podera realizar as diligéncias que entender necessarias para a comprovacgao').
et_source_item('et_ocs_389_2025',316,'13.1.2').
et_source_location('et_ocs_389_2025',316,pages([50,51])).
et_tender_requirement('et_ocs_389_2025',316,'13.1.2. Caso o Licitante detentor da melhor Proposta nao seja o prdprio fabricante principal da solugao atualmente integrante do Objeto destas Especificagdes Técnicas ("HIKVISION CHINA CO"), devera ser apresentada Declaragao do proprio Licitante, informando que é credenciado junto ao fabricante e BNDES 3 | que nao obteve vantagens comerciais junto ao fabricante (registro de oportunidade). O BNDES realizara confirmagao pelo "site" do fabricante, e podera realizar as diligéncias que entender necessarias para a comprovacgao').
et_source_paragraph('et_ocs_389_2025',317,'14. VIGENCIA CONTRATUAL').
et_source_item('et_ocs_389_2025',317,'14').
et_source_location('et_ocs_389_2025',317,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0317','Anexo I – item 14','14. VIGENCIA CONTRATUAL').
clause_of('c389_2025_et_0317','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0317','et_ocs_389_2025',paragraphs([317])).
et_provenance_page('c389_2025_et_0317','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',317,'suporte_manutencao_cftv','documented_item','14. VIGENCIA CONTRATUAL').
et_source_paragraph('et_ocs_389_2025',318,'14.1. A vigéncia do Contrato a ser celebrado com a vencedora do certame devera ser de 60 (sessenta) meses, a contar da data de assinatura do Contrato.').
et_source_item('et_ocs_389_2025',318,'14.1').
et_source_location('et_ocs_389_2025',318,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0318','Anexo I – item 14.1','14.1. A vigéncia do Contrato a ser celebrado com a vencedora do certame devera ser de 60 (sessenta) meses, a contar da data de assinatura do Contrato.').
clause_of('c389_2025_et_0318','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0318','et_ocs_389_2025',paragraphs([318])).
et_provenance_page('c389_2025_et_0318','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',318,'suporte_manutencao_cftv','documented_item','14.1. A vigéncia do Contrato a ser celebrado com a vencedora do certame devera ser de 60 (sessenta) meses, a contar da data de assinatura do Contrato.').
et_source_paragraph('et_ocs_389_2025',319,'15. REAJUSTE').
et_source_item('et_ocs_389_2025',319,'15').
et_source_location('et_ocs_389_2025',319,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0319','Anexo I – item 15','15. REAJUSTE').
clause_of('c389_2025_et_0319','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0319','et_ocs_389_2025',paragraphs([319])).
et_provenance_page('c389_2025_et_0319','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',319,'suporte_manutencao_cftv','documented_item','15. REAJUSTE').
et_source_paragraph('et_ocs_389_2025',320,'15.1. O reajuste sera efetivado pela aplicagao do indice de Custo da Tecnologia da Informagao (ICTI), divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui- lo, como forma de compensacao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da respectiva proposta, de acordo com a Lei n° 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_389_2025',320,'15.1').
et_source_location('et_ocs_389_2025',320,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0320','Anexo I – item 15.1','15.1. O reajuste sera efetivado pela aplicagao do indice de Custo da Tecnologia da Informagao (ICTI), divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui- lo, como forma de compensacao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da respectiva proposta, de acordo com a Lei n° 10.192, de 14 de fevereiro de 2001.').
clause_of('c389_2025_et_0320','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0320','et_ocs_389_2025',paragraphs([320])).
et_provenance_page('c389_2025_et_0320','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',320,'suporte_manutencao_cftv','documented_item','15.1. O reajuste sera efetivado pela aplicagao do indice de Custo da Tecnologia da Informagao (ICTI), divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui- lo, como forma de compensacao dos efeitos das variagdes dos custos, decorridos 12 (doze) meses a contar da data da apresentagao da respectiva proposta, de acordo com a Lei n° 10.192, de 14 de fevereiro de 2001.').
et_source_paragraph('et_ocs_389_2025',321,'15.2. Somente serao corrigidas as parcelas referentes aos servicos abertos apds a data-base do reajuste, observando-se que, caso os atendimentos de algum CHAMADO ainda nao tenham sido concluidos, por decorréncia de atraso atribuivel a CONTRATADA, nao sera devida a atualizagao dos pregos.').
et_source_item('et_ocs_389_2025',321,'15.2').
et_source_location('et_ocs_389_2025',321,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0321','Anexo I – item 15.2','15.2. Somente serao corrigidas as parcelas referentes aos servicos abertos apds a data-base do reajuste, observando-se que, caso os atendimentos de algum CHAMADO ainda nao tenham sido concluidos, por decorréncia de atraso atribuivel a CONTRATADA, nao sera devida a atualizagao dos pregos.').
clause_of('c389_2025_et_0321','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0321','et_ocs_389_2025',paragraphs([321])).
et_provenance_page('c389_2025_et_0321','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',321,'suporte_manutencao_cftv','documented_item','15.2. Somente serao corrigidas as parcelas referentes aos servicos abertos apds a data-base do reajuste, observando-se que, caso os atendimentos de algum CHAMADO ainda nao tenham sido concluidos, por decorréncia de atraso atribuivel a CONTRATADA, nao sera devida a atualizagao dos pregos.').
et_source_paragraph('et_ocs_389_2025',322,'15.3. O reajuste observara a legislagao vigente e a disciplina contratual adotada pelos instrumentos padrao da Area de Administragao do BNDES.').
et_source_item('et_ocs_389_2025',322,'15.3').
et_source_location('et_ocs_389_2025',322,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0322','Anexo I – item 15.3','15.3. O reajuste observara a legislagao vigente e a disciplina contratual adotada pelos instrumentos padrao da Area de Administragao do BNDES.').
clause_of('c389_2025_et_0322','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0322','et_ocs_389_2025',paragraphs([322])).
et_provenance_page('c389_2025_et_0322','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',322,'suporte_manutencao_cftv','documented_item','15.3. O reajuste observara a legislagao vigente e a disciplina contratual adotada pelos instrumentos padrao da Area de Administragao do BNDES.').
et_source_paragraph('et_ocs_389_2025',323,'16. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_389_2025',323,'16').
et_source_location('et_ocs_389_2025',323,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0323','Anexo I – item 16','16. OBRIGAGOES ESPECIAIS DA CONTRATADA').
clause_of('c389_2025_et_0323','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0323','et_ocs_389_2025',paragraphs([323])).
et_provenance_page('c389_2025_et_0323','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',323,'suporte_manutencao_cftv','documented_item','16. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_paragraph('et_ocs_389_2025',324,'16.1. Além de outras obrigagdes estabelecidas neste documento, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei n° 13.303/2016, constituem obrigagdes da CONTRATADA:').
et_source_item('et_ocs_389_2025',324,'16.1').
et_source_location('et_ocs_389_2025',324,pages([51])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0324','Anexo I – item 16.1','16.1. Além de outras obrigagdes estabelecidas neste documento, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei n° 13.303/2016, constituem obrigagdes da CONTRATADA:').
clause_of('c389_2025_et_0324','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0324','et_ocs_389_2025',paragraphs([324])).
et_provenance_page('c389_2025_et_0324','et_ocs_389_2025',pages([51])).
et_specification('et_ocs_389_2025',324,'suporte_manutencao_cftv','documented_item','16.1. Além de outras obrigagdes estabelecidas neste documento, na minuta de Contrato aprovada pelo BNDES, nas leis vigentes ou nas que entrarem em vigor, particularmente na Lei n° 13.303/2016, constituem obrigagdes da CONTRATADA:').
et_source_paragraph('et_ocs_389_2025',325,'16.1.1. Manter, durante toda a vigéncia do Contrato, o “escalation list’, para o servigo de suporte, atualizado até o nivel de diregao da empresa; BNDES 3 |').
et_source_item('et_ocs_389_2025',325,'16.1.1').
et_source_location('et_ocs_389_2025',325,pages([51,52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0325','Anexo I – item 16.1.1','16.1.1. Manter, durante toda a vigéncia do Contrato, o “escalation list’, para o servigo de suporte, atualizado até o nivel de diregao da empresa; BNDES 3 |').
clause_of('c389_2025_et_0325','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0325','et_ocs_389_2025',paragraphs([325])).
et_provenance_page('c389_2025_et_0325','et_ocs_389_2025',pages([51,52])).
et_specification('et_ocs_389_2025',325,'suporte_manutencao_cftv','documented_item','16.1.1. Manter, durante toda a vigéncia do Contrato, o “escalation list’, para o servigo de suporte, atualizado até o nivel de diregao da empresa; BNDES 3 |').
et_source_paragraph('et_ocs_389_2025',326,'16.1.2. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto devera comparecer ao BNDES para reuniées presenciais sempre que requerido pelo Gestor do Contrato; 16.1.2.1.O BNDES podera fazer a solicitagao, a que se refere o item 16.1.2, através de CHAMADO com severidade BAIXA, conforme a tabela do item 5.2.').
et_source_item('et_ocs_389_2025',326,'16.1.2').
et_source_location('et_ocs_389_2025',326,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0326','Anexo I – item 16.1.2','16.1.2. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto devera comparecer ao BNDES para reuniées presenciais sempre que requerido pelo Gestor do Contrato; 16.1.2.1.O BNDES podera fazer a solicitagao, a que se refere o item 16.1.2, através de CHAMADO com severidade BAIXA, conforme a tabela do item 5.2.').
clause_of('c389_2025_et_0326','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0326','et_ocs_389_2025',paragraphs([326])).
et_provenance_page('c389_2025_et_0326','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',326,'suporte_manutencao_cftv','documented_item','16.1.2. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto devera comparecer ao BNDES para reuniées presenciais sempre que requerido pelo Gestor do Contrato; 16.1.2.1.O BNDES podera fazer a solicitagao, a que se refere o item 16.1.2, através de CHAMADO com severidade BAIXA, conforme a tabela do item 5.2.').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0053','Anexo I – item 16.1.2','16.1.2. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES. O preposto devera comparecer ao BNDES para reuniées presenciais sempre que requerido pelo Gestor do Contrato; 16.1.2.1.O BNDES podera fazer a solicitagao, a que se refere o item 16.1.2, através de CHAMADO com severidade BAIXA, conforme a tabela do item 5.2.').
clause_of('c389_2025_norm_0053','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0053','et_ocs_389_2025',paragraphs([326])).
et_provenance_page('c389_2025_norm_0053','et_ocs_389_2025',pages([52])).
document_unit_parent('c389_2025_norm_0053','c389_2025_et_0326').
action_type('maintain_representative_information_and_attend_meetings').
action_label('maintain_representative_information_and_attend_meetings','maintain representative information and attend meetings').
et_legal_relation('c389_2025_norm_0053','duty_to_act','c389_2025_provider','maintain_representative_information_and_attend_meetings','none','general').
et_action_target('c389_2025_norm_0053','maintain_representative_information_and_attend_meetings','contract_management').
et_clause_scope('c389_2025_norm_0053','general').
instance_of('c389_2025_lm_0053','duty_to_act').
instance_of('c389_2025_lm_0053','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0053','c389_2025_norm_0053').
legal_moment_bearer('c389_2025_lm_0053','c389_2025_provider').
legal_moment_action('c389_2025_lm_0053','maintain_representative_information_and_attend_meetings').
legal_moment_condition('c389_2025_lm_0053','none').
legal_moment_part_of_agreement('c389_2025_lm_0053','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0053','duty_to_act','c389_2025_provider','maintain_representative_information_and_attend_meetings').
et_source_paragraph('et_ocs_389_2025',327,'16.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucao e resultados obtidos na prestagao de servicos, inclusive apés o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_source_item('et_ocs_389_2025',327,'16.1.3').
et_source_location('et_ocs_389_2025',327,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0327','Anexo I – item 16.1.3','16.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucao e resultados obtidos na prestagao de servicos, inclusive apés o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
clause_of('c389_2025_et_0327','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0327','et_ocs_389_2025',paragraphs([327])).
et_provenance_page('c389_2025_et_0327','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',327,'suporte_manutencao_cftv','documented_item','16.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, bem como a respeito da execucao e resultados obtidos na prestagao de servicos, inclusive apés o término do prazo de vigéncia do CONTRATO, sendo vedada a divulgagao dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_source_paragraph('et_ocs_389_2025',328,'16.1.4. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item anterior;').
et_source_item('et_ocs_389_2025',328,'16.1.4').
et_source_location('et_ocs_389_2025',328,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0328','Anexo I – item 16.1.4','16.1.4. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item anterior;').
clause_of('c389_2025_et_0328','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0328','et_ocs_389_2025',paragraphs([328])).
et_provenance_page('c389_2025_et_0328','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',328,'suporte_manutencao_cftv','documented_item','16.1.4. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item anterior;').
et_source_paragraph('et_ocs_389_2025',329,'16.1.5. Nao efetuar a compilagdo reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por for¢a do servico;').
et_source_item('et_ocs_389_2025',329,'16.1.5').
et_source_location('et_ocs_389_2025',329,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0329','Anexo I – item 16.1.5','16.1.5. Nao efetuar a compilagdo reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por for¢a do servico;').
clause_of('c389_2025_et_0329','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0329','et_ocs_389_2025',paragraphs([329])).
et_provenance_page('c389_2025_et_0329','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',329,'suporte_manutencao_cftv','documented_item','16.1.5. Nao efetuar a compilagdo reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por for¢a do servico;').
et_source_paragraph('et_ocs_389_2025',330,'16.1.6. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
et_source_item('et_ocs_389_2025',330,'16.1.6').
et_source_location('et_ocs_389_2025',330,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0330','Anexo I – item 16.1.6','16.1.6. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
clause_of('c389_2025_et_0330','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0330','et_ocs_389_2025',paragraphs([330])).
et_provenance_page('c389_2025_et_0330','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',330,'suporte_manutencao_cftv','documented_item','16.1.6. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
et_source_paragraph('et_ocs_389_2025',331,'16.1.7. Indicar seus dados de enderego, telefone e enderego de correio eletrénico, mantendo-os atualizados perante o BNDES durante toda a vigéncia do Contrato;').
et_source_item('et_ocs_389_2025',331,'16.1.7').
et_source_location('et_ocs_389_2025',331,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0331','Anexo I – item 16.1.7','16.1.7. Indicar seus dados de enderego, telefone e enderego de correio eletrénico, mantendo-os atualizados perante o BNDES durante toda a vigéncia do Contrato;').
clause_of('c389_2025_et_0331','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0331','et_ocs_389_2025',paragraphs([331])).
et_provenance_page('c389_2025_et_0331','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',331,'suporte_manutencao_cftv','documented_item','16.1.7. Indicar seus dados de enderego, telefone e enderego de correio eletrénico, mantendo-os atualizados perante o BNDES durante toda a vigéncia do Contrato;').
et_source_paragraph('et_ocs_389_2025',332,'16.1.8. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto;').
et_source_item('et_ocs_389_2025',332,'16.1.8').
et_source_location('et_ocs_389_2025',332,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0332','Anexo I – item 16.1.8','16.1.8. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto;').
clause_of('c389_2025_et_0332','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0332','et_ocs_389_2025',paragraphs([332])).
et_provenance_page('c389_2025_et_0332','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',332,'suporte_manutencao_cftv','documented_item','16.1.8. Notificar ao BNDES, por escrito, quaisquer fatos que possam pdr em risco a execucao do presente objeto;').
et_source_paragraph('et_ocs_389_2025',333,'16.1.9. Além das obrigagdes usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informacées atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017;').
et_source_item('et_ocs_389_2025',333,'16.1.9').
et_source_location('et_ocs_389_2025',333,pages([52])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0333','Anexo I – item 16.1.9','16.1.9. Além das obrigagdes usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informacées atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017;').
clause_of('c389_2025_et_0333','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0333','et_ocs_389_2025',paragraphs([333])).
et_provenance_page('c389_2025_et_0333','et_ocs_389_2025',pages([52])).
et_specification('et_ocs_389_2025',333,'suporte_manutencao_cftv','documented_item','16.1.9. Além das obrigagdes usualmente aplicadas a CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informacées atinentes aos servigos prestados, bem como as suas dependéncias, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017;').
et_source_paragraph('et_ocs_389_2025',334,'16.1.10. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade — Modelo B (Profissionais)] assinado pelos profissionais; BNDES ee').
et_source_item('et_ocs_389_2025',334,'16.1.10').
et_source_location('et_ocs_389_2025',334,pages([52,53])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0334','Anexo I – item 16.1.10','16.1.10. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade — Modelo B (Profissionais)] assinado pelos profissionais; BNDES ee').
clause_of('c389_2025_et_0334','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0334','et_ocs_389_2025',paragraphs([334])).
et_provenance_page('c389_2025_et_0334','et_ocs_389_2025',pages([52,53])).
et_specification('et_ocs_389_2025',334,'suporte_manutencao_cftv','documented_item','16.1.10. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade — Modelo B (Profissionais)] assinado pelos profissionais; BNDES ee').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0054','Anexo I – item 16.1.10','16.1.10. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, [Termo de Confidencialidade — Modelo B (Profissionais)] assinado pelos profissionais; BNDES ee').
clause_of('c389_2025_norm_0054','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0054','et_ocs_389_2025',paragraphs([334])).
et_provenance_page('c389_2025_norm_0054','et_ocs_389_2025',pages([52,53])).
document_unit_parent('c389_2025_norm_0054','c389_2025_et_0334').
et_legal_relation('c389_2025_norm_0054','duty_to_act','c389_2025_provider','submit_professionals_signed_confidentiality_terms','none','general').
et_action_target('c389_2025_norm_0054','submit_professionals_signed_confidentiality_terms','professional_confidentiality_terms').
et_clause_scope('c389_2025_norm_0054','general').
instance_of('c389_2025_lm_0054','duty_to_act').
instance_of('c389_2025_lm_0054','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0054','c389_2025_norm_0054').
legal_moment_bearer('c389_2025_lm_0054','c389_2025_provider').
legal_moment_action('c389_2025_lm_0054','submit_professionals_signed_confidentiality_terms').
legal_moment_condition('c389_2025_lm_0054','none').
legal_moment_part_of_agreement('c389_2025_lm_0054','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0054','duty_to_act','c389_2025_provider','submit_professionals_signed_confidentiality_terms').
et_source_paragraph('et_ocs_389_2025',335,'16.1.11. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA, conforme a tabela do item 5.2);').
et_source_item('et_ocs_389_2025',335,'16.1.11').
et_source_location('et_ocs_389_2025',335,pages([53])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0335','Anexo I – item 16.1.11','16.1.11. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA, conforme a tabela do item 5.2);').
clause_of('c389_2025_et_0335','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0335','et_ocs_389_2025',paragraphs([335])).
et_provenance_page('c389_2025_et_0335','et_ocs_389_2025',pages([53])).
et_specification('et_ocs_389_2025',335,'suporte_manutencao_cftv','documented_item','16.1.11. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA, conforme a tabela do item 5.2);').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0055','Anexo I – item 16.1.11','16.1.11. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES (CHAMADO com severidade BAIXA, conforme a tabela do item 5.2);').
clause_of('c389_2025_norm_0055','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0055','et_ocs_389_2025',paragraphs([335])).
et_provenance_page('c389_2025_norm_0055','et_ocs_389_2025',pages([53])).
document_unit_parent('c389_2025_norm_0055','c389_2025_et_0335').
action_type('provide_requested_clarifications').
action_label('provide_requested_clarifications','provide requested clarifications').
et_legal_relation('c389_2025_norm_0055','duty_to_act','c389_2025_provider','provide_requested_clarifications','if_customer_requests','general').
et_action_target('c389_2025_norm_0055','provide_requested_clarifications','contracted_scope').
et_clause_scope('c389_2025_norm_0055','general').
instance_of('c389_2025_lm_0055','duty_to_act').
instance_of('c389_2025_lm_0055','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0055','c389_2025_norm_0055').
legal_moment_bearer('c389_2025_lm_0055','c389_2025_provider').
legal_moment_action('c389_2025_lm_0055','provide_requested_clarifications').
legal_moment_condition('c389_2025_lm_0055','if_customer_requests').
legal_moment_part_of_agreement('c389_2025_lm_0055','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',336,'16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado;').
et_source_item('et_ocs_389_2025',336,'16.1.12').
et_source_location('et_ocs_389_2025',336,pages([53])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0336','Anexo I – item 16.1.12','16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado;').
clause_of('c389_2025_et_0336','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0336','et_ocs_389_2025',paragraphs([336])).
et_provenance_page('c389_2025_et_0336','et_ocs_389_2025',pages([53])).
et_specification('et_ocs_389_2025',336,'suporte_manutencao_cftv','documented_item','16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0056','Anexo I – item 16.1.12','16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado;').
clause_of('c389_2025_norm_0056','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0056','et_ocs_389_2025',paragraphs([336])).
et_provenance_page('c389_2025_norm_0056','et_ocs_389_2025',pages([53])).
document_unit_parent('c389_2025_norm_0056','c389_2025_et_0336').
action_type('accept_customer_inspection').
action_label('accept_customer_inspection','accept customer inspection').
et_legal_relation('c389_2025_norm_0056','duty_to_act','c389_2025_provider','accept_customer_inspection','none','general').
et_action_target('c389_2025_norm_0056','accept_customer_inspection','contract_execution').
et_clause_scope('c389_2025_norm_0056','general').
instance_of('c389_2025_lm_0056','duty_to_act').
instance_of('c389_2025_lm_0056','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0056','c389_2025_norm_0056').
legal_moment_bearer('c389_2025_lm_0056','c389_2025_provider').
legal_moment_action('c389_2025_lm_0056','accept_customer_inspection').
legal_moment_condition('c389_2025_lm_0056','none').
legal_moment_part_of_agreement('c389_2025_lm_0056','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0056','duty_to_act','c389_2025_provider','accept_customer_inspection').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0057','Anexo I – item 16.1.12','16.1.12. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado;').
clause_of('c389_2025_norm_0057','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0057','et_ocs_389_2025',paragraphs([336])).
et_provenance_page('c389_2025_norm_0057','et_ocs_389_2025',pages([53])).
document_unit_parent('c389_2025_norm_0057','c389_2025_et_0336').
et_legal_relation('c389_2025_norm_0057','right_to_action','c389_2025_customer','audit_contract_execution','none','general').
et_action_target('c389_2025_norm_0057','audit_contract_execution','contract_execution').
et_clause_scope('c389_2025_norm_0057','general').
instance_of('c389_2025_lm_0057','right_to_action').
instance_of('c389_2025_lm_0057','sc_entitlement').
legal_moment_source('c389_2025_lm_0057','c389_2025_norm_0057').
legal_moment_bearer('c389_2025_lm_0057','c389_2025_customer').
legal_moment_action('c389_2025_lm_0057','audit_contract_execution').
legal_moment_condition('c389_2025_lm_0057','none').
legal_moment_part_of_agreement('c389_2025_lm_0057','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0057','right_to_action','c389_2025_customer','audit_contract_execution').
et_source_paragraph('et_ocs_389_2025',337,'16.1.13. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagao ou 0 acompanhamento do BNDES nfo excluira ou reduzira essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_389_2025',337,'16.1.13').
et_source_location('et_ocs_389_2025',337,pages([53])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0337','Anexo I – item 16.1.13','16.1.13. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagao ou 0 acompanhamento do BNDES nfo excluira ou reduzira essa responsabilidade da CONTRATADA;').
clause_of('c389_2025_et_0337','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0337','et_ocs_389_2025',paragraphs([337])).
et_provenance_page('c389_2025_et_0337','et_ocs_389_2025',pages([53])).
et_specification('et_ocs_389_2025',337,'suporte_manutencao_cftv','documented_item','16.1.13. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagao ou 0 acompanhamento do BNDES nfo excluira ou reduzira essa responsabilidade da CONTRATADA;').
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0058','Anexo I – item 16.1.13','16.1.13. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagao ou 0 acompanhamento do BNDES nfo excluira ou reduzira essa responsabilidade da CONTRATADA;').
clause_of('c389_2025_norm_0058','contrato_ocs_389_2025').
et_provenance('c389_2025_norm_0058','et_ocs_389_2025',paragraphs([337])).
et_provenance_page('c389_2025_norm_0058','et_ocs_389_2025',pages([53])).
document_unit_parent('c389_2025_norm_0058','c389_2025_et_0337').
action_type('repair_proven_damage_caused_by_fault_or_intent').
action_label('repair_proven_damage_caused_by_fault_or_intent','repair proven damage caused by fault or intent').
et_legal_relation('c389_2025_norm_0058','duty_to_act','c389_2025_provider','repair_proven_damage_caused_by_fault_or_intent','if_damage_caused','general').
et_action_target('c389_2025_norm_0058','repair_proven_damage_caused_by_fault_or_intent','customer_or_third_party_assets').
et_clause_scope('c389_2025_norm_0058','general').
instance_of('c389_2025_lm_0058','duty_to_act').
instance_of('c389_2025_lm_0058','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0058','c389_2025_norm_0058').
legal_moment_bearer('c389_2025_lm_0058','c389_2025_provider').
legal_moment_action('c389_2025_lm_0058','repair_proven_damage_caused_by_fault_or_intent').
legal_moment_condition('c389_2025_lm_0058','if_damage_caused').
legal_moment_part_of_agreement('c389_2025_lm_0058','contrato_ocs_389_2025').
et_source_paragraph('et_ocs_389_2025',338,'16.1.14. Recrutar e empregar pessoal devidamente habilitado na execugao dos _ servicos, responsabilizando-se, integralmente, pelo cumprimento das leis e normas especificas, em especial as normas de regulamentagao do Ministério do Trabalho e Emprego (MTE), vigentes sobre satide, higiene, seguranca do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possiveis subcontratados) trabalhem com equipamento de protegao individual (EPI), tais como: capacetes, botas, luvas, capas, dculos, cintos e equipamentos adequados para cada tipo de servigo. O BNDES podera paralisar os servigos enquanto tais empregados nao estiverem protegidos. O énus da paralisacao correra por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providéncias e obrigagdes estabelecidas na legislagao especifica de acidentes de trabalho, quando, em ocorréncia da espécie, forem vitimas os seus empregados no desempenho dos servicgos ou em conexao com eles, ainda que acontecidos nas dependéncias do BNDES. Todo acidente que eventualmente ocorrer devera ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuara sendo Unica e exclusivamente da CONTRATADA.').
et_source_item('et_ocs_389_2025',338,'16.1.14').
et_source_location('et_ocs_389_2025',338,pages([53])).
contract_clause('contrato_ocs_389_2025','c389_2025_et_0338','Anexo I – item 16.1.14','16.1.14. Recrutar e empregar pessoal devidamente habilitado na execugao dos _ servicos, responsabilizando-se, integralmente, pelo cumprimento das leis e normas especificas, em especial as normas de regulamentagao do Ministério do Trabalho e Emprego (MTE), vigentes sobre satide, higiene, seguranca do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possiveis subcontratados) trabalhem com equipamento de protegao individual (EPI), tais como: capacetes, botas, luvas, capas, dculos, cintos e equipamentos adequados para cada tipo de servigo. O BNDES podera paralisar os servigos enquanto tais empregados nao estiverem protegidos. O énus da paralisacao correra por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providéncias e obrigagdes estabelecidas na legislagao especifica de acidentes de trabalho, quando, em ocorréncia da espécie, forem vitimas os seus empregados no desempenho dos servicgos ou em conexao com eles, ainda que acontecidos nas dependéncias do BNDES. Todo acidente que eventualmente ocorrer devera ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuara sendo Unica e exclusivamente da CONTRATADA.').
clause_of('c389_2025_et_0338','contrato_ocs_389_2025').
et_provenance('c389_2025_et_0338','et_ocs_389_2025',paragraphs([338])).
et_provenance_page('c389_2025_et_0338','et_ocs_389_2025',pages([53])).
et_specification('et_ocs_389_2025',338,'suporte_manutencao_cftv','documented_item','16.1.14. Recrutar e empregar pessoal devidamente habilitado na execugao dos _ servicos, responsabilizando-se, integralmente, pelo cumprimento das leis e normas especificas, em especial as normas de regulamentagao do Ministério do Trabalho e Emprego (MTE), vigentes sobre satide, higiene, seguranca do trabalho e medicina do trabalho, diligenciando ainda para que seus empregados (e possiveis subcontratados) trabalhem com equipamento de protegao individual (EPI), tais como: capacetes, botas, luvas, capas, dculos, cintos e equipamentos adequados para cada tipo de servigo. O BNDES podera paralisar os servigos enquanto tais empregados nao estiverem protegidos. O énus da paralisacao correra por conta da CONTRATADA, mantendo-se inalterados os prazos contratuais; e assumir a responsabilidade por todas as providéncias e obrigagdes estabelecidas na legislagao especifica de acidentes de trabalho, quando, em ocorréncia da espécie, forem vitimas os seus empregados no desempenho dos servicgos ou em conexao com eles, ainda que acontecidos nas dependéncias do BNDES. Todo acidente que eventualmente ocorrer devera ser informado imediatamente ao BNDES, sem que isso implique em repasse da responsabilidade, a qual continuara sendo Unica e exclusivamente da CONTRATADA.').
et_source_paragraph('et_ocs_389_2025',339,'17. VALOR ESTIMADO DA LICITAGAO').
et_source_item('et_ocs_389_2025',339,'17').
et_source_location('et_ocs_389_2025',339,pages([53])).
et_tender_requirement('et_ocs_389_2025',339,'17. VALOR ESTIMADO DA LICITAGAO').
et_source_paragraph('et_ocs_389_2025',340,'17.1. Apés pesquisa de mercado, foram apurados Valores Unitarios e Global estimados, e descritos na Planilha de Formagao de Precos, disponivel no site do BNDES. O valor global maximo estimado foi de R$1.822.545,20 (um milhao, oitocentos e vinte de dois mil, quinhentos e quarenta e cinco reais e vinte centavos).').
et_source_item('et_ocs_389_2025',340,'17.1').
et_source_location('et_ocs_389_2025',340,pages([53])).
et_tender_requirement('et_ocs_389_2025',340,'17.1. Apés pesquisa de mercado, foram apurados Valores Unitarios e Global estimados, e descritos na Planilha de Formagao de Precos, disponivel no site do BNDES. O valor global maximo estimado foi de R$1.822.545,20 (um milhao, oitocentos e vinte de dois mil, quinhentos e quarenta e cinco reais e vinte centavos).').
et_source_paragraph('et_ocs_389_2025',341,'17.2. Serao desclassificadas as propostas com valores totais de suporte e remanejamento (itens ATG, BTG, CTG, DTG e ETG) e valor global (VGP)'' superiores aos estimados na tabela abaixo, as que contenham valores manifestamente inexequiveis, assim entendidas como aquelas que apresentem pregos global ou unitario simbdlicos, irrisérios ou de valor zero, incompativeis com os precgos dos insumos de mercado, acrescidos dos respectivos encargos. Valor global estimado R$1.822.545,20 17.3 Sera adotado o modo de disputa aberto e fechado.').
et_source_item('et_ocs_389_2025',341,'17.2').
et_source_location('et_ocs_389_2025',341,pages([54])).
et_tender_requirement('et_ocs_389_2025',341,'17.2. Serao desclassificadas as propostas com valores totais de suporte e remanejamento (itens ATG, BTG, CTG, DTG e ETG) e valor global (VGP)'' superiores aos estimados na tabela abaixo, as que contenham valores manifestamente inexequiveis, assim entendidas como aquelas que apresentem pregos global ou unitario simbdlicos, irrisérios ou de valor zero, incompativeis com os precgos dos insumos de mercado, acrescidos dos respectivos encargos. Valor global estimado R$1.822.545,20 17.3 Sera adotado o modo de disputa aberto e fechado.').
et_source_paragraph('et_ocs_389_2025',342,'18. PLANILHAS DE PREGOS O arquivo encontra-se disponivel no site do BNDES (www.bndes.gov.br/licitacoes). Especificacées Técnicas - Anexo |.A ‘A discriminagao desses itens esta na planilha de precos que esta disponivel no site do BNDES , bem como podera ser disponibilizada para os licitantes que assim solicitarem através do e-mail licitacoes@bndes.gov.br').
et_source_item('et_ocs_389_2025',342,'18').
et_source_location('et_ocs_389_2025',342,pages([54])).
et_tender_requirement('et_ocs_389_2025',342,'18. PLANILHAS DE PREGOS O arquivo encontra-se disponivel no site do BNDES (www.bndes.gov.br/licitacoes). Especificacées Técnicas - Anexo |.A ‘A discriminagao desses itens esta na planilha de precos que esta disponivel no site do BNDES , bem como podera ser disponibilizada para os licitantes que assim solicitarem através do e-mail licitacoes@bndes.gov.br').
contract_annex('contrato_ocs_389_2025',1,'Termo de Referência / Especificações Técnicas',pages(23,54),'onboarded').
contract_annex('contrato_ocs_389_2025',2,'Proposta',pages(55,64),'supplementary_onboarding').
onboarding_scope('doc_ocs_389_2025',pages(55,64),'commercial_proposal').
annex_document_status('contrato_ocs_389_2025',2,'executed_contract_annex').
annex_source_unit('doc_ocs_389_2025',2,'pagina_55',[55],'ANEXO II: PROPOSTA PREGÃO ELETRÔNICO Nº 024/2025 ± BNDES LICITANTE: BASITEL TELECOMUNICAÇÕES LTDA ± EPP CNPJ: 05.279.933/0001-83 ENDEREÇO: R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ 28800-000 TELEFONE: (24) 988088952 E-MAIL: clecio@basitel.com.br REPRESENTANTE LEGAL: FLÁVIO DE SÁ TABOADA NACIONALIDADE: BRASILEIRO ESTADO CIVIL: CASADO PROFISSÃO: EMPRESARIO FUNÇÃO NA SOCIEDADE: DIRETOR TÉCNICO OPERACIONAL RG: 6087S101MTPSRJ CPF: 041.486.417-45 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ): RAZÃO SOCIAL:BASITEL TELECOMUNICAÇÕES LTDA ± EPP CNPJ: 05.279.933/0001-83 ENDEREÇO: R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ ± 28800-000 DESCRIÇÃO DO OBJETO OFERTADO: prestação continuada de serviços de suporte técnico e manutenção corretiva para os ativos da solução de videomonitoramento ("CFTV"), incluindo hardware e software, conforme as especificações do edital e seus anexos. Obs: A planilha em formato excel será disponibilizada no site do BNDES, bem como poderá ser requerida através do e-mail licitacoes@bndes.gov.br. O Licitante BASITEL TELECOMUNICAÇÕES LTDA - EPP declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$1.188.000,00 (Um milhão cento e oitenta e oito mil reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) anexa. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
annex_source_unit('doc_ocs_389_2025',2,'pagina_56',[56],'Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante BASITEL TELECOMUNICAÇÕES LTDA ± EPP informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro/RJ, 11 de setembro de 2025. FLAVIO DE SÁ TABOADA DIRETOR TÉCNICO OPERACIONAL Assinado de forma BASITEL Assinado de forma FLAVIO DE digital por FLAVIO digital por BASITEL SA DE SA TELECOMU TELECOMUNICACOE TABOADA:041486 NICACOES SLTDA:05279933000 TABOADA:0 41745 LTDA:05279 183 4148641745 Dados: 2025.09.11 17:14:16 -03''00'' Dados: 2025.09.11 933000183 17:14:49 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_57',[57],'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( $ %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( $ $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 $ % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 $ & 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6(59,''25 ''( $3/,&$d 2 0(16$/ 5 5 $ '' 683257( 7e&1,&2 ( 0$187 &255(7,9$ (67$d 2 ''( 021,725$0(172 0(16$/ 5 5 $ ( 683257( 7e&1,&2 ( 0$187 &255(7,9$ 021,725 ''( 9,''(2 0(16$/ 5 5 $ ) 683257( 7e&1,&2 ( 0$187 &255(7,9$ &2087$''25 ''( 5(''( 0(16$/ 5 5 $ * 683257( 7e&1,&2 ( 0$187 &255(7,9$ $3/,&$d 2 ''( &)79 0(16$/ 5 5 $ + 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6,67(0$ 23(5$&,21$/ 0(16$/ 5 5 $ 70 727$/ 0(16$/ %/2&2 $ 70 $ $ $ % $ & $ '' $ ( $ ) $ * $ + 5 $ 7* 727$/ *(5$/ %/2&2 $ 7* $ 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( $ $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 $ % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 $ & 5(0$1(-$0(172 6(59,''25 ''( $3/,&$d 2 */2%$/ 5 5 $ '' 5(0$1(-$0(172 (67$d 2 ''( 021,725$0(172 */2%$/ 5 5 $ ( 5(0$1(-$0(172 021,725 ''( 9,''(2 */2%$/ 5 5 $ 7* 727$/ *(5$/ %/2&2 $ 7* $ $ $ % $ & $ '' $ ( 5 $7* 727$/ *(5$/ /2& $ $7* $ 7* $ 7* 5 Assinado de forma BASITEL FLAVIO DE SA digital por FLAVIO DE TELECOMUNICA Assinado de forma digital por TABOADA:04 SATABOADA:04148641745 COES BASITEL TELECOMUNICACOES LTDA:05279933000183 Dados: 2025.09.11 17:17:51 -03''00'' LTDA:052799330 148641745 Dados: 2025.09.11 17:17:17 -03''00'' 00183').
annex_source_unit('doc_ocs_389_2025',2,'pagina_58',[58],'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( % %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( % $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6(59,''25 ''( $3/,&$d 2 0(16$/ 5 5 % % 683257( 7e&1,&2 ( 0$187 &255(7,9$ $3/,&$d 2 ''( &)79 0(16$/ 5 5 % & 683257( 7e&1,&2 ( 0$187 &255(7,9$ 6,67(0$ 23(5$&,21$/ 0(16$/ 5 5 % 70 727$/ 0(16$/ %/2&2 % 70 % $ % % % & 5 % 7* 727$/ *(5$/ %/2&2 % 7* % 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( % $ 5(0$1(-$0(172 6(59,''25 ''( $3/,&$d 2 */2%$/ 5 5 % 7* 727$/ *(5$/ %/2&2 % 7* % $ 5 %7* 727$/ *(5$/ /2& % %7* % 7* % 7* 5 FLAVIO DE SA Assinado de forma digital por FLAVIO DE SA BASITEL Assinado de forma digital por BASITEL TELECOMUNICACOES TELECOMUNICACOES TABOADA:04 TABOADA:04148641745 LTDA:052799330001 LTDA:05279933000183 Dados: 2025.09.11 Dados: 2025.09.11 148641745 17:18:24 -03''00'' 83 17:19:06 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_59',[59],'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( & %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( & $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 & % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 & 70 727$/ 0(16$/ %/2&2 & 70 & $ & % 5 & 7* 727$/ *(5$/ %/2&2 & 7* & 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( & $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 & % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 & 7* 727$/ *(5$/ %/2&2 & 7* & $ & % 5 &7* 727$/ *(5$/ /2& & &7* & 7* & 7* 5 Assinado de forma BASITEL FLAVIO DE digital por FLAVIO Assinado de forma TELECOMUNICA digital por BASITEL SA DE SA TABOADA:0414864 COES TELECOMUNICACOES LTDA:05279933000183 TABOADA:0 1745 LTDA:052799330 Dados: 2025.09.11 4148641745 Dados: 2025.09.11 17:19:35 -03''00'' 00183 17:20:00 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_60',[60],'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( '' %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( '' $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 '' % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 '' 70 727$/ 0(16$/ %/2&2 '' 70 '' $ '' % 5 '' 7* 727$/ *(5$/ %/2&2 '' 7* '' 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( '' $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 '' % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 '' 7* 727$/ *(5$/ %/2&2 '' 7* '' $ '' % 5 ''7* 727$/ *(5$/ /2& '' ''7* '' 7* '' 7* 5 120(" 180B0(6(6 FLAVIO DE Assinado de BASITEL Assinado de forma SA forma digital por TELECOMUNICAC digital por BASITEL FLAVIO DE SA TELECOMUNICACOES OES TABOADA: TABOADA:041486 LTDA:05279933000183 LTDA:0527993300 Dados: 2025.09.11 41745 041486417 Dados: 2025.09.11 0183 17:21:01 -03''00'' 45 17:20:31 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_61',[61],'3/$1,/+$ ''( )250$d 2 ''( 35(d26 /2&$/,''$''( ( %/2&2 6(59,d26 &217,18$''26 &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( ( $ 683257( 7e&1,&2 ( 0$187 &255(7,9$ '',6326,7,92 ''( &2'',),&$d 2 0(16$/ 5 5 ( % 683257( 7e&1,&2 ( 0$187 &255(7,9$ *5$9$''25 '',*,7$/ 0(16$/ 5 5 ( 70 727$/ 0(16$/ %/2&2 ( 70 ( $ ( % 5 ( 7* 727$/ *(5$/ %/2&2 ( 7* ( 70 [ 0(6(6 5 %/2&2 6(59,d26 62% ''(0$1''$ &Ï'',*26 35(d2 727$/ 0('',$1$ ''( 6(59,d2 68%&$7(*25,$ 81,''$''( 47'' 35(d2 81,7È5,2 35(d2 81,7 ; 48$17,''$''( ( $ 5(0$1(-$0(172 '',6326,7,92 ''( &2'',),&$d 2 */2%$/ 5 5 ( % 5(0$1(-$0(172 *5$9$''25 '',*,7$/ */2%$/ 5 5 ( 7* 727$/ *(5$/ %/2&2 ( 7* ( $ ( % 5 (7* 727$/ *(5$/ /2& ( (7* ( 7* ( 7* 5 FLAVIO DE Assinado de forma digital por FLAVIO BASITEL Assinado de forma SA DE SA TELECOMUNICA digital por BASITEL TELECOMUNICACOES TABOADA:04148641 COES LTDA:05279933000183 TABOADA:0 745 LTDA:05279933 Dados: 2025.09.11 Dados: 2025.09.11 4148641745 17:22:02 -03''00'' 000183 17:22:27 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_62',[62],'48$''52 5(6802 $7* 35(d2 727$/ /2& $ 5 5 %7* 35(d2 727$/ /2& % 5 5 &7* 35(d2 727$/ /2& & 5 5 ''7* 35(d2 727$/ /2& '' 5 5 (7* 35(d2 727$/ /2& ( 5 5 9$/25 */2%$/ ''$ 3(648,6$ ''( 35(d26 5 9*3 $7* %7* &7* ''7* (7* 180 0(6(6 Assinado de forma FLAVIO DE SA digital por FLAVIO DE BASITEL Assinado de forma TABOADA:04 SA TELECOMUNI digital por BASITEL TELECOMUNICACOES TABOADA:04148641745 148641745 Dados: 2025.09.11 CACOES LTDA:052799330001 17:23:06 -03''00'' 83 LTDA:0527993 Dados: 2025.09.11 3000183 17:23:47 -03''00''').
annex_source_unit('doc_ocs_389_2025',2,'pagina_63',[63],'DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 024/2025- BNDES BASITEL TELECOMUNICAÇÕES LTDA -EPP, CNPJ nº 05.279.933/0001-83, sediada em R. Honesto de Almeida Carvalho, 158 ± Mangueirinha ± Rio Bonito/RJ ± 28.800-000, por intermédio de seu Representante Legal, o Sr. FLÁVIO DE SÁ TABOADA, inscrito no CPF sob o nº 041.486,417-45, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação de licitações e à contratação com o BNDES ou suas subsidiárias1, declarando que: I. em relação ao art. 38 da Lei n.º 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BNDES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; c) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa, impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea; e g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não é empregado ou dirigente de empresas do Sistema BNDES; II. não está proibido de licitar e contratar com a Administração Pública, bem como e receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público2; III. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 08/2020 - BNDES)3, inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente;').
annex_source_unit('doc_ocs_389_2025',2,'pagina_64',[64],'IV. em relação à Política para Transações com Partes Relacionadas (Res. CA nº 15/2021 ± BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa referida no inciso (i) acima; V. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VI. disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado, nos termos exigidos pelas especificações técnicas; VII. se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; VIII. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; e IX. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. Rio de Janeiro/RJ, 11 de setembro de 2025. FLAVIO DE SÁ TABOADA DIRETOR TÉCNICO OPERACIONAL FLAVIO DE Assinado de forma digital por FLAVIO BASITEL Assinado de forma TELECOMUNI digital por BASITEL SA DE SA TELECOMUNICACOES TABOADA:0414864 CACOES LTDA:052799330001 TABOADA:0 1745 83 LTDA:052799 Dados: 2025.09.11 4148641745 Dados: 2025.09.11 18:07:11 -03''00'' 33000183 18:07:37 -03''00''').
contract_annex('contrato_ocs_389_2025',3,'Matriz de Riscos',pages(65,67),'supplementary_onboarding').
onboarding_scope('doc_ocs_389_2025',pages(65,67),'risk_matrix').
annex_document_status('contrato_ocs_389_2025',3,'executed_contract_annex').
annex_source_unit('doc_ocs_389_2025',3,'pagina_65',[65],'ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Período sem cobertura dos serviços, aplicação Diligência da Atraso na execução do de penalidades e Contratada na objeto contratual por Contratada contingenciamento execução culpa da Contratada. do suporte por contratual. equipe interna do BNDES. Período sem Fatos retardadores ou cobertura dos impeditivos da serviços, aplicação execução do Contrato de penalidades e Planejamento próprios do risco Contratada contingenciamento empresarial. ordinário da atividade do suporte por empresarial ou da equipe interna do execução. BNDES. Período sem cobertura de suporte Cumprimento Risco Atinente e atualização de pelo BNDES das ao Tempo da Atraso na execução do parte dos serviços da atividades Execução objeto contratual por plataforma e BNDES necessárias a culpa do BNDES. contingenciamento regular execução do suporte por contratual. equipe interna do BNDES. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, Aumento do custo do Revisão de BNDES. bem como o serviço. preço. retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.').
annex_source_unit('doc_ocs_389_2025',3,'pagina_66',[66],'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade Aumento ou Planejamento empresarial, bem diminuição do lucro Contratada. tributário. como por erro da da Contratada. Contratada na avaliação da hipótese de incidência tributária. Aumento ou Instrumentos Variação da taxa de diminuição do custo financeiros de proteção cambial Contratada. câmbio. do produto e/ou do serviço. (hedge). Elevação dos custos operacionais para o Risco da desenvolvimento da Atividade atividade Empresarial empresarial em Aumento do custo geral e para a Reajuste anual do produto e/ou do BNDES execução do objeto de preço. serviço. em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice Aumento do custo do Planejamento de reajuste previsto produto e/ou do Contratada empresarial. na Cláusula de serviço. Equilíbrio Econômico Financeiro do Contrato. Ressarcimento, Responsabilização do Geração de custos pela Contratada, BNDES por verbas trabalhistas e/ou ou retenção de Riscos trabalhistas e previdenciários para pagamento e Trabalhista e previdenciárias dos o BNDES, além de compensação Contratada Previdenciário profissionais da eventuais honorários com valores a Contratada alocados advocatícios, multas esta devidos, da na execução do objeto e verbas quantia contratual. sucumbenciais. despendida pelo BNDES.').
annex_source_unit('doc_ocs_389_2025',3,'pagina_67',[67],'Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Responsabilização do Ressarcimento, BNDES por pela Contratada, recolhimento indevido ou retenção de Risco Tributário em valor menor ou pagamento e maior que o Débito ou crédito compensação e Fiscal (não necessário, ou ainda tributário ou fiscal com valores a Contratada tributário). de ausência de (não tributário). este devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Majoração de Risco alíquotas dos tributos incidentes sobre a Aumento do valor Reequilíbrio BNDES. Tributário e total do contrato. contratual. Fiscal prestação dos serviços objeto do contrato.').
contract_annex('contrato_ocs_389_2025',4,'Termo de Confidencialidade para Representante Legal',pages(68,72),'supplementary_onboarding').
onboarding_scope('doc_ocs_389_2025',pages(68,72),'representative_confidentiality_term').
annex_source_unit('doc_ocs_389_2025',4,'pagina_68',[68],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL BASITEL TELECOMUNICAÇÕES LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 68').
annex_source_unit('doc_ocs_389_2025',4,'pagina_69',[69],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 389/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 389/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 389/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer 69').
annex_source_unit('doc_ocs_389_2025',4,'pagina_70',[70],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 389/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: 70').
annex_source_unit('doc_ocs_389_2025',4,'pagina_71',[71],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de 71').
annex_source_unit('doc_ocs_389_2025',4,'pagina_72',[72],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 389/2025. DE ACORDO, RESPONSÁVEL 72').
contract_annex('contrato_ocs_389_2025',5,'Minuta de Termo de Confidencialidade para Profissionais',pages(73,76),'supplementary_onboarding').
onboarding_scope('doc_ocs_389_2025',pages(73,76),'professional_confidentiality_template').
annex_source_unit('doc_ocs_389_2025',5,'pagina_73',[73],'ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, ,').
annex_source_unit('doc_ocs_389_2025',5,'pagina_74',[74],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 389/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 389/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 389/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES.').
annex_source_unit('doc_ocs_389_2025',5,'pagina_75',[75],'Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 389/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
annex_source_unit('doc_ocs_389_2025',5,'pagina_76',[76],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº389/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL').
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_65_7','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c389_2025_risk_65_7','doc_ocs_389_2025',65,7).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_65_8','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços, aplicação de penalidades e contingenciamento do suporte por equipe interna do BNDES.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c389_2025_risk_65_8','doc_ocs_389_2025',65,8).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_65_9','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Período sem cobertura de suporte e atualização de parte dos serviços da plataforma e contingenciamento do suporte por equipe interna do BNDES.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c389_2025_risk_65_9','doc_ocs_389_2025',65,9).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_65_14','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do serviço.','Revisão de preço.','BNDES.').
contract_risk_allocation_source('c389_2025_risk_65_14','doc_ocs_389_2025',65,14).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_66_7','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('c389_2025_risk_66_7','doc_ocs_389_2025',66,7).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_66_8','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('c389_2025_risk_66_8','doc_ocs_389_2025',66,8).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_66_9','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('c389_2025_risk_66_9','doc_ocs_389_2025',66,9).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_66_14','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c389_2025_risk_66_14','doc_ocs_389_2025',66,14).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_66_15','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c389_2025_risk_66_15','doc_ocs_389_2025',66,15).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_67_7','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c389_2025_risk_67_7','doc_ocs_389_2025',67,7).
contract_risk_allocation('contrato_ocs_389_2025','c389_2025_risk_67_12','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('c389_2025_risk_67_12','doc_ocs_389_2025',67,12).
annex_document_status('contrato_ocs_389_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_389_2025',4,'clausula_primeira',[68],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_389_2025',4,'clausula_primeira','c389_2025_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_389_2025','c389_2025_annex_iv_clause_1','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c389_2025_annex_iv_clause_1','contrato_ocs_389_2025').
annex_provenance('c389_2025_annex_iv_clause_1','doc_ocs_389_2025',4,'clausula_primeira',[68]).
contract_clause('contrato_ocs_389_2025','c389_2025_norm_0059','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 389/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c389_2025_norm_0059','contrato_ocs_389_2025').
annex_provenance('c389_2025_norm_0059','doc_ocs_389_2025',4,'clausula_primeira',[68]).
document_unit_parent('c389_2025_norm_0059','c389_2025_annex_iv_clause_1').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c389_2025_norm_0059','duty_to_act','c389_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c389_2025_norm_0059','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c389_2025_lm_0059','duty_to_act').
instance_of('c389_2025_lm_0059','hsp_burden_or_lack').
legal_moment_source('c389_2025_lm_0059','c389_2025_norm_0059').
legal_moment_bearer('c389_2025_lm_0059','c389_2025_provider').
legal_moment_action('c389_2025_lm_0059','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c389_2025_lm_0059','none').
legal_moment_part_of_agreement('c389_2025_lm_0059','contrato_ocs_389_2025').
legal_relation_instance('c389_2025_norm_0059','duty_to_act','c389_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
% Não há fatos derivados do DM ou do SBM; não se afirma execução efetiva de obrigações.
% Texto integral extraído por página; propostas preservadas como unidades documentais; matriz de riscos representada por cenários prospectivos, não ocorrências.
